/* PR 108 referee B: exact J(x), K(x) from the definitions of [C12] (XII2 §0, XII14 §1).
 * Low end: b-adic long division of x^2/m^2 and -x^3/m^3 (exact division by b via the inverse of b mod 2^128).
 * High end: real long division of (x/m)^2 and (x/m)^3, numerators kept in base m.
 * No phase formula is used.
 * usage: ends m xlo xhi thr   (digits xlo <= x < xhi; prints every digit with max(J,K) >= thr)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 m, b, L, two64modb;
static u128 binv; /* b^{-1} mod 2^128 */
static uint64_t *bits; static uint32_t *used; static u64 nused; static int ovf; static u64 nwords;
#define CAP (1u<<22)

static inline int ins(u64 v) { /* returns 1 on collision */
  u64 w = v >> 6, k = 1ULL << (v & 63);
  if (bits[w] & k) return 1;
  bits[w] |= k; if (nused < CAP) used[nused++] = (uint32_t)w; else ovf = 1; return 0;
}
static inline void clr(void) { if (ovf) { memset(bits, 0, nwords * 8); ovf = 0; } else for (u64 i = 0; i < nused; i++) bits[used[i]] = 0; nused = 0; }
static inline u64 mod128(u128 v) { /* v < 2^93 */
  u64 hi = (u64)(v >> 64), lo = (u64)v;
  return (u64)(((u128)(hi % b) * two64modb + (lo % b)) % b);
}

static u64 Jend(u64 x) {
  /* square: a/c with a = x^2, c = m^2 (c = 1 mod b): digit = a mod b, a <- (a - d c)/b */
  i128 a2 = (i128)x * x, c2 = (i128)m * m;
  /* cube: a = -x^3, c = m^3 (c = -1 mod b): digit = (-a) mod b */
  i128 a3 = -((i128)x * x * x), c3 = (i128)m * m * m;
  u64 v;
  for (v = 1; v <= L - 1; v++) {
    u64 d2 = (u64)(((a2 % (i128)b) + (i128)b) % (i128)b);
    u64 d3 = mod128((u128)(-a3));
    if (ins(d2) || ins(d3)) { clr(); return v - 1; }
    a2 = (i128)((u128)(a2 - (i128)d2 * c2) * binv);
    a3 = (i128)((u128)(a3 - (i128)d3 * c3) * binv);
  }
  clr(); return L - 1;
}

/* high end: square numerator r = r1 m + r0 over m^2; cube r = q2 m^2 + q1 m + q0 over m^3 */
typedef struct { u64 r1, r0; } sq_t;
typedef struct { u64 q2, q1, q0; } cu_t;
static inline u64 sqnext(sq_t *s) {
  u64 c1 = s->r0 + s->r1, k = c1 >= m; if (k) c1 -= m;
  u64 d = s->r1 + k; s->r1 = c1; return d;
}
static inline u64 cunext(cu_t *s) {
  u64 c1 = s->q1 + s->q0, k1 = c1 >= m; if (k1) c1 -= m;
  u64 c2 = s->q2 + s->q1 + k1, k2 = c2 >= m; if (k2) c2 -= m;
  u64 d = s->q2 + k2; s->q2 = c2; s->q1 = c1; return d;
}
static u64 Kend(u64 x) {
  if (x == m) return 2;
  u128 X2 = (u128)x * x, X3 = X2 * x;
  sq_t s0 = { (u64)(X2 / m), (u64)(X2 % m) };
  cu_t c0 = { (u64)(X3 / ((u128)m * m)), (u64)((X3 / m) % m), (u64)(X3 % m) };
  /* leading zeros */
  sq_t s = s0; cu_t c = c0; u64 z2 = 0, z3 = 0;
  while (sqnext(&s) == 0) z2++;
  while (cunext(&c) == 0) z3++;
  s = s0; c = c0;
  u64 sj = 0, cj = 0; /* index of last generated digit */
  u64 u, K = L - 1;
  for (u = 1; u <= L - 1; u++) {
    int col = 0;
    if (u >= 3 && u - 3 >= z2 + 1) { u64 d = 0; while (sj < u - 3) { d = sqnext(&s); sj++; } col |= ins(d); }
    if (u >= 4 && u - 4 >= z3 + 1) { u64 d = 0; while (cj < u - 4) { d = cunext(&c); cj++; } col |= ins(d); }
    if (col) { K = u - 1; break; }
  }
  clr();
  return K < 7 ? 7 : K;
}
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }

