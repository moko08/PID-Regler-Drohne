// Betriebsarten, Bedienung und Schutz. Reines C++, laeuft auch am PC im Test.
#pragma once
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "konfig.h"
#include "regler.h"

struct Messung { float gx, gy, gz, ax, ay, az; bool ok; };   // Drehrate in rad/s, Beschleunigung in g; vorne, links, oben
enum Modus : uint8_t { PRUEFSTAND = 0, FLIEGEN = 1 };
enum Zustand : uint8_t { AUS = 0, AN = 1, LANDET = 2, MOTORTEST = 3 };
enum { VL, VR, HL, HR };

struct Schwinger {                       // meldet, wenn x drei Sekunden lang staendig zwischen > 1 und < -1 wechselt
  int vz = 0; uint32_t seit = 0, letzt = 0;
  void null(uint32_t t) { vz = 0; seit = letzt = t - 10000; }
  bool neu(float x, uint32_t t) {
    int v = x > 1 ? 1 : x < -1 ? -1 : 0;
    if (!v || v == vz) return false;
    vz = v; if (t - letzt > 700) seit = t; letzt = t;
    return t - seit > 3000;
  }
};

struct Daten {                           // wird dauerhaft gespeichert
  uint32_t kennung;
  Werte pruefstand, fliegen;
  float schwebegas, gas;                 // Schwebegas in % Motorgas; Gas am Pruefstand in % vom Schwebegas
  float nullRollen, nullNicken;          // rad
};
constexpr uint32_t KENNUNG = 0x44520002;
struct Optionen { uint8_t led = 50, licht = 100, ton = 1; };   // Helligkeit Status-LEDs und Positionslichter in %, Warnton; eigener Speicherplatz

struct Bild {                            // Momentaufnahme fuer Anzeige und Speichern
  Daten daten, gesichert; bool an[4]; Modus modus; Zustand zustand; float soll[2], lage[2]; float gemessen, akku; bool sensor, ruhe, gespeichert, amBoden;
  Optionen opt; int bediener; uint16_t meldungNr, sichernNr, optNr; const char *meldung, *hindernis;
};
struct Probe { int16_t w[10]; int16_t motor[4]; int16_t gas, drehrate; uint8_t zustand, modus; };   // 100 Mal pro Sekunde

class Drohne {
 public:
  Daten daten = {KENNUNG, START_PRUEFSTAND, START_FLIEGEN, START_SCHWEBEGAS, START_GAS, 0, 0};   // gerade gueltig
  Daten gesichert = daten;               // so steht es im Speicher. Jeder Befehl uebernimmt nur, was zu ihm gehoert
  Optionen opt;
  float akku = 0;                       // Volt, geglaettet
  float akkuSofort = 99;                 // Volt, letzte Messung; 99 = nicht bekannt
  bool usb = false;                      // haengt am USB eines Computers

  void laden(const Daten& d) {
    if (d.kennung != KENNUNG) return;
    daten = d; pruefe(daten.pruefstand); pruefe(daten.fliegen);
    daten.schwebegas = gueltig(daten.schwebegas, 10, 90, START_SCHWEBEGAS);
    daten.gas = gueltig(daten.gas, 0, 100, START_GAS); daten.nullRollen = gueltig(daten.nullRollen, -.2f, .2f, 0); daten.nullNicken = gueltig(daten.nullNicken, -.2f, .2f, 0);
    gesichert = daten;
  }
  void optionenLaden(const Optionen& o) { opt.led = o.led < 5 ? 5 : o.led > 100 ? 100 : o.led; opt.licht = o.licht > 100 ? 100 : o.licht; opt.ton = o.ton != 0; }

