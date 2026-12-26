# Regler einstellen

## Zwei Regler hintereinander

- **Winkelregler (nur P):** vergleicht Soll- und Ist-Winkel und sagt, wie schnell sich die Drohne drehen soll.
- **Drehratenregler (P, I, D):** sorgt dafür, dass sie sich wirklich so schnell dreht, und gibt den Motoren mehr oder weniger Gas.

Ein Satz Werte gilt für Rollen und Nicken zusammen. Fürs Fliegen gibt es einen eigenen Satz.

## Startwerte aus der Simulation

| | Winkelregler P | Drehrate P | Drehrate I | Drehrate D |
|---|---|---|---|---|
| A: Kugel | 11 | 0,08 | 1,1 | 0,0033 |
| B: Gimbal | 10 | 0,105 | 1,4 | 0,004 |

Die Firmware nimmt sie passend zur Einstellung `LAGERUNG` in [`konfig.h`](../firmware/include/konfig.h). Was am Laptop gespeichert wurde, geht vor.

So verhält sich die Drohne damit im Firmware-Test (`pruefung/firmware`, mit simulierter Drohne):

| | A: Kugel | B: Gimbal |
|---|---|---|
| Sprung um 10°: Überschwingen | etwa 2 % | etwa 1–3 % |
| Sprung um 20°: Überschwingen | etwa 8 % | etwa 7–8 % |
| Ausgeregelt nach (10° / 20°) | 0,15 s / 0,27 s | 0,16 s / 0,28 s |
| Störstoß lenkt aus | 4,0° | 3,3° |

An der echten Drohne muss man sicher nachstellen.

## Was macht welcher Wert?

| Wert | zu klein | zu groß |
|---|---|---|
| Winkelregler P | langsam, richtet sich träge auf | schießt über den Soll-Winkel hinaus |
| Drehrate P | weich, kippt leicht weg | schnelles Zittern |
| Drehrate I | bleibt neben dem Soll-Winkel stehen | langsames Schaukeln |
| Drehrate D | schwingt nach | Motoren rauschen und werden warm |

## So geht man vor

1. Mit den Startwerten beginnen, Soll-Winkel 0°, START.
2. Mit „Sprung“ und „Störstoß“ die Kurve ansehen.
3. Immer nur **einen** Wert ändern, in kleinen Schritten, dann wieder einen Sprung machen.
4. Schwingt sie über, zuerst den Winkelregler P kleiner machen, dann etwas mehr D geben.
5. Auf der anderen Achse einen Probesprung machen. Schwingt sie dort stärker, Winkelregler P etwas zurücknehmen.
6. Passt es, auf „Speichern“ drücken. Mit „CSV speichern“ bekommt man die Messung für die Auswertung.

Zum Üben kann man die Werte auch absichtlich falsch einstellen. Schwingt die Drohne 3 Sekunden lang stark, schaltet sie die Motoren selbst aus.
