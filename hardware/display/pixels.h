#ifndef COLORSOFT_PIXELS_H
#define COLORSOFT_PIXELS_H
#include <stdint.h>
static inline uint8_t luminance(uint8_t r,uint8_t g,uint8_t b) {
 return (uint8_t)((77u*r+150u*g+29u*b+128u)>>8);
}
static inline uint16_t rgb565(uint8_t r,uint8_t g,uint8_t b) {
 return (uint16_t)(((r>>3)<<11)|((g>>2)<<5)|(b>>3));
}
#endif
