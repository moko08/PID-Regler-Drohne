// Firmware der Mini-Drohne: WLAN, Webseiten, Sensor, Motoren, Lampen.
// Regler: include/regler.h | Betriebsarten und Schutz: include/drohne.h | Pins und Startwerte: include/konfig.h
#include <Arduino.h>
#include <Preferences.h>
#include <WiFi.h>
#include <atomic>
#include <esp_http_server.h>
#include <esp_mac.h>
#include <esp_rom_gpio.h>
#include <esp_sleep.h>
#include <esp_task_wdt.h>
#include <esp_wifi.h>
#include <esp_wifi_ap_get_sta_list.h>
#include <lwip/sockets.h>
#include <soc/gpio_sig_map.h>
#include <soc/gpio_struct.h>
#include "drohne.h"
#include "sensor.h"
#ifdef SIMULATION
#include "simulation.h"
#endif
#include "status.h"

#include "seite_gz.h"   // seiten/app.html, gepackt; entsteht beim Bauen durch seite_packen.py

static const uint8_t MOTOR_PIN[4] = {PIN_MOTOR_VL, PIN_MOTOR_VR, PIN_MOTOR_HL, PIN_MOTOR_HR};
struct Befehl { int kunde; char text[48]; };             // leerer Text = Verbindung geschlossen

static Drohne drohne;                                    // gehoert nur der Regel-Aufgabe
#ifdef SIMULATION
static Simulation sensor;                                // Testboard ohne Bauteile
#else
static Sensor sensor;
#endif
static QueueHandle_t schlange;
static portMUX_TYPE sperre = portMUX_INITIALIZER_UNLOCKED;
static Bild bild; static volatile bool bildDa = false;
static Probe ring[64]; static std::atomic<uint32_t> geschrieben{0};
static std::atomic<float> akkuVolt{0};
static std::atomic<uint32_t> takte{0}, laengster{0}, taktRate{0}, taktMax{0};
static Messung roh;                                      // letzte Sensorwerte fuer die Diagnose
static esp_reset_reason_t neustart;
static std::atomic<float> akkuJetzt{99};
static std::atomic<bool> usbDa{false}, schlafBereit{false}, testAbsturz{false};
static char name[32], titel[48];                         // WLAN-Name; Name auf den Webseiten

// ------------------------------------------------------------------ Not-Aus: haengt die Regelung oder stuerzt das Programm ab, gehen die Motoren sofort aus
static void IRAM_ATTR notAus() {                         // trennt die Motorpins vom PWM und legt sie auf Masse; braucht keinen anderen Programmteil
  static DRAM_ATTR const uint8_t PIN[4] = {PIN_MOTOR_VL, PIN_MOTOR_VR, PIN_MOTOR_HL, PIN_MOTOR_HR};
  for (int i = 0; i < 4; i++) {
    uint32_t p = PIN[i];
    if (p < 32) GPIO.out_w1tc = 1UL << p; else GPIO.out1_w1tc.val = 1UL << (p - 32);
    esp_rom_gpio_connect_out_signal(p, SIG_GPIO_OUT_IDX, false, false);
  }
}
extern "C" void IRAM_ATTR esp_task_wdt_isr_user_handler(void) { notAus(); }          // Regelung meldet sich nicht mehr, danach startet der Chip neu
static void IRAM_ATTR beiAbsturz(arduino_panic_info_t*, void*) { notAus(); }         // braucht --wrap=esp_panic_handler in platformio.ini
static void wache(bool an) {                             // ueberwacht die Regel-Aufgabe, solange ein Motor laufen kann
  static bool aktiv = false;
  if (an && aktiv) esp_task_wdt_reset();
  else if (an) aktiv = esp_task_wdt_add(nullptr) == ESP_OK;
  else if (aktiv) { esp_task_wdt_delete(nullptr); aktiv = false; }
}

