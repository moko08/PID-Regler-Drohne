#include "welt.h"
#include <string>
#include <vector>
static int gut=0, schlecht=0; static void pruef(bool ok,const std::string& t){ (ok?gut:schlecht)++; if(!ok)printf("  FEHLER: %s\n",t.c_str()); }
static const double K=MODELL_K, KI=MODELL_KIPP;
static void takt(Anlage& a,int kunde=1){ a.jede=[&a,kunde]{ if(a.ms%200==0) a.sag(kunde,"l"); }; }
struct Sprung { double ueb,an,aus,end; };
static Sprung sprung(Anlage& a,bool nicken,double ziel){ std::vector<double> y; auto alt=a.jede; double y0=nicken?a.w.nicken():a.w.rollen(); a.jede=[&]{ if(alt)alt(); y.push_back(((nicken?a.w.nicken():a.w.rollen())-y0)/(ziel-y0)); };
  char t[24]; snprintf(t,24,"soll %c %g",nicken?'N':'R',ziel); a.sag(1,t); a.lauf(3000); a.jede=alt; double m=0; int f=-1,g=-1,l=0; for(int i=0;i<(int)y.size();i++){ if(y[i]>m)m=y[i]; if(f<0&&y[i]>=.1)f=i; if(g<0&&y[i]>=.9)g=i; if(fabs(y[i]-1)>.05)l=i; }
  return {(m-1)*100,(g-f)*.001,l*.001,y.back()}; }
