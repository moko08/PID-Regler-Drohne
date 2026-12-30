// Zustand der Drohne als kurzer JSON-Text fuer die Webseiten
#pragma once
#include "drohne.h"

inline int statusText(char* z, size_t platz, const Bild& b, const char* name, int ich, int rssi = 0) {   // rssi: Empfang dieses Geraets in dBm, 0 = unbekannt
  const Daten& d = b.daten; const Werte &w = d.pruefstand, &f = d.fliegen;
  return snprintf(z, platz,
    "{\"name\":\"%s\",\"ich\":%d,\"b\":%d,\"m\":%d,\"z\":%d,\"w\":[%.6g,%.6g,%.6g,%.6g],\"an\":[%d,%d,%d,%d],\"s\":[%.6g,%.6g],\"gas\":%.4g,\"bo\":%d,\"sg\":%.4g,\"gem\":%.3g,"
    "\"f\":[%.6g,%.6g,%.6g,%.6g],\"u\":%.2f,\"ok\":%d,\"fest\":%d,\"led\":%u,\"licht\":%u,\"ton\":%u,\"n0\":[%.2f,%.2f],\"lage\":[%.1f,%.1f],\"h\":\"%s\",\"nr\":%u,\"t\":\"%s\",\"rssi\":%d}",
    name, ich, b.bediener, b.modus, b.zustand, w.wP, w.P, w.I, w.D, b.an[0], b.an[1], b.an[2], b.an[3], b.soll[0], b.soll[1], d.gas, b.amBoden, d.schwebegas, b.gemessen,
    f.wP, f.P, f.I, f.D, b.akku, b.sensor, b.gespeichert, (unsigned)b.opt.led, (unsigned)b.opt.licht, (unsigned)b.opt.ton, d.nullRollen / GRAD, d.nullNicken / GRAD, b.lage[0], b.lage[1],
    b.hindernis ? b.hindernis : "", (unsigned)b.meldungNr, b.meldung, rssi);
}
