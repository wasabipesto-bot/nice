/* Turn 2 tests. Part 43: the advisor's prediction (43): max over jointly primitive (u,v) mod 256 of
   (1/2) sum_{eps=0,1} |(1/256) sum_{n<512, n=eps mod 2} e((u n^2 + v n^3)/512)|, predicted cos(pi/16)/(4 sqrt 2).
   Part 37: the complete cubic bound (37) at M = 2^d: max over A, C mod M with min(v2 A, v2 C) = 0 and all E of
   |E_m e((A m^3 + C m^2 + E m)/M)|, printed with M^(1/5), M^(1/4), M^(1/3) times it.
   Part 36: the conditional complete average (35)/(36) at b = 2*ell, n = t + b^w m, m mod 2^d, all t mod b^w,
   all jointly primitive (a2, a3) mod 2^d: max modulus versus 2^(-(d-2w)/5). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
int main(int argc, char **argv) {
  if (argc < 2) return 1;
  if (argv[1][0] == '4') {
    const int M = 512; double best = -1; int bu = 0, bv = 0;
    double cs[512], sn[512];
    for (int k = 0; k < M; k++) { cs[k] = cos(2*M_PI*k/M); sn[k] = sin(2*M_PI*k/M); }
    for (int u = 0; u < 256; u++) for (int v = 0; v < 256; v++) {
      if (((u | v) & 1) == 0) continue;
      double c = 0;
      for (int eps = 0; eps < 2; eps++) {
        double re = 0, im = 0;
        for (long n = eps; n < M; n += 2) { long k = (u*(n*n % M) + v*(n*n*n % M)) % M; re += cs[k]; im += sn[k]; }
        c += sqrt(re*re + im*im) / 512.0;
      }
      if (c > best + 1e-12) { best = c; bu = u; bv = v; }
    }
    printf("max %.9f at (u,v)=(%d,%d); prediction %.9f; diff %.2e\n", best, bu, bv, cos(M_PI/16)/(4*sqrt(2)), fabs(best - cos(M_PI/16)/(4*sqrt(2))));
  } else if (argv[1][0] == '3' && argv[1][1] == '7') {
    int dmax = atoi(argv[2]);
    for (int d = 1; d <= dmax; d++) {
      long M = 1L << d; double best = 0; long bA = 0, bC = 0, bE = 0;
      for (long A = 0; A < M; A++) for (long C = 0; C < M; C++) {
        if ((A & 1) == 0 && (C & 1) == 0) continue;
        for (long E = 0; E < M; E++) {
          double re = 0, im = 0;
          for (long m = 0; m < M; m++) { long k = (A*((m*m % M)*m % M) + C*(m*m % M) + E*m) % M; re += cos(2*M_PI*k/M); im += sin(2*M_PI*k/M); }
          double s = sqrt(re*re + im*im) / M;
          if (s > best + 1e-12) { best = s; bA = A; bC = C; bE = E; }
        }
      }
      printf("d %2d max %.6f (A,C,E)=(%ld,%ld,%ld)  x M^(1/5) %.4f  x M^(1/4) %.4f  x M^(1/3) %.4f\n", d, best, bA, bC, bE,
             best*pow(M, 0.2), best*pow(M, 0.25), best*pow(M, 1.0/3));
    }
  } else if (argv[1][0] == '3' && argv[1][1] == '6') {
    long b = atol(argv[2]); int w = atoi(argv[3]); int dmax = atoi(argv[4]);
    long bw = 1; for (int i = 0; i < w; i++) bw *= b;
    for (int d = 1; d <= dmax; d++) {
      long M = 1L << d; double best = 0;
      for (long a2 = 0; a2 < M; a2++) for (long a3 = 0; a3 < M; a3++) {
        if ((a2 & 1) == 0 && (a3 & 1) == 0) continue;
        for (long t = 0; t < bw; t++) {
          double re = 0, im = 0;
          for (long m = 0; m < M; m++) {
            __int128 n = t + (__int128)bw*m; __int128 n2 = n*n, n3 = n2*n;
            long q2 = (long)((n2 / bw) % M), q3 = (long)((n3 / bw) % M);
            long k = (a2*q2 + a3*q3) % M; re += cos(2*M_PI*k/M); im += sin(2*M_PI*k/M);
          }
          double s = sqrt(re*re + im*im) / M; if (s > best) best = s;
        }
      }
      printf("b %ld w %d d %2d max %.6f  bound 2^(-(d-2w)_+/5) %.6f  ratio %.3f\n", b, w, d, best,
             pow(2, -fmax(0, d - 2.0*w)/5), best/pow(2, -fmax(0, d - 2.0*w)/5));
    }
  }
  return 0;
}
