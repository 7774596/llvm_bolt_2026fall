// Choose the direction with the smaller estimated gradient and give its sample
// three quarters of the weight. Pixel samples are unsigned 16-bit values.
#include <stdint.h>

uint32_t blend_pixel(uint32_t gradient_x, uint32_t gradient_y,
                     uint32_t sample_x, uint32_t sample_y) {
  uint32_t preferred = gradient_x < gradient_y ? sample_x : sample_y;
  return (sample_x + sample_y + 2 * preferred + 2) >> 2;
}
