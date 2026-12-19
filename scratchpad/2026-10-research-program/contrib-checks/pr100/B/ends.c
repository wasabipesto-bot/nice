/* Referee B, PR 100: exact ends J(x), K(x) from the definitions of [C12] (XII15 §1).
   b = m+1, L = ceil(b/5).
   K: largest u <= L-1 with the digits z2+1..u-3 after the point of (x/m)^2 and z3+1..u-4 of (x/m)^3 all
      distinct (z2, z3 = numbers of leading zero digits); K >= 7 by convention.
   J: largest v <= L-1 with the low v digits (b-adic) of x^2/m^2 and of -x^3/m^3 being 2v distinct values.
   High digits by long division; b-adic digits by p -> (p - d q)/b with d = p q^{-1} mod b
   (m^2 = 1, m^3 = -1 mod b).  Requires m < 2^31.  Input lines "m x", output "m x J K". */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;

static uint64_t *bits; static uint64_t nbits_words = 0;
static uint32_t *touched; static size_t ntouch, tcap = 1u << 22; static int overflow;
static int testset(uint64_t v) { /* returns 1 if already present, else marks */
  uint64_t w = v >> 6, s = 1ull << (v & 63);
  if (bits[w] & s) return 1;
  bits[w] |= s;
  if (ntouch < tcap) touched[ntouch++] = (uint32_t)v; else overflow = 1;
  return 0;
}
static void clearset(void) {
  if (overflow) memset(bits, 0, nbits_words * 8);
  else for (size_t i = 0; i < ntouch; i++) bits[touched[i] >> 6] = 0;
  ntouch = 0; overflow = 0;
}
static void ensure(uint64_t b) {
  uint64_t need = (b >> 6) + 2;
  if (need > nbits_words) { free(bits); bits = calloc(need, 8); nbits_words = need; if (!bits) { fprintf(stderr, "oom\n"); exit(1);} }
}

static uint64_t Kend(uint64_t m, uint64_t x, uint64_t L) {
  uint64_t b = m + 1;
  u128 q2 = (u128)m * m, q3 = q2 * m;
  u128 r2 = (u128)x * x, r3 = r2 * x;
  /* digit stream generators */
  /* compute leading zeros */
  uint64_t z2 = 0, z3 = 0;
  { u128 r = r2; for (;;) { r *= b; if (r / q2) break; z2++; } }
  { u128 r = r3; for (;;) { r *= b; if (r / q3) break; z3++; } }
  /* digits j: digit j of sq = after j steps. We iterate u from small up. At step u add sq digit u-3 (if >= z2+1)
     and cube digit u-4 (if >= z3+1). */
  u128 s2 = r2, s3 = r3; uint64_t j2 = 0, j3 = 0; /* number of digits produced */
  uint64_t K = 0; int fail = 0;
  for (uint64_t u = 1; u <= L - 1; u++) {
    if (u >= 3 + 1 && u - 3 >= 1) {
      uint64_t want = u - 3; /* produce sq digit 'want' */
      while (j2 < want) { s2 *= b; uint64_t dgt = (uint64_t)(s2 / q2); s2 %= q2; j2++;
        if (j2 == want && j2 >= z2 + 1) { if (testset(dgt)) { fail = 1; } } }
    }
    if (!fail && u >= 5) {
      uint64_t want = u - 4;
      while (j3 < want) { s3 *= b; uint64_t dgt = (uint64_t)(s3 / q3); s3 %= q3; j3++;
        if (j3 == want && j3 >= z3 + 1) { if (testset(dgt)) { fail = 1; } } }
    }
    if (fail) break;
    K = u;
  }
  clearset();
  if (K < 7) K = 7;
  return K;
}

static uint64_t Jend(uint64_t m, uint64_t x, uint64_t L) {
  uint64_t b = m + 1;
  i128 q2 = (i128)m * m, q3 = q2 * m;
  i128 p2 = (i128)x * x, p3 = -((i128)x * x * x);
  uint64_t J = 0;
  for (uint64_t v = 1; v <= L - 1; v++) {
    i128 d2 = p2 % (i128)b; if (d2 < 0) d2 += b;           /* q2 = 1 mod b */
    p2 = (p2 - d2 * q2) / (i128)b;
    i128 d3 = (-p3) % (i128)b; if (d3 < 0) d3 += b;        /* q3 = -1 mod b */
    p3 = (p3 - d3 * q3) / (i128)b;
    int f = testset((uint64_t)d2);
    if (!f) f = testset((uint64_t)d3);
    if (f) break;
    J = v;
  }
  clearset();
  return J;
}

int main(void) {
  touched = malloc(tcap * sizeof(uint32_t));
  unsigned long long m, x;
  while (scanf("%llu %llu", &m, &x) == 2) {
    if (m >= (1ull << 31) || x == 0 || x >= m) { printf("%llu %llu BAD\n", m, x); continue; }
    uint64_t b = m + 1, L = (b + 4) / 5;
    ensure(b + 1);
    uint64_t J = Jend(m, x, L), K = Kend(m, x, L);
    printf("%llu %llu %llu %llu\n", m, x, (unsigned long long)J, (unsigned long long)K);
    fflush(stdout);
  }
  return 0;
}