  // ---- 1000 Mal pro Sekunde
  void takt(const Messung& m, float dt, uint32_t ms, float aus[4]) {
    jetzt = ms;
    if (m.ok) { letzteMessung = ms; sensorOk = true; ruheSuchen(m); }
    else if (ms - letzteMessung > 20) { sensorOk = false; if (zustand != AUS) stoppe("Sensor antwortet nicht: Motoren aus"); }
    if (m.ok) {
      for (int i = 0; i < 3; i++) rate[i] = (&m.gx)[i] - versatz[i];
      lage.rechne(rate[0], rate[1], rate[2], m.ax, m.ay, m.az, dt, !laeuft() ? 0.15f : modus == FLIEGEN ? 10.0f : 2.0f);
      bodenSuchen(m.az, dt);
      ist[0] = lage.rollen() - daten.nullRollen; ist[1] = lage.nicken() - daten.nullNicken;
      nullpunktMessen();
      if (laeuft()) regle(dt); else if (zustand == MOTORTEST) motortest(); else ruhen();
    }
    if (akku > 0.5f && akku < AKKU_LEER) { if (!leerSeit) leerSeit = ab(ms); } else leerSeit = 0;
    if (leerSeit && ms - leerSeit > 3000) {
      if (zustand == AN && modus == PRUEFSTAND) stoppe("Akku leer: Motoren aus");
      else if (zustand == AN && !landenWegenAkku) { landenWegenAkku = true; warnZeit = ms; melde("Akku fast leer: sofort landen"); }
    }
    akkuFehlt(dt); akkuSchonen();
    ausgleich = akku > 2.5f ? begrenze(AKKU_NENN / akku, .85f, 1.2f) : 1;   // voller Akku: weniger Tastgrad, damit gleiches Gas gleich viel schiebt
    for (int i = 0; i < 4; i++) aus[i] = begrenze(motor[i] * ausgleich, 0, 1);
  }