// ------------------------------------------------------------------ Regeln, 1000 Mal pro Sekunde auf Kern 1
static void motorStellen(int i, uint16_t d) {
#ifndef SIMULATION
  ledcWrite(MOTOR_PIN[i], d);
#endif
}
static void regelAufgabe(void*) {
  sensor.start();
  TickType_t tick = xTaskGetTickCount(); uint32_t vorher = micros(), sensorVersuch = millis(); uint16_t duty[4] = {0, 0, 0, 0};
  for (uint32_t n = 0;; n++) {
    if (!xTaskDelayUntil(&tick, 1) && xTaskGetTickCount() - tick > 5) tick = xTaskGetTickCount();
    uint32_t t = micros(), ms = millis(); float dt = constrain((t - vorher) * 1e-6f, .0005f, .005f); vorher = t;
    Befehl b; while (xQueueReceive(schlange, &b, 0)) { if (b.text[0]) drohne.befehl(b.kunde, b.text, ms); else drohne.weg(b.kunde); }
    drohne.akku = akkuVolt; drohne.akkuSofort = akkuJetzt; drohne.usb = usbDa;
    Messung mess = sensor.lies(); float m[4]; drohne.takt(mess, dt, ms, m); wache(drohne.motorenAn());
    for (int i = 0; i < 4; i++) { uint16_t d = lrintf(m[i] * 1023); if (d != duty[i]) motorStellen(i, duty[i] = d); }
#ifdef SIMULATION
    sensor.schritt(m, dt, drohne.imFlug());
#endif
    if (testAbsturz) { while (drohne.testet()) asm volatile("nop"); testAbsturz = false; }     // Probe fuer den Not-Aus: bleibt mit laufendem Motor haengen
    if (drohne.abschalten()) { sensor.schlaf(); schlafBereit = true; vTaskSuspend(nullptr); }     // Motoren sind da schon aus
    if (n % 10 == 0) { uint32_t w = geschrieben; drohne.probe(ring[w % 64]); geschrieben = w + 1; }
    if (n % 50 == 0) { Bild neu; drohne.bild(neu); portENTER_CRITICAL(&sperre); bild = neu; roh = mess; portEXIT_CRITICAL(&sperre); bildDa = true; }
    uint32_t dauer = micros() - t; if (dauer > laengster) laengster = dauer;
    takte++;
    if (!sensor.da && !drohne.motorenAn() && ms - sensorVersuch > 1000) { sensor.start(); sensorVersuch = millis(); }
  }
}
static Bild holeBild() { portENTER_CRITICAL(&sperre); Bild b = bild; portEXIT_CRITICAL(&sperre); return b; }

// ------------------------------------------------------------------ Webserver (alles in dieser Gruppe laeuft in seiner Aufgabe)
static httpd_handle_t server;
struct Kunde { int fd = -1, nr = 0; bool kurven = false; uint32_t gut = 0; int rssi = 0; };
static Kunde kunden[5]; static int naechsteNr = 1; static std::atomic<int> verbunden{0};

// Arduino 4 (ESP-IDF 6) ruft wsAnfrage beim Verbindungsaufbau nicht mehr auf. Deshalb wird eine neue Verbindung
// auch beim ersten Datenpaket bzw. beim naechsten Senden angemeldet (die Handy-Seite sendet anfangs nichts).
static Kunde* anmelden(int fd) {
  for (Kunde& k : kunden) if (k.fd == fd) return &k;
  for (Kunde& k : kunden) if (k.fd < 0) { k.fd = fd; k.nr = naechsteNr++; k.kurven = false; k.gut = millis(); k.rssi = 0; verbunden++; return &k; }
  return nullptr;
}
static void neueAnmelden() {
  int fds[10]; size_t n = 10;                                    // so viele wie max_open_sockets
  if (httpd_get_client_list(server, &n, fds) != ESP_OK) return;
  for (size_t i = 0; i < n; i++)
    if (httpd_ws_get_fd_info(server, fds[i]) == HTTPD_WS_CLIENT_WEBSOCKET && !anmelden(fds[i])) httpd_sess_trigger_close(server, fds[i]);
}

