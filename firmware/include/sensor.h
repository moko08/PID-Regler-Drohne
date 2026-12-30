// Lagesensor GY-521 (MPU-6050, I2C) oder GY-6500 (MPU-6500, SPI oder I2C). Wird beim Einschalten selbst erkannt.
#pragma once
#include <Arduino.h>
#include <SPI.h>
#include <Wire.h>
#include "drohne.h"

class Sensor {
 public:
  bool da = false; const char* name = "kein Sensor"; uint8_t kennung = 0; float temp = 0;   // Chip-Temperatur des Sensors in Grad C

  bool start() {
    da = false; gleich = 0;
#if PIN_SPI_CS >= 0
    pinMode(PIN_SPI_CS, OUTPUT); digitalWrite(PIN_SPI_CS, HIGH);
    SPI.begin(PIN_SCL, PIN_SPI_MISO, PIN_SDA, -1); spi = true;
    if (richteEin()) { name = "GY-6500 (SPI)"; return da = true; }
    SPI.end(); spi = false;
    pinMode(PIN_SPI_CS, OUTPUT); digitalWrite(PIN_SPI_CS, HIGH);        // CS hoch = I2C
    pinMode(PIN_SPI_MISO, OUTPUT); digitalWrite(PIN_SPI_MISO, LOW);     // legt die Adresse auf 0x68
#endif
    Wire.end(); busFrei();
    if (!Wire.begin(PIN_SDA, PIN_SCL, 400000)) return false;
    Wire.setTimeOut(5);
    for (adresse = 0x68; adresse <= 0x69; adresse++) if (richteEin()) { name = kennung == 0x68 ? "GY-521 (I2C)" : "GY-6500 (I2C)"; return da = true; }
    return false;
  }

  void schlaf() { if (da) setze(0x6B, 0x40); da = false; }              // Sensor braucht fast keinen Strom mehr, start() weckt ihn

  Messung lies() {
    Messung m = {}; uint8_t b[14];
    if (!da || !hole(0x3B, b, 14)) return m;
    gleich = memcmp(b, letzte, 14) ? 0 : gleich + 1; memcpy(letzte, b, 14);
    if (gleich > 50) { da = false; return m; }                          // immer genau derselbe Wert: Sensor haengt
    float v[7]; for (int i = 0; i < 7; i++) v[i] = (int16_t)(b[2 * i] << 8 | b[2 * i + 1]);
    temp = kennung == 0x68 ? v[3] / 340 + 36.53f : v[3] / 333.87f + 21;
    float ax = v[0] / 4096, ay = v[1] / 4096, gx = v[4] / 16.4f * GRAD, gy = v[5] / 16.4f * GRAD;
    m.az = v[2] / 4096; m.gz = v[6] / 16.4f * GRAD;
#if SENSOR_DREHUNG == 0
    m.ax = ax;  m.ay = ay;  m.gx = gx;  m.gy = gy;
#elif SENSOR_DREHUNG == 90                                              // X-Pfeil zeigt nach links
    m.ax = -ay; m.ay = ax;  m.gx = -gy; m.gy = gx;
#elif SENSOR_DREHUNG == 180                                             // X-Pfeil zeigt nach hinten
    m.ax = -ax; m.ay = -ay; m.gx = -gx; m.gy = -gy;
#elif SENSOR_DREHUNG == 270                                             // X-Pfeil zeigt nach rechts
    m.ax = ay;  m.ay = -ax; m.gx = gy;  m.gy = -gx;
#else
#error SENSOR_DREHUNG muss 0, 90, 180 oder 270 sein
#endif
    m.ok = true; return m;
  }

 private:
  bool spi = false; uint8_t adresse = 0x68, letzte[14] = {}; int gleich = 0;

  bool hole(uint8_t reg, uint8_t* z, int n) {
#if PIN_SPI_CS >= 0
    if (spi) {
      SPI.beginTransaction(SPISettings(reg == 0x3B ? 8000000 : 1000000, MSBFIRST, SPI_MODE3)); digitalWrite(PIN_SPI_CS, LOW);
      SPI.transfer(reg | 0x80); SPI.transferBytes(nullptr, z, n);
      digitalWrite(PIN_SPI_CS, HIGH); SPI.endTransaction(); return true;
    }
#endif
    Wire.beginTransmission(adresse); Wire.write(reg); Wire.endTransmission(false);
    if (Wire.requestFrom(adresse, (size_t)n, true) != (size_t)n) return false;
    for (int i = 0; i < n; i++) z[i] = Wire.read();
    return true;
  }
  bool setze(uint8_t reg, uint8_t w) {
#if PIN_SPI_CS >= 0
    if (spi) {
      SPI.beginTransaction(SPISettings(1000000, MSBFIRST, SPI_MODE3)); digitalWrite(PIN_SPI_CS, LOW);
      SPI.transfer(reg); SPI.transfer(w); digitalWrite(PIN_SPI_CS, HIGH); SPI.endTransaction(); return true;
    }
#endif
    Wire.beginTransmission(adresse); Wire.write(reg); Wire.write(w); return Wire.endTransmission() == 0;
  }
  bool richteEin() {
    if (!hole(0x75, &kennung, 1) || kennung == 0 || kennung == 0xFF) return false;
    if (!setze(0x6B, 0x80) && !spi) return false;                       // zuruecksetzen
    delay(100);
    if (spi) { setze(0x68, 0x07); delay(100); setze(0x6A, 0x10); }      // bei SPI den I2C-Anschluss abschalten
    setze(0x6B, 0x01); delay(30);                                       // aufwecken
    setze(0x19, 0); setze(0x1A, 2); setze(0x1B, 0x18); setze(0x1C, 0x10);   // 1000 Mal pro Sekunde, Filter ca. 95 Hz, +-2000 Grad/s, +-8 g
    if (kennung != 0x68) setze(0x1D, 2);
    uint8_t p[4], k; if (!hole(0x19, p, 4) || !hole(0x75, &k, 1)) return false;
    return k == kennung && p[1] == 2 && p[2] == 0x18 && p[3] == 0x10;   // wirklich uebernommen?
  }
  static void busFrei() {                                               // falls der Sensor nach einem Neustart den Bus festhaelt
    pinMode(PIN_SDA, INPUT_PULLUP); pinMode(PIN_SCL, OUTPUT_OPEN_DRAIN);
    for (int i = 0; i < 10; i++) { digitalWrite(PIN_SCL, LOW); delayMicroseconds(5); digitalWrite(PIN_SCL, HIGH); delayMicroseconds(5); }
    pinMode(PIN_SDA, OUTPUT_OPEN_DRAIN); digitalWrite(PIN_SDA, LOW); delayMicroseconds(5); digitalWrite(PIN_SDA, HIGH); delayMicroseconds(5);
  }
};
