# Laeuft vor dem Bauen: packt seiten/app.html und legt sie als C-Feld in den Bauordner (.pio).
# Die Drohne liefert die Seite so rund viermal kleiner aus: schneller geladen, weniger Abbrueche bei schwachem WLAN.
import gzip
import os

Import("env")  # noqa: F821  (stellt PlatformIO bereit)

quelle = os.path.join(env.subst("$PROJECT_DIR"), "seiten", "app.html")
ziel = os.path.join(env.subst("$BUILD_DIR"), "seite_gz.h")
with open(quelle, "rb") as f:
    daten = gzip.compress(f.read(), 9, mtime=0)
text = "static const unsigned char SEITE_GZ[] = {" + ",".join(map(str, daten)) + "};\n"
os.makedirs(os.path.dirname(ziel), exist_ok=True)
alt = open(ziel).read() if os.path.exists(ziel) else ""
if alt != text:
    with open(ziel, "w") as f:
        f.write(text)
env.Append(CPPPATH=["$BUILD_DIR"])