static void einreihen(int kunde, const char* text) { Befehl b; b.kunde = kunde; strlcpy(b.text, text, sizeof b.text); xQueueSend(schlange, &b, 0); }
static void schicke(Kunde& k, httpd_ws_type_t art, const void* p, size_t n) {
  fd_set s; FD_ZERO(&s); FD_SET(k.fd, &s); timeval null = {0, 0};
  if (select(k.fd + 1, nullptr, &s, nullptr, &null) == 1) {                 // nur senden, wenn es sofort geht: niemand darf die anderen aufhalten
    httpd_ws_frame_t f = {}; f.final = true; f.type = art; f.payload = (uint8_t*)p; f.len = n;
    if (httpd_ws_send_frame_async(server, k.fd, &f) == ESP_OK) { k.gut = millis(); return; }
  }
  if (millis() - k.gut > 3000) { k.gut = millis(); httpd_sess_trigger_close(server, k.fd); }
}
// Signalstaerke: steht oben auf jeder Seite und im Diagnose-Menue
static int signalStaerke(int fd, const wifi_sta_list_t& liste) {      // Empfang dieses Geraets an der Drohne in dBm, 0 = unbekannt
  sockaddr_storage a; socklen_t n = sizeof a; if (getpeername(fd, (sockaddr*)&a, &n)) return 0;
  uint32_t ip;
  if (a.ss_family == AF_INET) ip = ((sockaddr_in*)&a)->sin_addr.s_addr;
  else memcpy(&ip, ((sockaddr_in6*)&a)->sin6_addr.s6_addr + 12, 4);   // IPv4 in IPv6 verpackt
  static wifi_sta_mac_ip_list_t ips;
  if (esp_wifi_ap_get_sta_list_with_ip(&liste, &ips) != ESP_OK) return 0;
  for (int i = 0; i < ips.num; i++) if (ips.sta[i].ip.addr == ip)
    for (int j = 0; j < liste.num; j++) if (!memcmp(liste.sta[j].mac, ips.sta[i].mac, 6)) return liste.sta[j].rssi;
  return 0;
}
static std::atomic<bool> sendetGerade{false};
static void sende(void*) {
  static uint32_t gesendet = 0, statusZeit = 0; static uint16_t alteNr = 0; static bool alterBoden = true; static uint8_t puffer[4 + 10 * sizeof(Probe)]; static char text[900];
  neueAnmelden();
  uint32_t bis = geschrieben; if (bis - gesendet > 40) gesendet = bis - 10;
  while (gesendet != bis) {
    uint32_t n = min<uint32_t>(10, bis - gesendet); memcpy(puffer, &gesendet, 4);
    for (uint32_t i = 0; i < n; i++) memcpy(puffer + 4 + i * sizeof(Probe), &ring[(gesendet + i) % 64], sizeof(Probe));
    for (Kunde& k : kunden) if (k.fd >= 0 && k.kurven) schicke(k, HTTPD_WS_TYPE_BINARY, puffer, 4 + n * sizeof(Probe));
    gesendet += n;
  }
  static uint32_t signalZeit = 0;
  if (millis() - signalZeit >= 1000) {                             // einmal pro Sekunde reicht
    signalZeit = millis(); static wifi_sta_list_t liste;
    if (esp_wifi_ap_get_sta_list(&liste) == ESP_OK) for (Kunde& k : kunden) if (k.fd >= 0) k.rssi = signalStaerke(k.fd, liste);
  }
  Bild b = holeBild();
  if (bildDa && (millis() - statusZeit >= 200 || b.meldungNr != alteNr || b.amBoden != alterBoden)) {
    statusZeit = millis(); alteNr = b.meldungNr; alterBoden = b.amBoden;
    for (Kunde& k : kunden) if (k.fd >= 0) {
      int n = statusText(text, sizeof text, b, titel, k.nr, k.rssi);
      if (n > 0 && n < (int)sizeof text) schicke(k, HTTPD_WS_TYPE_TEXT, text, n);
    }
  }
  sendetGerade = false;
}
static const char* neustartText() {
  switch (neustart) {
    case ESP_RST_POWERON: return "Eingeschaltet oder RESET";
    case ESP_RST_USB: return "\u00fcber USB";
    case ESP_RST_SW: return "vom Programm";
    case ESP_RST_DEEPSLEEP: return "aus dem Akku-Schlaf";
    case ESP_RST_BROWNOUT: return "Spannung eingebrochen";
    case ESP_RST_PANIC: case ESP_RST_INT_WDT: case ESP_RST_TASK_WDT: case ESP_RST_WDT: return "Absturz";
    default: return "sonstiger Grund";
  }
}
// ------------------------------------------------------------------ Diagnose (verstecktes Menue): die Seite fragt jede Sekunde mit "info"
static void schickeInfo(Kunde& k) {
  static char z[640]; static wifi_sta_list_t liste; uint8_t mac[6] = {}; esp_read_mac(mac, ESP_MAC_WIFI_SOFTAP);
  if (esp_wifi_ap_get_sta_list(&liste) != ESP_OK) liste.num = 0;
  portENTER_CRITICAL(&sperre); Messung m = roh; float akku = bild.akku; portEXIT_CRITICAL(&sperre);
#ifdef SIMULATION
  float temp = 0;
#else
  float temp = sensor.da ? sensor.temp : 0;
#endif
  int n = snprintf(z, sizeof z, "{\"info\":{\"rssi\":%d,\"kanal\":%d,\"geraete\":%d,\"laeuft\":%lu,\"start\":\"%s\",\"chip\":%.1f,\"ram\":%lu,\"takt\":%lu,\"laengster\":%lu,"
    "\"akku\":%.2f,\"sensor\":\"%s\",\"ok\":%d,\"g\":[%.1f,%.1f,%.1f],\"a\":[%.2f,%.2f,%.2f],\"temp\":%.1f,\"mac\":\"%02X:%02X:%02X:%02X:%02X:%02X\",\"bau\":\"%s\"}}",
    signalStaerke(k.fd, liste), WLAN_KANAL, liste.num, (unsigned long)(millis() / 1000), neustartText(), temperatureRead(), (unsigned long)(ESP.getFreeHeap() / 1024),
    (unsigned long)taktRate, (unsigned long)taktMax, akku, sensor.da ? sensor.name : "", m.ok, m.gx / GRAD, m.gy / GRAD, m.gz / GRAD, m.ax, m.ay, m.az, temp,
    mac[0], mac[1], mac[2], mac[3], mac[4], mac[5], __DATE__ " " __TIME__);
  if (n > 0 && n < (int)sizeof z) schicke(k, HTTPD_WS_TYPE_TEXT, z, n);
}
static esp_err_t wsAnfrage(httpd_req_t* r) {
  int fd = httpd_req_to_sockfd(r);
  if (r->method == HTTP_GET) return anmelden(fd) ? ESP_OK : ESP_FAIL;       // neue Verbindung (nur Arduino 3)
  char t[48] = {}; httpd_ws_frame_t f = {}; f.payload = (uint8_t*)t;
  esp_err_t e = httpd_ws_recv_frame(r, &f, sizeof t - 1); if (e != ESP_OK) return e;
  if (f.type != HTTPD_WS_TYPE_TEXT || !t[0]) return ESP_OK;
  Kunde* k = anmelden(fd); if (!k) return ESP_FAIL;
  if (!strcmp(t, "kurven")) k->kurven = true; else if (!strcmp(t, "info")) schickeInfo(*k); else einreihen(k->nr, t);
  return ESP_OK;
}
static void geschlossen(httpd_handle_t, int fd) {
  for (Kunde& k : kunden) if (k.fd == fd) { einreihen(k.nr, ""); k.fd = -1; verbunden--; }
  close(fd);
}
static esp_err_t geoeffnet(httpd_handle_t, int fd) { int ja = 1; setsockopt(fd, IPPROTO_TCP, TCP_NODELAY, &ja, sizeof ja); return ESP_OK; }
static esp_err_t seite(httpd_req_t* r) {                 // eine Seite fuer alles; sie richtet sich nach der Adresse und dem Geraet
  httpd_resp_set_type(r, "text/html; charset=utf-8"); httpd_resp_set_hdr(r, "Cache-Control", "no-store");
  httpd_resp_set_hdr(r, "Content-Encoding", "gzip");
  // Bei stehenden Motoren darf das Senden bei schwachem WLAN laenger dauern, beim Fliegen nie die Steuerung aufhalten
  int fd = httpd_req_to_sockfd(r); timeval lang = {holeBild().zustand == AUS ? 4 : 1, 0}, kurz = {1, 0};
  setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &lang, sizeof lang);
  esp_err_t e = httpd_resp_send(r, (const char*)SEITE_GZ, sizeof SEITE_GZ);
  setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &kurz, sizeof kurz);
  return e;
}
static esp_err_t unbekannt(httpd_req_t* r, httpd_err_code_t) {
  httpd_resp_set_status(r, "302 Found"); httpd_resp_set_hdr(r, "Location", "http://192.168.4.1/"); httpd_resp_send(r, nullptr, 0); return ESP_OK;
}
static void starteServer() {
  httpd_config_t c = HTTPD_DEFAULT_CONFIG();
  c.core_id = 0; c.stack_size = 6144; c.max_open_sockets = 10; c.lru_purge_enable = true; c.recv_wait_timeout = 1; c.send_wait_timeout = 1; c.open_fn = geoeffnet; c.close_fn = geschlossen;
  if (httpd_start(&server, &c) != ESP_OK) { Serial.println("Webserver startet nicht"); return; }
  httpd_uri_t u = {}; u.method = HTTP_GET;
  u.handler = seite; u.user_ctx = nullptr;
  for (const char* pfad : {"/", "/desktop", "/mobile"}) { u.uri = pfad; httpd_register_uri_handler(server, &u); }
  u.uri = "/ws"; u.handler = wsAnfrage; u.user_ctx = nullptr; u.is_websocket = true; httpd_register_uri_handler(server, &u);
  httpd_register_err_handler(server, HTTPD_404_NOT_FOUND, unbekannt);
}

