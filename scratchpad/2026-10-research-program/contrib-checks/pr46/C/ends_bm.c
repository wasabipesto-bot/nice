/* Referee C: ends_A.c with the per-end stamp array replaced by a bitmap + touched list (memory ~ m/8 bytes). */
/* Referee A, PR 46: exhaustive check of the end bound J(x), K(x) < m/10 for m = 2^e.
   Written from the definitions (XII2 §0), not from dyadic.cpp.
   Digits: low digit j of -R/Q (0<R<Q, gcd(Q,b)=1) = floor(b*((b^{-j-1} R) mod Q)/Q);
           digit j>=1 after the point of y=R/Q<1 = floor(b*((b^{j-1} R) mod Q)/Q).
   b = 1+m, so b^k = 1 + k m + C(k,2) m^2 (mod m^3) for every integer k.
   usage: ends e [all]   (all: include x with 4 | x) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
static int e; static uint64_t m, b; static u128 M2, M3, mask2, mask3;
static uint64_t *bm; static uint32_t *touched; static size_t ntouch = 0, captouch = 0;
static int TST(uint64_t z) { return (bm[z >> 6] >> (z & 63)) & 1; }
static void SETB(uint64_t z) { if (TST(z)) return; bm[z >> 6] |= 1ULL << (z & 63);
  if (ntouch == captouch) { captouch = captouch ? 2 * captouch : (1 << 20); touched = realloc(touched, captouch * 4); if (!touched) { puts("nomem"); exit(1); } }
  touched[ntouch++] = (uint32_t)z; }
static void CLR(void) { for (size_t i = 0; i < ntouch; i++) bm[touched[i] >> 6] = 0; ntouch = 0; }

/* b^k mod m^3 for any integer k (closed form) */
static u128 bpow3(i128 k) {
  i128 c2 = k * (k - 1) / 2;
  u128 r = 1 + ((u128)k << e) + ((u128)c2 << (2 * e));
  return r & mask3;
}
static u128 bpow2(i128 k) { return (1 + ((u128)k << e)) & mask2; }
static uint64_t dig(u128 r, int sh) { return (uint64_t)(((u128)b * r) >> sh); } /* floor(b r / 2^sh) */

/* direct digits */
static uint64_t sq_high(uint64_t x, int64_t j) { u128 r = ((u128)x * x * bpow2(j - 1)) & mask2; return dig(r, 2 * e); }
static uint64_t cu_high(uint64_t x, int64_t j) { u128 r = ((u128)x * x * x * bpow3(j - 1)) & mask3; return dig(r, 3 * e); }
static uint64_t cu_low(uint64_t x, int64_t j) { u128 r = ((u128)x * x * x * bpow3(-j - 1)) & mask3; return dig(r, 3 * e); }
/* low digits of -R/m^2 with R = m^2 - x^2 */
static uint64_t negsq_low(uint64_t x, int64_t j) { u128 R = M2 - (u128)x * x; u128 r = (R * bpow2(-j - 1)) & mask2; return dig(r, 2 * e); }

static uint64_t inv_odd(uint64_t a) { uint64_t y = a; for (int i = 0; i < 6; i++) y *= 2 - a * y; return y; }

