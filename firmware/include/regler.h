// Regler und Lagemessung. Reines C++, laeuft auch am PC im Test.
// Achsen: Rollen + = rechte Seite runter, Nicken + = Nase hoch, Drehen + = nach links (von oben gesehen)
#pragma once
#include <math.h>

constexpr float GRAD = 0.0174532925f;    // 1 Grad in rad
inline float begrenze(float x, float a, float b) { return x < a ? a : x > b ? b : x; }

struct Werte { float wP, P, I, D; };     // Winkelregler P, Drehratenregler P, I, D

constexpr float U_MAX = 0.40f;           // so viel Motorgas darf ein Regler hoechstens dazugeben oder wegnehmen
constexpr float I_MAX = 0.30f;           // Grenze fuer den I-Anteil
constexpr float D_ZEIT = 0.016f;         // Glaettung des D-Anteils in s

struct DrehratenRegler {
  float summe = 0, alt = 0, dGlatt = 0, aP = 0, aI = 0, aD = 0;
  bool erster = true;
  void null() { summe = alt = dGlatt = aP = aI = aD = 0; erster = true; }
  float rechne(float fehler, const Werte& w, float dt, float grenze = U_MAX) {
    summe = w.I > 0 ? begrenze(summe + fehler * dt, -I_MAX / w.I, I_MAX / w.I) : 0;
    float steigung = erster ? 0 : (fehler - alt) / dt;
    erster = false; alt = fehler;
    dGlatt += (steigung - dGlatt) * dt / (D_ZEIT + dt);
    aP = w.P * fehler; aI = w.I * summe; aD = w.D * dGlatt;
    return begrenze(aP + aI + aD, -grenze, grenze);
  }
};

// Merkt sich, wo in Drohnenachsen (vorne, links, oben) "oben" ist: schnell ueber die Drehrate, langsam korrigiert ueber die Beschleunigung
struct Lagefilter {
  float x = 0, y = 0, z = 1;
  bool erster = true;
  void rechne(float gx, float gy, float gz, float ax, float ay, float az, float dt, float zeit) {
    float a = sqrtf(ax * ax + ay * ay + az * az);
    if (erster) { if (a < 0.5f) return; x = ax / a; y = ay / a; z = az / a; erster = false; return; }
    float nx = x + (y * gz - z * gy) * dt, ny = y + (z * gx - x * gz) * dt, nz = z + (x * gy - y * gx) * dt;
    if (a > 0.75f && a < 1.25f) { float k = dt / (zeit + dt); nx += (ax / a - nx) * k; ny += (ay / a - ny) * k; nz += (az / a - nz) * k; }
    float n = sqrtf(nx * nx + ny * ny + nz * nz);
    if (n > 0.1f) { x = nx / n; y = ny / n; z = nz / n; }
  }
  float rollen() const { return atan2f(y, z); }
  float nicken() const { return atan2f(x, sqrtf(y * y + z * z)); }
};
