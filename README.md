# PID-Regler-Drohne

Eine kleine ESP32-Drohne für den Unterricht in Regelungstechnik. Sie sitzt kippbar auf einem Stab, man stellt am Laptop die Regler ein und sieht sofort, was passiert. Mit derselben Drohne kann man danach auch frei fliegen.

![Drohne auf dem Stab](bilder/Ansicht_auf_Stab.png)

> **Stand Dezember 2026:** Konstruktion und Firmware sind fertig und am Computer geprüft. Auf der echten Drohne ist noch nichts getestet. Alle Messwerte hier sind gerechnet oder simuliert.

## So funktioniert sie

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="bilder/Regelkreis_dunkel.svg">
  <img src="bilder/Regelkreis_hell.svg" alt="Regelkreis: Winkelregler, Drehratenregler, Motoren, Drohne und Sensor">
</picture>

- Der Schwerpunkt liegt über dem Drehpunkt. Ohne Regler kippt die Drohne sofort um, wie ein Besenstiel auf der Hand.
- Die Drohne macht ihr eigenes WLAN auf und liefert die Bedienseite selbst aus. Internet oder eine App braucht man nicht.
- Am Prüfstand läuft sie mit höchstens 75 % vom Schwebegas, damit sie nicht abhebt.
- **Laptop:** Regler einstellen, Sprung und Störstoß auslösen, Kurven ansehen, als CSV speichern.
- **Handy:** Joysticks zum Fliegen. Sie gehen erst, wenn man am Laptop auf „Fliegen“ umstellt.

![Dashboard am Laptop](bilder/Dashboard_hell.png)

## Zwei Lagerungen zur Wahl

Beide passen auf dieselbe Drohne. Der Halter wird mit Magneten an den Motorhaltern befestigt und lässt sich ohne Schrauben abnehmen.

| | [A: Kugel](doku/Lagerung_A_Kugel.md) | [B: Gimbal mit 608er-Lagern](doku/Lagerung_B_Gimbal.md) |
|---|---|---|
| | ![Lagerung A](bilder/Kugel_Ansicht.png) | ![Lagerung B](bilder/Gimbal_gekippt.png) |
| Prinzip | Stahlkugel 4 mm in einer Pfanne | 4 Skate-Lager 608 (8 x 22 x 7 mm), je Achse eigene Lager |
| Bewegung | alle drei Richtungen, Anschlag bei etwa 36° | alle drei Richtungen, Anschlag bei etwa 35° |
| Kippendes Gewicht | 64 g | 78 g beim Rollen, 100 g beim Nicken |
| Reibung | 0,06–0,13 mNm | 0,08–0,16 mNm, nur ausgewaschen und geölt |
| Rollen und Nicken | fast gleich | leicht verschieden, ein Satz Werte reicht |
| Druckteile | 4 | 7 |
| Dazu kaufen | 1 Stahlkugel | 4 Lager, 3 Einschmelzgewinde, 4 Schrauben, 1 Scheibe |
| Sicherung | Gabel und Riegel | Schrauben, kann nicht abheben |

**Empfehlung: mit der Kugel anfangen.** Sie ist leichter, schneller gebaut und regelt gleich gut. Der Gimbal lohnt sich, wenn die Kugel in der Praxis Probleme macht oder die Drohne ganz fest gehalten werden soll.

## Loslegen

1. Teile besorgen: [Stückliste](fertigung/Stueckliste.csv). [Platine bestellen](fertigung/README.md#platine-bestellen) und [löten](platine/README.md).
2. Drucken und kleben: [Fertigung](fertigung/README.md), danach die Seite der gewählten Lagerung.
3. WLAN-Name und Passwort eintragen, Lagerung wählen, Firmware aufspielen: [Firmware](firmware/README.md).
4. Zuerst **ohne Propeller** Sensor, Motoren und Drehrichtung prüfen.
5. Auf den Stab setzen und [Regler einstellen](doku/Regler_einstellen.md).

## Ordner

| Ordner | Inhalt |
|---|---|
| `doku/` | die zwei Lagerungen, Regler einstellen |
| `firmware/` | Programm für den ESP32-S3 (PlatformIO) mit Laptop- und Handy-Seite |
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
