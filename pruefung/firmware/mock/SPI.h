#pragma once
#include "Arduino.h"
#define MSBFIRST 1
#define SPI_MODE3 3
struct SPISettings { SPISettings(uint32_t,int,int){} };
struct SPIClass { int n=0; uint8_t r=0; bool lesen=false; void begin(int,int,int,int){} void end(){} void beginTransaction(SPISettings){n=0;} void endTransaction(){}
 uint8_t transfer(uint8_t b){ if(n++==0){lesen=b&0x80;r=b&0x7F;return 0;} if(chip.spi&&!chip.fehlt&&!lesen)chip.schreib(r++,b); return 0;}
 void transferBytes(const uint8_t*,uint8_t* z,uint32_t c){ for(uint32_t i=0;i<c;i++) z[i]=chip.spi&&!chip.fehlt?chip.reg[r+i]:0; } };
extern SPIClass SPI;
