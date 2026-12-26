"""Vergleicht die beiden Lagerungen in einer einfachen 1-Achs-Simulation.
Aufruf: python regler_vergleich.py      (nur Standard-Python, dauert ein paar Sekunden)

Massen, Schwerpunkte und Traegheiten kommen aus dem CAD-Modell. Schub, Motortraegheit und Reibung sind geschaetzt.
"""
import math

G = 9.81
SCHUB = 0.32            # N, groesster Schub je Motor
HEBEL = 0.042           # m, Abstand Motor zur Drehachse
MOTOR_ZEIT = 0.040      # s, so traege reagieren Motor und Propeller
TAKT = 0.0005           # s, Rechenschritt; der Regler rechnet jeden zweiten

# Name: (kippende Masse kg, Schwerpunkt ueber dem Drehpunkt m, Traegheit kg m2, Reibmoment Nm)
STRECKEN = {
    'Kugel':         (0.0642, 0.0149, 85.5e-6, 0.094e-3),
    'Gimbal Rollen': (0.0759, 0.0177, 100.6e-6, 0.16e-3),
    'Gimbal Nicken': (0.0980, 0.0137, 110.2e-6, 0.08e-3),
}
# Winkelregler P, dann P, I, D des Drehratenreglers
WERTE = {
    'Kugel':         (11, 0.08, 1.1, 0.0033),
    'Gimbal Rollen': (10, 0.105, 1.4, 0.004),
    'Gimbal Nicken': (10, 0.105, 1.4, 0.004),
}
STOSS = 70 * 85.5e-6    # Nm, wirkt 40 ms lang


def begrenze(x, g):
    return max(-g, min(g, x))


def lauf(strecke, werte, sprung):
    """Sprung bei 1 s, Stoss bei 4 s. Gibt den Winkel in Grad alle 0,5 ms zurueck."""
    m, h, j, reib = strecke
    wp, p, i, d = werte
    winkel = rate = schub = summe = d_glatt = alt = 0.0
    erster, zufall, puffer, kurve = True, 7, [0.0] * 8, []
    stell = 0.0
    for n in range(int(6 / TAKT)):
        t = n * TAKT
        soll = math.radians(sprung) if t > 1 else 0.0
        zufall = zufall * 16807 % 2147483647
        if n % 2 == 0:                                                   # Regler, 1000 Mal pro Sekunde
            puffer.append(rate + (zufall / 2147483647 - .5) * .05)       # Sensor: Rauschen und 8 ms Verzoegerung
            fehler = begrenze(wp * (soll - winkel), 20) - puffer.pop(0)
            summe = begrenze(summe + fehler * .001, .3 / i) if i else 0.0
            steigung = 0.0 if erster else (fehler - alt) / .001
            erster, alt = False, fehler
            d_glatt += (steigung - d_glatt) * .001 / .017
            stell = begrenze(p * fehler + i * summe + d * d_glatt, .4)
        schub += (stell - schub) * TAKT / MOTOR_ZEIT
        moment = 4 * SCHUB * HEBEL * (schub - .01) + m * G * h * math.sin(winkel)
        if 4 <= t < 4.04:
            moment -= STOSS
        haft = 1.25 * reib
        if rate or abs(moment) > haft:                                   # sonst haelt die Haftreibung
            richtung = math.copysign(1, rate or moment)
            neu = rate + (moment - richtung * reib) / j * TAKT
            rate = 0.0 if rate * neu < 0 and abs(moment) <= haft else neu
            winkel += rate * TAKT
            if abs(winkel) > math.radians(36):                           # Anschlag
                winkel, rate = math.copysign(math.radians(36), winkel), 0.0
        kurve.append(math.degrees(winkel))
    return kurve


def kennzahlen(kurve, sprung):
    a = kurve[2000:8000]
    ueber = max(0.0, (max(a) - sprung) / sprung * 100)
    aus = max((k for k, x in enumerate(a) if abs(x - sprung) > .05 * sprung), default=0) * TAKT
    return ueber, aus, sprung - min(kurve[8000:10000])


if __name__ == '__main__':
    print('%-15s %8s %16s %16s %12s' % ('Lagerung', 'Sprung', 'Ueberschwingen', 'ausgeregelt', 'Stoss'))
    for name, strecke in STRECKEN.items():
        for sprung in (10, 20):
            print('%-15s %6d°  %14.1f %% %14.2f s %10.1f°' % (name, sprung, *kennzahlen(lauf(strecke, WERTE[name], sprung), sprung)))
