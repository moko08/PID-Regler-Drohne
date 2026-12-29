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

## Verbinden
- Mit dem WLAN der Drohne verbinden. Es heißt wie in `wlan_privat.h` eingetragen, dahinter stehen 4 Zeichen der Chip-Nummer.
- Im Browser `http://192.168.4.1` öffnen. Am Handy kommt von selbst die Seite mit den Joysticks, am Laptop und iPad das Dashboard.
- Vollbild am Android-Handy: Knopf „Vollbild“ antippen. START schaltet es auch ein.
- Vollbild am iPhone und iPad: im Browser „Teilen“, dann „Zum Home-Bildschirm“, und die Drohne danach über das neue Symbol öffnen.
- Meldet das Handy „kein Internet“: trotzdem verbunden bleiben. Lädt die Seite nicht, mobile Daten kurz ausschalten.

## Erster Test, ohne Propeller
1. Am Laptop unten links „Erster Test“ aufklappen.
2. Drohne kippen: rechte Seite runter = Rollen positiv, Nase hoch = Nicken positiv. Vorne ist die USB-Seite. Stimmt das nicht, `SENSOR_DREHUNG` in `include/konfig.h` ändern.
3. Akku anstecken und jeden Motor einzeln testen: richtiger Platz, richtige Drehrichtung. Dreht er falsch herum, die zwei Litzen tauschen.
4. Not-Aus prüfen: Laptop-Seite offen lassen, im Serial Monitor `absturz` eintippen und Enter drücken. Motor vorne links läuft an, das Programm bleibt absichtlich hängen. Der Motor muss nach einer Viertelsekunde stehen und die Drohne neu starten. Ist die Seite wieder verbunden, meldet sie „Programm abgestürzt“.
5. Drohne auf eine ebene Fläche stellen, „Nullpunkt merken“.
6. Erst dann Propeller drauf und auf den Prüfstand. Bei der Kugel müssen alle 4 Schrauben am Sicherungsring angezogen sein.

## Prüfstand
- START geht erst, wenn die Drohne eine halbe Sekunde ruhig war und der Akku über 3,5 V hat.
- Oben rechts lässt sich die Seite auf „Dunkel“ stellen. Der Browser merkt sich das.
- Alle Reglerwerte gelten sofort. „Speichern“ behält sie nach dem Ausschalten.
- Das Gas stellt man in % vom Schwebegas ein, von 0 bis 100. Die Knöpfe 75, 80 und 90 % setzen nur den Regler. Beim Einschalten sind es 75 %.
- Mit 75 % sitzt die Drohne auch bei der Kugel in jeder Schräglage sauber auf. Bei 90 % kann sie ab etwa 20° Kippung am Sicherungsring streifen, bei 100 % schwebt sie fast. Herausrutschen kann sie nicht.
- Das Schwebegas ist zuerst nur geschätzt: 70 % Motorgas. Die Drohne wiegt 55 bis 60 g, ein Motor hebt mit 55-mm-Propeller höchstens etwa 25 g. Es können auch 60 oder 80 % sein. Nach dem ersten ruhigen Schweben „Schwebegas merken“ drücken.
- Motoren gehen aus bei: STOPP oder Esc, Verbindung 1 Sekunde weg, Browser-Tab gewechselt, 3 Sekunden starkes Schwingen, Akku leer, kein Akku angesteckt, Sensorfehler, Programm abgestürzt.

## Fliegen
- Am Laptop auf „Fliegen“ stellen, dann am Handy START. Gas muss unten sein.
- Mit dem iPad allein: auf „Fliegen“ stellen, „Hier mit Joysticks fliegen“ antippen, START. Zurück zu den Reglern geht es mit „Einstellungen“, sobald die Motoren aus sind.
- Linker Joystick: ganz unten = Motoren im Leerlauf, Mitte = Schwebegas, ganz oben = Vollgas. Zum Abheben über die Mitte schieben.
- Lässt man ihn in der Luft los, geht er von selbst in die Mitte und die Drohne schwebt. Nach dem Landen ganz nach unten ziehen, dann bleibt er unten.
- Die Drohne hält sich waagrecht, die Höhe steuert man selbst mit dem Gas. Sinkt oder steigt sie in der Mitte, ein paar Sekunden ruhig schweben und am Laptop „Schwebegas merken“ drücken.
- Reißt die Verbindung ab, bleibt sie waagrecht und sinkt. Spätestens nach 5 Sekunden sind die Motoren aus.
- Bei „Akku fast leer“ gleich landen. Sonst landet sie nach 10 Sekunden von selbst. Lenken geht dabei noch, Gas nicht.
- STOPP schaltet sofort alles ab, sie fällt dann herunter.
- Zum Fliegen gelten eigene Werte. „Werte vom Prüfstand nehmen“ übernimmt die eingestellten.

## Akku
- Laufen die Motoren nicht und hat der Akku unter 3,2 V, schaltet sich die Drohne nach 30 Sekunden ab. Am USB vom Computer bleibt sie an.
- Danach schaut sie jede Minute kurz nach. Ist der Akku wieder über 3,35 V, geht sie von selbst an. RESET weckt sie sofort.
- Ganz stromlos ist sie nur mit dem Schalter auf AUS.

## Lampen
- Blau: blinkt = wartet auf Verbindung, an = verbunden
- Rot: an = Sensorfehler, blinkt = Akku leer (der Summer piepst dann auch)
- Grün: bereit oder Motoren an
- Positionslichter: an in der Betriebsart Fliegen

## Dateien
- `include/konfig.h`: Pins, Lagerung, Startwerte
- `include/wlan.h`: Platzhalter für das WLAN, eigene Daten in `include/wlan_privat.h`
- `include/regler.h`: Winkel- und Drehratenregler
- `include/drohne.h`: Betriebsarten und Schutz
- `include/sensor.h`: Lagesensor GY-521
- `include/simulation.h`: gerechnete Drohne für das Testboard
- `include/status.h`: was die Drohne an Laptop und Handy meldet
- `src/main.cpp`: WLAN, Webserver, Motoren, Akku, Lampen und Summer
- `seiten/`: Laptop- und Handy-Seite

Höhensensor (J3) und Flow-Sensor (J4) nutzt diese Firmware noch nicht.
