#include "pixels.h"
#include <assert.h>
int main(void) {
 assert(luminance(0,0,0)==0);
 assert(luminance(255,255,255)==255);
 assert(rgb565(255,0,0)==0xf800);
 assert(rgb565(0,255,0)==0x07e0);
 assert(rgb565(0,0,255)==0x001f);
 assert(rgb565(255,255,255)==0xffff);
 return 0;
}
