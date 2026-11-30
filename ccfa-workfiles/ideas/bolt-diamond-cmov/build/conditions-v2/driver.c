
#include <stdint.h>
#include <stdio.h>
typedef struct { uint64_t value, flags; } Result;
typedef Result Case(uint64_t, uint64_t, uint64_t, uint64_t, uint64_t);
extern Case case_32_distinct_o;
extern Case case_32_distinct_no;
extern Case case_32_distinct_b;
extern Case case_32_distinct_ae;
extern Case case_32_distinct_e;
extern Case case_32_distinct_ne;
extern Case case_32_distinct_be;
extern Case case_32_distinct_a;
extern Case case_32_distinct_s;
extern Case case_32_distinct_ns;
extern Case case_32_distinct_p;
extern Case case_32_distinct_np;
extern Case case_32_distinct_l;
extern Case case_32_distinct_ge;
extern Case case_32_distinct_le;
extern Case case_32_distinct_g;
extern Case case_32_taken_self_o;
extern Case case_32_taken_self_no;
extern Case case_32_taken_self_b;
extern Case case_32_taken_self_ae;
extern Case case_32_taken_self_e;
extern Case case_32_taken_self_ne;
extern Case case_32_taken_self_be;
extern Case case_32_taken_self_a;
extern Case case_32_taken_self_s;
extern Case case_32_taken_self_ns;
extern Case case_32_taken_self_p;
extern Case case_32_taken_self_np;
extern Case case_32_taken_self_l;
extern Case case_32_taken_self_ge;
extern Case case_32_taken_self_le;
extern Case case_32_taken_self_g;
extern Case case_32_fall_self_o;
extern Case case_32_fall_self_no;
extern Case case_32_fall_self_b;
extern Case case_32_fall_self_ae;
extern Case case_32_fall_self_e;
extern Case case_32_fall_self_ne;
extern Case case_32_fall_self_be;
extern Case case_32_fall_self_a;
extern Case case_32_fall_self_s;
extern Case case_32_fall_self_ns;
extern Case case_32_fall_self_p;
extern Case case_32_fall_self_np;
extern Case case_32_fall_self_l;
extern Case case_32_fall_self_ge;
extern Case case_32_fall_self_le;
extern Case case_32_fall_self_g;
extern Case case_32_same_o;
extern Case case_32_same_no;
extern Case case_32_same_b;
extern Case case_32_same_ae;
extern Case case_32_same_e;
extern Case case_32_same_ne;
extern Case case_32_same_be;
extern Case case_32_same_a;
extern Case case_32_same_s;
extern Case case_32_same_ns;
extern Case case_32_same_p;
extern Case case_32_same_np;
extern Case case_32_same_l;
extern Case case_32_same_ge;
extern Case case_32_same_le;
extern Case case_32_same_g;
extern Case case_32_both_self_o;
extern Case case_32_both_self_no;
extern Case case_32_both_self_b;
extern Case case_32_both_self_ae;
extern Case case_32_both_self_e;
extern Case case_32_both_self_ne;
extern Case case_32_both_self_be;
extern Case case_32_both_self_a;
extern Case case_32_both_self_s;
extern Case case_32_both_self_ns;
extern Case case_32_both_self_p;
extern Case case_32_both_self_np;
extern Case case_32_both_self_l;
extern Case case_32_both_self_ge;
extern Case case_32_both_self_le;
extern Case case_32_both_self_g;
extern Case case_64_distinct_o;
extern Case case_64_distinct_no;
extern Case case_64_distinct_b;
extern Case case_64_distinct_ae;
extern Case case_64_distinct_e;
extern Case case_64_distinct_ne;
extern Case case_64_distinct_be;
extern Case case_64_distinct_a;
extern Case case_64_distinct_s;
extern Case case_64_distinct_ns;
extern Case case_64_distinct_p;
extern Case case_64_distinct_np;
extern Case case_64_distinct_l;
extern Case case_64_distinct_ge;
extern Case case_64_distinct_le;
extern Case case_64_distinct_g;
extern Case case_64_taken_self_o;
extern Case case_64_taken_self_no;
extern Case case_64_taken_self_b;
extern Case case_64_taken_self_ae;
extern Case case_64_taken_self_e;
extern Case case_64_taken_self_ne;
extern Case case_64_taken_self_be;
extern Case case_64_taken_self_a;
extern Case case_64_taken_self_s;
extern Case case_64_taken_self_ns;
extern Case case_64_taken_self_p;
extern Case case_64_taken_self_np;
extern Case case_64_taken_self_l;
extern Case case_64_taken_self_ge;
extern Case case_64_taken_self_le;
extern Case case_64_taken_self_g;
extern Case case_64_fall_self_o;
extern Case case_64_fall_self_no;
extern Case case_64_fall_self_b;
extern Case case_64_fall_self_ae;
extern Case case_64_fall_self_e;
extern Case case_64_fall_self_ne;
extern Case case_64_fall_self_be;
extern Case case_64_fall_self_a;
extern Case case_64_fall_self_s;
extern Case case_64_fall_self_ns;
extern Case case_64_fall_self_p;
extern Case case_64_fall_self_np;
extern Case case_64_fall_self_l;
extern Case case_64_fall_self_ge;
extern Case case_64_fall_self_le;
extern Case case_64_fall_self_g;
extern Case case_64_same_o;
extern Case case_64_same_no;
extern Case case_64_same_b;
extern Case case_64_same_ae;
extern Case case_64_same_e;
extern Case case_64_same_ne;
extern Case case_64_same_be;
extern Case case_64_same_a;
extern Case case_64_same_s;
extern Case case_64_same_ns;
extern Case case_64_same_p;
extern Case case_64_same_np;
extern Case case_64_same_l;
extern Case case_64_same_ge;
extern Case case_64_same_le;
extern Case case_64_same_g;
extern Case case_64_both_self_o;
extern Case case_64_both_self_no;
extern Case case_64_both_self_b;
extern Case case_64_both_self_ae;
extern Case case_64_both_self_e;
extern Case case_64_both_self_ne;
extern Case case_64_both_self_be;
extern Case case_64_both_self_a;
extern Case case_64_both_self_s;
extern Case case_64_both_self_ns;
extern Case case_64_both_self_p;
extern Case case_64_both_self_np;
extern Case case_64_both_self_l;
extern Case case_64_both_self_ge;
extern Case case_64_both_self_le;
extern Case case_64_both_self_g;
static Case *const cases[] = { case_32_distinct_o,
case_32_distinct_no,
case_32_distinct_b,
case_32_distinct_ae,
case_32_distinct_e,
case_32_distinct_ne,
case_32_distinct_be,
case_32_distinct_a,
case_32_distinct_s,
case_32_distinct_ns,
case_32_distinct_p,
case_32_distinct_np,
case_32_distinct_l,
case_32_distinct_ge,
case_32_distinct_le,
case_32_distinct_g,
case_32_taken_self_o,
case_32_taken_self_no,
case_32_taken_self_b,
case_32_taken_self_ae,
case_32_taken_self_e,
case_32_taken_self_ne,
case_32_taken_self_be,
case_32_taken_self_a,
case_32_taken_self_s,
case_32_taken_self_ns,
case_32_taken_self_p,
case_32_taken_self_np,
case_32_taken_self_l,
case_32_taken_self_ge,
case_32_taken_self_le,
case_32_taken_self_g,
case_32_fall_self_o,
case_32_fall_self_no,
case_32_fall_self_b,
case_32_fall_self_ae,
case_32_fall_self_e,
case_32_fall_self_ne,
case_32_fall_self_be,
case_32_fall_self_a,
case_32_fall_self_s,
case_32_fall_self_ns,
case_32_fall_self_p,
case_32_fall_self_np,
case_32_fall_self_l,
case_32_fall_self_ge,
case_32_fall_self_le,
case_32_fall_self_g,
case_32_same_o,
case_32_same_no,
case_32_same_b,
case_32_same_ae,
case_32_same_e,
case_32_same_ne,
case_32_same_be,
case_32_same_a,
case_32_same_s,
case_32_same_ns,
case_32_same_p,
case_32_same_np,
case_32_same_l,
case_32_same_ge,
case_32_same_le,
case_32_same_g,
case_32_both_self_o,
case_32_both_self_no,
case_32_both_self_b,
case_32_both_self_ae,
case_32_both_self_e,
case_32_both_self_ne,
case_32_both_self_be,
case_32_both_self_a,
case_32_both_self_s,
case_32_both_self_ns,
case_32_both_self_p,
case_32_both_self_np,
case_32_both_self_l,
case_32_both_self_ge,
case_32_both_self_le,
case_32_both_self_g,
case_64_distinct_o,
case_64_distinct_no,
case_64_distinct_b,
case_64_distinct_ae,
case_64_distinct_e,
case_64_distinct_ne,
case_64_distinct_be,
case_64_distinct_a,
case_64_distinct_s,
case_64_distinct_ns,
case_64_distinct_p,
case_64_distinct_np,
case_64_distinct_l,
case_64_distinct_ge,
case_64_distinct_le,
case_64_distinct_g,
case_64_taken_self_o,
case_64_taken_self_no,
case_64_taken_self_b,
case_64_taken_self_ae,
case_64_taken_self_e,
case_64_taken_self_ne,
case_64_taken_self_be,
case_64_taken_self_a,
case_64_taken_self_s,
case_64_taken_self_ns,
case_64_taken_self_p,
case_64_taken_self_np,
case_64_taken_self_l,
case_64_taken_self_ge,
case_64_taken_self_le,
case_64_taken_self_g,
case_64_fall_self_o,
case_64_fall_self_no,
case_64_fall_self_b,
case_64_fall_self_ae,
case_64_fall_self_e,
case_64_fall_self_ne,
case_64_fall_self_be,
case_64_fall_self_a,
case_64_fall_self_s,
case_64_fall_self_ns,
case_64_fall_self_p,
case_64_fall_self_np,
case_64_fall_self_l,
case_64_fall_self_ge,
case_64_fall_self_le,
case_64_fall_self_g,
case_64_same_o,
case_64_same_no,
case_64_same_b,
case_64_same_ae,
case_64_same_e,
case_64_same_ne,
case_64_same_be,
case_64_same_a,
case_64_same_s,
case_64_same_ns,
case_64_same_p,
case_64_same_np,
case_64_same_l,
case_64_same_ge,
case_64_same_le,
case_64_same_g,
case_64_both_self_o,
case_64_both_self_no,
case_64_both_self_b,
case_64_both_self_ae,
case_64_both_self_e,
case_64_both_self_ne,
case_64_both_self_be,
case_64_both_self_a,
case_64_both_self_s,
case_64_both_self_ns,
case_64_both_self_p,
case_64_both_self_np,
case_64_both_self_l,
case_64_both_self_ge,
case_64_both_self_le,
case_64_both_self_g };
static const uint64_t inputs[] = { UINT64_C(0x0), UINT64_C(0x1), UINT64_C(0x2), UINT64_C(0x3), UINT64_C(0x10), UINT64_C(0x7fffffffffffffff), UINT64_C(0x8000000000000000), UINT64_C(0xffffffffffffffff) };
int main(void) {
  for (unsigned i = 0; i < sizeof(cases) / sizeof(*cases); ++i)
    for (unsigned x = 0; x < sizeof(inputs) / sizeof(*inputs); ++x)
      for (unsigned y = 0; y < sizeof(inputs) / sizeof(*inputs); ++y) {
        Result r = cases[i](inputs[x], inputs[y], UINT64_C(0x1234567811223344),
                             UINT64_C(0x7654321088776655), UINT64_C(0xfedcba98aabbccdd));
        if (fwrite(&r, sizeof(r), 1, stdout) != 1) return 1;
      }
  return fflush(stdout) != 0;
}