int main(){
  { // Sensor erkennen
    chip=Chip(); chip.neu(0x68); Sensor s; pruef(s.start(),"GY-521 wird erkannt"); printf("Sensor: %s",s.name);
    chip.neu(0x70); Sensor q; pruef(q.start(),"GY-6500 ueber I2C wird erkannt"); printf(", %s",q.name);
#if PIN_SPI_CS >= 0
    chip.neu(0x70); chip.spi=true; Sensor r; pruef(r.start()&&!strcmp(r.name,"GY-6500 (SPI)"),"GY-6500 ueber SPI wird erkannt"); printf(", %s",r.name); chip.spi=false;
#endif
    chip.fehlt=true; Sensor t; pruef(!t.start(),"fehlender Sensor faellt auf"); printf("\n"); chip=Chip(); }
  { // Pruefstand: haengt am Anschlag, faengt sich, Spruenge auf beiden Achsen
    Anlage a(K,KI); a.w.u={0,sin(35*GRAD),cos(35*GRAD)}; takt(a); a.w.fest=true; a.lauf(300); a.sag(1,"start"); pruef(!a.d.laeuft(),"START vor dem Kalibrieren gesperrt"); a.w.fest=false; a.lauf(1500);
    pruef(fabs(a.b().daten.nullRollen)<1e-6&&a.b().ruhe,"Ruhe erkannt"); a.sag(1,"start"); pruef(a.d.laeuft(),std::string("START geht: ")+(a.b().hindernis?a.b().hindernis:"")); a.lauf(3000);
    printf("Stand nach 3 s: Rollen %.2f Nicken %.2f Grad, Schub %.2f\n",a.w.rollen(),a.w.nicken(),a.w.schub()); pruef(fabs(a.w.rollen())<1&&fabs(a.w.nicken())<1,"haelt waagrecht");
    for(int n=0;n<2;n++) for(double z:{10.,-10.,0.}){ Sprung s=sprung(a,n,z); printf("  %s auf %4.0f: Ueberschwingen %4.1f %%, Anstieg %.3f s, Ausregeln %.3f s, Ende %.3f\n",n?"Nicken":"Rollen",z,s.ueb,s.an,s.aus,s.end); pruef(s.ueb<12&&s.aus<.8&&fabs(s.end-1)<.05,"Sprung gut"); }
    a.sag(1,"stoss R"); double m=0; auto alt=a.jede; a.jede=[&]{alt(); if(fabs(a.w.rollen())>m)m=fabs(a.w.rollen());}; a.lauf(1500); printf("  Stoerstoss lenkt %.1f Grad aus, danach %.2f\n",m,a.w.rollen()); pruef(m>1.5&&m<15&&fabs(a.w.rollen())<1,"Stoerstoss"); a.jede=alt;
    printf("  groesster Schub am Pruefstand: %.2f vom Schweben\n",a.maxSchub); pruef(a.maxSchub<.93,"Gasgrenze"); double wz=a.w.w.z; pruef(fabs(wz)<.2,"dreht sich nicht weg");
    a.sag(1,"modus 1"); pruef(a.d.laeuft()&&a.b().modus==PRUEFSTAND,"Umschalten bei laufenden Motoren gesperrt"); a.sag(2,"wert P 0.5"); pruef(a.b().daten.pruefstand.P<.2f,"zweites Geraet darf nicht verstellen");
    a.sag(1,"wert P 0.05"); a.sag(1,"anteil I 0"); a.lauf(5); pruef(a.b().daten.pruefstand.P==.05f&&!a.b().an[2]&&!a.b().gespeichert,"Werte live"); a.sag(1,"speichern"); pruef(a.b().sichernNr==1&&a.b().gespeichert,"Speichern");
    a.sag(2,"stopp"); a.lauf(1); pruef(!a.d.laeuft()&&a.aus[0]==0&&a.aus[1]==0&&a.aus[2]==0&&a.aus[3]==0,"STOPP von jedem Geraet, sofort"); }
  for(int g:{75,80,90}) { // Kugelsitz: Start vom Anschlag, grosse Spruenge, Stoesse
    Anlage a(K,KI); a.w.u={0,sin(35*GRAD),cos(35*GRAD)}; takt(a); a.lauf(1500); { Bild b=a.b(); if(g==75) pruef(b.daten.gas==75&&b.daten.grenze==75,"75 % sind voreingestellt"); }
    char t[24]; snprintf(t,24,"grenze %d",g); a.sag(1,t); snprintf(t,24,"gas %d",g); a.sag(1,t); pruef(a.b().daten.grenze==g&&a.b().daten.gas==g,"Grenze stellbar"); a.sag(1,"start"); a.lauf(3000); pruef(fabs(a.w.rollen())<1,"richtet sich vom Anschlag auf"); double l0=a.minLast; a.minLast=9;
    double u=0; for(double z:{10.,-10.,20.,-20.,0.}){ Sprung s=sprung(a,false,z); if(s.ueb>u)u=s.ueb; pruef(fabs(s.end-1)<.05&&s.aus<.9,"Sprung mit dieser Grenze"); } a.sag(1,"stoss R"); a.lauf(1500); pruef(a.d.laeuft()&&fabs(a.w.rollen())<1,"nach dem Stoss gerade");
    printf("Gas %d %%: Schub hoechstens %.2f, Druck auf die Kugel mindestens %.2f vom Gewicht (beim Aufrichten %.2f), Ueberschwingen hoechstens %.1f %%\n",g,a.maxSchub,a.minLast,l0,u); if(g==75) pruef(a.minLast>0&&l0>0,"bleibt bei 75 % immer auf der Kugel"); }
  for(double g:{90.}) { // volle Stellgroesse bei hoher Gasgrenze und vollem Akku darf nicht abheben
    Anlage a(K,KI); a.w.spannung=4.2; takt(a); a.lauf(1200); a.sag(1,"grenze 90"); a.sag(1,"gas 90"); a.sag(1,"wert wP 60"); a.sag(1,"wert P 0.5"); a.sag(1,"start"); a.lauf(6000); printf("Wild eingestellt, Akku 4,2 V: groesster Schub %.2f, Motoren %s, Grund: %s\n",a.maxSchub,a.d.laeuft()?"an":"aus",a.b().meldung); pruef(a.maxSchub<1.0,"hebt nicht ab"); pruef(!a.d.laeuft(),"starkes Schwingen schaltet ab"); (void)g; }
  { Anlage a(K,KI); takt(a); a.lauf(1200); a.sag(1,"wert P 0.02"); a.sag(1,"wert I 0"); a.sag(1,"wert wP 40"); a.sag(1,"wert D 0"); a.sag(1,"start"); int t=0; for(;t<20000&&(t<10||a.d.laeuft());t++)a.lauf(1); printf("Langsames Schwingen: %s nach %.1f s (%s)\n",a.d.laeuft()?"laeuft noch":"aus",t*.001,a.b().meldung); }
  { Anlage a(K,KI); takt(a); a.lauf(1200); a.sag(1,"start"); a.lauf(1000); a.jede=nullptr; int t=0; while(a.d.laeuft()&&t<3000){a.lauf(1);t++;} printf("Verbindung reisst ab: Motoren aus nach %d ms\n",t); pruef(t<=1250,"Verbindungsverlust Pruefstand"); pruef(strstr(a.b().meldung,"Verbindung"),"Meldung"); }
  { Anlage a(K,KI); takt(a); a.lauf(1200); a.sag(1,"start"); a.lauf(1000); a.d.weg(1); a.lauf(1); pruef(!a.d.laeuft(),"Verbindung geschlossen: sofort aus"); }
  for(int art=0;art<2;art++){ Anlage a(K,KI); takt(a); a.lauf(1200); a.sag(1,"start"); a.lauf(1000); (art?chip.haengt:chip.fehlt)=true; int t=0; while(a.d.laeuft()&&t<500){a.lauf(1);t++;} printf("Sensor %s: aus nach %d ms\n",art?"haengt":"weg",t); pruef(t<100,"Sensorfehler"); chip.haengt=chip.fehlt=false; a.lauf(2500); pruef(a.b().sensor&&!a.b().hindernis,"Sensor kommt wieder"); }
  { Anlage a(K,KI); takt(a); a.w.spannung=3.4; a.lauf(1200); a.sag(1,"start"); pruef(!a.d.laeuft(),"leerer Akku: START gesperrt"); a.w.spannung=3.6; a.lauf(10); a.sag(1,"start"); a.lauf(500); a.w.spannung=3.0; a.lauf(3100); pruef(!a.d.laeuft(),"Akku leer am Pruefstand: aus"); a.w.spannung=0; a.lauf(10); pruef(a.b().hindernis&&strstr(a.b().hindernis,"Akku"),"ohne Akku kein START"); }
  { // Fliegen
    Anlage a(K,KI); a.w.stab=false; a.w.last=.01; a.lauf(1200); a.sag(1,"modus 1"); float gas=0,re=0,vor=0,dr=0; bool sendet=true; a.jede=[&]{ if(sendet&&a.ms%40==0){ char t[48]; snprintf(t,48,"j %.3f %.3f %.3f %.3f",re,vor,gas,dr); a.sag(2,t);} };
    a.lauf(100); a.sag(1,"start"); pruef(!a.d.laeuft(),"Laptop kann im Flugmodus nicht starten"); gas=.3f; a.lauf(100); a.sag(2,"start"); pruef(!a.d.laeuft(),"START nur mit Gas unten"); gas=0; a.lauf(100); a.sag(2,"start"); pruef(a.d.laeuft(),"Handy startet"); a.lauf(500); pruef(a.w.hoehe==0&&a.aus[0]>0,"Leerlauf am Boden");
    auto halten=[&](int n,double ziel){ for(int i=0;i<n;i+=20){ gas=(float)begrenze((float)(.45+.12*(ziel-a.w.hoehe)-.09*a.w.vz),.2f,.7f); a.lauf(20);} }; halten(8000,2);
    printf("Flug: Hoehe %.2f m, Rollen %.1f Nicken %.1f Grad, Schwebegas gemessen %.1f %%\n",a.w.hoehe,a.w.rollen(),a.w.nicken(),a.b().gemessen); pruef(a.w.hoehe>1&&fabs(a.w.rollen())<3&&fabs(a.w.nicken())<3,"schwebt gerade"); pruef(fabs(a.b().gemessen-45)<4,"Schwebegas gemessen"); a.sag(1,"merken"); pruef(fabs(a.b().daten.schwebegas-45)<4,"Schwebegas gemerkt, auch vom Laptop");
    re=.5f; halten(1000,2); double r=a.w.rollen(); re=0; vor=.5f; halten(1000,2); double n=a.w.nicken(); vor=0; dr=.5f; double z0=a.w.w.z; halten(1000,2); double z=a.w.w.z; dr=0; halten(1000,2);
    printf("  Stick rechts: Rollen %.1f, Stick vor: Nicken %.1f, nach rechts drehen: %.0f Grad/s (vorher %.0f)\n",r,n,z/GRAD,z0/GRAD); pruef(r>7&&r<13&&n<-7&&n>-13&&z<-40*GRAD,"Richtungen im Flug");
    halten(2000,2); sendet=false; int t=0; double h=a.w.hoehe,vm=0; while(a.d.laeuft()&&t<9000){a.lauf(1);t++; if(-a.w.vz>vm)vm=-a.w.vz;} printf("  Verbindung weg in %.1f m Hoehe: Motoren aus nach %.1f s, Hoehe %.2f, groesste Sinkrate %.1f m/s\n",h,t*.001,a.w.hoehe,vm); pruef(t>500&&a.w.hoehe<.4,"landet");
    a.lauf(3000); sendet=true; gas=0; a.lauf(1500); a.sag(2,"start"); pruef(a.d.laeuft(),"startet wieder"); halten(3000,1.5); a.w.stoer=900; a.lauf(150); a.w.stoer=0; a.lauf(300); pruef(!a.d.laeuft(),"umgekippt: aus"); }
  { // Verpolter Motor: dreht sich immer schneller
    Anlage a(K,KI); a.w.stab=false; a.w.luft=true; a.w.hoehe=5; takt(a); a.w.fest=true; a.w.luft=false; a.w.hoehe=0; a.lauf(1200); a.w.fest=false; a.w.stab=true; a.w.KY=-170; a.sag(1,"start"); a.lauf(4000); printf("Drehrichtung vertauscht: %s\n",a.b().meldung); pruef(!a.d.laeuft(),"falsche Drehrichtung schaltet ab"); }
  { // Muell als Befehl und Speicher
    Anlage a(K,KI); a.lauf(1200); std::mt19937 z(3); const char* W[]={"wert","wert P","wert P nan","wert I inf","wert D -5","wert wP 1e30","gas -3","gas 1e9","soll R 999","soll X 3","j","j 1 2","j nan 0 0 0","motor 9","motor -1","schwebe 0","grenze 5","modus 7","anteil Q 1","stoss","\xff\xfe","                    x"}; for(int i=0;i<20000;i++){ std::string s=W[z()%22]; if(z()%3==0&&s.size())s[z()%s.size()]=(char)(32+z()%90); a.sag(z()%3,s.c_str()); if(i%50==0)a.lauf(1); }
    Bild b=a.b(); const Werte& w=b.daten.pruefstand; pruef(w.wP>=0&&w.wP<=100&&w.P>=0&&w.P<=.5f&&w.I>=0&&w.I<=10&&w.D>=0&&w.D<=.02f&&b.daten.gas>=0&&b.daten.gas<=b.daten.grenze&&b.daten.schwebegas>=10&&fabs(b.soll[0])<=20,"unsinnige Befehle bleiben in den Grenzen");
    for(float m:a.aus)pruef(m>=0&&m<=1,"Motorwerte gueltig"); Daten d=b.daten; d.pruefstand.P=NAN; d.schwebegas=500; d.nullRollen=INFINITY; Drohne n; n.laden(d); Bild c; n.bild(c); pruef(c.daten.pruefstand.P==0&&c.daten.schwebegas==START_SCHWEBEGAS&&c.daten.nullRollen==0,"kaputter Speicher"); d.kennung=1; Drohne o; o.laden(d); o.bild(c); pruef(c.daten.schwebegas==START_SCHWEBEGAS,"fremder Speicher"); }
  { Anlage a(K,KI); a.w.fest=true; a.w.u={sin(3*GRAD),0,cos(3*GRAD)}; a.lauf(1200); a.sag(1,"nullpunkt"); a.lauf(1100); printf("Nullpunkt: Nicken %.2f Grad\n",a.b().daten.nullNicken/GRAD); pruef(fabs(a.b().daten.nullNicken/GRAD-3)<.2,"Nullpunkt"); a.sag(1,"motor 2"); a.lauf(50); pruef(a.aus[HL]>.1&&a.aus[VL]==0,"Motortest"); a.lauf(1100); pruef(a.aus[HL]==0,"Motortest endet"); 
    a.sag(1,"wert P 0"); a.sag(1,"flugwerte"); pruef(a.b().daten.fliegen.P>0,"Flugwerte mit P 0 abgelehnt"); a.sag(1,"wert P 0.06"); a.sag(1,"flugwerte"); pruef(a.b().daten.fliegen.P==.06f,"Flugwerte uebernommen"); char t[720]; int n=statusText(t,720,a.b(),DROHNE_NAME "-AB12",1); pruef(n>0&&n<600,"Statustext"); FILE* f=fopen("status.json","wb"); fwrite(t,1,n,f); fclose(f); }
  printf("%s: %d gut, %d schlecht\n",DROHNE_NAME,gut,schlecht); return schlecht>0; }
