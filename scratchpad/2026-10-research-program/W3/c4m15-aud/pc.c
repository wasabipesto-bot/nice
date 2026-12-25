/* Audit test of Corollary PC (and PC' with mu = 1 at prime b) from the window definition.
   Window (C4-Q §1 with e = 1, L = 2s+1): w(x,y) = floor(n^3 / b^(2s+1)) mod B, n = xB + y,
   prefixes x in [B, bB), columns y in [0, B).  For every pair x < x' = x + d with dB >= 171b:
   c = #{y : w(x,y) = w(x',y)} against
     PC exact form 10 + 12^(1/3)(d/b)^(1/3)B^(1/3) + 33(4.79 sqrt(2bB/(3d)) + 4b/d + 3.4)
     PC rounded    2.29 (d/b)^(1/3)B^(1/3) + 262 sqrt(bB/d) + 123
   and, if b is prime and B >= b^2 (so mu = 1 has p^mu <= B), the largest count in one class mod b against
     PC' first form with mu = 1. Also the window-level fact used in its proof: for every common column,
     ||G(y)/B|| < 1/B with G(y) = (n'^3 - n^3)/(bB^2) (checked exactly in integers).
   Usage: pc b s */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned __int128 u128;
int main(int argc, char **argv) {
  int b = atoi(argv[1]), s = atoi(argv[2]);
  long long B = 1; for (int i = 0; i < s; i++) B *= b;
  long long Nx = (long long)(b - 1) * B; u128 Nm = (u128)b * B * B;
  int prime = 1; for (int q = 2; q * q <= b; q++) if (b % q == 0) prime = 0;
  long long *W = malloc(sizeof(long long) * Nx * B);
  for (long long x = 0; x < Nx; x++) for (long long y = 0; y < B; y++) {
    u128 n = (u128)(x + B) * B + y; u128 c = n * n * n; W[x * B + y] = (long long)((c / Nm) % (u128)B);
  }
  long long pairs = 0, fail = 0, failr = 0, failp = 0, failg = 0, cm = 0; double worst = 0, worstr = 0, worstp = 0;
  long long wx = 0, wd = 0, wc = 0; int *cls = calloc(b, sizeof(int));
  for (long long i = 0; i < Nx; i++) for (long long j = i + 1; j < Nx; j++) {
    long long d = j - i; if ((double)d * B < 171.0 * b) continue; pairs++;
    long long c = 0; for (int r = 0; r < b; r++) cls[r] = 0;
    for (long long y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y]) {
      c++; cls[y % b]++; cm++;
      /* ||G/B|| < 1/B  <=>  G mod B in (-1,1) as a real: G = (n'^3 - n^3)/N, i.e. (n'^3-n^3) mod (N*B) within N of 0 */
      u128 n = (u128)(i + B) * B + y, n2 = (u128)(j + B) * B + y, M = Nm * (u128)B;
      u128 diff = (n2 * n2 * n2 - n * n * n) % M; if (!(diff < Nm || M - diff < Nm)) failg++;
    }
    double dd = (double)d, bb = b, BB = (double)B;
    double ex = 10 + cbrt(12.0) * cbrt(dd / bb) * cbrt(BB) + 33 * (4.79 * sqrt(2 * bb * BB / (3 * dd)) + 4 * bb / dd + 3.4);
    double rd = 2.29 * cbrt(dd / bb) * cbrt(BB) + 262 * sqrt(bb * BB / dd) + 123;
    if (c > ex) fail++; if (c > rd) failr++;
    if (c / ex > worst) { worst = c / ex; wx = i + B; wd = d; wc = c; }
    if (c / rd > worstr) worstr = c / rd;
    if (prime && B >= (long long)b * b) {
      int mxc = 0; for (int r = 0; r < b; r++) if (cls[r] > mxc) mxc = cls[r];
      double pm = b;
      double pp = 18 + 2.29 * cbrt(dd / bb) * cbrt(BB) * pow(pm, -1.0 / 3) * (1 + pm / BB)
                + 33 * (3.92 * sqrt(bb * BB / dd) / pm + 4 * bb / (dd * pm * pm) + 3.4);
      if (mxc > pp) failp++; if (mxc / pp > worstp) worstp = mxc / pp;
    }
  }
  printf("b %d s %d B %lld pairs %lld commoncols %lld | PC exact fails %lld rounded fails %lld | worst c/exact %.4f (x %lld d %lld c %lld) worst c/rounded %.4f | PC'(mu=1) fails %lld worst %.4f | ||G/B||<1/B fails %lld\n",
         b, s, B, pairs, cm, fail, failr, worst, wx, wd, wc, worstr, failp, worstp, failg);
  return 0;
}
