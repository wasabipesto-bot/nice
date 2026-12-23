/* Referee's independent adversarial optimiser for Q3 (squares).
   max over unimodular free factors g_j of |mean_{n in [b^(L-1), b^L)} prod_j g_j(d_j(n^2))|,
   with g_j(d) = e(d^2/b) fixed on S = {L + L/2 - 1, ..., L + L/2 - 2 + s}.
   mode 1: free at every position not in S; 2: free at non-S positions >= L+1; 3: free at non-S positions <= L;
   0: no free factors.  noise=1 replaces the digits of n^2 by iid uniform digits (same shape).
   Coordinate ascent: given the others, the optimal g_j(d) is conj(C_j(d))/|C_j(d)|.
   usage: adv b L s mode restarts seed noise [first S position] */
#include <stdio.h>
#include <stdlib.h>
#include <complex.h>
#include <math.h>
#include <stdint.h>

static uint64_t rs;
static double urand(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return (rs >> 11) * (1.0 / 9007199254740992.0); }

int main(int argc, char **argv) {
  if (argc < 8) { fprintf(stderr, "usage\n"); return 1; }
  int b = atoi(argv[1]), L = atoi(argv[2]), s = atoi(argv[3]), mode = atoi(argv[4]), R = atoi(argv[5]);
  rs = strtoull(argv[6], 0, 10) * 2654435761ULL + 12345; int noise = atoi(argv[7]);
  int W = 2 * L;
  uint64_t lo = 1, hi; for (int i = 0; i < L - 1; i++) lo *= b; hi = lo * b;
  long N = (long)(hi - lo);
  unsigned char *D = malloc((size_t)N * W);
  for (long t = 0; t < N; t++) {
    unsigned __int128 m = (unsigned __int128)(lo + t) * (lo + t);
    for (int j = 0; j < W; j++) { D[t * W + j] = noise ? (unsigned char)(urand() * b) : (unsigned char)(m % b); m /= b; }
  }
  int inS[64] = {0}, isfree[64] = {0}; int s0 = argc > 8 ? atoi(argv[8]) : L + L / 2 - 1;
  for (int i = 0; i < s; i++) inS[s0 + i] = 1;
  for (int j = 0; j < W; j++) if (!inS[j]) {
    if (mode == 1) isfree[j] = 1; else if (mode == 2 && j >= L + 1) isfree[j] = 1; else if (mode == 3 && j <= L) isfree[j] = 1;
  }
  double complex g[64][64], best[64][64]; double bestval = -1; int bestrun = -1;
  double complex *prod = malloc(sizeof(double complex) * N);
  for (int run = 0; run <= R; run++) {
    for (int j = 0; j < W; j++) for (int d = 0; d < b; d++) {
      if (inS[j]) g[j][d] = cexp(2 * M_PI * I * (double)(d * d % b) / b);
      else if (isfree[j] && run > 0) g[j][d] = cexp(2 * M_PI * I * urand());
      else g[j][d] = 1;
    }
    for (long t = 0; t < N; t++) { double complex p = 1; for (int j = 0; j < W; j++) p *= g[j][D[t * W + j]]; prod[t] = p; }
    double val = cabs(0), prev = -1;
    for (int sweep = 0; sweep < 300; sweep++) {
      for (int j = 0; j < W; j++) if (isfree[j]) {
        double complex C[64] = {0};
        for (long t = 0; t < N; t++) { int d = D[t * W + j]; C[d] += prod[t] * conj(g[j][d]); }
        double complex ng[64];
        for (int d = 0; d < b; d++) ng[d] = cabs(C[d]) > 1e-300 ? conj(C[d]) / cabs(C[d]) : g[j][d];
        for (long t = 0; t < N; t++) { int d = D[t * W + j]; prod[t] *= ng[d] * conj(g[j][d]); }
        for (int d = 0; d < b; d++) g[j][d] = ng[d];
      }
      double complex tot = 0; for (long t = 0; t < N; t++) tot += prod[t];
      val = cabs(tot) / N;
      if (val - prev < 1e-13) break; prev = val;
    }
    if (val > bestval) { bestval = val; bestrun = run; for (int j = 0; j < W; j++) for (int d = 0; d < b; d++) best[j][d] = g[j][d]; }
    fprintf(stderr, "run %d: %.6f\n", run, val);
  }
  /* brute-force recomputation from the stored best factors, directly from n^2 or the stored digits */
  double complex tot = 0;
  for (long t = 0; t < N; t++) { double complex p = 1; for (int j = 0; j < W; j++) p *= best[j][D[t * W + j]]; tot += p; }
  printf("b=%d L=%d N=%ld s=%d mode=%d noise=%d restarts=%d best=%.6f recomputed=%.6f bestrun=%d model=%.6f\n",
         b, L, N, s, mode, noise, R, bestval, cabs(tot) / N, bestrun, pow(b, -0.5 * s));
  return 0;
}