  // ---- Befehle vom Laptop oder Handy
  void befehl(int kunde, const char* t, uint32_t ms) {
    jetzt = ms;
    char w[12] = ""; int n = 0; sscanf(t, "%11s%n", w, &n); const char* r = t + n; while (*r == ' ') r++;
    auto ist_ = [&](const char* s) { return !strcmp(w, s); };
    if (ist_("stopp")) { if (zustand != AUS) stoppe(*r == 'w' ? "Seite verlassen: Motoren aus" : "STOPP gedrückt"); return; }     // darf jeder, immer
    if (ist_("l")) { if (kunde == bediener) lebt = ms; return; }
    if (ist_("j")) { joystick(kunde, r); return; }
    if (ist_("start")) { start(kunde); return; }
    float x = 0; char k = r[0];
    // Anzeige-Einstellungen darf jedes Geraet jederzeit aendern
    if (ist_("led")) { if (zahl(r, x)) { opt.led = (uint8_t)begrenze(x, 5, 100); optNr++; } return; }
    if (ist_("licht")) { if (zahl(r, x)) { opt.licht = (uint8_t)begrenze(x, 0, 100); optNr++; } return; }
    if (ist_("ton")) { if (zahl(r, x)) { opt.ton = x > .5f; optNr++; } return; }
    if (laeuft() && kunde != bediener && !ist_("merken")) { melde("Gerade steuert ein anderes Gerät"); return; }
    if (ist_("wert")) { int i = welcher(r, &r); if (i >= 0 && zahl(r, x)) wertVon(daten.pruefstand, i) = begrenze(x, 0, MAXWERT[i]); }
    else if (ist_("anteil")) { int i = welcher(r, &r); if (i >= 0 && zahl(r, x)) an[i] = x > .5f; }
    else if (ist_("null")) { daten.pruefstand = {0, 0, 0, 0}; for (bool& a : an) a = true; }
    else if (ist_("standard")) { daten.pruefstand = START_PRUEFSTAND; for (bool& a : an) a = true; }
    else if (ist_("soll")) { if ((k == 'R' || k == 'N') && zahl(r + 1, x)) soll[k == 'N'] = begrenze(x, -20, 20); }
    else if (ist_("gas")) { if (zahl(r, x)) daten.gas = begrenze(x, 0, 100); }
    else if (ist_("schwebe")) {
      if (!strcmp(r, "std")) x = START_SCHWEBEGAS; else if (!zahl(r, x)) return;
      daten.schwebegas = gesichert.schwebegas = begrenze(x, 10, 90); sichern("Schwebegas gespeichert");
    }
    else if (ist_("merken")) { if (gemessen > 0) { daten.schwebegas = gesichert.schwebegas = begrenze(gemessen, 10, 90); sichern("Schwebegas gemerkt"); } else melde("Zuerst ein paar Sekunden schweben"); }
    else if (ist_("stoss")) { if (zustand == AN && modus == PRUEFSTAND && (k == 'R' || k == 'N')) stossBis[k == 'N'] = ms + 40; }
    else if (ist_("speichern")) { gesichert.pruefstand = daten.pruefstand; gesichert.gas = daten.gas; sichern("Gespeichert"); }
    else if (laeuft()) melde("Erst STOPP drücken");
    else if (ist_("modus")) { if (zahl(r, x)) { stoppe(nullptr); modus = x > .5f ? FLIEGEN : PRUEFSTAND; soll[0] = soll[1] = 0; stick[0] = stick[1] = stick[2] = stick[3] = 0; } }
    else if (ist_("flugwerte")) {
      Werte v = daten.pruefstand; for (int i = 0; i < 4; i++) if (!an[i]) wertVon(v, i) = 0;
      if (v.wP < 1 || v.P < .005f) { melde("Mit diesen Werten kann sie nicht fliegen"); return; }
      daten.fliegen = gesichert.fliegen = v; sichern("Werte fürs Fliegen übernommen");
    }
    else if (ist_("flugstart")) { daten.fliegen = gesichert.fliegen = START_FLIEGEN; sichern("Startwerte fürs Fliegen geladen"); }
    else if (ist_("nullpunkt")) { if (!sensorOk) melde("Sensor antwortet nicht"); else { nullN = 0; nullSumme[0] = nullSumme[1] = 0; nullMisst = true; } }
    else if (ist_("nullweg")) { nullMisst = false; nullSetzen(0, 0, "Nullpunkt zurückgesetzt"); }
    else if (ist_("motor")) { if (zahl(r, x) && x >= 0 && x < 4) { zustand = MOTORTEST; testMotor = (int)x; testBis = ms + 1000; } }
  }
  void weg(int kunde) {                  // Verbindung wurde geschlossen
    if (kunde == stickKunde) stickKunde = -1;
    if (kunde != bediener) return;
    if (laeuft() && modus == PRUEFSTAND) stoppe("Verbindung weg: Motoren aus");
    bediener = -1;                       // im Flug faengt die Notlandung an, weil keine Joystick-Daten mehr kommen
  }

  bool laeuft() const { return zustand == AN || zustand == LANDET; }
  bool motorenAn() const { return zustand != AUS; }                   // auch beim Motortest
  bool testet() const { return zustand == MOTORTEST; }
  bool imFlug() const { return modus == FLIEGEN; }
  bool abschalten() const { return ausSeit && jetzt - ausSeit > 30000; }   // Akku leer: Chip soll schlafen gehen
  void hinweis(const char* t, uint32_t zufall) { meldungNr = 1000 + zufall % 60000; melde(t); }     // Meldung gleich nach dem Einschalten; offene Seiten zeigen sie nur bei einer neuen Nummer
  void probe(Probe& p) const {
    for (int a = 0; a < 2; a++) {
      const DrehratenRegler& g = regler[a]; const float v[5] = {soll_[a] / GRAD * 100, ist[a] / GRAD * 100, g.aP * 1000, g.aI * 1000, g.aD * 1000};
      for (int i = 0; i < 5; i++) p.w[a * 5 + i] = (int16_t)lrintf(begrenze(v[i], -32000, 32000));
    }
    for (int i = 0; i < 4; i++) p.motor[i] = (int16_t)lrintf(motor[i] * 1000);
    p.gas = (int16_t)lrintf(gasIst * 1000); p.drehrate = (int16_t)lrintf(begrenze(rate[2] / GRAD, -32000, 32000)); p.zustand = zustand; p.modus = modus;
  }
  void bild(Bild& b) const {
    b.daten = daten; b.gesichert = gesichert; memcpy(b.an, an, sizeof an); b.modus = modus; b.zustand = zustand; b.soll[0] = soll[0]; b.soll[1] = soll[1]; b.gemessen = gemessen; b.akku = akku;
    b.lage[0] = ist[0] / GRAD; b.lage[1] = ist[1] / GRAD;
    b.gespeichert = !memcmp(&daten.pruefstand, &gesichert.pruefstand, sizeof(Werte)) && daten.gas == gesichert.gas;    // fuer den Knopf "Speichern"
    b.sensor = sensorOk; b.ruhe = ruhe; b.amBoden = amBoden; b.opt = opt; b.optNr = optNr; b.bediener = bediener; b.meldungNr = meldungNr; b.sichernNr = sichernNr; b.meldung = meldung; b.hindernis = hindernis();
  }

