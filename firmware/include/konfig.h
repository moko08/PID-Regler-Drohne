// Einstellungen der PID-Regler-Drohne. Pins aus dem Schaltplan der Platine.
#pragma once
#include "wlan.h"                        // Name und Passwort vom WLAN der Drohne

// Welche Lagerung ist gebaut? Danach richten sich die Startwerte vom Pruefstand
#define LAGERUNG_KUGEL  1                // Alternative: Stahlkugel 4 mm
#define LAGERUNG_GIMBAL 2                // Hauptvariante: 608er-Kugellager
#ifndef LAGERUNG
#define LAGERUNG LAGERUNG_GIMBAL         // hier umstellen
#endif

#define WLAN_KANAL 6                     // 1, 6 oder 11; mehrere Drohnen im Raum auf verschiedene Kanaele legen

// Motoren (von oben gesehen): vorne links und hinten rechts im Uhrzeigersinn, die anderen beiden dagegen
#define PIN_MOTOR_VL 4                   // M4
#define PIN_MOTOR_VR 5                   // M1
#define PIN_MOTOR_HL 3                   // M3
#define PIN_MOTOR_HR 6                   // M2

// Lagesensor GY-521 (MPU-6050) ueber I2C
#define PIN_SDA 11
#define PIN_SCL 10
#define PIN_SENSOR_INT 12
#define PIN_SPI_CS   -1                  // SPI gibt es auf dieser Platine nicht
#define PIN_SPI_MISO -1
#define SENSOR_DREHUNG 90                // X-Pfeil des Moduls zeigt nach links, Y-Pfeil nach hinten

// Akku ueber Teiler 1:2
#define PIN_AKKU 2
#define AKKU_TEILER 2.0f

// Lampen (-1 = nicht vorhanden)
#define PIN_LED_STATUS -1
#define PIN_LED_BLAU   9                 // Verbindung
#define PIN_LED_ROT    8                 // Fehler oder Akku leer
#define PIN_LED_GRUEN  7                 // bereit
#define PIN_LICHT_VORNE  13              // Positionslichter, leuchten in der Betriebsart Fliegen
#define PIN_LICHT_HINTEN 14

// Summer: Piezo zwischen zwei Pins (-1 = nicht vorhanden)
#define PIN_SUMMER 38
#define PIN_SUMMER_MASSE 39

// Startwerte. Was am Laptop gespeichert wird, geht vor
#define START_SCHWEBEGAS 70.0f           // Motorgas in %, bei dem die Drohne schwebt. Geschaetzt: 55 bis 60 g, ein Motor hebt hoechstens 25 g. Im ersten Flug messen
#define START_GAS        75.0f           // Gas am Pruefstand in % vom Schwebegas
// Reglerwerte: Winkel-P, dann P, I, D des Drehratenreglers (aus der Simulation)
#if LAGERUNG == LAGERUNG_GIMBAL
#define START_PRUEFSTAND {10.0f, 0.105f, 1.4f, 0.004f}
#else
#define START_PRUEFSTAND {11.0f, 0.08f, 1.1f, 0.0033f}
#endif
#define START_FLIEGEN    {6.0f, 0.05f, 0.2f, 0.001f}

// Nur fuer die Simulation am Testboard, fuer Rollen und Nicken: wie stark Motoren und Gewicht die Drohne drehen (rad/s2)
#if LAGERUNG == LAGERUNG_GIMBAL
#define SIM_KRAFT  {534, 488}
#define SIM_KIPPEN {131, 120}
#else
#define SIM_KRAFT  {629, 629}
#define SIM_KIPPEN {110, 110}
#endif
