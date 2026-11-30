#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

enum { Elements = 1 << 18, RunLength = 1024 };

extern uint64_t select_scalar(unsigned flag, uint64_t yes, uint64_t no);
extern void select_projection(const unsigned char *flags, const uint64_t *yes,
                              const uint64_t *no, uint64_t *out, size_t count);

static unsigned char flags[Elements];
static uint64_t yes[Elements], no[Elements], out[Elements];

static uint32_t random_word(uint32_t *state) {
  uint32_t x = *state;
  x ^= x << 13;
  x ^= x >> 17;
  x ^= x << 5;
  return *state = x;
}

int main(int argc, char **argv) {
  if (argc != 5 ||
      (strcmp(argv[1], "scalar") && strcmp(argv[1], "projection")) ||
      (strcmp(argv[2], "shuffled") && strcmp(argv[2], "runs"))) {
    fprintf(stderr, "Usage: %s scalar|projection shuffled|runs SEED ROUNDS\n",
            argv[0]);
    return 2;
  }
  char *end;
  unsigned long seed = strtoul(argv[3], &end, 10);
  if (*end || !seed || seed > UINT32_MAX)
    return 2;
  unsigned long rounds = strtoul(argv[4], &end, 10);
  if (*end || !rounds)
    return 2;

  const bool projection = strcmp(argv[1], "projection") == 0;
  const bool shuffled = strcmp(argv[2], "shuffled") == 0;
  uint32_t state = seed;
  const size_t phase = seed % (2 * RunLength);
  for (size_t i = 0; i < Elements; ++i)
    flags[i] = ((i + phase) / RunLength) % 2;
  if (shuffled) {
    for (size_t i = Elements - 1; i > 0; --i) {
      size_t j = random_word(&state) % (i + 1);
      unsigned char tmp = flags[i];
      flags[i] = flags[j];
      flags[j] = tmp;
    }
  }

  state = seed;
  uint64_t expected = 0;
  for (size_t i = 0; i < Elements; ++i) {
    yes[i] = random_word(&state);
    no[i] = random_word(&state);
    expected += flags[i] ? yes[i] : no[i];
  }
  uint64_t checksum = 0;
  if (projection) {
    for (unsigned long r = 0; r < rounds; ++r)
      select_projection(flags, yes, no, out, Elements);
    for (size_t i = 0; i < Elements; ++i) {
      if (out[i] != (flags[i] ? yes[i] : no[i]))
        return 1;
      checksum += out[i];
    }
  } else {
    for (unsigned long r = 0; r < rounds; ++r)
      for (size_t i = 0; i < Elements; ++i)
        checksum += select_scalar(flags[i], yes[i], no[i]);
    expected *= rounds;
  }
  if (checksum != expected)
    return 1;
  printf("%llu\n", (unsigned long long)checksum);
  return 0;
}
