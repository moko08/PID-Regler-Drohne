# Kugel (Alternative zum Gimbal)

Einfacher und leichter als der [Gimbal](Lagerung_B_Gimbal.md), dafür hält sie nur mit Gabel und Riegel. Die Drohne sitzt mit einer Pfanne auf einer 4-mm-Stahlkugel. So kippt sie in alle Richtungen und kann sich drehen.

![Drohne auf der Kugel](../bilder/Kugel_mit_Drohne.png)

So sieht das Gelenk im Schnitt aus:

![Schnitt durch das Gelenk](../bilder/Kugel_Schnitt.png)

Orange ist der Halter an der Drohne, grau der Stabkopf mit der Kugel. Gelb (Gabel) und Blau (Riegel) schließen sich zu einem Ring, damit die Drohne nicht abhebt oder herausrutscht.

## Teile

| Teil | Anzahl | Datei |
|---|---|---|
| Halter | 1 | `1x_Halter_Kugelgelenk.stl` |
| Stabkopf | 1 | `1x_Stabkopf.stl` |
| Sicherungsgabel | 1 | `1x_Sicherungsgabel.stl` |
| Riegel | 1 | `1x_Riegel.stl` |
| Motorhalter mit Magnet | 4 | im Ordner `gemeinsam` |
| Stahlkugel 4 mm | 1 | kaufen |
| Metallwelle mit Blechfuß | 1 | [Werkstattblatt](../fertigung/Metallteile/Welle_und_Fuss.pdf), ein einfacher Stab 10 mm geht auch |

Die Druckdateien liegen in [`fertigung/3D-Druck/Variante_A_Kugel`](../fertigung/3D-Druck/Variante_A_Kugel).

## Drucken

- Halter im Slicer umdrehen: flache Seite aufs Bett, Pfanne nach oben, keine Stützen.
- Halter und Stabkopf mit feinen Schichten drucken (0,12 mm). Die Pfanne muss innen glatt sein.
- Gabel und Riegel flach drucken.

## Zusammenbauen

![Teile der Kugel-Lagerung](../bilder/Kugel_Zusammenbau.png)

1. Kugel auf den Stabkopf kleben: ein kleiner Tropfen Kleber ins Loch, Kugel hineindrücken. Oben muss sie sauber bleiben.
2. Drohne auf den Stabkopf setzen und gerade halten.
3. Gabel von hinten einschieben, bis sie einrastet.
4. Riegel von vorne einschieben, bis er einrastet.

**Den Riegel nicht weglassen.** Nur mit der Gabel ist der Ring vorne offen, und der Stabkopf lässt sich schräg herausziehen.

Abnehmen: zuerst den Riegel, dann die Gabel herausziehen.

## Gut zu wissen

- Die Drohne steht bei etwa 36° an, weiter kann sie nicht kippen.
- Mit 75 bis 80 % vom Schwebegas sitzt sie in jeder Schräglage sicher auf der Kugel. Bei 90 % wird es stark gekippt knapp, bei 100 % schwebt sie fast und reibt an Gabel und Riegel.
- In [`firmware/include/konfig.h`](../firmware/include/konfig.h) `LAGERUNG` auf `LAGERUNG_KUGEL` stellen. Dann passen die Startwerte der Regler.
