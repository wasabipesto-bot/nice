/* referee B, PR 60: all-digit low/high ends J(x), K(x) from the digit formulas
   (XII5 Lemma 1 (a)(b), XII2 Lemma N(i)); validated against big-integer digits by ref.py.
   usage: ends M [mode]
     mode 0: print "x J K" for every 0<x<m (small m only, for validation)
     mode 1: print digits with J>=E or K>=E, E = ceil(888*m/10000), plus a histogram summary.
   m < 2^40 assumed (m^3 * b < 2^128). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
static uint64_t m, b;
static u128 m2, m3;
static uint32_t *seen; static uint32_t stamp = 0;

static uint64_t md(i128 a, uint64_t q) { i128 r = a % (i128)q; if (r < 0) r += q; return (uint64_t)r; }

/* cube digit at integer position k: floor(b * {F(k)/m}), F(k)/m = X C(k,2)/m + X k/m^2 + X/m^3 */
static uint64_t cube(u128 X, i128 k) {
  /* Z = m^2*(X*C(k,2) mod m) + m*(X*k mod m^2) + X  (mod m^3) */
  i128 c2 = k * (k - 1) / 2; /* exact, k small */
  uint64_t A = md((i128)(uint64_t)(X % m) * (i128)md(c2, m), m);
  /* X*k mod m^2: X < m^3 so reduce X mod m^2 first (m^2 < 2^80 fits i128) */
  u128 Xm2 = X % m2;
  i128 kk = k % (i128)m2; if (kk < 0) kk += (i128)m2;
  u128 B = (Xm2 * (u128)kk) % m2;
  u128 Z = ((u128)A * m2 % m3 + B * m % m3 + X % m3) % m3;
  return (uint64_t)(((u128)b * Z) / m3);
}

int main(int argc, char **argv) {
  m = strtoull(argv[1], 0, 10); int mode = argc > 2 ? atoi(argv[2]) : 1;
  if (m >= (1ULL << 31)) { fprintf(stderr, "m too large\n"); return 1; } /* m^2 < 2^62, m^3*b < 2^124 */
  b = m + 1; m2 = (u128)m * m; m3 = m2 * m;
  uint64_t L = (b + 4) / 5; uint64_t E = (888 * m + 9999) / 10000;
  seen = calloc(b + 1, sizeof(uint32_t));
  uint64_t hist[64] = {0}; uint64_t nlong = 0;
  uint64_t xa = 1, xb = m;
  if (mode == 2) { xa = strtoull(argv[3], 0, 10); xb = strtoull(argv[4], 0, 10); }
  for (uint64_t x = xa; x < xb; x++) {
    uint64_t x2 = x * x, q2 = x2 / m, s = x2 % m; u128 X = (u128)x2 * x;
    /* ---- low end J: positions k = 0,1,2,... square digit k, cube digit j=k (position -k-1) ---- */
    stamp++; uint64_t J = 0;
    for (uint64_t k = 0; k < L - 1 + 1; k++) {
      uint64_t ys;
      if (k == 0) ys = x2 % b;
      else { uint64_t N = md((i128)(k + 1) * s - (i128)q2 - 1, m); ys = N + (N >= s);
             if (k == 1 && x2 % b == 0) ys = (ys + 1) % b; }
      uint64_t yc = cube(X, -(i128)k - 1);
      if (ys == yc || seen[ys] == stamp || seen[yc] == stamp) break;
      seen[ys] = stamp; seen[yc] = stamp; J = k + 1;
      if (J >= L - 1) break;
    }
    if (J > L - 1) J = L - 1;
    /* ---- high end K: square digits j = z2+1..u-3, cube digits j = z3+1..u-4 (1-based after the point) ---- */
    uint64_t z2 = 0, z3 = 0;
    for (uint64_t j = 1;; j++) { uint64_t N = md((i128)q2 + (i128)(j - 1) * s, m); uint64_t y = N + (N + s >= m); if (y) break; z2++; }
    for (uint64_t j = 1;; j++) { if (cube(X, (i128)j - 1)) break; z3++; }
    stamp++; uint64_t K = 0; int stop = 0;
    for (uint64_t u = 1; u <= L - 1; u++) {
      /* adding u adds square digit u-3 (if >= z2+1) and cube digit u-4 (if >= z3+1) */
      if (u >= 4 && u - 3 >= z2 + 1) { uint64_t j = u - 3; uint64_t N = md((i128)q2 + (i128)(j - 1) * s, m);
        uint64_t y = N + (N + s >= m); if (seen[y] == stamp) stop = 1; else seen[y] = stamp; }
      if (!stop && u >= 5 && u - 4 >= z3 + 1) { uint64_t j = u - 4; uint64_t y = cube(X, (i128)j - 1);
        if (seen[y] == stamp) stop = 1; else seen[y] = stamp; }
      if (stop) break;
      K = u;
    }
    if (K < 7) K = 7;
    if (mode == 0 || mode == 2) printf("%llu %llu %llu\n", (unsigned long long)x, (unsigned long long)J, (unsigned long long)K);
    else {
      uint64_t mx = J > K ? J : K; int bin = 0; while (bin < 63 && (1ULL << (bin + 1)) <= mx) bin++; hist[bin]++;
      if (J >= E || K >= E) { nlong++;
        printf("LONG x=%llu J=%llu K=%llu\n", (unsigned long long)x, (unsigned long long)J, (unsigned long long)K); }
      else if (J >= m / 50 || K >= m / 50)
        printf("MID x=%llu J=%llu K=%llu\n", (unsigned long long)x, (unsigned long long)J, (unsigned long long)K);
    }
  }
  if (mode == 1) { printf("m=%llu E=%llu L=%llu nlong=%llu\n", (unsigned long long)m, (unsigned long long)E, (unsigned long long)L, (unsigned long long)nlong); }
  return 0;
}