// ------------------------------------------------------------------ Akku, Lampen, Summer, Speichern
// LEDs werden ueber Sigma-Delta gedimmt: die PWM-Kanaele reichen nicht fuer Motoren, Summer und fuenf LEDs
static const int LAMPEN[] = {PIN_LED_STATUS, PIN_LED_BLAU, PIN_LED_ROT, PIN_LED_GRUEN, PIN_LICHT_VORNE, PIN_LICHT_HINTEN};
#ifdef SIMULATION
static void lampe(int, bool, int = 100) {}
#else
static void lampe(int pin, bool an, int hell = 100) {   // hell in %; die Kurve gleicht aus, dass das Auge kleine Helligkeiten staerker sieht
  if (pin >= 0) sigmaDeltaWrite(pin, an && hell > 0 ? max(1, (int)lrintf(255 * powf(hell * .01f, 2.2f))) : 0);
}
#endif
static void messeAkku() {
#ifdef SIMULATION
  float v = sensor.spannung, alt = akkuVolt;
#else
  float v = analogReadMilliVolts(PIN_AKKU) * .001f * AKKU_TEILER, alt = akkuVolt;
#endif
  akkuJetzt = v;
  akkuVolt = alt < .5f ? v : alt + (v - alt) * .02f;
}
static void anzeigen(const Bild& b, uint32_t ms) {
  bool an = b.zustand == AN || b.zustand == LANDET, akkuDa = b.akku > 2.5f, leer = akkuDa && b.akku < (an ? 3.2f : 3.4f), kontakt = verbunden > 0;
  lampe(PIN_LED_BLAU, kontakt || ms % 2000 < 100, b.opt.led);
  lampe(PIN_LED_ROT, !b.sensor || (leer && ms % 400 < 200), b.opt.led);
  lampe(PIN_LED_GRUEN, an || !b.hindernis, b.opt.led);
  lampe(PIN_LED_STATUS, !b.sensor ? ms % 200 < 100 : leer ? ms % 400 < 200 : kontakt || ms % 1000 < 100, b.opt.led);
  lampe(PIN_LICHT_VORNE, b.modus == FLIEGEN, b.opt.licht); lampe(PIN_LICHT_HINTEN, b.modus == FLIEGEN, b.opt.licht);
#if PIN_SUMMER >= 0 && !defined(SIMULATION)
  static bool toent = false; bool ton = b.opt.ton && leer && ms % 2000 < 120; if (ton != toent) ledcWrite(PIN_SUMMER, (toent = ton) ? 512 : 0);
#endif
}
static void sichern(const Bild& b) {
  static uint16_t alt = 0, optAlt = 0, optNeu = 0; static uint32_t optSeit = 0;
  if (b.optNr != optNeu) { optNeu = b.optNr; optSeit = millis(); }                  // beim Schieben nicht jeden Zwischenwert speichern
  if (b.zustand != AUS) return;                                                     // Speichern haelt kurz alles an: nur bei Motoren aus
  Preferences p;
  if (b.sichernNr != alt) {
    p.begin("drohne", false); bool ok = p.putBytes("daten", &b.gesichert, sizeof b.gesichert) == sizeof b.gesichert; p.end();
    alt = b.sichernNr; Serial.println(ok ? "gespeichert" : "Speichern fehlgeschlagen");
  }
  if (optAlt != optNeu && millis() - optSeit > 1000) {
    p.begin("drohne", false); p.putBytes("optionen", &b.opt, sizeof b.opt); p.end(); optAlt = optNeu;
  }
}

