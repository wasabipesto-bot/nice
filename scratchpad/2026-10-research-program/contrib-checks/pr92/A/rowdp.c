/* Referee A, PR 92: maximum weight of a subset of positions {-J..-jmin} U {jmin..J}
   with consecutive gaps >= d and every second gap (span of three consecutive) >= e.
   stdin: J, then x[0..J] (uint64), then K, then K triples d e jmin.
   stdout: one line per triple with the maximum (uint64; exact integer DP). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static uint64_t F[600][601];
int main(void) {
  int J; if (scanf("%d", &J) != 1) return 1;
  uint64_t *x = malloc(sizeof(uint64_t) * (J + 1));
  for (int j = 0; j <= J; j++) if (scanf("%lu", &x[j]) != 1) return 1;
  int K; if (scanf("%d", &K) != 1) return 1;
  int *pos = malloc(sizeof(int) * (2 * J + 2));
  for (int t = 0; t < K; t++) {
    long d, e; int jmin;
    if (scanf("%ld %ld %d", &d, &e, &jmin) != 3) return 1;
    int n = 0;
    if (jmin <= J) {
      for (int j = -J; j <= -jmin; j++) pos[n++] = j;
      for (int j = jmin; j <= J; j++) pos[n++] = j;
    }
    uint64_t best = 0;
    for (int k = 0; k < n; k++) {
      uint64_t xk = x[abs(pos[k])];
      int p = 0, q = 0;
      while (p < k && (long)pos[p] <= (long)pos[k] - d) p++;
      while (q < k && (long)pos[q] <= (long)pos[k] - e) q++;
      F[k][0] = xk;
      for (int c = 1; c <= k; c++) {
        uint64_t v = F[k][c - 1];
        int l = c - 1;
        if (l < p) {
          int cc = q < l ? q : l;
          uint64_t cand = xk + F[l][cc];
          if (cand > v) v = cand;
        }
        F[k][c] = v;
      }
      if (F[k][k] > best) best = F[k][k];
    }
    printf("%lu\n", best);
  }
  return 0;
}
