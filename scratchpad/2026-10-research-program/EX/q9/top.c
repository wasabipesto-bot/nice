/* Q9 (d): sup over all units a mod q of |X^-1 sum_{U<=n<U+X} e(a n^3/q)| at q = p^s, X = p^(s/2) (top level, q = X^2).
   usage: ./top p s U */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
int main(int argc, char **argv) {
  long p = atol(argv[1]), s = atol(argv[2]), U = atol(argv[3]);
  long q = 1, X = 1; for (int i = 0; i < s; i++) q *= p; for (int i = 0; i < s / 2; i++) X *= p;
  double *c = malloc(sizeof(double) * q), *sn = malloc(sizeof(double) * q);
  long *cube = malloc(sizeof(long) * X);
  for (long k = 0; k < q; k++) { c[k] = cos(2 * M_PI * k / q); sn[k] = sin(2 * M_PI * k / q); }
  for (long i = 0; i < X; i++) { __int128 n = U + i; cube[i] = (long)((n * n % q) * n % q); }
  double mx = 0, sum2 = 0; long amax = 0, cnt = 0, over = 0; double thr = pow((double)X, -0.25);
  for (long a = 1; a < q; a++) {
    if (a % p == 0) continue;
    double re = 0, im = 0;
    for (long i = 0; i < X; i++) { long k = (long)(((__int128)a * cube[i]) % q); re += c[k]; im += sn[k]; }
    double v = sqrt(re * re + im * im) / X; cnt++; sum2 += v * v;
    if (v > mx) { mx = v; amax = a; }
    if (v > thr) over++;
  }
  printf("p=%ld s=%ld q=%ld X=%ld U=%ld units=%ld  max|E|=%.5f at a=%ld  max*sqrt(X)=%.2f  X^-1/4=%.5f  X^-1/2=%.5f  q^-1/3=%.5f  rms*sqrt(X)=%.3f  #(>X^-1/4)=%ld\n",
         p, s, q, X, U, cnt, mx, amax, mx * sqrt((double)X), thr, 1 / sqrt((double)X), pow((double)q, -1.0 / 3), sqrt(sum2 / cnt) * sqrt((double)X), over);
  return 0;
}
