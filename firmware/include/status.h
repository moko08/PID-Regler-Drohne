// Zustand der Drohne als kurzer JSON-Text fuer die Webseiten
#pragma once
#include "drohne.h"

inline int statusText(char* z, size_t platz, const Bild& b, const char* name, int ich) {
  const Daten& d = b.daten; const Werte &w = d.pruefstand, &f = d.fliegen;
  return snprintf(z, platz,
    "{\"name\":\"%s\",\"ich\":%d,\"b\":%d,\"m\":%d,\"z\":%d,\"w\":[%.6g,%.6g,%.6g,%.6g],\"an\":[%d,%d,%d,%d],\"s\":[%.6g,%.6g],\"gas\":%.4g,\"gr\":%.4g,\"sg\":%.4g,\"gem\":%.3g,"
    "\"f\":[%.6g,%.6g,%.6g,%.6g],\"u\":%.2f,\"ok\":%d,\"fest\":%d,\"h\":\"%s\",\"nr\":%u,\"t\":\"%s\"}",
    name, ich, b.bediener, b.modus, b.zustand, w.wP, w.P, w.I, w.D, b.an[0], b.an[1], b.an[2], b.an[3], b.soll[0], b.soll[1], d.gas, d.grenze, d.schwebegas, b.gemessen,
    f.wP, f.P, f.I, f.D, b.akku, b.sensor, b.gespeichert, b.hindernis ? b.hindernis : "", (unsigned)b.meldungNr, b.meldung);
}
