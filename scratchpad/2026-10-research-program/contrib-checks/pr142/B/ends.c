/* PR 142 referee B: exact ends J(x), K(x) in base b = m + 1, from the F12S definitions.
   High end K: largest u <= L-1 with fractional digits lead0+1..u-3 of x^2/m^2 and lead0+1..u-4 of x^3/m^3
   pairwise distinct (long division in unsigned 128-bit).
   Low end J: largest v <= L-1 with the low v b-adic digits of y = x^2/m^2 and z = -x^3/m^3 pairwise distinct.
   Input lines "m x"; output "m x bar J K maxend/bar" (J, K computed until the first repeat, capped at L-1).
   Requires m^3 * (m+1) < 2^127, i.e. m < ~3e9. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;

static uint32_t *stamp; static uint32_t cur = 0; static uint64_t stampn = 0;

static int mark(uint64_t d) { if (stamp[d] == cur) return 1; stamp[d] = cur; return 0; }
static void newset(uint64_t b) {
  if (b > stampn) { free(stamp); stamp = calloc(b, sizeof(uint32_t)); stampn = b; cur = 0; }
  cur++;
}

static uint64_t lead0(u128 b, u128 p, u128 q) { if (q <= b*p) return 0; if (q <= b*b*p) return 1; return 2; }

static uint64_t high(uint64_t m, uint64_t x, uint64_t L) {
  u128 b = (u128)m + 1, M = m, X = x;
  u128 q2 = M*M, q3 = M*M*M, p2 = X*X, p3 = X*X*X;
  uint64_t s0 = lead0(b, p2, q2) + 1, c0 = lead0(b, p3, q3) + 1;
  u128 r2 = p2 % q2, r3 = p3 % q3;  /* remainders before digit 1 */
  uint64_t j2 = 0, j3 = 0;           /* digits already produced */
  newset(m + 1);
  for (uint64_t u = 1; u <= L - 1; u++) {
    /* new square digit u-3 (if >= s0), new cube digit u-4 (if >= c0) */
    if (u >= 3 + s0) {
      uint64_t j = u - 3; uint64_t d = 0;
      while (j2 < j) { u128 t = b*r2; d = (uint64_t)(t / q2); r2 = t % q2; j2++; }
      if (mark(d)) return u - 1;
    } else if (u >= 3) { /* advance the square expansion through skipped leading positions */
      uint64_t j = u - 3; while (j2 < j) { u128 t = b*r2; r2 = t % q2; j2++; }
    }
    if (u >= 4 + c0) {
      uint64_t j = u - 4; uint64_t d = 0;
      while (j3 < j) { u128 t = b*r3; d = (uint64_t)(t / q3); r3 = t % q3; j3++; }
      if (mark(d)) return u - 1;
    } else if (u >= 4) {
      uint64_t j = u - 4; while (j3 < j) { u128 t = b*r3; r3 = t % q3; j3++; }
    }
  }
  return L - 1;
}

static uint64_t low(uint64_t m, uint64_t x, uint64_t L) {
  i128 b = (i128)m + 1, M = m, X = x;
  i128 q2 = M*M, q3 = M*M*M;
  i128 p2 = X*X, p3 = -(X*X*X);
  newset(m + 1);
  for (uint64_t v = 1; v <= L - 1; v++) {
    /* digit v-1 of y: q2 = 1 mod b */
    i128 d = p2 % b; if (d < 0) d += b;
    p2 = (p2 - d*q2) / b;
    if (mark((uint64_t)d)) return v - 1;
    /* digit v-1 of z: q3 = -1 mod b, so d = -p3 mod b */
    i128 e = (-p3) % b; if (e < 0) e += b;
    p3 = (p3 - e*q3) / b;
    if (mark((uint64_t)e)) return v - 1;
  }
  return L - 1;
}

int main(void) {
  unsigned long long m, x;
  while (scanf("%llu %llu", &m, &x) == 2) {
    uint64_t b = m + 1, L = (b + 4) / 5, bar = (m + 9) / 10;
    uint64_t J = low(m, x, L), K = high(m, x, L);
    uint64_t mx = J > K ? J : K;
    printf("%llu %llu %llu %llu %llu %.6f\n", m, x, (unsigned long long)bar, (unsigned long long)J,
           (unsigned long long)K, (double)mx / (double)bar);
    fflush(stdout);
  }
  return 0;
}
