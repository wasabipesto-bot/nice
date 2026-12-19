/* Referee A, PR 100: upper bound of `off` (PROOF.md §2), written from the text.
   stdin, per line-direction: L N cap ntab ; then 64*64 weights w[i][j] (i,j=1..64, upward, scale 1e12)
   ; then ntab costs c[0..ntab-1] (upward, scale 1e12), c[n] >= [sqrt(d n/M) - s]_+.
   For each r=1..cap: max over units v mod r (v=0 when r=1) of
     sum_{i=1..64} sum_{j=+-1..+-64, L j != N i} w[i][|j|] * c[|L j - N i| * gcd(r, i + j v mod r)].
   Output: one line per direction with cap integers (scale 1e24, exact sums of the upward products). */
#include <stdio.h>
#include <stdlib.h>
typedef __int128 i128;
static int gcdi(int a, int b) { while (b) { int t = a % b; a = b; b = t; } return a < 0 ? -a : a; }
static void pr128(i128 x) { char buf[64]; int k = 0; if (x == 0) { putchar('0'); return; }
  while (x > 0) { buf[k++] = '0' + (int)(x % 10); x /= 10; } while (k) putchar(buf[--k]); }
int main(void) {
  int L, N, cap, ntab;
  static long long w[65][65];
  while (scanf("%d %d %d %d", &L, &N, &cap, &ntab) == 4) {
    for (int i = 1; i <= 64; i++) for (int j = 1; j <= 64; j++) if (scanf("%lld", &w[i][j]) != 1) return 2;
    long long *c = malloc(sizeof(long long) * ntab);
    for (int n = 0; n < ntab; n++) if (scanf("%lld", &c[n]) != 1) return 3;
    int *g = malloc(sizeof(int) * (cap + 1));
    for (int r = 1; r <= cap; r++) {
      for (int t = 0; t < r; t++) g[t] = gcdi(r, t);
      i128 best = -1;
      for (int v = 0; v < r; v++) {
        if (g[v] != 1 && r > 1) continue;
        if (r == 1 && v != 0) continue;
        i128 z = 0;
        for (int i = 1; i <= 64; i++) for (int s = -1; s <= 1; s += 2) for (int jj = 1; jj <= 64; jj++) {
          int j = s * jj;
          int delta = L * j - N * i; if (delta == 0) continue; if (delta < 0) delta = -delta;
          long long res = ((long long)i + (long long)j * v) % r; if (res < 0) res += r;
          int G = (r == 1) ? 1 : g[res];
          long long idx = (long long)delta * G;
          if (idx >= ntab) { fprintf(stderr, "index %lld >= %d\n", idx, ntab); return 4; }
          z += (i128)w[i][jj] * c[idx];
        }
        if (z > best) best = z;
      }
      pr128(best); putchar(r == cap ? '\n' : ' ');
    }
    free(c); free(g);
  }
  return 0;
}
