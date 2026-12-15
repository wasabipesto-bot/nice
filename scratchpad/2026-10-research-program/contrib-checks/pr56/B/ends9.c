/* Referee B, PR 56. Exhaustive ends J(x), K(x) of every digit of base b = 9*2^i + 1, from the definitions of
   XII2 §0 [C12] (exact long division / b-adic recurrence; no closed-form digit formula), plus membership of each
   digit in the necessary list (3) / (6) of the contribution, tested directly from the congruences.
   usage: ends9 i [xlo xhi] [rowmask]      rowmask bit0: rows outside the table, bit1: d=1, bit2: d=8, bit3: d=9
   Output: one line per long end (>= E), summary lines. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128;
typedef unsigned __int128 u128;
static int64_t m, b, L, E;
static i128 Q2, Q3;
static uint32_t *seen; static uint32_t stamp = 0;

#ifdef HASH
#define HB 23
static uint64_t *hk; static uint32_t *hs; static int64_t hcount;
static inline int seenins(int64_t v) {
  uint64_t h = ((uint64_t)v * 0x9E3779B97F4A7C15ULL) >> (64 - HB);
  while (hs[h] == stamp) { if (hk[h] == (uint64_t)v) return 1; h = (h + 1) & ((1ULL << HB) - 1); }
  if (++hcount > (1LL << (HB - 1))) { printf("HASHCAP\n"); fflush(stdout); exit(2); }
  hs[h] = stamp; hk[h] = v; return 0;
}
#define NEWSTAMP() (stamp++, hcount = 0)
#else
static inline int seenins(int64_t v) { if (seen[v] == stamp) return 1; seen[v] = stamp; return 0; }
#define NEWSTAMP() (stamp++)
#endif

static inline int64_t modb(i128 A) { /* A mod b in [0,b) */
  long double q = floorl((long double)A / (long double)b);
  i128 r = A - (i128)q * b;
  while (r < 0) r += b; while (r >= b) r -= b; return (int64_t)r;
}
static inline int64_t hidig(i128 *A, i128 Q) { /* A <- b*A; d = floor(A/Q); A -= d*Q */
  i128 X = *A * b;
  long double q = floorl((long double)X / (long double)Q);
  i128 d = (i128)q; i128 r = X - d * Q;
  while (r < 0) { r += Q; d--; } while (r >= Q) { r -= Q; d++; }
  *A = r; return (int64_t)d;
}
static u128 binv;
static inline int64_t lodig(i128 *A, i128 Q, int qm) { /* qm = Q^{-1} mod b in {+1,-1} */
  int64_t d = modb(qm > 0 ? *A : -*A);
  i128 t = *A - (i128)d * Q;
  *A = (i128)((u128)t * binv); /* exact division by odd b */
  return d;
}
static int64_t Jend(int64_t x) {
  i128 As = (i128)x * x, Ac = -(i128)x * x * x;
  NEWSTAMP();
  for (int64_t v = 0; v < L - 1; v++) {
    int64_t a = lodig(&As, Q2, 1), c = lodig(&Ac, Q3, -1);
    if (a == c || seenins(a) || seenins(c)) return v;
  }
  return L - 1;
}
static int64_t Kend(int64_t x) {
  i128 As = (i128)x * x, Ac = (i128)x * x * x;
  /* leading zeros */
  int64_t sd[8], cd[8]; i128 Ts = As, Tc = Ac;
  int z2 = 0, z3 = 0;
  for (int j = 0; j < 8; j++) { sd[j] = hidig(&Ts, Q2); cd[j] = hidig(&Tc, Q3); }
  while (z2 < 8 && sd[z2] == 0) z2++;
  while (z3 < 8 && cd[z3] == 0) z3++;
  if (z2 >= 8 || z3 >= 8) { fprintf(stderr, "zeros?\n"); exit(1); }
  NEWSTAMP();
  int64_t sj = 0, cj = 0; /* number of digits consumed */
  int64_t K = L - 1;
  for (int64_t u = 1; u < L; u++) {
    if (u - 3 >= 1) {
      int64_t dg = hidig(&As, Q2); sj++;
      if (sj > z2) { if (seenins(dg)) { K = u - 1; break; } }
    }
    if (u - 4 >= 1) {
      int64_t dg = hidig(&Ac, Q3); cj++;
      if (cj > z3) { if (seenins(dg)) { K = u - 1; break; } }
    }
  }
  return K < 7 ? 7 : K;
}
static int64_t cmod(i128 v) { i128 r = v % m; if (r < 0) r += m; if (r > m / 2) r -= m; return (int64_t)r; }
static int gcd(int a, int c) { while (c) { int t = a % c; a = c; c = t; } return a; }
/* row: 1 (x=y, y odd, 3!|y), 8 (x=2y), 9 (x=3y, y odd), 0 other */
static int row(int64_t x, int64_t *y) {
  if (x % 2) { if (x % 3) { *y = x; return 1; } *y = x / 3; return 9; }
  if (x % 4 == 2 && (x / 2) % 3) { *y = x / 2; return 8; }
  return 0;
}
/* best |c Z|_m over the c-set of (3); returns min abs and c */
static int64_t in3(int r, int64_t y, int *cbest) {
  i128 Z = (i128)y * y % m * y % m;
  int64_t best = INT64_MAX; *cbest = 0;
  int jmax = (r == 8) ? 143 : 17;
  for (int j = 1; j <= jmax; j++) {
    int c = (r == 9) ? 3 * j : j / gcd(j, 9);
    int64_t v = cmod((i128)c * Z); if (v < 0) v = -v;
    if (v < best) { best = v; *cbest = c; }
  }
  return best;
}
int main(int argc, char **argv) {
  int i = atoi(argv[1]);
  m = 9LL << i; b = m + 1; L = (b + 4) / 5; E = (111 * m + 1249) / 1250;
  int64_t xlo = 1, xhi = m - 1; int mask = 15;
  if (argc >= 4 && argv[2][0] != '-') { xlo = atoll(argv[2]); xhi = atoll(argv[3]); }
  if (argc >= 5) mask = atoi(argv[4]);
  Q2 = (i128)m * m; Q3 = Q2 * m;
  binv = b; for (int k = 0; k < 7; k++) binv *= 2 - (u128)b * binv;
  
#ifdef HASH
  hk = malloc(8ULL << HB); hs = calloc(1ULL << HB, 4);
#else
  seen = calloc(b + 1, 4);
#endif
  int dump = getenv("DUMP") != 0;
  printf("i %d m %lld b %lld L %lld E %lld m/9+4 %lld\n", i, (long long)m, (long long)b, (long long)L, (long long)E, (long long)(m / 9 + 4));
  int64_t nlong = 0, notin = 0, maxJ[10] = {0}, maxK[10] = {0}, argJ[10] = {0}, argK[10] = {0}, ndig = 0;
  int fromstdin = (argc >= 3 && argv[2][0] == '-');
  long long xin;
  for (int64_t x = xlo; fromstdin ? (scanf("%lld", &xin) == 1 && (x = xin, 1)) : (x <= xhi); x++) {
    if (fromstdin) x = xin;
    int64_t y; int r = row(x, &y);
    int bit = r == 0 ? 1 : r == 1 ? 2 : r == 8 ? 4 : 8;
    if (!(mask & bit)) continue;
    ndig++;
    int64_t J = Jend(x), K = Kend(x);
    if (dump) printf("D %lld %lld %lld\n", (long long)x, (long long)J, (long long)K);
    if (x != m - 3) {
      if (J > maxJ[r]) { maxJ[r] = J; argJ[r] = x; }
      if (K > maxK[r]) { maxK[r] = K; argK[r] = x; }
    }
    if (x == m - 3) printf("m-3 J %lld K %lld\n", (long long)J, (long long)K);
    if (J >= E || K >= E) {
      nlong++;
      int c = 0; int64_t v3 = -1, v6 = -1; int ok3 = 0, ok6 = 0;
      if (r) { v3 = in3(r, y, &c); ok3 = v3 <= (r == 9 ? 49 : 178); }
      if (r == 9) { i128 Z = (i128)y * y % m * y % m; int64_t t = cmod(6 * Z); v6 = t; ok6 = (t < 1261000 && t > -1261000 && ((t % 4) + 4) % 4 == 2); }
      if (!ok3 && !ok6 && x != m - 3) notin++;
      printf("LONG x %lld row %d J %lld K %lld min|cZ| %lld c %d in3 %d t6 %lld in6 %d%s\n", (long long)x, r, (long long)J, (long long)K,
             (long long)v3, c, ok3, (long long)v6, ok6, x == m - 3 ? " (m-3)" : "");
    }
  }
  for (int r = 0; r < 10; r++) if (maxJ[r] || maxK[r])
    printf("row %d maxJ %lld at %lld (%.5f m)  maxK %lld at %lld (%.5f m)\n", r, (long long)maxJ[r], (long long)argJ[r], (double)maxJ[r] / m,
           (long long)maxK[r], (long long)argK[r], (double)maxK[r] / m);
  printf("SUMMARY i %d digits %lld long %lld long_not_in_list(excl m-3) %lld\n", i, (long long)ndig, (long long)nlong, (long long)notin);
  return 0;
}