  static constexpr float AKKU_NENN = 3.7f, AKKU_START = 3.50f, AKKU_LEER = 3.10f;   // Volt
  static constexpr float AKKU_AUS = 3.20f, AKKU_WACH = 3.35f, AKKU_FEHLT = 2.70f;           // im Stand: abschalten, wieder einschalten; beim Anlaufen: kein Akku da
  static constexpr float MAXWERT[4] = {100, 0.5f, 10, 0.02f};

 private:
  Modus modus = PRUEFSTAND; Zustand zustand = AUS;
  Lagefilter lage; DrehratenRegler regler[2], drehen;
  bool an[4] = {true, true, true, true};
  float soll[2] = {0, 0}, soll_[2] = {0, 0}, ist[2] = {0, 0}, rate[3] = {0, 0, 0}, versatz[3] = {0, 0, 0}, motor[4] = {0, 0, 0, 0};
  float ausgleich = 1, gasIst = 0, gasMittel = 0, gemessen = 0, schwebeMittel = 0, schwebeZeit = 0, stick[4] = {0, 0, 0, 0};   // Stick: rechts, vor, Gas, nach rechts drehen
  int bediener = -1, testMotor = 0;
  uint32_t jetzt = 0, lebt = 0, stickZeit = 0, letzteMessung = 0, landeStart = 0, testBis = 0, leerSeit = 0, stossBis[2] = {0, 0}, drehSeit = 0, warnZeit = 0, ausSeit = 0, einbruchSeit = 0; float anlaufZeit = 0;
  Schwinger schwingU[2], schwingW[2]; int stickKunde = -1;
  bool sensorOk = false, ruhe = false, landenWegenAkku = false, akkuLandung = false, nullMisst = false, amBoden = true;
  float druck = 1, bodenZeit = 0;
  int nullN = 0; float nullSumme[2] = {0, 0};
  int ruheN = 0; float rMin[3], rMax[3], rSumme[3], rVorher[3] = {1e9f, 1e9f, 1e9f};
  const char* meldung = ""; uint16_t meldungNr = 0, sichernNr = 0, optNr = 0;

  static float gueltig(float x, float a, float b, float sonst) { return x >= a && x <= b ? x : sonst; }
  static float& wertVon(Werte& w, int i) { return i == 0 ? w.wP : i == 1 ? w.P : i == 2 ? w.I : w.D; }
  static void pruefe(Werte& w) { for (int i = 0; i < 4; i++) wertVon(w, i) = gueltig(wertVon(w, i), 0, MAXWERT[i], 0); }
  static bool zahl(const char* s, float& x) { char* e; float v = strtof(s, &e); if (e == s || !(v > -1e6f && v < 1e6f)) return false; x = v; return true; }
  static int welcher(const char* s, const char** rest) { static const char* const N[4] = {"wP ", "P ", "I ", "D "}; for (int i = 0; i < 4; i++) if (!strncmp(s, N[i], strlen(N[i]))) { *rest = s + strlen(N[i]); return i; } return -1; }
  static uint32_t ab(uint32_t t) { return t ? t : 1; }                 // Startzeit merken; 0 heisst: laeuft nicht
  void melde(const char* t) { meldung = t; meldungNr++; }
  void sichern(const char* t) { sichernNr++; melde(laeuft() ? "Wird nach STOPP gespeichert" : t); }
  void nullSetzen(float r, float n, const char* t) { daten.nullRollen = gesichert.nullRollen = r; daten.nullNicken = gesichert.nullNicken = n; sichern(t); }

