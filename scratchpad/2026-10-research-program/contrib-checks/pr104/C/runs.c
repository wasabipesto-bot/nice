/* Referee C (pr104): longest run of pairwise distinct consecutive cube labels Z(k), k in [-K1, K1],
   against (1) of three-residuals §1 (every window of 49m/500 consecutive positions holds two equal labels,
   i.e. the longest distinct run is at most ceil(49m/500) - 1). Input "m x [label]" lines, argv[1] = K1. Own code. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 M, B; static u128 M2, M3, X, Xm2; static u64 Xm1;
static u64 modm(i128 a, u64 m) { i128 r = a % (i128)m; if (r < 0) r += m; return (u64)r; }
static u64 Z(i64 k) {
  i128 kk = k; i128 c = kk * (kk - 1) / 2; u64 cm = modm(c, M);
  i128 r = kk % (i128)M2; if (r < 0) r += (i128)M2; u128 km2 = (u128)r;
  u128 t1 = (Xm2 * km2) % M2; u128 t2 = ((u128)Xm1 * cm) % M;
  u128 N = (X % M3 + (u128)M * t1 + M2 * t2) % M3;
  return (u64)(((u128)B * N) / M3);
}
int main(int argc, char **argv) {
  i64 K1 = atoll(argv[1]); char line[4096];
  i64 *last = NULL; u64 cap = 0;
  while (fgets(line, sizeof line, stdin)) {
    unsigned long long m, x; int off = 0;
    if (sscanf(line, "%llu %llu %n", &m, &x, &off) < 2) continue;
    char *lab = line + off; size_t ln = strlen(lab); if (ln && lab[ln-1] == '\n') lab[ln-1] = 0;
    M = m; B = m + 1; M2 = (u128)m * m; M3 = M2 * m; X = (u128)x * x * x; Xm1 = (u64)(X % m); Xm2 = X % M2;
    if (B + 1 > cap) { free(last); cap = B + 1; last = malloc(cap * sizeof(i64)); }
    for (u64 i = 0; i < cap; i++) last[i] = INT64_MIN;
    i64 start = -K1, best = 0, bestat = -K1;
    for (i64 k = -K1; k <= K1; k++) {
      u64 z = Z(k);
      if (last[z] != INT64_MIN && last[z] >= start) start = last[z] + 1;
      last[z] = k;
      if (k - start + 1 > best) { best = k - start + 1; bestat = start; }
    }
    i64 W = (i64)((49 * (u128)m + 499) / 500);
    printf("%llu %llu longest_distinct_run=%lld at %lld bound=%lld ok=%d ratio=%.5f %s\n", m, x, (long long)best,
           (long long)bestat, (long long)(W - 1), best <= W - 1, (double)best / m, lab);
    fflush(stdout);
  }
  return 0;
}
