/* Sanity check of the paper's Section 8 (1), (1a) with u = 1, and (3a) at small admissible prime powers.
   For base b: enumerate the whole legal band I_b (n with len(n^2) + len(n^3) = b), count
   |I_b|, |A_b| (n^2(n+1) = b(b-1)/2 mod b-1), the roots with X (all b-L exterior digits distinct),
   per-class X counts, per-label counts of label in D (the unused set) among X roots of I_b,
   and for X roots the statistic sup_theta |b^-1 sum_d g_D(d) e(theta d)| / sqrt(log b / b)
   on a grid of 64b points (g_D = (1_D - p)/(1 - p), p = L/b).
   Usage: xcount b [offset count] (chunk of the band; with -DBASE=b the first argument is ignored)                                                           */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned __int128 u128;
#ifdef BASE
#define B BASE
static int L;
#else
static int B, L;
#endif
static int len(u128 x) { int k = 0; while (x) { x /= B; k++; } return k; }
static int tot(u128 n) { return len(n * n) + len(n * n * n); }
int main(int argc, char **argv) {
#ifndef BASE
  B = atoi(argv[1]);
#endif
  L = (B + 4) / 5;
  u128 lo = 1, hi; for (int i = 0; i < L - 1; i++) lo *= B; hi = lo * B; /* L-digit roots */
  /* band start: least n with tot(n) >= B; band end: least n with tot(n) > B (tot nondecreasing) */
  u128 a = lo, c = hi; while (a < c) { u128 m = a + (c - a) / 2; if (tot(m) >= B) c = m; else a = m + 1; }
  u128 s = a; a = s; c = hi; while (a < c) { u128 m = a + (c - a) / 2; if (tot(m) > B) c = m; else a = m + 1; }
  u128 e = a;
  if (argc > 3) { u128 off = (u128)atoll(argv[2]), cnt = (u128)atoll(argv[3]); s += off; if (s + cnt < e) e = s + cnt; } /* optional chunk: offset count */
  long long nI = 0, nA = 0, xI = 0, xA = 0, xcls[64] = {0}, ncls[64] = {0}, inD[64] = {0};
  double supmax = 0, supsum = 0; int S2 = -1, S3 = -1, lenvar = 0;
  long long target = (long long)B * (B - 1) / 2 % (B - 1);
  for (u128 n = s; n < e; n++) {
    u128 q = n * n, cu = q * n;
    int r = (int)(n % (B - 1));
    int cls = (int)((((long long)r * r) % (B - 1)) * ((r + 1) % (B - 1)) % (B - 1));
    nI++; ncls[r]++; if (cls == target) nA++;
    unsigned long long used = 0; int ok = 1, k = 0;
    int d2[64], d3[96], l2 = 0, l3 = 0;
    u128 t = q; while (t) { d2[l2++] = (int)(t % B); t /= B; }
    t = cu; while (t) { d3[l3++] = (int)(t % B); t /= B; }
    if (S2 < 0) { S2 = l2; S3 = l3; } else if (S2 != l2 || S3 != l3) lenvar = 1;
    for (k = 0; k < l2 && ok; k++) { unsigned long long bit = 1ULL << d2[k]; if (used & bit) ok = 0; used |= bit; }
    for (k = 0; k < l3 && ok; k++) { if (k >= L && k < 2 * L) continue; unsigned long long bit = 1ULL << d3[k]; if (used & bit) ok = 0; used |= bit; }
    if (!ok) continue;
    xI++; xcls[r]++; if (cls == target) xA++;
    double p = (double)L / B, best = 0;
    for (int dd = 0; dd < B; dd++) if (!(used >> dd & 1)) inD[dd]++;
    for (int j = 0; j < 64 * B; j++) {
      double th = (double)j / (64.0 * B), re = 0, im = 0;
      for (int dd = 0; dd < B; dd++) { double gd = ((!(used >> dd & 1)) - p) / (1 - p); re += gd * cos(2 * M_PI * th * dd); im += gd * sin(2 * M_PI * th * dd); }
      double v = sqrt(re * re + im * im) / B; if (v > best) best = v;
    }
    best /= sqrt(log((double)B) / B); supsum += best; if (best > supmax) supmax = best;
  }
  double lm = lgamma(B + 1.0) - lgamma(L + 1.0) - (B - L) * log((double)B), model = exp(lm);
  printf("b=%d L=%d S2=%d S3=%d lengths_constant=%d |I_b|=%lld |A_b|=%lld\n", B, L, S2, S3, !lenvar, nI, nA);
  printf("  model (b)_(b-L)/b^(b-L)=%.4e  X on I_b: %lld (expected %.1f, ratio %.3f)  X on A_b: %lld (expected %.2f, ratio %.3f)\n",
         model, xI, model * nI, xI / (model * nI), xA, model * nA, nA ? xA / (model * nA) : 0.0);
  double rmin = 1e9, rmax = 0;
  for (int r = 0; r < B - 1; r++) { double ex = model * ncls[r], rr = xcls[r] / ex; if (rr < rmin) rmin = rr; if (rr > rmax) rmax = rr; }
  printf("  per-class ratio X/model over the %d classes mod b-1: min %.3f max %.3f (expected per class %.1f)\n", B - 1, rmin, rmax, model * nI / (B - 1));
  if (xI) {
    double imin = 1e9, imax = 0; for (int dd = 0; dd < B; dd++) { double rr = inD[dd] / (xI * (double)L / B); if (rr < imin) imin = rr; if (rr > imax) imax = rr; }
    printf("  Pr(label in D | X)/(L/b) over labels: min %.3f max %.3f;  (3a) statistic sup/sqrt(log b/b): mean %.3f max %.3f\n", imin, imax, supsum / xI, supmax);
  }
  return 0;
}
