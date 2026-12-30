# Firmware

Programm für den ESP32-S3, geschrieben für PlatformIO in VS Code.

## Vorher einstellen
1. In `include/` die Datei `wlan_privat.beispiel.h` kopieren und in `wlan_privat.h` umbenennen. Dort den Namen und das Passwort für das WLAN der Drohne eintragen. git lädt diese Datei nicht hoch.
2. Eingestellt ist der Gimbal. Nur wer die Kugel gebaut hat, stellt in `include/konfig.h` auf `LAGERUNG_KUGEL` um.

Ohne `wlan_privat.h` läuft die Firmware auch, dann aber mit dem Platzhalter-Passwort. Beim Bauen kommt dazu eine Warnung.

## Aufspielen
1. In VS Code: PlatformIO > Open Project > diesen Ordner `firmware` wählen.
2. Propeller abnehmen, Drohne per USB-C anstecken, Schalter auf EIN.
3. Nur beim ersten Mal: BOOT gedrückt halten, kurz RESET drücken, BOOT loslassen.
4. In VS Code unten auf den Pfeil (Upload) klicken. Danach einmal RESET drücken.

### Ohne Drohne ausprobieren
Auf einem normalen ESP32-S3-Board ohne Bauteile läuft die Umgebung `testboard`: In VS Code unten von `env:drohne` auf `env:testboard` umstellen, Board am Anschluss „UART“ anstecken, Upload. Sensor, Motoren und Akku sind dann simuliert, die Motorpins und die bunte Lampe am Board bleiben aus. Auf den Seiten steht hinter dem Namen „(Simulation)“. Alles lässt sich bedienen wie an der echten Drohne, die Kurven sind aber nur gerechnet.

## Meldungen
Über „Serial Monitor“ kommt alle 2 Sekunden eine Zeile mit Sensor, Winkel, Akku und was zum Starten noch fehlt.

Oben links steht die Signalstärke dieses Geräts in dBm: Punkt grün = gut, orange = schwach, rot = sehr schwach oder getrennt.

## Diagnose
Oben links auf den Namen oder die Signalanzeige fünfmal schnell tippen (am PC klicken). Das Menü zeigt Signalstärke (RSSI) und Antwortzeit dieses Geräts, die Rohwerte des Sensors, Akku, Regeltakt und Zustand des Chips.

## Verbinden
- Mit dem WLAN der Drohne verbinden. Es heißt wie in `wlan_privat.h` eingetragen, dahinter stehen 4 Zeichen der Chip-Nummer.
- Im Browser `http://192.168.4.1` öffnen. Die Ansicht passt sich dem Gerät an: `/mobile` fürs Handy (Joysticks), `/desktop` für PC und Tablet. Mit `?theme=dark` oder `?theme=light` wird sie dunkel oder hell.
- Vollbild am Android-Handy: Knopf „Vollbild“ antippen. START schaltet es auch ein.
- Vollbild am iPhone und iPad: im Browser „Teilen“, dann „Zum Home-Bildschirm“, und die Drohne danach über das neue Symbol öffnen.
- Meldet das Handy „kein Internet“: trotzdem verbunden bleiben. Lädt die Seite nicht, mobile Daten kurz ausschalten.

## Erster Test, ohne Propeller
1. Oben das Schraubenschlüssel-Symbol „Debug“ antippen.
2. Drohne kippen: rechte Seite runter = Rollen positiv, Nase hoch = Nicken positiv. Vorne ist die USB-Seite. Stimmt das nicht, `SENSOR_DREHUNG` in `include/konfig.h` ändern.
3. Akku anstecken, unter „Debug“ „Propeller sind abgenommen“ anhaken und M1 bis M4 einzeln antippen: richtiger Platz, richtige Drehrichtung. Dreht einer falsch herum, die zwei Litzen tauschen.
4. Not-Aus prüfen: die Seite auf einem Gerät offen lassen, im Serial Monitor `absturz` eintippen und Enter drücken. Motor M4 (vorne links) läuft an, das Programm bleibt absichtlich hängen. Der Motor muss nach einer Viertelsekunde stehen und die Drohne neu starten. Ist die Seite wieder verbunden, meldet sie „Programm abgestürzt“.
5. Drohne auf eine ebene Fläche stellen, unter „Debug“ beim Nullpunkt „Neu merken“. „Zurücksetzen“ löscht den gemerkten Versatz wieder.
6. Erst dann Propeller drauf und auf den Prüfstand. Bei der Kugel müssen alle 4 Schrauben am Sicherungsring angezogen sein.