int main(int argc, char **argv) {
  if (argc < 5) { fprintf(stderr, "usage\n"); return 1; }
  m = strtoull(argv[1], 0, 10); u64 xlo = strtoull(argv[2], 0, 10), xhi = strtoull(argv[3], 0, 10);
  u64 thr = strtoull(argv[4], 0, 10);
  b = m + 1; L = (b + 4) / 5;
  two64modb = (u64)(((u128)1 << 64) % b);
  binv = b; for (int i = 0; i < 7; i++) binv *= 2 - (u128)b * binv; /* Newton: inverse mod 2^128 */
  if ((u128)b * binv != 1) { fprintf(stderr, "inv fail\n"); return 1; }
  nwords = b / 64 + 2; bits = calloc(nwords, 8); used = malloc(sizeof(uint32_t) * CAP);
  u64 M4 = 4 * m;
  u64 bestJo = 0, bestJox = 0, bestKo = 0, bestKox = 0, bestJi = 0, bestJix = 0, bestKi = 0, bestKix = 0, nin = 0, nout = 0;
  clock_t t0 = clock();
  if (argc >= 6) { /* list mode: argv[5] = file of lines "x tag Q t" */
    FILE *f = fopen(argv[5], "r"); char tag[8]; unsigned long long xx; long long Q, t;
    while (fscanf(f, "%llu %7s %lld %lld", &xx, tag, &Q, &t) == 4) {
      u64 x = xx; u64 J = Jend(x), K = Kend(x);
      u64 g = gcdu((u64)(((u128)x * x) % m), m);
      printf("L x=%llu %s %lld %lld g=%llu J=%llu K=%llu Jf=%.5f Kf=%.5f\n", xx, tag, Q, t, (unsigned long long)g,
             (unsigned long long)J, (unsigned long long)K, (double)J / (m / 8), (double)K / (m / 8));
      fflush(stdout);
    }
    printf("S list done cpu=%.1f\n", (double)(clock() - t0) / CLOCKS_PER_SEC); return 0;
  }
  for (u64 x = xlo; x < xhi && x <= m; x++) {
    u64 J = Jend(x), K = (x == 0) ? 0 : Kend(x);
    u64 g = gcdu((u64)(((u128)x * x) % m), m); if (x == 0 || x == m) g = m;
    u64 x3 = (u64)(((u128)x * x % M4) * x % M4);
    int in = (g == 4) && (x3 == 8 || x3 == 24 || x3 == M4 - 8 || x3 == M4 - 24);
    if (in) { nin++; if (J > bestJi) { bestJi = J; bestJix = x; } if (K > bestKi) { bestKi = K; bestKix = x; } }
    else { nout++; if (J > bestJo) { bestJo = J; bestJox = x; } if (K > bestKo) { bestKo = K; bestKox = x; } }
    if (J >= thr || K >= thr) {
      u64 x3m = (u64)(((u128)x * x % m) * x % m);
      i64 x3c = x3m > m / 2 ? (i64)x3m - (i64)m : (i64)x3m;
      i64 x34 = x3 > M4 / 2 ? (i64)x3 - (i64)M4 : (i64)x3;
      printf("D x=%llu J=%llu K=%llu g=%llu inK8=%d x3mod4m=%lld x3modm=%lld\n", (unsigned long long)x,
             (unsigned long long)J, (unsigned long long)K, (unsigned long long)g, in, (long long)x34, (long long)x3c);
      fflush(stdout);
    }
  }
  printf("S m=%llu range=[%llu,%llu) nin=%llu nout=%llu outJ=%llu@%llu outK=%llu@%llu inJ=%llu@%llu inK=%llu@%llu cpu=%.1f\n",
         (unsigned long long)m, (unsigned long long)xlo, (unsigned long long)xhi, (unsigned long long)nin,
         (unsigned long long)nout, (unsigned long long)bestJo, (unsigned long long)bestJox, (unsigned long long)bestKo,
         (unsigned long long)bestKox, (unsigned long long)bestJi, (unsigned long long)bestJix, (unsigned long long)bestKi,
         (unsigned long long)bestKix, (double)(clock() - t0) / CLOCKS_PER_SEC);
  return 0;
}
