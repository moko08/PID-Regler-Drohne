# Prüfung am PC

## Firmware-Test
`firmware/test.bat` baut denselben Regler- und Schutzcode wie auf dem ESP32 und lässt ihn gegen eine simulierte Drohne laufen, für beide Lagerungen. Geprüft werden Sprünge, Störstoß, Gasgrenze, Verbindungsabbruch, leerer und fehlender Akku, Sensorfehler, Fliegen, Freischalten vom Handy, Speichern, Einstellungen und unsinnige Befehle.

Braucht Windows mit den Visual Studio Build Tools (C++). Am Ende muss „Alles gut.“ stehen.

## Vergleich der Lagerungen
`python simulation/regler_vergleich.py` rechnet Kugel und Gimbal in einem einfachen Modell mit Reibung durch. Braucht nur Python. Oben in der Datei stehen Massen, Reibung und Reglerwerte zum Ausprobieren.

Der Firmware-Test rechnet genauer (Sensor, Lagemessung, alle Achsen), aber ohne Reibung. Deshalb weichen die Zahlen etwas voneinander ab.
