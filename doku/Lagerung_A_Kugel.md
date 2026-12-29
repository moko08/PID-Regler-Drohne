# Kugel (Alternative zum Gimbal)

Einfacher und leichter als der [Gimbal](Lagerung_B_Gimbal.md). Die Drohne sitzt mit einer Pfanne auf einer 4-mm-Stahlkugel. So kippt sie in alle Richtungen und kann sich drehen. Ein geschlossener Ring mit 4 Schrauben hält sie fest, sie kann weder abheben noch seitlich herunterrutschen.

![Drohne auf der Kugel mit Welle und Blechfuß](../bilder/Kugel_mit_Drohne.png)

So sieht das Gelenk im Schnitt aus, links gerade, rechts am Anschlag:

![Schnitt durch das Gelenk](../bilder/Kugel_Schnitt.png)

Orange ist der Halter an der Drohne, blau der Sicherungsring, grau der Stabkopf. Das ganze Gewicht liegt nur auf der kleinen Kugel in der Mitte. Der Ring berührt den Stabkopf im normalen Betrieb nicht, rundum sind 0,4 mm Luft. Deshalb bremst er auch nicht.

## Teile

| Teil | Anzahl | Datei oder Maß |
|---|---|---|
| Halter | 1 | `1x_Halter_Kugel.stl` |
| Sicherungsring | 1 | `1x_Sicherungsring.stl` |
| Stabkopf | 1 | `1x_Stabkopf.stl` |
| Motorhalter mit Magnet | 4 | im Ordner `gemeinsam` |
| Stahlkugel | 1 | 4 mm |
| Senkschraube M4 x 20 | 1 | **mit Innensechskant 2,5 mm** (ISO 10642). Kein Torx und kein Kreuzschlitz, denn im Sechskant sitzt die Kugel. |
| Einschmelzgewinde M2 mit Schraube M2 x 8 | 4 | Einsatz 3,2 x 4 mm, Schraubenkopf höchstens 4 mm breit |
| Metallwelle mit Blechfuß | 1 | [Werkstattblatt](../fertigung/Metallteile/Welle_und_Fuss.pdf), gleich wie beim Gimbal |

Die Druckdateien liegen in [`fertigung/3D-Druck/Variante_A_Kugel`](../fertigung/3D-Druck/Variante_A_Kugel), das Modell zum Ändern ist [`mechanik/Kugelgelenk.step`](../mechanik/Kugelgelenk.step).

## Drucken

Alles liegt schon richtig herum. Keine Stützen, 0,12 mm Schichten, mindestens 4 Wände. Für den Bambu Lab P2S liegt mit `Kugel_P2S.3mf` ein fertiges Projekt im selben Ordner: eine Platte, etwa 1 Stunde, 10 g.

Die Pfanne muss innen glatt sein. Kleine Fäden vor dem Zusammenbauen entfernen.

## Zusammenbauen

![Teile der Kugel-Lagerung](../bilder/Kugel_Zusammenbau.png)

1. Die 4 Einschmelzgewinde von unten in den Halter einschmelzen, bündig mit der Fläche. Das Loch hat 2,9 mm. Ob das zum eigenen Drucker passt, zeigt das [Probestück vom Gimbal](Lagerung_B_Gimbal.md#einschmelzgewinde-setzen-bevor-die-lager-drankommen).
2. Den Ring von oben über die Welle schieben, die Senkungen für die Schraubenköpfe schauen nach unten. **Das geht nur jetzt**, über den Stabkopf passt er später nicht mehr.
3. Stabkopf auf die Welle stecken und mit der Senkschraube M4 festschrauben. Später kommt man an diese Schraube nicht mehr heran.
4. Einen kleinen Tropfen Kleber in den Sechskant der Schraube geben und die Kugel hineindrücken. Oben muss sie sauber bleiben. Trocknen lassen.
5. Halter auf die Kugel setzen, Ring von unten dagegen halten und die 4 Schrauben M2 über Kreuz leicht anziehen.
6. Prüfen: Der Halter muss sich leicht in alle Richtungen kippen und drehen lassen. Hebt man ihn an, darf er knapp 1 mm Spiel haben.

Die Drohne nimmt man an den Magneten ab, das Gelenk bleibt dabei zusammengeschraubt.

## Gut zu wissen

- In jede Richtung ist bei etwa 35° Schluss. Dort liegt der Ring rundum gleich am Hals vom Stabkopf an.
- Mit 75 % vom Schwebegas sitzt die Drohne in jeder Schräglage auf der Kugel. Mit 80 % gilt das bis etwa 30°, mit 90 % bis etwa 20° Kippung. Darüber wandert sie wenige Zehntelmillimeter zur Seite und kann am Ring streifen. Herausrutschen kann sie nicht, sie bewegt sich dann nur etwas schwerer. Die Werte sind gerechnet.
- In [`firmware/include/konfig.h`](../firmware/include/konfig.h) `LAGERUNG` auf `LAGERUNG_KUGEL` stellen. Dann passen die Startwerte der Regler.
