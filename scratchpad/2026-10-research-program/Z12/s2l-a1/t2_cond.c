/* S2L-A1 test T2: the conditional complete average (Lemma 10 of the report, the sketch's (36)).
   n = t + b^w m, m mod 2^d: the phase (a2 floor(n^2/b^w) + a3 floor(n^3/b^w))/2^d equals, up to a constant,
   (A m^3 + C m^2 + E m)/2^d with A = a3 b^(2w), C = (a2 + 3 a3 t) b^w, E = 2 a2 t + 3 a3 t^2.
   Claim: for (a2, a3) not both even, every t:  |E_m e(...)| <= 2.2 * 2^(-(d-2w)_+/4).
   Computed two ways for a cross-check at small sizes: from the coefficients, and directly from floor(n^j/b^w).
   Usage: t2_cond b w dmax. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
int main(int argc, char **argv) {
  if (argc < 4) return 1;
  long b = atol(argv[1]); int w = atoi(argv[2]); int dmax = atoi(argv[3]);
  long bw = 1; for (int i = 0; i < w; i++) bw *= b;
  for (int d = 1; d <= dmax; d++) {
    long M = 1L << d;
    double *cs = malloc(M*sizeof(double)), *sn = malloc(M*sizeof(double));
    for (long r = 0; r < M; r++) { cs[r] = cos(2*M_PI*r/M); sn[r] = sin(2*M_PI*r/M); }
    long bwM = bw % M, bw2M = (bw % M) * (bw % M) % M;
    char *seen = calloc(M, 1);
    double best = 0, maxdiff = 0; long ba2 = 0, ba3 = 0, bt = 0;
    for (long t = 0; t < bw; t++) {
      long tm = t % M; if (seen[tm]) continue; seen[tm] = 1;
      for (long a2 = 0; a2 < M; a2++) for (long a3 = 0; a3 < M; a3++) {
        if (((a2 | a3) & 1) == 0) continue;
        long A = a3 * bw2M % M, C = (a2 + 3*a3*tm) % M * bwM % M, E = (2*a2*tm + 3*a3*(tm*tm % M)) % M;
        double re = 0, im = 0;
        for (long m = 0; m < M; m++) { long r = (A*((m*m % M)*m % M) + C*(m*m % M) + E*m) % M; re += cs[r]; im += sn[r]; }
        double s = sqrt(re*re + im*im) / M;
        if (s > best + 1e-12) { best = s; ba2 = a2; ba3 = a3; bt = t; }
        if (d <= 6 && bw <= 40) { /* direct cross-check from the floors */
          double re2 = 0, im2 = 0;
          for (long m = 0; m < M; m++) {
            __int128 n = t + (__int128)bw*m, n2 = n*n, n3 = n2*n;
            long q2 = (long)((n2 / bw) % M), q3 = (long)((n3 / bw) % M);
            long r = (a2*q2 + a3*q3) % M; re2 += cs[r]; im2 += sn[r];
          }
          double s2 = sqrt(re2*re2 + im2*im2) / M; if (fabs(s2 - s) > maxdiff) maxdiff = fabs(s2 - s);
        }
      }
    }
    double bound = 2.2 * pow(2, -fmax(0, d - 2.0*w)/4);
    printf("b %ld w %d d %d  max %.6f at (a2,a3,t)=(%ld,%ld,%ld)  bound %.6f  ratio %.3f %s  floor-check maxdiff %.1e\n",
           b, w, d, best, ba2, ba3, bt, bound, best/bound, best <= bound ? "OK" : "VIOLATED", maxdiff);
    fflush(stdout);
    free(cs); free(sn); free(seen);
  }
  return 0;
}