  void stoppe(const char* grund) {
    zustand = AUS; bediener = -1; ruhen(); landenWegenAkku = akkuLandung = false;
    if (grund) melde(grund);
  }
  void ruhen() { for (float& m : motor) m = 0; for (auto& r : regler) r.null(); drehen.null(); gasIst = 0; soll_[0] = soll[0] * GRAD; soll_[1] = soll[1] * GRAD; }

  void akkuFehlt(float dt) {             // am USB zeigt die Messung auch ohne Akku rund 4 V. Unter Last bricht sie dann sofort ein
    if (!laeuft() || anlaufZeit > 2) { einbruchSeit = 0; return; }
    if (gasIst > .15f) anlaufZeit += dt;
    if (akkuSofort >= AKKU_FEHLT) { einbruchSeit = 0; return; }
    if (!einbruchSeit) einbruchSeit = ab(jetzt);
    if (jetzt - einbruchSeit >= 25) stoppe("Kein Akku angesteckt oder Akku zu schwach");
  }
  void akkuSchonen() {                   // Motoren aus und Akku fast leer: nach 30 Sekunden abschalten, sonst saugt das WLAN ihn ganz leer
    if (zustand != AUS || usb || akku < 2.5f || akku > AKKU_AUS + (ausSeit ? .05f : 0)) ausSeit = 0;
    else if (!ausSeit) ausSeit = ab(jetzt);
  }
  const char* hindernis() const {        // nullptr = START ist frei
    if (ausSeit) return "Akku leer: schaltet gleich ab";
    if (!sensorOk) return "Sensor antwortet nicht";
    if (!ruhe) return "Drohne kurz ruhig halten";
    if (akku < 2.5f) return "Kein Akku angesteckt";
    if (akku < AKKU_START) return "Akku laden";
    if (modus == FLIEGEN && (fabsf(ist[0]) > 20 * GRAD || fabsf(ist[1]) > 20 * GRAD)) return "Drohne gerade hinstellen";
    return nullptr;
  }
  void start(int kunde) {
    if (laeuft()) return;
    if (const char* h = hindernis()) { melde(h); return; }
    if (modus == FLIEGEN && (kunde != stickKunde || jetzt - stickZeit > 500)) { melde("Zum Fliegen mit den Joysticks starten"); return; }
    if (modus == FLIEGEN && stick[2] > .02f) { melde("Gas ganz nach unten"); return; }
    ruhen(); bediener = kunde; lebt = stickZeit = jetzt; zustand = AN; gasMittel = schwebeZeit = anlaufZeit = 0; drehSeit = 0; amBoden = true; druck = 1; bodenZeit = 0; stossBis[0] = stossBis[1] = 0;
    for (int a = 0; a < 2; a++) { schwingU[a].null(jetzt); schwingW[a].null(jetzt); }
    melde("");
  }
  void joystick(int kunde, const char* t) {
    if (modus != FLIEGEN || (laeuft() && kunde != bediener)) return;
    float v[4]; const char* s = t;
    for (int i = 0; i < 4; i++) { char* e; v[i] = strtof(s, &e); if (e == s || !(v[i] >= -1.01f && v[i] <= 1.01f)) return; s = e; }
    for (int i = 0; i < 4; i++) stick[i] = begrenze(v[i], i == 2 ? 0 : -1, 1);
    stickKunde = kunde; stickZeit = lebt = jetzt;
  }

