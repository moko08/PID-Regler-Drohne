# Platine

99 x 99 mm, 2 Lagen, 1,6 mm, oben und unten bestückt. Stand: gezeichnet und am Computer geprüft, noch nicht gebaut.

| Datei | Inhalt |
|---|---|
| [`Schaltplan.pdf`](Schaltplan.pdf) | Schaltplan, 3 Seiten |
| [`Bestueckungsplan.pdf`](Bestueckungsplan.pdf) | Lage aller Teile oben und unten, Maßstab 2:1 |
| [Interaktive Bestückungsliste](https://moko08.github.io/PID-Regler-Drohne/platine/Bestueckung_interaktiv.html) | Bestückungsliste mit Platinenansicht zum Abhaken, öffnet direkt im Browser. Datei: [`Bestueckung_interaktiv.html`](Bestueckung_interaktiv.html) |
| `PID-Regler-Drohne.sch`, `.brd`, `.lbr` | Schaltplan, Platine und Bibliothek im EAGLE-Format (Export aus Fusion) |
| [`../mechanik/Leiterplatte.step.zip`](../mechanik/Leiterplatte.step.zip) | 3D-Modell der bestückten Platine |

Bestellen: [Fertigung](../fertigung/README.md)

## Löten

Beim Löten hilft die [interaktive Bestückungsliste](https://moko08.github.io/PID-Regler-Drohne/platine/Bestueckung_interaktiv.html): Zeile antippen, dann ist die Lage auf der Platine markiert. Die Häkchen bleiben nur im eigenen Browser gespeichert. J3, J4 (Sensoren) und J6 (Summer) stehen in der Liste, sind aber optional.

1. Zuerst USB-Buchse J1 und U4, dann den ESP32 (Pin 1 = Punkt unten rechts), dann den Rest der Oberseite, danach die Unterseite. Das Mittelpad des ESP32 darf ungelötet bleiben, Masse liegt auch auf den Randpins 1 und 40.
2. Der Strich bei LEDs und Dioden ist die Kathode. Bei U1, U2, U4 und U5 markiert der Punkt Pin 1. Die Werte stehen auf der Unterseite. Achtung: Q5 oben ist der AO3401 (P-Kanal), alle anderen Q sind AO3400.
3. Ladechip U5 (TP4056): Die Massefläche durch das 1,5-mm-Loch von der Unterseite verlöten, darüber gibt er die Wärme ab.
4. R17 legt den Ladestrom fest: 1200 V / R17. 2 k sind 0,6 A (passt für 650 mAh). Ab 750 mAh gehen 1,5 k (0,8 A), bei 450 bis 500 mAh 2,7 k nehmen (0,44 A).
5. Elkos zuletzt, stehend von oben: C16 = 220 µF, C17 = 100 µF, je 16 V. **Der Minusstreifen kommt auf die Seite ohne Plus-Zeichen.** Die Bohrungen passen auf Ø 6,3 x 7 mm (Raster 2,5) und Ø 5 x 8 mm (Raster 2).
6. GY-521 flach auf Schaumklebeband: Stiftreihe rechts, VCC hinten, INT vorne. So erwartet es die Firmware.
7. Die Beschriftung EIN/AUS an SW1 stammt aus der Schalterzeichnung. Vor dem Einlöten mit dem Multimeter prüfen.
8. Akkulitze durch das 2,2-mm-Loch neben J2 fädeln, dann erst anlöten.
9. Antenne am ESP32 anstecken.

## Akku

- Der Akku liegt unter der Platine zwischen den beiden Bauteilreihen, mit 2 bis 3 mm Schaumstoff dazwischen. Stiftreste und Lötspitzen vorher kürzen und abkleben.
- Halten mit zwei Gummibändern (ungespannt 20 bis 25 mm Durchmesser): an den Zungen in den seitlichen Durchbrüchen einhängen und unter dem Akku durchziehen.
- **Vor dem ersten Anstecken die Polung am Stecker messen.**
- Laden: Akku anstecken, SW1 auf AUS, USB-C-Netzteil mit mindestens 1 A. LED4 rot = lädt, LED5 grün = voll. Der Akku hat keine Schutzplatine, also nur unter Aufsicht laden.
- SW1 schaltet nur die Elektronik. Nach dem Betrieb den Akku abstecken.

## Freie Pins (J5) und Summer (J6)

J5 ist die rechte Hälfte der hinteren Lötaugenreihe. Von links nach rechts (von oben gesehen, vorne ist oben): GND (eckig), IO47, IO21, IO18, IO17, IO16, IO15, Akku + (direkt, 3,0 bis 4,2 V). 3,3 V gibt es an J3 und J4, jeweils am eckigen Pad.

Die IO-Pins vertragen nur 3,3 V. J6 liegt an IO38 und IO39 und ist für einen passiven Piezo gedacht.

## Quellen

Pinbelegung und Idee: [LiteWing](https://github.com/jobitjoseph/LiteWing) (CC BY-NC-SA 4.0). Schaltung, Bibliothek und Platine sind neu gezeichnet. 3D-Modelle der Bauteile: KiCad-Bibliothek (CC-BY-SA 4.0); Modul, Taster, Schalter und GY-521 selbst modelliert.
