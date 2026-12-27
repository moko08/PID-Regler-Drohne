#pragma once
// Simulierte Drohne: Kraefte aus Motorplaetzen, Lage dreidimensional, Sensor mit Rauschen, Versatz und Verzoegerung
#include <deque>
#include <random>
#include "sensor.h"
#include "status.h"
Chip chip; TwoWire Wire; SPIClass SPI;
struct Vek { double x=0,y=0,z=0; };
struct Welt {
  double K, KIPP, KY=170, TAU=.04, spannung=3.9, schwebe=.70; bool stab=true, fest=false; double last=-.022, lastN=.012;
  Vek u{0,0,1}, w, versatz{.03,-.05,.02}; double hoehe=0, vz=0, f[4]={0,0,0,0}, stoer=0; bool luft=false; std::deque<Vek> alt; std::mt19937 z{5}; std::normal_distribution<double> r{0,1};
  double kraft(int i) const { return pow(f[i]/schwebe,1.5); }                          // Schub eines Motors, 1 = traegt sein Viertel
  double schub() const { return (kraft(0)+kraft(1)+kraft(2)+kraft(3))/4; }             // 1 = schwebt
  void schritt(const float aus[4], double dt) {
    static const double X[4]={1,1,-1,-1}, Y[4]={1,-1,1,-1}, DREH[4]={1,-1,-1,1};        // VL, VR, HL, HR; Gegenmoment: Propeller im Uhrzeigersinn dreht die Drohne nach links
    double mx=0,my=0,mz=0; for(int i=0;i<4;i++){ f[i]+=(aus[i]*spannung/3.7-f[i])*dt/TAU; double k=kraft(i)*schwebe/6; mx+=Y[i]*k; my-=X[i]*k; mz+=DREH[i]*k; }   // beim Schweben genau K je Motorgas
    bool frei=stab||luft; if(fest){w={0,0,0};} else if(frei){
      Vek a{K*(mx+last)+(stab?KIPP*u.y:0)+stoer, K*(my+lastN)-(stab?KIPP*u.x:0), KY*mz-(w.z*.4)};
      w.x+=a.x*dt; w.y+=a.y*dt; w.z+=a.z*dt;
      if(stab&&u.z<cos(36*GRAD)+1e-4){ double q=sqrt(u.x*u.x+u.y*u.y), l=(u.x*w.x+u.y*w.y)/q, h=25*dt; auto br=[h](double x){ return fabs(x)<h?0:x-copysign(h,x); };   // Anschlag: nicht weiter nach aussen, entlang bremst die Reibung
        if(u.x*w.y<u.y*w.x){ l=br(l); w.x=l*u.x/q; w.y=l*u.y/q; w.z=br(w.z); } }
      Vek n{u.x+(u.y*w.z-u.z*w.y)*dt,u.y+(u.z*w.x-u.x*w.z)*dt,u.z+(u.x*w.y-u.y*w.x)*dt}; double l=sqrt(n.x*n.x+n.y*n.y+n.z*n.z); u={n.x/l,n.y/l,n.z/l};
      if(stab&&u.z<cos(36*GRAD)){ double q=sqrt(u.x*u.x+u.y*u.y),s=sin(36*GRAD); u={u.x/q*s,u.y/q*s,cos(36*GRAD)}; } }
    else { w={0,0,0}; u={0,0,1}; }
    if(!stab){ double az=9.81*(schub()*u.z-1)-.3*vz; vz+=az*dt; hoehe+=vz*dt; if(hoehe<=0){hoehe=0;vz=0;if(luft&&u.z>.9)luft=false;} else luft=true; }
    Vek g=w; g.x+=versatz.x+r(z)*.003; g.y+=versatz.y+r(z)*.003; g.z+=versatz.z+r(z)*.003; alt.push_back(g); if(alt.size()>3)alt.pop_front(); g=alt.front();
    Vek a=u; if(!stab&&luft)a={0,0,schub()}; a.x+=r(z)*.02; a.y+=r(z)*.02; a.z+=r(z)*.02;
#if SENSOR_DREHUNG == 90
    double w6[6]={a.y,-a.x,a.z,g.y,-g.x,g.z};       // Pfeil X zeigt nach links (+y), Pfeil Y nach hinten (-x)
#else
    double w6[6]={-a.x,-a.y,a.z,-g.x,-g.y,g.z};     // Pfeil X zeigt nach hinten, Pfeil Y nach rechts
#endif
    if(!chip.haengt) for(int i=0;i<6;i++){ int v=(int)lrint(i<3?w6[i]*4096:w6[i]/GRAD*16.4); v=v>32767?32767:v<-32768?-32768:v; int o=0x3B+2*(i<3?i:i+1); chip.reg[o]=v>>8&255; chip.reg[o+1]=v&255; }
  }
  double rollen() const { return atan2(u.y,u.z)/GRAD; } double nicken() const { return atan2(u.x,sqrt(u.y*u.y+u.z*u.z))/GRAD; }
};
struct Anlage { Welt w; Drohne d; Sensor s; uint32_t ms=1000; float aus[4]={0,0,0,0}; std::function<void()> jede; double maxSchub=0, minLast=9;
  Anlage(double K,double KIPP){ w.K=K; w.KIPP=KIPP; chip=Chip(); chip.neu(0x68); s.start(); d.akku=(float)w.spannung; }
  void lauf(int n){ for(;n>0;n--){ ms++; w.schritt(aus,.001); if(!s.da&&!d.laeuft()&&ms%1000==0)s.start(); d.akku=(float)w.spannung; d.takt(s.lies(),.001f,ms,aus); if(jede)jede(); if(w.schub()>maxSchub)maxSchub=w.schub(); if(w.stab&&w.u.z-w.schub()<minLast)minLast=w.u.z-w.schub(); } }
  void sag(int k,const char* t){ d.befehl(k,t,ms); } Bild b(){ Bild x; d.bild(x); return x; } };
