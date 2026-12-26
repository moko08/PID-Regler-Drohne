# Lagerung B: Gimbal mit 608er-Lagern

Vier normale Skate-Lager (Bezeichnung 608, 8 x 22 x 7 mm: innen, außen, Breite) ersetzen die Kugel. Jede Richtung hat eigene Lager: Nicken eines in der Mitte, Rollen zwei außen, Drehen eines unten. Alles ist verschraubt, die Drohne kann nicht abheben.

![Gimbal gekippt](../bilder/Gimbal_gekippt.png)

Halter, Stabkopf, Kugel, Gabel und Riegel der Lagerung A braucht man hier nicht. Motorhalter, Magnete und Stab bleiben gleich.

## Teile

| Teil | Anzahl | Datei oder Maß |
|---|---|---|
| Halter | 1 | `1x_Halter_Gimbal.stl` |
| Mittelstück | 1 | `1x_Mittelstueck.stl` |
| Bügel | 1 | `1x_Buegel.stl` |
| Bolzen | 1 | `1x_Bolzen.stl` |
| Klemmkopf | 1 | `1x_Klemmkopf.stl` |
| Hülse | 1 | `1x_Huelse.stl` |
| Scheibe | 4 | `4x_Scheibe.stl` |
| Motorhalter mit Magnet | 4 | im Ordner `gemeinsam` |
| Skate-Lager 608 | 4 | 8 x 22 x 7 mm, am besten 608-2RS (Gummidichtungen lassen sich heraushebeln) |
| Einschmelzgewinde M2 mit Schraube M2 x 8 | 4 | Einsatz 3,2 x 4 mm |
| Einschmelzgewinde M3 mit Schraube M3 x 10 | 1 | Einsatz 5 x 5 mm |
| Stab 10 mm | 1 | |

Die Druckdateien liegen in [`fertigung/3D-Druck/Variante_B_Gimbal`](../fertigung/3D-Druck/Variante_B_Gimbal), das Modell zum Ändern ist [`mechanik/Gimbal_608.step`](../mechanik/Gimbal_608.step).

## Drucken

Alles liegt schon richtig herum. Keine Stützen, 0,12 mm Schichten, mindestens 4 Wände. Den Bügel mit Rand (Brim) drucken, er steht auf zwei schmalen Füßen.

## Einschmelzgewinde setzen, bevor die Lager drankommen

| Gewinde | Loch im Modell | Tiefe | Wo |
|---|---|---|---|
| M2, 3,2 x 4 mm | 2,9 mm | 5 mm | 2x Zapfen am Mittelstück, 1x Bügel unten, 1x Bolzen |
| M3, 5 x 5 mm | 4,5 mm | durchgehend | 1x seitlich in der Hülse |

- Zuerst `1x_Probe_Einschmelzgewinde.stl` drucken. Reihe M2: 2,7 / 2,8 / 2,9 / 3,0 mm. Reihe M3: 4,3 / 4,4 / 4,5 / 4,6 mm. Die Kerben am Rand zählen von 1 bis 4. Das kleinste Loch nehmen, in das der Einsatz ohne Drücken gerade einsinkt. Ist es nicht 2,9 oder 4,5, das Maß im Modell ändern.
- Lötkolben auf etwa 220 °C, langsam und gerade einsinken lassen, bündig enden, abkühlen lassen.
- An der Hülse darf der Einsatz außen nicht überstehen, sonst passt sie nicht in den Klemmkopf. Innen herausgequollenen Kunststoff wegschneiden, damit der Stab durchgeht.

## Lager vorbereiten, das ist wichtig

Dichtscheiben auf beiden Seiten herausheben, Fett mit Waschbenzin oder Isopropanol auswaschen, trocknen lassen, einen kleinen Tropfen dünnes Öl (Nähmaschinenöl) hinein. Mit Fett bremst ein 608er viel mehr als die Kugel.

## Zusammenbauen

![Teile des Gimbals](../bilder/Gimbal_Zusammenbau.png)

1. Ein Lager in das Mittelstück drücken.
2. Ein Lager von unten in den Klemmkopf drücken. Bügel von oben hineinstecken, von unten eine Scheibe und eine Schraube M2.
3. Hülse von unten in den Klemmkopf schieben, alles auf den Stab stecken, seitlich mit der Schraube M3 klemmen.
4. Mittelstück von oben in den Bügel setzen. Bolzen von der Seite durchstecken, gegenüber eine Scheibe und eine Schraube M2.
5. Halter von oben über die zwei Zapfen setzen. Je ein Lager von außen auf den Zapfen und in den Halter drücken, dann Scheibe und Schraube.

Die M2-Schrauben nur so fest anziehen, dass sich alles noch leicht dreht.

![Gimbal an der Drohne](../bilder/Gimbal_mit_Drohne.png)

## Gut zu wissen

- In [`firmware/include/konfig.h`](../firmware/include/konfig.h) `LAGERUNG` auf `LAGERUNG_GIMBAL` stellen. Dann passen die Startwerte der Regler.
- Am Nicken hängt mehr Gewicht als am Rollen (98 g statt 76 g). Ein Satz Reglerwerte reicht trotzdem für beide.
- Am Computer ist geprüft, dass bis 40° Kippen nichts anstößt.