  void ruheSuchen(const Messung& m) {    // Nullpunkt der Drehraten: zwei Viertelsekunden still und Motoren aus
    if (zustand != AUS) { ruheN = 0; return; }
    const float* g = &m.gx;
    for (int i = 0; i < 3; i++) { if (!ruheN) { rMin[i] = rMax[i] = g[i]; rSumme[i] = 0; } if (g[i] < rMin[i]) rMin[i] = g[i]; if (g[i] > rMax[i]) rMax[i] = g[i]; rSumme[i] += g[i]; }
    if (++ruheN < 250) return;
    float neu[3]; bool still = true;                   // manche Sensoren rauschen auf einer Achse um 4 Grad/s: deshalb 6, und zwei Mittelwerte muessen zusammenpassen
    for (int i = 0; i < 3; i++) { float mittel = rSumme[i] / ruheN; if (rMax[i] - rMin[i] > 6 * GRAD || fabsf(mittel) > 25 * GRAD || fabsf(mittel - rVorher[i]) > GRAD) still = false; neu[i] = (mittel + rVorher[i]) / 2; rVorher[i] = mittel; }
    if (still) { for (int i = 0; i < 3; i++) versatz[i] = neu[i]; ruhe = true; }
    ruheN = 0;
  }
  void nullpunktMessen() {
    if (!nullMisst) return;
    if (zustand != AUS) { nullMisst = false; return; }
    nullSumme[0] += lage.rollen(); nullSumme[1] += lage.nicken();
    if (++nullN < 1000) return;
    nullMisst = false; float r = nullSumme[0] / nullN, n = nullSumme[1] / nullN;
    if (fabsf(r) > .17f || fabsf(n) > .17f) { melde("Zu schief: auf eine ebene Fläche stellen"); return; }
    nullSetzen(r, n, "Nullpunkt gemerkt");
  }
  void motortest() { ruhen(); if ((int32_t)(jetzt - testBis) >= 0) { zustand = AUS; return; } motor[testMotor] = .15f; }

