# PID-Regler-Drohne

Eine kleine ESP32-Drohne für den Unterricht in Regelungstechnik. Sie sitzt auf einem Ständer mit einem Gimbal aus vier Skate-Lagern und kann in alle Richtungen kippen. Man stellt am PC oder Tablet die Regler ein und sieht sofort, was passiert. Mit derselben Drohne kann man danach auch frei fliegen.

![Drohne auf dem Gimbal, leicht gekippt](bilder/Titelbild.png)

> **Stand Dezember 2026:** Konstruktion und Firmware sind fertig und am Computer geprüft. Auf der echten Platine sind bisher LEDs, WLAN und Bedienseite getestet; Sensor, Motoren, Akku und Fliegen noch nicht. Alle Messwerte hier sind gerechnet oder simuliert.

## So funktioniert sie

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="bilder/Regelkreis_dunkel.svg">
  <img src="bilder/Regelkreis_hell.svg" alt="Regelkreis: Winkelregler, Drehratenregler, Regelstrecke und Sensor">
</picture>

- Der Schwerpunkt liegt über dem Drehpunkt. Ohne Regler kippt die Drohne sofort um, wie ein Besenstiel auf der Hand.
- Die Drohne macht ihr eigenes WLAN auf und liefert die Bedienseite selbst aus. Internet oder eine App braucht man nicht.
- Am Prüfstand läuft sie mit 75 % vom Schwebegas, damit nichts abhebt. Das Gas lässt sich verstellen.
- **PC oder Tablet:** Regler einstellen, Sprung und Störstoß auslösen, Kurven ansehen, als CSV speichern.
- **PC oder Laptop:** auch mit der Tastatur fliegen.
- **Handy:** Joysticks zum Fliegen. Sie gehen erst, wenn auf „Fliegen“ umgestellt ist, am Handy mit einer Rückfrage.
- **iPad:** beides, einstellen und fliegen.

![Ansicht für PC und Tablet](bilder/Dashboard_hell.png)

## Lagerung

**Hauptvariante ist der [Gimbal mit 608er-Lagern](doku/Lagerung_B_Gimbal.md).** Wer es einfacher will, nimmt die [Kugel](doku/Lagerung_A_Kugel.md): Sie ist leichter, schneller gebaut und regelt in der Simulation gleich gut. Beide sind verschraubt, es kann nichts aus der Lagerung springen.

Beide passen auf dieselbe Drohne. Der Halter wird mit Magneten an den Motorhaltern befestigt und lässt sich ohne Schrauben abnehmen.

| | [Gimbal](doku/Lagerung_B_Gimbal.md) (Hauptvariante) | [Kugel](doku/Lagerung_A_Kugel.md) (Alternative) |
|---|---|---|
| | ![Gimbal](bilder/Gimbal_gekippt.png) | ![Kugel](bilder/Kugel_Ansicht.png) |
| Prinzip | 4 Skate-Lager 608 (8 x 22 x 7 mm), je Achse eigene Lager | Stahlkugel 4 mm in einer Pfanne |
| Bewegung | alle drei Richtungen, Anschlag bei etwa 35° | alle drei Richtungen, Anschlag bei etwa 35° |
| Kippendes Gewicht | 78 g beim Rollen, 100 g beim Nicken | 65 g |
| Reibung | 0,08–0,16 mNm, nur ausgewaschen und geölt | 0,06–0,13 mNm |
| Rollen und Nicken | leicht verschieden, ein Satz Werte reicht | fast gleich |
| Druckteile | 7 | 3 |
| Dazu kaufen | 4 Lager, 3 Einschmelzgewinde, 4 Schrauben, 1 Scheibe | 1 Stahlkugel, 4 Einschmelzgewinde, 5 Schrauben |
| Sicherung | Schrauben, kann nicht abheben | geschlossener Ring mit 4 Schrauben, kann nicht abheben |

## Loslegen

1. Teile besorgen: [Stückliste](fertigung/Stueckliste.csv). [Platine bestellen](fertigung/README.md#platine-bestellen) und [löten](platine/README.md).
2. Drucken und kleben: [Fertigung](fertigung/README.md), danach den [Gimbal zusammenbauen](doku/Lagerung_B_Gimbal.md).
3. WLAN-Name und Passwort eintragen, Firmware aufspielen: [Firmware](firmware/README.md). Der Gimbal ist schon voreingestellt.
4. Zuerst **ohne Propeller** Sensor, Motoren und Drehrichtung prüfen.
5. Auf den Gimbal setzen und [Regler einstellen](doku/Regler_einstellen.md).

## Ordner

| Ordner | Inhalt |
|---|---|
| `doku/` | die zwei Lagerungen, Regler einstellen |
| `firmware/` | Programm für den ESP32-S3 (PlatformIO) mit der Weboberfläche |
| `platine/` | Schaltplan, Bestückungsplan, Platine im EAGLE-Format, Lötanleitung |
| `fertigung/` | Stückliste, Gerber, Druckdateien, Werkstattblatt für Welle und Fuß |
| `mechanik/` | STEP-Dateien zum Weiterbearbeiten |
| `pruefung/` | Firmware-Test am PC und Simulation der beiden Lagerungen |
| `bilder/` | Bilder |

## Technik

| | |
|---|---|
| Controller | ESP32-S3-WROOM-1U mit externer Antenne |
| Lagesensor | GY-521 (MPU-6050), I2C |
| Motoren | 4x 720 mit Bürsten, Propeller 55 mm |
| Akku | 1S LiPo, Laden über USB-C |
| Regeltakt | 1000 Mal pro Sekunde |
| Ständer | Metallwelle 10 mm mit Blechfuß 150 x 150 mm |

## Haftung

Nachbau und Benutzung auf eigene Gefahr. Es gibt keine Garantie, dass Anleitung, Dateien und Firmware richtig, vollständig oder für einen bestimmten Zweck geeignet sind. Für Schäden an Personen oder Sachen, die durch den Nachbau oder die Benutzung entstehen, wird keine Haftung übernommen, soweit das gesetzlich zulässig ist.

## Lizenz

[MIT](LICENSE): Alles hier darf man benutzen, verändern und weitergeben, solange der Lizenztext dabei bleibt.

Ausnahme: Im 3D-Modell der Platine (`mechanik/Leiterplatte.step.zip`) stecken Bauteilmodelle aus der KiCad-Bibliothek, für die gilt CC-BY-SA 4.0. Mehr dazu unter [Quellen](platine/README.md#quellen).
