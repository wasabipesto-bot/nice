/* Referee B, PR 112: exhaustive enumeration of I_b = [lo, hi) for small b (own code).
 * For each n: base-b digits of n^2 and n^3 (all of them, leading digits included; total must be b),
 * class r = n mod (b-1). Per class: histograms of the count of output digits in several label intervals,
 * and the number of n meeting a three-part balanced partition exactly.
 * usage: enum b lo hi   (decimal, hi exclusive; requires hi^3 < 2^128, b^12 < 2^64)
 * output: lines "H r iv t count" and "P3 r hits" and "N r size". */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
#define NIV 5
static long long hist[64][NIV][80];
static long long p3[64], nclass[64];
int main(int argc, char **argv) {
  if (argc < 4) return 2;
  int b = atoi(argv[1]);
  unsigned long long lo = strtoull(argv[2], 0, 10), hi = strtoull(argv[3], 0, 10);
  if (b < 3 || b > 60) return 2;
  int h = b / 2, c = (b - h) / 2, q4 = b / 4;
  int ivlo[NIV] = {0, c, b - h, 0, 0};
  int ivhi[NIV] = {h, c + h, b, b - h, q4}; /* iv3 = [0, ceil(b/2)) ; iv4 = [0, floor(b/4)) */
  int a3 = b / 3, c3 = (2 * b) / 3;           /* parts [0,a3) [a3,c3) [c3,b) */
  unsigned long long P = 1; int pe = 0;
  while (pe < 12) { P *= (unsigned long long)b; pe++; }
  unsigned char lab[64][NIV];
  for (int d = 0; d < b; d++) for (int k = 0; k < NIV; k++) lab[d][k] = (d >= ivlo[k] && d < ivhi[k]);
  int bad = 0;
  for (unsigned long long n = lo; n < hi; n++) {
    int cnt[NIV] = {0, 0, 0, 0, 0}, pc[3] = {0, 0, 0}, len = 0;
    int digs[128];
    u128 sq = (u128)n * n, cu = sq * n;
    /* square */
    u128 m = sq;
    while (m) { unsigned long long low; if (m >> 64) { low = (unsigned long long)(m % P); m /= P;
        for (int j = 0; j < 12; j++) { digs[len++] = (int)(low % b); low /= b; } }
      else { unsigned long long x = (unsigned long long)m; while (x) { digs[len++] = (int)(x % b); x /= b; } m = 0; } }
    m = cu;
    while (m) { unsigned long long low; if (m >> 64) { low = (unsigned long long)(m % P); m /= P;
        for (int j = 0; j < 12; j++) { digs[len++] = (int)(low % b); low /= b; } }
      else { unsigned long long x = (unsigned long long)m; while (x) { digs[len++] = (int)(x % b); x /= b; } m = 0; } }
    if (len != b) { bad++; continue; }
    for (int i = 0; i < len; i++) { int d = digs[i];
      for (int k = 0; k < NIV; k++) cnt[k] += lab[d][k];
      pc[(d < a3) ? 0 : (d < c3 ? 1 : 2)]++; }
    int r = (int)(n % (unsigned long long)(b - 1));
    nclass[r]++;
    for (int k = 0; k < NIV; k++) hist[r][k][cnt[k]]++;
    if (pc[0] == a3 && pc[1] == c3 - a3 && pc[2] == b - c3) p3[r]++;
  }
  printf("B %d lo %llu hi %llu bad %d ivs", b, lo, hi, bad);
  for (int k = 0; k < NIV; k++) printf(" [%d,%d)", ivlo[k], ivhi[k]);
  printf(" parts %d %d %d\n", a3, c3 - a3, b - c3);
  for (int r = 0; r < b - 1; r++) {
    printf("N %d %lld\nP3 %d %lld\n", r, nclass[r], r, p3[r]);
    for (int k = 0; k < NIV; k++) for (int t = 0; t <= b; t++) if (hist[r][k][t]) printf("H %d %d %d %lld\n", r, k, t, hist[r][k][t]);
  }
  return bad ? 1 : 0;
}