static void schlafen() {                                 // Akku leer: alles aus. Wacht jede Minute kurz auf und schaut, ob geladen wird
  for (int pin : LAMPEN) lampe(pin, false);
  esp_sleep_enable_timer_wakeup(60 * 1000000ULL);
  esp_deep_sleep_start();
}
static void lesen() {                                    // Serial Monitor: "absturz" prueft den Not-Aus mit Motor vorne links
  static char z[48]; static int n = 0;
  while (Serial.available()) {
    char c = Serial.read();
    if (c != '\r' && c != '\n') { if (n < (int)sizeof z - 1) z[n++] = c; continue; }
    z[n] = 0; n = 0;
    if (!strcmp(z, "absturz") && holeBild().zustand == AUS) { Serial.println("Probe: Motor M4 muss gleich stehen bleiben, dann startet die Drohne neu"); einreihen(0, "motor 0"); testAbsturz = true; }
#ifdef SIMULATION
    else if (z[0]) einreihen(0, z);                      // am Testboard gehen alle Befehle auch hier, z. B. "soll R 10"
#endif
  }
}

void setup() {
#ifdef SIMULATION
  for (int pin : MOTOR_PIN) { pinMode(pin, OUTPUT); digitalWrite(pin, LOW); }      // nichts ansteuern, auch wenn Motoren dranhaengen
  for (int pin : {38, 48}) rgbLedWrite(pin, 0, 0, 0);                              // bunte Lampe am DevKit aus, sie haengt je nach Ausfuehrung an Pin 38 oder 48
#else
  for (int pin : MOTOR_PIN) { ledcAttach(pin, 38000, 10); ledcWrite(pin, 0); }     // als Erstes: Motoren sicher aus
  for (int pin : LAMPEN) if (pin >= 0) { sigmaDeltaAttach(pin, 312500); sigmaDeltaWrite(pin, 0); }
#if PIN_SUMMER >= 0
  pinMode(PIN_SUMMER_MASSE, OUTPUT); digitalWrite(PIN_SUMMER_MASSE, LOW); ledcAttach(PIN_SUMMER, 3000, 10); ledcWrite(PIN_SUMMER, 0);
#endif
#endif
  Serial.begin(115200);
#if ARDUINO_USB_CDC_ON_BOOT
  Serial.setTxTimeoutMs(0);                                                        // ohne Laptop am USB nicht warten
#endif
  esp_reset_reason_t grund = neustart = esp_reset_reason();
  for (int i = 0; i < 20; i++) messeAkku();
  if (grund == ESP_RST_DEEPSLEEP && akkuVolt > 2.5f && akkuVolt < Drohne::AKKU_WACH) {            // noch nicht geladen: kurz blinken und weiterschlafen
    lampe(PIN_LED_STATUS, true); lampe(PIN_LED_ROT, true); delay(30); schlafen();
  }
  if (grund == ESP_RST_PANIC || grund == ESP_RST_INT_WDT || grund == ESP_RST_TASK_WDT || grund == ESP_RST_WDT) drohne.hinweis("Programm abgestürzt: Motoren aus, neu gestartet", esp_random());
  else if (grund == ESP_RST_BROWNOUT) drohne.hinweis("Spannung eingebrochen: neu gestartet", esp_random());
  set_arduino_panic_handler(beiAbsturz, nullptr);
  esp_task_wdt_config_t w = {}; w.timeout_ms = 250; w.trigger_panic = true;                       // eine Viertelsekunde ohne Lebenszeichen
  if (esp_task_wdt_reconfigure(&w) != ESP_OK) esp_task_wdt_init(&w);
  Preferences p; Daten d; Optionen o;
  if (p.begin("drohne", true)) {
    if (p.getBytesLength("daten") == sizeof d && p.getBytes("daten", &d, sizeof d) == sizeof d) drohne.laden(d);
    if (p.getBytesLength("optionen") == sizeof o && p.getBytes("optionen", &o, sizeof o) == sizeof o) drohne.optionenLaden(o);
    p.end();
  }
  schlange = xQueueCreate(64, sizeof(Befehl));
  WiFi.mode(WIFI_AP); uint8_t mac[6] = {}; esp_read_mac(mac, ESP_MAC_WIFI_SOFTAP); snprintf(name, sizeof name, "%s-%02X%02X", DROHNE_NAME, mac[4], mac[5]);
#ifdef SIMULATION
  snprintf(titel, sizeof titel, "%s (Simulation)", name);
#else
  strlcpy(titel, name, sizeof titel);
#endif
  bool wlan = WiFi.softAP(name, WLAN_PASSWORT, WLAN_KANAL, 0, 4); WiFi.setSleep(false);
  Serial.printf("\nWLAN %s: %s, Seite: http://%s\n", name, wlan ? "laeuft" : "FEHLER", WiFi.softAPIP().toString().c_str());
  xTaskCreatePinnedToCore(regelAufgabe, "regeln", 6144, nullptr, 20, nullptr, 1);
  starteServer();
}

