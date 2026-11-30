#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { Pixels = 1 << 18, RunLength = 1024 };

extern uint32_t blend_pixel(uint32_t gradient_x, uint32_t gradient_y,
                            uint32_t sample_x, uint32_t sample_y);

static struct Pixel {
  uint16_t gx, gy, x, y;
} pixels[Pixels];
static uint16_t result[Pixels];
static unsigned char prefer_x[Pixels];

static uint32_t next_word(uint32_t *state) {
  uint32_t x = *state;
  x ^= x << 13;
  x ^= x >> 17;
  x ^= x << 5;
  return *state = x;
}

static uint32_t parse_positive(const char *arg) {
  char *end;
  unsigned long value = strtoul(arg, &end, 10);
  if (!*arg || *end || value == 0 || value > UINT32_MAX)
    return 0;
  return (uint32_t)value;
}

int main(int argc, char **argv) {
  if (argc != 4 || (strcmp(argv[1], "runs") && strcmp(argv[1], "shuffled"))) {
    fprintf(stderr, "Usage: %s runs|shuffled SEED ROUNDS\n", argv[0]);
    return 2;
  }
  uint32_t state = parse_positive(argv[2]);
  uint32_t rounds = parse_positive(argv[3]);
  if (!state || !rounds)
    return 2;
  for (unsigned i = 0; i < Pixels; ++i)
    prefer_x[i] = ((i + (state % (2 * RunLength))) / RunLength) % 2;
  if (strcmp(argv[1], "shuffled") == 0) {
    for (unsigned i = Pixels - 1; i > 0; --i) {
      unsigned j = next_word(&state) % (i + 1);
      unsigned char tmp = prefer_x[i];
      prefer_x[i] = prefer_x[j];
      prefer_x[j] = tmp;
    }
  }
  for (unsigned i = 0; i < Pixels; ++i) {
    uint16_t low = next_word(&state) & 32767;
    uint16_t high = 32768u + (next_word(&state) & 32767);
    pixels[i].gx = prefer_x[i] ? low : high;
    pixels[i].gy = prefer_x[i] ? high : low;
    pixels[i].x = next_word(&state);
    pixels[i].y = next_word(&state);
  }

  for (uint32_t r = 0; r < rounds; ++r) {
    for (unsigned i = 0; i < Pixels; ++i) {
      struct Pixel p = pixels[i];
      result[i] = blend_pixel(p.gx, p.gy, p.x, p.y);
    }
  }
  uint64_t checksum = 0;
  for (unsigned i = 0; i < Pixels; ++i) {
    struct Pixel p = pixels[i];
    uint32_t expected = prefer_x[i] ? (3u * p.x + p.y + 2) / 4
                                    : (p.x + 3u * p.y + 2) / 4;
    if (result[i] != expected) {
      fprintf(stderr, "Pixel %u: got %u, expected %u\n", i, result[i],
              expected);
      return 1;
    }
    checksum += result[i];
  }
  printf("%" PRIu64 "\n", checksum);
  return 0;
}
