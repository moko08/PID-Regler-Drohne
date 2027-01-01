# Gimbal mit 608er-Lagern (Hauptvariante)

Vier normale Skate-Lager (Bezeichnung 608, 8 x 22 x 7 mm: innen, außen, Breite) tragen die Drohne. Jede Richtung hat eigene Lager: Nicken eines in der Mitte, Rollen zwei außen, Drehen eines unten. Alles ist verschraubt, die Drohne kann nicht abheben.

![Gimbal gekippt](../bilder/Gimbal_gekippt.png)

Einfacher zu bauen ist die [Kugel](Lagerung_A_Kugel.md). Motorhalter, Magnete, Welle und Fuß sind bei beiden gleich, man kann also später noch wechseln.

## Teile

| Teil | Anzahl | Datei oder Maß |
|---|---|---|
| Halter | 1 | `1x_Halter_Gimbal.stl` |
| Mittelstück | 1 | `1x_Mittelstueck.stl` |
| Bügel | 1 | `1x_Buegel.stl` |
| Bolzen | 1 | `1x_Bolzen.stl` |
| Lagerdeckel | 2 | `2x_Lagerdeckel.stl` |
| Scheibe | 1 | `1x_Scheibe.stl` |
| Motorhalter mit Magnet | 4 | im Ordner `gemeinsam` |
| Skate-Lager 608 | 4 | 8 x 22 x 7 mm, am besten 608-2RS (Gummidichtungen lassen sich heraushebeln) |
| Einschmelzgewinde M2 mit Schraube M2 x 8 | 3 | Einsatz 3,2 x 4 mm |
| Schraube M4 x 10 mit großer Scheibe | 1 | Scheibe 12 mm außen, hält das untere Lager auf der Welle |
| Filament 1,75 mm | 2 | je 20 mm lang, als Sicherungsstifte (nach dem Einschieben bündig abschneiden) |
| Metallwelle mit Blechfuß | 1 | [Werkstattblatt](../fertigung/Metallteile/Welle_und_Fuss.pdf), dort steht auch eine Lösung ohne Drehbank |

Die Druckdateien liegen in [`fertigung/3D-Druck/Variante_B_Gimbal`](../fertigung/3D-Druck/Variante_B_Gimbal), das Modell zum Ändern ist [`mechanik/Gimbal_608.step`](../mechanik/Gimbal_608.step).

## Drucken

Alles liegt schon richtig herum. Keine Stützen, 0,12 mm Schichten, mindestens 4 Wände. Der Bügel steht auf seinem Lagertopf, dazu ein Rand (Brim). Für den Bambu Lab P2S liegt mit `Gimbal_P2S.3mf` ein fertiges Projekt im selben Ordner.

## Einschmelzgewinde setzen, bevor die Lager drankommen

| Gewinde | Loch im Modell | Tiefe | Wo |
|---|---|---|---|
| M2, 3,2 x 4 mm | 3,0 mm, am Rand 0,4 mm Fase | 5 mm | 2x Zapfen am Mittelstück, 1x Bolzen |

- Zuerst `1x_Probe_Einschmelzgewinde.stl` drucken. Reihe M2: 2,8 / 2,9 / 3,0 / 3,1 mm. Die Kerben am Rand zählen von 1 bis 4. Das kleinste Loch nehmen, in das der Einsatz ohne Drücken gerade einsinkt. Ist es nicht 3,0, das Maß im Modell ändern. Die Reihe M3 braucht man hier nicht.
- Lötkolben auf etwa 220 °C, langsam und gerade einsinken lassen, bündig enden, abkühlen lassen.

## Lager vorbereiten, das ist wichtig

Dichtscheiben auf beiden Seiten herausheben, Fett mit Waschbenzin oder Isopropanol auswaschen, trocknen lassen, einen kleinen Tropfen dünnes Öl (Nähmaschinenöl) hinein. Mit Fett bremst ein 608er viel mehr als die Kugel.

## Zusammenbauen

![Teile des Gimbals](../bilder/Gimbal_Zusammenbau.png)

1. Ein Lager in das Mittelstück drücken.
2. Ein Lager oben auf die Metallwelle schieben, bis es ansteht. Große Scheibe drauf und mit der Schraube M4 fest anziehen.
3. Den Bügel mit seinem Topf von oben auf dieses Lager drücken, bis es ansteht. Durch die zwei kleinen Querlöcher je ein Stück Filament schieben und bündig abschneiden. Die Stifte halten das Lager im Topf, zum Zerlegen drückt man sie wieder heraus.
4. Mittelstück von oben in den Bügel setzen. Bolzen von der Seite durchstecken, gegenüber eine Scheibe und eine Schraube M2.
5. Halter von oben über die zwei Zapfen setzen. Je ein Lager von außen auf den Zapfen und in den Halter drücken, dann Lagerdeckel (kleiner Absatz zum Lager) und Schraube.

Die Lagerdeckel verdecken die Kugeln, damit weniger Staub hineinkommt. Sie liegen nur am Zapfen an und nicht am Lager. Dort bleiben etwa 0,2 mm Spiel, das ist Absicht: So wird kein Lager verspannt. Zum Halter bleiben 0,8 mm Luft, der Deckel darf nirgends streifen. Die Schrauben nur leicht anziehen.

![Drohne auf dem Gimbal mit Welle und Blechfuß](../bilder/Gimbal_mit_Drohne.png)

## Gut zu wissen

- In der Firmware ist diese Lagerung voreingestellt (`LAGERUNG_GIMBAL`).
- Am Nicken hängt mehr Gewicht als am Rollen (100 g statt 78 g). Ein Satz Reglerwerte reicht trotzdem für beide.
- In jede Richtung ist bei etwa 35° Schluss. Unter dem Halter sitzt ein Ring, am Bügel ein runder Kegel. Beide liegen dann aneinander an, deshalb hakt auch beim Drehen in voller Kippung nichts.
