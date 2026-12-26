#pragma once
#include "Arduino.h"
struct TwoWire { uint8_t r=0; int n=0; uint8_t p=0; bool adr=false; void end(){} bool begin(int,int,uint32_t){return true;} void setTimeOut(int){}
 void beginTransmission(uint8_t a){adr=a==0x68;n=0;} void write(uint8_t b){ if(n++==0)r=b; else if(adr&&!chip.fehlt&&!chip.spi)chip.schreib(r++,b);} int endTransmission(bool=true){return adr&&!chip.fehlt&&!chip.spi?0:2;}
 size_t requestFrom(uint8_t a,size_t z,bool){p=r; return a==0x68&&!chip.fehlt&&!chip.spi?z:0;} int read(){return chip.reg[p++];} };
extern TwoWire Wire;
