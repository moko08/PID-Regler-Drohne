# Fertigung

- [`Stueckliste.csv`](Stueckliste.csv): alle Teile, sortiert nach Platine, Mechanik und Lagerung
- `3D-Druck/gemeinsam/`: 4 Motorhalter, für beide Lagerungen
- `3D-Druck/Variante_B_Gimbal/`: **Hauptvariante**, Gimbal mit 608er-Lagern. Anleitung: [Gimbal](../doku/Lagerung_B_Gimbal.md)
- `3D-Druck/Variante_A_Kugel/`: Alternative, Stahlkugel mit Halter, Sicherungsring und Stabkopf. Anleitung: [Kugel](../doku/Lagerung_A_Kugel.md)
- [`Metallteile/Welle_und_Fuss.pdf`](Metallteile/Welle_und_Fuss.pdf): Maße für die Metallwelle und den Blechfuß, für beide Lagerungen

Die Zahl am Anfang des Dateinamens sagt, wie oft man das Teil braucht. Eingestellt ist alles auf PLA und eine 0,4-mm-Düse.

## Motorhalter und Magnete, für beide Lagerungen

- Motorhalter mit Rand (Brim) drucken, sie sind unten schmal.
- 8 Magnete 5 x 2 mm: vor dem Kleben prüfen, dass sich jedes Paar anzieht.
- Je einen Magnet in jeden Motorhalter kleben, bevor der Motor hineinkommt, und je einen von unten in jeden Becher am Halter.
- Die Taschen haben 5,4 mm, rundum also 0,2 mm Luft für Druckfehler und Kleber.
- Zusammenbauen in dieser Reihenfolge: Magnet einkleben, Halter **ohne Motor** von unten in die Platine klicken, die Motorkabel von oben durch den seitlichen Schlitz fädeln und den Motor hineinschieben. Der Motor verriegelt die drei Federzungen. Zum Ausbauen deshalb zuerst den Motor herausziehen.
- Im Slicer den Wandgenerator „classic“ wählen. Mit Motoren ist der Halter noch nicht getestet. Konstruktion: [`Motorhalter_Magnet.py`](../mechanik/Motorhalter_Magnet.py).

## Platine bestellen

[`gerber/PID-Regler-Drohne_Gerber.zip`](gerber/PID-Regler-Drohne_Gerber.zip) beim Leiterplattenhersteller der Wahl hochladen. Die ZIP enthält Gerber-Daten (RS-274X) und eine Excellon-Bohrdatei. Bestellt wurde damit noch nicht, also die Vorschau des Herstellers prüfen.

| Einstellung | Wert |
|---|---|
| Lagen | 2 |
| Größe | 99 x 99 mm |
| Dicke | 1,6 mm |
| Oberfläche | beliebig, z. B. HASL |
| Farbe | beliebig, geplant schwarz mit weißer Schrift |

Das muss der Hersteller mindestens können:

- Bahnbreite 0,25 mm, Abstand 0,2 mm, Kupfer bis 0,25 mm an den Rand
- Bohrung 0,3 mm, Via außen 0,71 mm
- Ausfräsungen innerhalb der Platine (Motorlöcher und Durchbrüche)

Manche Hersteller drucken eine eigene Nummer auf die Platine. Wenn man das abwählen kann, abwählen (bei JLCPCB: „Mark on PCB“ auf „Remove Mark“).

### Mit Bestückung (wahlweise)

> [!WARNING]
> **Die Drehwinkel in der Bestückungsdatei sind NICHT geprüft.** So wie sie ist, können Dioden, LEDs, Transistoren, ICs und die USB-Buchse verdreht eingelötet werden. Nicht bestellen, bevor in der Vorschau des Bestückers jedes gepolte Teil mit dem [Bestückungsplan](../platine/Bestueckungsplan.pdf) übereinstimmt. Gibt es keine Vorschau, den Plan mitschicken und die Lage bestätigen lassen.

1. Bestückung auf **beiden Seiten** wählen.
2. [`gerber/Bestueckung_Stueckliste.csv`](gerber/Bestueckung_Stueckliste.csv) und [`gerber/Bestueckung_Positionen_DREHWINKEL_UNGEPRUEFT.csv`](gerber/Bestueckung_Positionen_DREHWINKEL_UNGEPRUEFT.csv) hochladen. Falls der Anbieter andere Spaltennamen will, dort zuordnen.
3. Lage und Drehung jedes Teils prüfen und korrigieren.

Die Stückliste nennt Hersteller und Teilenummer, dazu die LCSC-Nummer (nutzt z. B. JLCPCB). Nachgeschlagen am 25.12.2026, Lagerbestand nicht geprüft. Bei Widerständen, Kondensatoren und LEDs gehen auch gleichwertige Teile. Bei JLCPCB braucht die beidseitige Bestückung „Standard“, „Economic“ bestückt nur eine Seite.

Von Hand bleiben C16, C17, SW1, GY-521, der Summer (wahlweise) sowie Akku- und Motorkabel.

Löten von Hand: [Platine](../platine/README.md)
