/* Referee's own counter for the empirical EXT' ratios at b = 32 (P16 section 7 (3)).
   Written from the definitions in P15 section 1 (not from ext.c or extref.c):
   - band: n with (#base-b digits of n^2) + (#digits of n^3) = b;
   - A_b: n^2(n+1) = b(b-1)/2 mod (b-1);
   - exterior: all digits of n^2, and the cube digits at indices < L and >= 2L (index 0 = units);
   - X^R: labels of R occur exactly twice in the exterior, all others at most once; D = absent labels;
   - S1 = sum over P_1 of #{n in A_b : X^R and A subset of D}, P_1 = {({2a},{2a+1,2c}), ({2c+1},{2c,2a+1}) : a != c};
   - S2 = same over P_2 = {({2a,2c+1},{2a+1,2c}) : a != c}.
   b must be a power of two (digit extraction by shifts). usage: ./c1count k   (b = 2^k) */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
static int K, B, L;
static int ndig(u128 x) { int d = 0; while (x) { d++; x >>= K; } return d; }
static int total(unsigned long long n) { u128 m = n; return ndig(m * m) + ndig(m * m * m); }
int main(int argc, char **argv) {
  K = atoi(argv[1]); B = 1 << K; L = (B + 4) / 5; int half = B / 2;
  /* band: smallest n with total >= B and smallest n with total > B (total is nondecreasing) */
  unsigned long long lo = 1, hi = 1ULL << 40, a, c;
  a = lo; c = hi; while (a < c) { unsigned long long md = a + (c - a) / 2; if (total(md) >= B) c = md; else a = md + 1; }
  unsigned long long start = a;
  a = start; c = hi; while (a < c) { unsigned long long md = a + (c - a) / 2; if (total(md) > B) c = md; else a = md + 1; }
  unsigned long long stop = a;
  unsigned long long M = B - 1, tgt = ((unsigned long long)B * (B - 1) / 2) % M;
  long long nA = 0, cnt1 = 0, cnt2 = 0, nX[3] = {0, 0, 0}, notband = 0;
  int ce[64];
  for (unsigned long long n = start; n < stop; n++) {
    unsigned long long r = n % M;
    if (((r * r) % M) * ((r + 1) % M) % M != tgt) continue;
    nA++;
    u128 sq = (u128)n * n, cu = sq * n;
    int l2 = ndig(sq), l3 = ndig(cu);
    if (l2 + l3 != B) { notband++; continue; }
    for (int i = 0; i < B; i++) ce[i] = 0;
    for (int i = 0; i < l2; i++) { ce[(int)(sq & (B - 1))]++; sq >>= K; }
    for (int i = 0; i < l3; i++) { int dgt = (int)(cu & (B - 1)); cu >>= K; if (i < L || i >= 2 * L) ce[dgt]++; }
    int r2 = 0, bad = 0, d1 = -1, d2 = -1;
    for (int x = 0; x < B; x++) { if (ce[x] > 2) bad = 1; else if (ce[x] == 2) { r2++; if (d1 < 0) d1 = x; else d2 = x; } }
    if (bad || r2 > 2) continue;
    nX[r2]++;
    if (r2 == 1) {
      int x = d1;
      if (x % 2 == 0) { int aa = x / 2; if (ce[2 * aa + 1] == 0) for (int cc = 0; cc < half; cc++) if (cc != aa && ce[2 * cc] == 0) cnt1++; }
      else { int cc = x / 2; if (ce[2 * cc] == 0) for (int aa = 0; aa < half; aa++) if (aa != cc && ce[2 * aa + 1] == 0) cnt1++; }
    } else if (r2 == 2) {
      /* R = {2a, 2c+1}: one even and one odd doubled label, a != c, with 2a+1 and 2c absent */
      int e = (d1 % 2 == 0) ? d1 : d2, o = (d1 % 2 == 0) ? d2 : d1;
      if (e % 2 == 0 && o % 2 == 1) { int aa = e / 2, cc = o / 2; if (aa != cc && ce[2 * aa + 1] == 0 && ce[2 * cc] == 0) cnt2++; }
    }
  }
  printf("b=%d L=%d band=[%llu,%llu) nA=%lld notband=%lld X0=%lld X1=%lld X2=%lld S1count=%lld S2count=%lld\n",
         B, L, start, stop, nA, notband, nX[0], nX[1], nX[2], cnt1, cnt2);
  return 0;
}
