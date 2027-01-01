# Kugel (Alternative zum Gimbal)

Einfacher und leichter als der [Gimbal](Lagerung_B_Gimbal.md). Die Drohne sitzt mit einer Pfanne auf einer 4-mm-Stahlkugel. So kippt sie in alle Richtungen und kann sich drehen. Ein geschlossener Ring mit 4 Schrauben hält sie fest, sie kann weder abheben noch seitlich herunterrutschen.

![Drohne auf der Kugel mit Welle und Blechfuß](../bilder/Kugel_mit_Drohne.png)

So sieht das Gelenk im Schnitt aus, links gerade, rechts am Anschlag:

![Schnitt durch das Gelenk](../bilder/Kugel_Schnitt.png)

Orange ist der Halter an der Drohne, blau der Sicherungsring, grau der Stabkopf. Das ganze Gewicht liegt nur auf der kleinen Kugel in der Mitte. Sie steht im Stabkopf auf einem festen Boden, die Höhe ist damit vorgegeben. Der Ring berührt den Stabkopf bis kurz vor dem Anschlag nicht, dazwischen sind immer rund 0,3 mm Luft. Deshalb bremst er auch nicht.

## Teile

| Teil | Anzahl | Datei oder Maß |
|---|---|---|
| Halter | 1 | `1x_Halter_Kugel.stl` |
| Sicherungsring | 1 | `1x_Sicherungsring.stl` |
| Stabkopf | 1 | `1x_Stabkopf.stl` |
| Motorhalter mit Magnet | 4 | im Ordner `gemeinsam` |
| Stahlkugel | 1 | 4 mm |
| Einschmelzgewinde M2 | 4 | Einsatz 3,2 x 4 mm |
| Schraube M2 x 4,5 | 4 | 4 bis 6 mm lang geht auch, Kopf höchstens 4,5 mm breit |
| Metallwelle mit Blechfuß | 1 | [Werkstattblatt](../fertigung/Metallteile/Welle_und_Fuss.pdf), gleich wie beim Gimbal. Wie der Stabkopf darauf befestigt wird, ist noch offen |

Die Druckdateien liegen in [`fertigung/3D-Druck/Variante_A_Kugel`](../fertigung/3D-Druck/Variante_A_Kugel), das Modell zum Ändern ist [`mechanik/Kugelgelenk.step`](../mechanik/Kugelgelenk.step).

## Drucken

Alles liegt schon richtig herum. Keine Stützen, 0,12 mm Schichten, mindestens 4 Wände. Für den Bambu Lab P2S liegt mit `Kugel_P2S.3mf` ein fertiges Projekt im selben Ordner. Platte 1 sind Ring und Stabkopf (26 Minuten, 3 g), Platte 2 ist der Halter (44 Minuten, 8 g).

Den Stabkopf voll drucken (Füllung 100 %) und mit Rand (Brim), er steht auf einer kleinen Fläche. Im Projekt ist das schon eingestellt. Den Rand danach sauber abziehen, sonst geht der Ring nicht darüber.

Die Pfanne muss innen glatt sein. Kleine Fäden vor dem Zusammenbauen entfernen.

## Zusammenbauen

![Teile der Kugel-Lagerung](../bilder/Kugel_Zusammenbau.png)

1. Die 4 Einschmelzgewinde von unten in den Halter einschmelzen, bündig mit der Fläche. Das Loch hat 3,0 mm und am Rand eine kleine Fase, dort setzt man an. Ob das zum eigenen Drucker passt, zeigt das [Probestück vom Gimbal](Lagerung_B_Gimbal.md#einschmelzgewinde-setzen-bevor-die-lager-drankommen).
2. Einen kleinen Tropfen Kleber in das kleine Loch oben im Stabkopf geben und die Kugel hineindrücken, bis sie unten ansteht. Oben muss sie sauber bleiben. Trocknen lassen. **Nachmessen:** Von der Unterseite des Stabkopfs bis oben auf die Kugel sind es 22,2 mm (0,2 mm mehr oder weniger ist in Ordnung).
3. Den Ring von unten über den Stabkopf schieben, die Laschen schauen nach oben. **Das geht nur, solange der Fuß noch nicht dran ist.**
4. Halter auf die Kugel setzen, Ring dagegen halten und die 4 Schrauben M2 nur leicht hineindrehen, sodass sich der Ring noch verschieben lässt.
5. Den Halter einmal rundherum bis zum Anschlag kippen. Dabei schiebt sich der Ring von selbst in die Mitte. Dann die Schrauben über Kreuz leicht anziehen.
6. Prüfen: Der Halter muss sich leicht in alle Richtungen kippen und drehen lassen. Hebt man ihn an, darf er gut 1 mm Spiel haben.

Unten hat der Stabkopf ein Loch mit 8,2 mm, 6,7 mm tief. Es passt auf den Zapfen der Metallwelle.

Die Drohne nimmt man an den Magneten ab, das Gelenk bleibt dabei zusammengeschraubt.

## Gut zu wissen

- In jede Richtung ist bei etwa 35° Schluss. Dort liegt der Ring rundum gleich am Hals vom Stabkopf an.
- Herausrutschen kann die Kugel nicht. Am 3D-Modell wurden alle Lagen durchgerechnet, die man durch Ziehen, Schieben, Kippen und Drehen erreicht: Die Kugel steckt immer noch mindestens 0,8 mm tief in der Pfanne. Lässt man los, sitzt die Drohne wieder richtig.
- Mit 75 % vom Schwebegas sitzt die Drohne in jeder Schräglage auf der Kugel. Mit 80 % gilt das bis etwa 30°, mit 90 % bis etwa 20° Kippung. Darüber wandert sie wenige Zehntelmillimeter zur Seite und kann am Ring streifen. Sie bewegt sich dann nur etwas schwerer. Die Werte sind gerechnet.
- In [`firmware/include/konfig.h`](../firmware/include/konfig.h) `LAGERUNG` auf `LAGERUNG_KUGEL` stellen. Dann passen die Startwerte der Regler.