## Prüfstand
- START geht erst, wenn die Drohne eine halbe Sekunde ruhig war und der Akku über 3,5 V hat.
- Unter „Einstellungen“ stehen Design (Automatisch, Hell, Dunkel), die Helligkeit der Status-LEDs und Positionslichter und der Warnton. Ohne eigene Wahl richtet sich die Seite nach dem Gerät.
- Alle Reglerwerte gelten sofort. „Speichern“ behält sie nach dem Ausschalten, „Standardwerte“ holt die Startwerte zurück.
- Das Gas stellt man in % vom Schwebegas ein, von 0 bis 100. Die Knöpfe 75, 80 und 90 % setzen nur den Regler. Beim Einschalten sind es 75 %.
- Mit 75 % sitzt die Drohne auch bei der Kugel in jeder Schräglage sauber auf. Bei 90 % kann sie ab etwa 20° Kippung am Sicherungsring streifen, bei 100 % schwebt sie fast. Herausrutschen kann sie nicht.
- Das Schwebegas ist zuerst nur geschätzt: 70 % Motorgas. Die Drohne wiegt 55 bis 60 g, ein Motor hebt mit 55-mm-Propeller höchstens etwa 25 g. Es können auch 60 oder 80 % sein. Nach dem ersten ruhigen Schweben unter „Einstellungen“ beim Schwebegas „Übernehmen“ drücken (am PC steht das beim Fliegen links).
- Motoren gehen aus bei: STOPP oder Esc, Verbindung 1 Sekunde weg, Browser-Tab gewechselt, 3 Sekunden starkes Schwingen, Akku leer, kein Akku angesteckt, Sensorfehler, Programm abgestürzt.

## Fliegen
- Oben auf „Fliegen“ stellen. Vorher kommt eine Rückfrage, alle offenen Seiten wechseln mit. Dann am Handy oder iPad START. Gas muss unten sein.
- **Tastatur (PC, Laptop):** links „Mit Tastatur fliegen“ einschalten. W/S vor und zurück, A/D links und rechts, Q/E drehen, Pfeil hoch/runter Gas, Enter startet und stoppt, Esc stoppt auch. Loslassen = schweben, zum Landen Pfeil runter halten. Ist ein anderes Fenster aktiv, reagiert keine Taste, dann zum Stoppen zuerst ins Fenster klicken.
- Am iPad zeigt „Fliegen“ sofort die Joysticks. „Prüfstand“ führt zurück zu den Reglern, sobald die Motoren aus sind.
- Linker Joystick: ganz unten = Motoren im Leerlauf, Mitte = Schwebegas, ganz oben = Vollgas. Zum Abheben über die Mitte schieben.
- Lässt man ihn in der Luft los, geht er von selbst in die Mitte und die Drohne schwebt. Nach dem Landen ganz nach unten ziehen, dann bleibt er unten.
- Die Drohne hält sich waagrecht, die Höhe steuert man selbst mit dem Gas. Sinkt oder steigt sie in der Mitte, ein paar Sekunden ruhig schweben und dann das gemessene Schwebegas übernehmen.
- Reißt die Verbindung ab, bleibt sie waagrecht und sinkt. Spätestens nach 5 Sekunden sind die Motoren aus.
- Bei „Akku fast leer“ gleich landen. Sonst landet sie nach 10 Sekunden von selbst. Lenken geht dabei noch, Gas nicht.
- STOPP schaltet sofort alles ab, sie fällt dann herunter.
- Prüfstand und Fliegen haben getrennte Reglerwerte. Unter „Flugregler“ stehen beide nebeneinander: „Vom Prüfstand übernehmen“ kopiert die eingestellten, „Standardwerte“ setzt die Flugwerte zurück.

## Akku
- Laufen die Motoren nicht und hat der Akku unter 3,2 V, schaltet sich die Drohne nach 30 Sekunden ab. Am USB vom Computer bleibt sie an.
- Danach schaut sie jede Minute kurz nach. Ist der Akku wieder über 3,35 V, geht sie von selbst an. RESET weckt sie sofort.
- Ganz stromlos ist sie nur mit dem Schalter auf AUS.

## Lampen
- Blau: blinkt = wartet auf Verbindung, an = verbunden
- Rot: an = Sensorfehler, blinkt = Akku leer (der Summer piepst dann auch)
- Grün: bereit oder Motoren an
- Positionslichter: an in der Betriebsart Fliegen
- Die Helligkeit stellt man unter „Einstellungen“ ein. Die zwei Lade-LEDs steuert der Ladechip.

## Dateien
- `include/konfig.h`: Pins, Lagerung, Startwerte
- `include/wlan.h`: Platzhalter für das WLAN, eigene Daten in `include/wlan_privat.h`
- `include/regler.h`: Winkel- und Drehratenregler
- `include/drohne.h`: Betriebsarten und Schutz
- `include/sensor.h`: Lagesensor GY-521
- `include/simulation.h`: gerechnete Drohne für das Testboard
- `include/status.h`: was die Drohne an die Seite meldet
- `src/main.cpp`: WLAN, Webserver, Motoren, Akku, Lampen und Summer
- `seiten/app.html`: die Bedienoberfläche für alle Geräte
- `seite_packen.py`: packt die Seite beim Bauen, damit sie schneller lädt

Höhensensor (J3) und Flow-Sensor (J4) nutzt diese Firmware noch nicht.