void loop() {
  static uint32_t text = 0, senden = 0; uint32_t ms = millis();
  if (schlafBereit) { Serial.println("Akku leer: Drohne schaltet ab"); delay(50); WiFi.mode(WIFI_OFF); schlafen(); }
#if ARDUINO_USB_CDC_ON_BOOT
  usbDa = Serial.isPlugged();
#endif
  messeAkku(); lesen(); Bild b = holeBild();
  if (bildDa) { anzeigen(b, ms); sichern(b); }
  if (server && ms - senden >= 50 && !sendetGerade.exchange(true)) { senden = ms; if (httpd_queue_work(server, sende, nullptr) != ESP_OK) sendetGerade = false; }
  if (ms - text >= 2000) {
    static uint32_t alt = 0; uint32_t n = takte, w = geschrieben; const Probe& p = ring[(w + 63) % 64];
    taktRate = (n - alt) * 1000 / (ms - text); taktMax = laengster.exchange(0);
    Serial.printf("Sensor %s | Rollen %.1f Nicken %.1f Grad | Akku %.2f V | %lu Regeltakte/s, laengster %lu us | %d verbunden | %s\n", sensor.da ? sensor.name : "FEHLT", p.w[1] * .01f, p.w[6] * .01f, b.akku,
      (unsigned long)taktRate, (unsigned long)taktMax, (int)verbunden, b.hindernis ? b.hindernis : "bereit");
    alt = n; text = ms;
  }
  delay(10);
}