int main(int argc, char **argv) {
  e = atoi(argv[1]); int all = argc > 2;
  m = 1ULL << e; b = m + 1; M2 = (u128)1 << (2 * e); M3 = (u128)1 << (3 * e); mask2 = M2 - 1; mask3 = M3 - 1;
  uint64_t E = (m + 9) / 10;
  bm = calloc((b >> 6) + 2, 8); if (!bm) { puts("nomem"); return 1; }
  uint64_t ends = 0, probes = 0, maxpr = 0, cuberep = 0, sqhit = 0, longends = 0, verified = 0;
  for (uint64_t x = 1; x < m; x++) {
    if (!all && (x & 3) == 0) continue;
    u128 x2 = (u128)x * x; uint64_t B = (uint64_t)(x2 >> e), s = (uint64_t)(x2 & (m - 1));
    int v = s ? __builtin_ctzll(s) : e; if (v > e) v = e;
    uint64_t g = 1ULL << v, mg = m >> v, mgmask = mg - 1, inv = inv_odd(s >> v);
    u128 X = x2 * x; /* < 2^{3e} */
    for (int end = 0; end < 2; end++) {
      ends++; CLR();
      /* square window */
      int64_t slo, shi, clo, chi; uint64_t special[2]; int nspec = 0;
      if (end == 0) { /* low: squares 0..E-1 of x^2/m^2 = 1 + (-R/m^2) */
        uint64_t d0 = negsq_low(x, 0), d1 = negsq_low(x, 1);
        uint64_t s0, s1;
        if (d0 < m) { s0 = d0 + 1; s1 = d1; } else { s0 = 0; if (d1 == m) { printf("carry past 1 at x=%llu\n", (unsigned long long)x); return 2; } s1 = d1 + 1; }
        special[0] = s0; special[1] = s1; nspec = 2; slo = 2; shi = E - 1; clo = 0; chi = E - 1;
      } else {
        int64_t z2 = 0; while (sq_high(x, z2 + 1) == 0) z2++;
        int64_t z3 = 0; while (cu_high(x, z3 + 1) == 0) z3++;
        slo = z2 + 1; shi = E - 3; clo = z3 + 1; chi = E - 4;
      }
      int found = 0; uint64_t np = 0;
      /* cube state */
      u128 R; int up;
      if (end == 0) { R = (X * bpow3(-clo - 1)) & mask3; up = 0; } else { R = (X * bpow3(clo - 1)) & mask3; up = 1; }
      for (int64_t k = clo; k <= chi; k++) {
        uint64_t z = dig(R, 3 * e); np++;
        if ((k & 0xfffff) == 0 || np < 3) { uint64_t zz = end ? cu_high(x, k) : cu_low(x, k); if (zz != z) { printf("cube recurrence mismatch\n"); return 3; } }
        /* square membership */
        for (int i = 0; i < nspec; i++) if (special[i] == z) { found = 1; }
        if (!found) {
          /* invert */
          uint64_t N; int ok = 1;
          if (end == 0) { /* digit = N + [N>=s] */
            if (z < s) N = z; else if (z >= 1 && z - 1 >= s) N = z - 1; else ok = 0;
            if (ok && N < m) { uint64_t rhs = (N + B + 1) & (m - 1);
              if ((rhs & (g - 1)) == 0) { uint64_t t = ((rhs >> v) * inv) & mgmask; int64_t j = (int64_t)t - 1;
                if (j >= slo && j <= shi) { if (negsq_low(x, j) != z) { printf("low inv mismatch x=%llu\n", (unsigned long long)x); return 4; } found = 1; verified++; } } }
          } else { /* digit = N + [N+s>=m] */
            if (z < m && z + s < m) N = z; else if (z >= 1 && z - 1 + s >= m && z - 1 < m) N = z - 1; else ok = 0;
            if (ok) { uint64_t rhs = (N - B) & (m - 1);
              if ((rhs & (g - 1)) == 0) { uint64_t t = ((rhs >> v) * inv) & mgmask; int64_t j = (int64_t)t + 1;
                if (j >= slo && j <= shi) { if (sq_high(x, j) != z) { printf("high inv mismatch x=%llu\n", (unsigned long long)x); return 4; } found = 1; verified++; } } }
          }
          if (found) sqhit++;
        }
        if (!found) { if (TST(z)) { found = 1; cuberep++; } else SETB(z); }
        if (found) break;
        /* advance */
        if (up) R = (R + (R << e)) & mask3; else R = (R - (R << e) + (R << (2 * e))) & mask3;
      }
      if (np > maxpr) maxpr = np; probes += np;
      if (!found) { /* all cubes distinct, none a square: test squares among themselves */
        CLR(); int sq = 0;
        for (int i = 0; i < nspec; i++) { if (TST(special[i])) sq = 1; SETB(special[i]); }
        for (int64_t j = slo; j <= shi && !sq; j++) { uint64_t z = end ? sq_high(x, j) : negsq_low(x, j); if (TST(z)) sq = 1; SETB(z); }
        if (!sq) { longends++; printf("LONG end=%s x=%llu\n", end ? "high" : "low", (unsigned long long)x); fflush(stdout); }
      }
    }
  }
  printf("e=%d m=%llu E=%llu ends=%llu probes=%llu maxprobes=%llu sqhit=%llu verified=%llu cuberep=%llu long=%llu\n", e,
         (unsigned long long)m, (unsigned long long)E, (unsigned long long)ends, (unsigned long long)probes, (unsigned long long)maxpr,
         (unsigned long long)sqhit, (unsigned long long)verified, (unsigned long long)cuberep, (unsigned long long)longends);
  return 0;
}
