#pragma once
#include <cstdint>
#include <cstring>
#include <cmath>
#include <cstdio>
#include <functional>
enum { INPUT, OUTPUT, INPUT_PULLUP, OUTPUT_OPEN_DRAIN }; enum { LOW, HIGH };
inline void pinMode(int,int){} inline void digitalWrite(int,int){} inline void delay(int){} inline void delayMicroseconds(int){}
struct Chip { uint8_t reg[128]={}; bool fehlt=false, haengt=false; bool spi=false; int zugriffe=0;      // nachgebauter MPU
  void neu(uint8_t wer){ memset(reg,0,128); reg[0x75]=wer; reg[0x6B]=0x40; }
  void schreib(uint8_t r,uint8_t w){ if(r==0x6B&&(w&0x80)){ uint8_t k=reg[0x75]; neu(k); return; } reg[r]=w; } };
extern Chip chip;
