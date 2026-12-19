/* Referee B, PR 92: exact ends J(x), K(x) of [C12] from the definitions, by long division.
   High digits of x^2/m^2 and x^3/m^3: r <- b*r mod q, digit floor(b*r/q) (q = m^2, m^3, 128-bit).
   Low (b-adic) digits of p/q: d = p*q^{-1} mod b, p <- (p - d q)/b  (q^{-1} = m^{-k} = (-1)^k mod b).
   J(x): largest v <= L-1 with the low v digits of x^2/m^2 and of -x^3/m^3 2v distinct values.
   K(x): largest u <= L-1 with square digits z2+1..u-3 and cube digits z3+1..u-4 (after the point) distinct;
         z2, z3 = numbers of leading zero digits; K >= 7 by convention.
   Modes:
     all  M1 M2 BARNUM BARDEN : every m in [M1,M2], every digit x; print "E b x J|K end g" for ends >= ceil(m*BARNUM/BARDEN)
                                and per m "U m maxunitend x side" (longest unit end)
     list m                   : digits x from stdin, print "D m x J K"
   m < 2^31 assumed for list mode with m^3*b < 2^128 (m <= 1.8e9).                                              */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

typedef unsigned __int128 u128;
typedef __int128 i128;

static uint64_t *bits; static uint64_t nbits;
static uint64_t *touched; static uint64_t ntouched, cap_touched;

static void ensure(uint64_t b, uint64_t L) {
  uint64_t w = b / 64 + 1;
  if (w > nbits) { free(bits); bits = calloc(w, 8); nbits = w; if (!bits) { fprintf(stderr, "oom\n"); exit(1);} }
  if (2 * L + 16 > cap_touched) { free(touched); cap_touched = 2 * L + 16; touched = malloc(cap_touched * 8); if (!touched) { fprintf(stderr, "oom\n"); exit(1);} }
}
static int add(uint64_t v) { /* returns 1 if already present */
  uint64_t w = v >> 6, msk = 1ULL << (v & 63);
  if (bits[w] & msk) return 1;
  bits[w] |= msk; touched[ntouched++] = v; return 0;
}
static void clear(void) { for (uint64_t i = 0; i < ntouched; i++) bits[touched[i] >> 6] = 0; ntouched = 0; }


/* low end J */
static uint64_t endJ(uint64_t m, uint64_t x, uint64_t L) {
  uint64_t b = m + 1;
  i128 q2 = (i128)m * m, q3 = (i128)m * m * m;
  i128 p2 = (i128)x * x, p3 = -((i128)x * x * x);
  uint64_t v = 0;
  ensure(b, L);
  while (v < L - 1) {
    /* digit v of p2/q2: q2^{-1} = 1 mod b */
    i128 r2 = p2 % (i128)b; if (r2 < 0) r2 += b;
    uint64_t d2 = (uint64_t)r2;
    /* digit of p3/q3: q3^{-1} = -1 mod b */
    i128 r3 = (-p3) % (i128)b; if (r3 < 0) r3 += b;
    uint64_t d3 = (uint64_t)r3;
    if (d2 == d3) break;
    if (add(d2)) break;
    if (add(d3)) break;
    p2 = (p2 - (i128)d2 * q2) / (i128)b;
    p3 = (p3 - (i128)d3 * q3) / (i128)b;
    v++;
  }
  clear();
  return v;
}

/* high end K */
static uint64_t endK(uint64_t m, uint64_t x, uint64_t L) {
  uint64_t b = m + 1;
  u128 q2 = (u128)m * m, q3 = (u128)m * m * m;
  u128 r2 = (u128)x * x, r3 = (u128)x * x * x;
  /* digits as a lazy stream: sq[j], cu[j], j = 1, 2, ... */
  uint64_t j2 = 0, j3 = 0; /* last produced positions */
  int z2 = -1, z3 = -1; int seen2 = 0, seen3 = 0;
  uint64_t u, K = 0;
  ensure(b, L);
  /* determine z2,z3 lazily: number of leading zeros */
  /* produce digits on demand */
  uint64_t d2cur = 0, d3cur = 0;
  int collided = 0;
  for (u = 1; u <= L - 1; u++) {
    /* need square digit position u-3 and cube digit position u-4 */
    if (u >= 4) {
      /* advance square stream to position u-3 */
      while (j2 < u - 3) { u128 t = (u128)b * r2; d2cur = (uint64_t)(t / q2); r2 = t % q2; j2++;
        if (!seen2) { if (d2cur == 0) z2 = (int)j2; else { seen2 = 1; if (z2 < 0) z2 = 0; } } }
      if (seen2 && (int64_t)(u - 3) >= z2 + 1) { if (add(d2cur)) { collided = 1; } }
    }
    if (!collided && u >= 5) {
      while (j3 < u - 4) { u128 t = (u128)b * r3; d3cur = (uint64_t)(t / q3); r3 = t % q3; j3++;
        if (!seen3) { if (d3cur == 0) z3 = (int)j3; else { seen3 = 1; if (z3 < 0) z3 = 0; } } }
      if (seen3 && (int64_t)(u - 4) >= z3 + 1) { if (add(d3cur)) { collided = 1; } }
    }
    if (collided) break;
    K = u;
  }
  clear();
  if (K < 7) K = 7;
  return K;
}
/* note on z: a digit position p is "forced" when p >= z+1, z = number of leading zeros; the leading zeros are
   positions 1..z, the first nonzero digit is position z+1.  seen2 becomes 1 at the first nonzero digit. Positions
   before it are zeros and are not added (p <= z).  At the first nonzero position p = z+1 it is added. */

static uint64_t gcd(uint64_t a, uint64_t b) { while (b) { uint64_t t = a % b; a = b; b = t; } return a; }

int main(int argc, char **argv) {
  if (argc < 2) return 1;
  if (!strcmp(argv[1], "all")) {
    uint64_t M1 = strtoull(argv[2], 0, 10), M2 = strtoull(argv[3], 0, 10);
    uint64_t bn = strtoull(argv[4], 0, 10), bd = strtoull(argv[5], 0, 10);
    for (uint64_t m = M1; m <= M2; m++) {
      uint64_t b = m + 1, L = (b + 4) / 5, bar = (m * bn + bd - 1) / bd;
      uint64_t best = 0, bx = 0; char bs = '-';
      for (uint64_t x = 1; x < m; x++) {
        uint64_t J = endJ(m, x, L), K = endK(m, x, L);
        uint64_t g = gcd(x * x % m, m);
        if (J >= bar) printf("E %llu %llu J %llu %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)J, (unsigned long long)g);
        if (K >= bar) printf("E %llu %llu K %llu %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)K, (unsigned long long)g);
        if (gcd(x, m) == 1) { if (J > best) { best = J; bx = x; bs = 'J'; } if (K > best) { best = K; bx = x; bs = 'K'; } }
      }
      printf("U %llu %llu %llu %c\n", (unsigned long long)m, (unsigned long long)best, (unsigned long long)bx, bs);
    }
  } else if (!strcmp(argv[1], "list")) {
    uint64_t m = strtoull(argv[2], 0, 10), b = m + 1, L = (b + 4) / 5;
    unsigned long long x;
    while (scanf("%llu", &x) == 1) {
      uint64_t J = endJ(m, x, L), K = endK(m, x, L);
      printf("D %llu %llu %llu %llu\n", (unsigned long long)m, x, (unsigned long long)J, (unsigned long long)K);
      fflush(stdout);
    }
  }
  return 0;
}