  void bodenSuchen(float az, float dt) { // Fliegen: steht sie noch oder wieder am Boden? Bei wenig Gas spuert der Sensor in der Luft kaum Gewicht, am Boden immer 1 g
    if (!laeuft()) { amBoden = true; return; }
    druck += (az - druck) * dt / (.03f + dt); float anteil = gasIst * 100 / daten.schwebegas;
    if (anteil > .6f) amBoden = false;
    if (anteil > .5f || druck < .85f || druck > 1.3f) bodenZeit = 0; else if ((bodenZeit += dt) > .1f) amBoden = true;
  }
  void lenken(float dt, float& drehSoll) {
    drehSoll = -stick[3] * 150 * GRAD;
    for (int a = 0; a < 2; a++) { float s = (a ? -stick[1] : stick[0]) * 20 * GRAD; soll_[a] += (s - soll_[a]) * dt / (.05f + dt); }
  }
  void regle(float dt) {
    Werte w; float drehSoll = 0;
    if (modus == PRUEFSTAND) {
      if (jetzt - lebt > 1000) return stoppe("Verbindung weg: Motoren aus");
      w = daten.pruefstand; if (!an[1]) w.P = 0; if (!an[2]) w.I = 0; if (!an[3]) w.D = 0;
      soll_[0] = soll[0] * GRAD; soll_[1] = soll[1] * GRAD;
      float ziel = daten.gas / 100 * daten.schwebegas / 100;
      gasIst += begrenze(ziel - gasIst, -.8f * dt, .8f * dt);       // Gas laeuft sanft hoch
    } else {
      w = daten.fliegen;
      if (fabsf(ist[0]) > 70 * GRAD || fabsf(ist[1]) > 70 * GRAD) return stoppe("Umgekippt: Motoren aus");
      if (zustand == AN && jetzt - stickZeit > 500) { zustand = LANDET; landeStart = jetzt; melde("Verbindung weg: Drohne landet"); }
      else if (zustand == AN && landenWegenAkku && leerSeit && jetzt - leerSeit > 3000 && jetzt - warnZeit > 10000) { zustand = LANDET; akkuLandung = true; landeStart = jetzt; melde("Akku leer: Drohne landet"); }
      else if (zustand == LANDET && !akkuLandung && bediener >= 0 && jetzt - stickZeit < 200) { zustand = AN; melde("Verbindung wieder da"); }
      float ziel;
      if (zustand == LANDET) {
        float t = (jetzt - landeStart) * .001f; ziel = gasMittel * (.945f - .07f * t);
        if (akkuLandung && jetzt - stickZeit < 500) lenken(dt, drehSoll); else soll_[0] = soll_[1] = 0;     // bei leerem Akku kann man noch ausweichen
        if (t > 5 || gasMittel < .15f) return stoppe(akkuLandung ? "Akku leer: Motoren aus" : "Verbindung weg: Motoren aus");
      } else {
        ziel = stick[2]; lenken(dt, drehSoll);
        if (!amBoden && ziel < .003f * daten.schwebegas) ziel = .003f * daten.schwebegas;      // in der Luft bleibt immer etwas Gas, sonst kippt sie um
        gasMittel += (gasIst - gasMittel) * dt / (1 + dt); schwebenMessen(dt);
      }
      gasIst += begrenze(ziel - gasIst, -4 * dt, 4 * dt);
      if (gasIst < .08f) { float g = gasIst; ruhen(); gasIst = g; for (float& m : motor) m = .07f; return; }   // Leerlauf am Boden
    }
    const float dreh[2] = {rate[0], -rate[1]}; float u[2];
    for (int a = 0; a < 2; a++) {
      float sollRate = modus == PRUEFSTAND && !an[0] ? 0 : begrenze(w.wP * (soll_[a] - ist[a]), -20, 20);
      u[a] = regler[a].rechne(sollRate - dreh[a], w, dt);
      bool schwingt = schwingU[a].neu(u[a] / .3f, jetzt) | schwingW[a].neu((ist[a] - soll_[a]) / (12 * GRAD), jetzt);
      if (modus == PRUEFSTAND && schwingt) return stoppe("Zu starkes Schwingen: Motoren aus");
      if ((int32_t)(stossBis[a] - jetzt) > 0) u[a] -= .25f;         // Stoerstoss: 40 ms lang falsches Gas
    }
    float ud = drehen.rechne(drehSoll - rate[2], {0, .1f, .1f, 0}, dt, .15f);
    if (fabsf(rate[2]) > 600 * GRAD) { if (!drehSeit) drehSeit = ab(jetzt); if (jetzt - drehSeit > 700) return stoppe("Dreht sich zu schnell: Drehrichtung der Motoren prüfen"); } else drehSeit = 0;
    motor[VL] = gasIst + u[0] + u[1] + ud; motor[VR] = gasIst - u[0] + u[1] - ud;
    motor[HL] = gasIst + u[0] - u[1] - ud; motor[HR] = gasIst - u[0] - u[1] + ud;
    float voll = 1 / ausgleich, hoch = 0, summe = 0;                 // hoechstes Gas, das der Akku gerade hergibt
    for (float m : motor) if (m > hoch) hoch = m;
    if (hoch > voll) for (float& m : motor) m -= hoch - voll;        // lieber weniger Gas als weniger Regelung
    for (float& m : motor) { m = begrenze(m, 0, voll); summe += m; }
    float darf = 4 * begrenze(daten.gas, 75, 100) / 100 * daten.schwebegas / 100;   // Pruefstand: zusammen nie mehr als das eingestellte Gas, auch bei vollem Ausschlag. Bis 75 % ist immer erlaubt, da sitzt sie noch auf der Kugel
    if (modus == PRUEFSTAND && summe > darf) for (float& m : motor) m *= darf / summe;
  }
  void schwebenMessen(float dt) {        // Mittelwert vom Motorgas, solange die Drohne ruhig in der Luft steht
    if (gasIst < .2f || fabsf(ist[0]) > 12 * GRAD || fabsf(ist[1]) > 12 * GRAD || fabsf(stick[2] - gasMittel) > .12f) return;
    if (schwebeZeit == 0) schwebeMittel = gasIst;
    schwebeZeit += dt; schwebeMittel += (gasIst - schwebeMittel) * dt / (3 + dt);
    if (schwebeZeit > 4) gemessen = schwebeMittel * 100;
  }
};
