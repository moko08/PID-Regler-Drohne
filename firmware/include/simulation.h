// Simulierte Drohne: ersetzt Sensor, Motoren und Akku auf einem nackten ESP32-S3 (Umgebung "testboard" in platformio.ini).
// Motoren und Lampen bleiben dabei aus. Reines C++, laeuft auch am PC im Test.
#pragma once
#include <math.h>
#include "drohne.h"

class Simulation {
 public:
  bool da = false; const char* name = "simuliert"; volatile float spannung = 4;

  bool start() { return da = true; }
  void schlaf() { da = false; }

  Messung lies() {                       // Drehrate kommt wie beim echten Sensor zwei Takte spaeter, mit Rauschen und Versatz
    Messung m = {}; if (!da) return m;
    const float* g = alt[n % 3]; float hub = luft ? schub : 0;
    m.gx = g[0] + .03f + rausche(.003f); m.gy = g[1] - .05f + rausche(.003f); m.gz = g[2] + .02f + rausche(.003f);
    m.ax = (luft ? 0 : u[0]) + rausche(.02f); m.ay = (luft ? 0 : u[1]) + rausche(.02f); m.az = (luft ? hub : u[2]) + rausche(.02f);
    m.ok = true; return m;
  }

  void schritt(const float aus[4], float dt, bool flug) {       // aus: Motorgas 0 bis 1 in der Reihenfolge VL, VR, HL, HR
    const float schwebe = START_SCHWEBEGAS / 100;
    static const float X[4] = {1, 1, -1, -1}, Y[4] = {1, -1, 1, -1}, DREH[4] = {1, -1, -1, 1}, KRAFT[2] = SIM_KRAFT, KIPPEN[2] = SIM_KIPPEN;
    if (flug != warFlug) { warFlug = flug; luft = false; hoehe = vz = w[0] = w[1] = w[2] = 0; u[0] = 0; u[1] = flug ? 0 : ANSCHLAG_S; u[2] = flug ? 1 : ANSCHLAG_C; }
    float mx = 0, my = 0, mz = 0, summe = 0, hub = 0;
    for (int i = 0; i < 4; i++) { f[i] += (aus[i] * spannung / 3.7f - f[i]) * dt / .04f; float q = powf(f[i] / schwebe, 1.5f), k = q * schwebe / 6; mx += Y[i] * k; my -= X[i] * k; mz += DREH[i] * k; summe += f[i] / 4; hub += q / 4; }   // doppeltes Gas gibt fast dreimal so viel Schub
    spannung = 4 - .3f * summe; schub = hub;                                                    // 1 = schwebt
    if (!flug || luft) {
      w[0] += (KRAFT[0] * (mx - .022f) + (flug ? 0 : KIPPEN[0] * u[1])) * dt;                    // auf dem Staender zieht das Gewicht die Drohne um
      w[1] += (KRAFT[1] * (my + .012f) - (flug ? 0 : KIPPEN[1] * u[0])) * dt;
      w[2] += (170 * mz - .4f * w[2]) * dt;
      if (!flug && u[2] < ANSCHLAG_C + .0001f) {                                                // am Anschlag: nicht weiter nach aussen, und entlang bremst die Reibung
        float q = sqrtf(u[0] * u[0] + u[1] * u[1]), entlang = (u[0] * w[0] + u[1] * w[1]) / q, halt = 25 * dt;
        if (u[0] * w[1] < u[1] * w[0]) { entlang -= begrenze(entlang, -halt, halt); w[0] = entlang * u[0] / q; w[1] = entlang * u[1] / q; w[2] -= begrenze(w[2], -halt, halt); }
      }
      float a = u[0] + (u[1] * w[2] - u[2] * w[1]) * dt, b = u[1] + (u[2] * w[0] - u[0] * w[2]) * dt, c = u[2] + (u[0] * w[1] - u[1] * w[0]) * dt, l = sqrtf(a * a + b * b + c * c);
      u[0] = a / l; u[1] = b / l; u[2] = c / l;
      if (!flug && u[2] < ANSCHLAG_C) { float q = sqrtf(u[0] * u[0] + u[1] * u[1]); u[0] *= ANSCHLAG_S / q; u[1] *= ANSCHLAG_S / q; u[2] = ANSCHLAG_C; }
    }
    if (flug) {                                                                                 // steigt oder sinkt; am Boden steht sie waagrecht
      vz += (9.81f * (schub * u[2] - 1) - .3f * vz) * dt; hoehe += vz * dt; luft = hoehe > 0;
      if (!luft) { hoehe = vz = w[0] = w[1] = w[2] = u[0] = u[1] = 0; u[2] = 1; }
    }
    for (int i = 0; i < 3; i++) alt[n % 3][i] = w[i];
    n++;
  }
  float rollen() const { return atan2f(u[1], u[2]) / GRAD; }
  float nicken() const { return atan2f(u[0], sqrtf(u[1] * u[1] + u[2] * u[2])) / GRAD; }

 private:
  static constexpr float ANSCHLAG_S = .5736f, ANSCHLAG_C = .8192f;                              // Anschlag bei 35 Grad
  float u[3] = {0, ANSCHLAG_S, ANSCHLAG_C}, w[3] = {}, f[4] = {}, alt[3][3] = {}, schub = 0, hoehe = 0, vz = 0; bool luft = false, warFlug = false; uint32_t n = 0, z = 2463534242u;
  float rausche(float breite) {          // ungefaehr normalverteilt
    float s = 0; for (int i = 0; i < 4; i++) { z ^= z << 13; z ^= z >> 17; z ^= z << 5; s += (int32_t)z / 2147483648.0f; }
    return s * .866f * breite;
  }
};
