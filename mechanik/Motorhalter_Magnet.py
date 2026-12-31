"""Motorhalter (Motor 720) mit drei Federzungen. Erzeugt die STEP und die STL im Repo.

Braucht build123d (pip install build123d). Aufruf: python Motorhalter_Magnet.py
Masse in mm. z = 0 ist die Unterseite der Platine, der Kabelschlitz zeigt nach +X.
Die Zungen sind zum Fuss hin dicker. Mit Wandgenerator "classic" slicen.
Die Gimbal_P2S.3mf enthaelt eine eigene Kopie des Netzes und aendert sich dadurch nicht.
"""
from math import cos, sin, tan, radians, degrees
from pathlib import Path

from build123d import (Axis, Box, Cone, Cylinder, Polyline, Pos, Rot, Solid, export_step, export_stl,
                       extrude, make_face, revolve, Align, Vector)

# Platine
LOCH_R = 4.5              # Loch 9,0 mm, Platine 1,6 mm
# Halter oberhalb der Platinenunterseite
HALS_R = 4.4              # Zentrierbund im Loch
NASE_R = 4.75             # Rastnase, 0,25 mm Ueberdeckung je Seite
Z_RAMPE = 1.49            # Beginn der Halteschraege (zieht den Halter spielfrei an)
HALTEWINKEL = 40          # Schraege gegen die Waagrechte; flacher = haelt fester
TOP_R, OBEN = 4.2, 5.0    # Einfuehrung
# Motor
BOHR_R = 3.55             # Bohrung 7,1 mm
RIPPE_R, RIPPE_SPITZE = 0.35, 3.45     # Quetschrippen, Innenmass 6,9 mm
RIPPE_Z = (-8.0, 1.0)
# Federzungen
ZUNGEN = (60, 180, 300)   # Lage in Grad
ZUNGE_B, SCHLITZ_B = 4.6, 0.8
Z_WURZEL = -7.6           # Schlitzgrund
ZUNGE_RI = 3.62           # Innenradius der Zunge: 0,78 mm Wand = zwei verschmolzene Bahnen

# Unterteil (unveraendert gegenueber dem alten Halter: Becher, Magnettasche)
UNTEN = [(0, -16.7), (2.9, -16.7), (3.356, -16.444), (4.6, -14.4), (4.6, -2.9), (6, -1.5), (6, 0)]
INNEN = [(BOHR_R, OBEN - 0.25), (BOHR_R, -12), (2.7, -12), (2.7, -16.3), (0, -16.3)]


def dreh(punkte):
    """Profil (Radius, Hoehe) um die z-Achse drehen."""
    linie = Polyline(*[(r, 0, z) for r, z in punkte], close=True)
    return revolve(make_face(linie), axis=Axis.Z)


def sektor(mitte, halb, z0, z1):
    ecken = [(0, 0, z0)] + [(9 * cos(radians(mitte + d)), 9 * sin(radians(mitte + d)), z0)
                            for d in (-halb, -halb / 2, 0, halb / 2, halb)]
    return extrude(make_face(Polyline(*ecken, close=True)), amount=z1 - z0, dir=Vector(0, 0, 1))


def motorhalter():
    starr = dreh(UNTEN + [(HALS_R, 0), (HALS_R, 1.7), (TOP_R, 1.9), (TOP_R, OBEN), (BOHR_R + 0.25, OBEN)] + INNEN)
    zunge = dreh(UNTEN + [(HALS_R, 0), (HALS_R, Z_RAMPE), (NASE_R, Z_RAMPE + (NASE_R - HALS_R) * tan(radians(HALTEWINKEL))), (NASE_R, 2.15),
                          (TOP_R, 3.6), (TOP_R, OBEN), (BOHR_R + 0.25, OBEN)] + INNEN)
    # aussen: ohne Stufe vom Rohr (4,6) auf 4,4 verjuengt, so ist der Fuss 0,98 mm dick
    frei = dreh([(4.6, Z_WURZEL), (HALS_R, -1.0), (HALS_R, 0.5), (9, 0.5), (9, Z_WURZEL)])
    # innen: Zunge etwas duenner, oben unter 45 Grad zurueck auf die Bohrung
    innen_frei = dreh([(0, Z_WURZEL), (BOHR_R, Z_WURZEL), (ZUNGE_RI, Z_WURZEL + 0.6), (ZUNGE_RI, 1.3),
                       (BOHR_R, 1.3 + ZUNGE_RI - BOHR_R), (0, 1.3 + ZUNGE_RI - BOHR_R)])
    schlitz_winkel = degrees((ZUNGE_B + SCHLITZ_B) / 2 / HALS_R)   # Mitte Zunge -> Mitte Schlitz

    teil = starr
    for a in ZUNGEN:
        kopf = sektor(a, schlitz_winkel, 1.0, 8.0)          # unter z = 1 sind beide Profile gleich
        teil = (teil - kopf) + (zunge & kopf)
        teil -= frei & sektor(a, schlitz_winkel, -9.0, 1.0)  # Flansch im Zungenbereich weg
        teil -= innen_frei & sektor(a, schlitz_winkel, -9.0, 3.0)

    r = SCHLITZ_B / 2
    for a in ZUNGEN:
        for s in (-1, 1):
            kasten = Pos(2, 0, Z_WURZEL + r) * Box(6, SCHLITZ_B, 14, align=(Align.MIN, Align.CENTER, Align.MIN))
            rund = Pos(5, 0, Z_WURZEL + r) * Rot(0, 90, 0) * Cylinder(r, 6)
            teil -= Rot(0, 0, a + s * schlitz_winkel) * (kasten + rund)

    # Kabelschlitz, 2,6 mm breit
    teil -= Pos(0, 0, -14.2) * Box(8, 2.6, 5.7, align=(Align.MIN, Align.CENTER, Align.MIN))

    z0, z1 = RIPPE_Z
    unten_ausrichtung = (Align.CENTER, Align.CENTER, Align.MIN)
    for a in (0, 120, 240):
        rippe = Pos(0, 0, z0) * Cylinder(RIPPE_R, z1 - z0, align=unten_ausrichtung)
        rippe += Pos(0, 0, z1) * Cone(RIPPE_R, 0.1, 0.3, align=unten_ausrichtung)
        rippe += Pos(0, 0, z0 - 0.3) * Cone(0.1, RIPPE_R, 0.3, align=unten_ausrichtung)
        teil += Rot(0, 0, a) * Pos(RIPPE_SPITZE + RIPPE_R, 0, 0) * rippe

    return teil.clean()


if __name__ == '__main__':
    repo = Path(__file__).resolve().parent.parent
    teil = motorhalter()
    koerper = teil.solids()
    print('Koerper', len(koerper), 'gueltig', teil.is_valid, 'Volumen', round(teil.volume, 2))
    assert len(koerper) == 1 and teil.is_valid
    teil = koerper[0]
    teil.label = 'Motorhalter_Magnet'
    export_step(teil, repo / 'mechanik' / 'Motorhalter_Magnet.step')
    export_stl(teil, repo / 'fertigung' / '3D-Druck' / 'gemeinsam' / '4x_Motorhalter_Magnet.stl', tolerance=0.004, angular_tolerance=0.08)
