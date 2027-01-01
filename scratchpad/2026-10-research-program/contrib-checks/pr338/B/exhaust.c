/* Referee B, pull request 338: exact minimum over all k-subsets U of {0..b-1} (b <= 62) of the number of
   masks disjoint from U.  Input on stdin: b k n, then n masks (decimal).  Output: min and one minimiser. */
#include <stdio.h>
#include <stdlib.h>
int main(void) {
  int b, k, n; if (scanf("%d %d %d", &b, &k, &n) != 3 || b > 62 || n > 2000000) return 2;
  unsigned long long *m = malloc(sizeof *m * (n ? n : 1));
  for (int i = 0; i < n; i++) if (scanf("%llu", &m[i]) != 1) return 2;
  unsigned long long U = (1ULL << k) - 1, lim = 1ULL << b, bestU = U; long best = n + 1, subsets = 0;
  while (U < lim) {
    long c = 0;
    for (int i = 0; i < n && c < best; i++) c += (m[i] & U) == 0;
    if (c < best) { best = c; bestU = U; }
    subsets++;
    unsigned long long t = U & -U, r = U + t; U = (((r ^ U) >> 2) / t) | r;   /* Gosper */
  }
  printf("min %ld subsets %ld U", best, subsets);
  for (int d = 0; d < b; d++) if (bestU >> d & 1) printf(" %d", d);
  printf("\n"); return 0;
}
