/* Referee B, PR 48: exact short-end test for b = 3^e + 1.
   For each digit x (1 <= x < m) with v3(x) = 0 test the low end J(x) < E and the high end K(x) < E;
   with v3(x) = 1 test the high end only. E = ceil(0.0888 m).
   Witness = a cube digit (computed directly: b-adic digits of -x^3/m^3 by the exact recurrence, or long-division
   digits of x^3/m^3) that equals a square digit at a position in [2, E-3] (square digits via the AP form of
   XII5 Lemma 1, validated separately against direct digits in val.py), or repeats an earlier cube digit.
   Low end: cube positions 0.. ; high end: cube positions 3.. (forced, z3 <= 2).
   usage: ends e x_lo x_hi stride   (x from x_lo to x_hi-1 with step stride) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;

static u64 m, b, E;

static u64 inv_mod(u64 a, u64 n) { /* a invertible mod n */
  i128 t = 0, nt = 1; i128 r = n, nr = a % n;
  while (nr) { i128 q = r / nr, tmp;
    tmp = t - q * nt; t = nt; nt = tmp;
    tmp = r - q * nr; r = nr; nr = tmp; }
  if (r != 1) { fprintf(stderr, "noninv\n"); exit(2); }
  if (t < 0) t += n; return (u64)t;
}

#define MAXSTEP 5000000
#define HS (1<<23)
static u64 hkey[HS]; static u64 hgen[HS]; static u64 gen=0;
static u64 maxsteps = 0; static u64 hist[64];

/* returns number of cube digits examined until witness, 0 if none within MAXSTEP / window */
static int test_end(u64 x, int low) {
  u128 X2 = (u128)x * x; u64 q2 = (u64)(X2 / m), s = (u64)(X2 % m);
  u64 v = 0, y = x; while (y % 3 == 0) { y /= 3; v++; }
  u64 g = 1; for (u64 i = 0; i < 2 * v; i++) g *= 3;
  u64 mg = m / g; u64 sinv = inv_mod(s / g, mg);
  u128 M3 = (u128)m * m * m; u128 X3 = (u128)x * x * x;
  i128 r = -(i128)X3;  u128 rh = X3; /* low recurrence / high long division */
  gen++;
  for (int step = 0; step < MAXSTEP; step++) {
    u64 z; long pos;
    if (low) { /* digit = r * m^-3 mod b = -r mod b */
      i128 rr = r % (i128)b; if (rr < 0) rr += b; z = (u64)((b - (u64)rr) % b);
      r = (r - (i128)M3 * (i128)z) / (i128)b; pos = step;
    } else {
      rh = rh * b; z = (u64)(rh / M3); rh = rh % M3; pos = step + 1;
      if (pos < 3) continue;
      if (pos > (long)E - 4) return 0;
    }
    if (low && pos > (long)E - 1) return 0;
    /* square membership */
    u64 A = low ? (s + 1) % b : (b - s) % b;     /* y = A + l (mod b) */
    u64 l = (z + b - A) % b;
    if (l != m) {
      u64 rhs = low ? (l + q2 + 1) % m : (l + m - q2) % m;  /* p*s == rhs (mod m) */
      if (rhs % g == 0) {
        u64 p0 = (u64)((u128)(rhs / g) * sinv % mg);
        if (p0 >= 2 && p0 <= E - 3) { u64 k = step + 1; if (k > maxsteps) maxsteps = k; hist[k < 63 ? k : 63]++; return (int)k; }
      }
    }
    { u64 h = (z * 0x9E3779B97F4A7C15ULL) >> 41;
      while (hgen[h] == gen) { if (hkey[h] == z) { u64 k = step + 1; if (k > maxsteps) maxsteps = k; hist[k<63?k:63]++; return (int)k; } h = (h + 1) & (HS - 1); }
      hgen[h] = gen; hkey[h] = z; }
  }
  return 0;
}

int main(int argc, char **argv) {
  int e = atoi(argv[1]); u64 lo = strtoull(argv[2], 0, 10), hi = strtoull(argv[3], 0, 10), st = strtoull(argv[4], 0, 10);
  m = 1; for (int i = 0; i < e; i++) m *= 3; b = m + 1;
  E = (u64)(((u128)888 * m + 9999) / 10000);
  if (hi > m) hi = m; if (lo < 1) lo = 1;
  u64 nwin = 0, nfail = 0, nlow = 0, nhigh = 0;
  for (u64 x = lo; x < hi; x += st) {
    int v = (x % 3 != 0) ? 0 : ((x % 9 != 0) ? 1 : 2);
    if (v >= 2) continue;
    if (v == 0) { nwin++; nlow++; if (!test_end(x, 1)) { nfail++; printf("FAIL low x=%llu\n", (unsigned long long)x); } }
    nwin++; nhigh++; if (!test_end(x, 0)) { nfail++; printf("FAIL high x=%llu v=%d\n", (unsigned long long)x, v); }
  }
  printf("e=%d m=%llu E=%llu range=[%llu,%llu) stride=%llu windows=%llu (low %llu, high %llu) fails=%llu maxsteps=%llu\n",
         e, (unsigned long long)m, (unsigned long long)E, (unsigned long long)lo, (unsigned long long)hi,
         (unsigned long long)st, (unsigned long long)nwin, (unsigned long long)nlow, (unsigned long long)nhigh,
         (unsigned long long)nfail, (unsigned long long)maxsteps);
  printf("hist:"); for (int i = 1; i < 64; i++) if (hist[i]) printf(" %d:%llu", i, (unsigned long long)hist[i]); printf("\n");
  return 0;
}
