/* Referee test of Theorem A / Corollary A' of EX/Q-SQUARES.md as an explicit inequality.
   usage: thmA b L q0 a R pattern p
   pattern: 2L characters, character j = position j of n^2: 'S' flat e(d^2/b), 'F' free unimodular, '.' factor 1.
   n runs over {n in [b^(L-1), b^L) : n = a mod q0}.  Free factors maximised by coordinate ascent (R random restarts
   plus the trivial start).  Prints the best |E| found and the right side of Theorem A (k0 = 0) or Corollary A'
   (k0 = 1 + highest free position below the lowest S/top-free position), with the hypotheses checked.
   With k0 = 0 it also checks Steps 2-3 (|w - omega| < 1 at interior m, omega <= omega*) and the Step 5 bound
   |sum_{m<Y} Phi| <= (b-1) sum_{j<D} Pi_j at 2000 random Y for the final factors. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <complex.h>
#include <math.h>
#include <stdint.h>
static uint64_t rs = 88172645463325252ULL;
static double urand(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return (rs >> 11) * (1.0 / 9007199254740992.0); }
int main(int argc, char **argv) {
  int b = atoi(argv[1]), L = atoi(argv[2]); long q0 = atol(argv[3]), a = atol(argv[4]); int R = atoi(argv[5]);
  const char *pat = argv[6]; int W = 2 * L; if ((int)strlen(pat) != W) { fprintf(stderr, "pattern length\n"); return 1; }
  uint64_t lo = 1; for (int i = 0; i < L - 1; i++) lo *= b; uint64_t hi = lo * b;
  int p = atoi(argv[7]);
  int k0 = 0; for (int j = 0; j < p; j++) if (pat[j] != '.') k0 = j + 1;
  for (int j = k0; j < p; j++) if (pat[j] != '.') { fprintf(stderr, "bad pattern\n"); return 1; }
  long N = 0; long *ns = NULL; long cap = (long)((hi - lo) / q0 + 2); ns = malloc(sizeof(long) * cap);
  uint64_t n0 = lo + ((a - (long)(lo % q0)) % q0 + q0) % q0;
  for (uint64_t n = n0; n < hi; n += q0) ns[N++] = (long)n;
  unsigned char *D = malloc((size_t)N * W);
  for (long t = 0; t < N; t++) { unsigned __int128 m = (unsigned __int128)ns[t] * ns[t];
    for (int j = 0; j < W; j++) { D[t * W + j] = (unsigned char)(m % b); m /= b; } }
  double complex g[64][64], best[64][64]; double bestval = -1;
  double complex *prod = malloc(sizeof(double complex) * N);
  for (int run = 0; run <= R; run++) {
    for (int j = 0; j < W; j++) for (int d = 0; d < b; d++)
      g[j][d] = pat[j] == 'S' ? cexp(2 * M_PI * I * (double)(d * d % b) / b) : (pat[j] == 'F' && run > 0 ? cexp(2 * M_PI * I * urand()) : 1);
    for (long t = 0; t < N; t++) { double complex q = 1; for (int j = 0; j < W; j++) q *= g[j][D[t * W + j]]; prod[t] = q; }
    double val = 0, prev = -1;
    for (int sw = 0; sw < 300; sw++) {
      for (int j = 0; j < W; j++) if (pat[j] == 'F') {
        double complex C[64] = {0};
        for (long t = 0; t < N; t++) { int d = D[t * W + j]; C[d] += prod[t] * conj(g[j][d]); }
        double complex ng[64]; for (int d = 0; d < b; d++) ng[d] = cabs(C[d]) > 1e-300 ? conj(C[d]) / cabs(C[d]) : g[j][d];
        for (long t = 0; t < N; t++) { int d = D[t * W + j]; prod[t] *= ng[d] * conj(g[j][d]); }
        for (int d = 0; d < b; d++) g[j][d] = ng[d];
      }
      double complex tot = 0; for (long t = 0; t < N; t++) tot += prod[t]; val = cabs(tot) / N;
      if (val - prev < 1e-14) break; prev = val;
    }
    if (val > bestval) { bestval = val; memcpy(best, g, sizeof g); }
  }
  double complex tot = 0; for (long t = 0; t < N; t++) { double complex q = 1; for (int j = 0; j < W; j++) q *= best[j][D[t * W + j]]; tot += q; }
  double lhs = cabs(tot) / N;
  int nS = 0; double gam = 0; for (int j = 0; j < W; j++) if (pat[j] == 'S') { nS++; double complex mu = 0; for (int d = 0; d < b; d++) mu += best[j][d]; if (cabs(mu) / b > gam) gam = cabs(mu) / b; }
  double qq = (double)q0 * pow(b, k0);
  int hyp = (2 * qq * pow(b, L) <= pow(b, p) * (1 + 1e-12)) && (pow(b, p) <= pow(b, 2 * L - 3) * (1 + 1e-12)) && (q0 <= pow(b, L) / 6) && (b * gam > 1) && (gam >= pow(b, -0.5) * (1 - 1e-12)) && L >= 3 && b >= 3;
  double t1 = 4 * b * (sqrt(b) + 1) * pow(gam, nS), t2 = 2 * qq * pow(b, L - p), t3 = 6 * qq * pow(b, -L), t4 = 4 * pow(b, p + 1 - 2 * L);
  double rhs = t1 + t2 + t3 + t4;
  printf("b=%d L=%d q0=%ld a=%ld p=%d k0=%d |S|=%d gamma=%.6f N=%ld pattern=%s\n  best|E|=%.6g  RHS=%.6g (%.4g+%.4g+%.3g+%.3g) hyp=%s  %s\n",
         b, L, q0, a, p, k0, nS, gam, N, pat, lhs, rhs, t1, t2, t3, t4, hyp ? "ok" : "FAIL", hyp ? (lhs <= rhs ? "holds" : "VIOLATED") : "-");
  if (k0 == 0) {
    /* Steps 2-3 */
    double B = pow(b, p); long Dd = W - p; long nm = 0; double maxdev = 0, maxratio = 0; double omstar = pow(b, p - L + 1) / q0;
    long mlo = (long)(((unsigned __int128)ns[0] * ns[0]) / (unsigned __int128)(uint64_t)B), mhi = (long)(((unsigned __int128)ns[N - 1] * ns[N - 1]) / (unsigned __int128)(uint64_t)B);
    long *w = calloc(mhi - mlo + 1, sizeof(long));
    for (long t = 0; t < N; t++) w[(long)(((unsigned __int128)ns[t] * ns[t]) / (unsigned __int128)(uint64_t)B) - mlo]++;
    int stepbad = 0; for (long m = mlo; m <= mhi; m++) if (w[m - mlo] == 0) stepbad = 1;
    for (long m = mlo + 1; m < mhi; m++) { long double om = (sqrtl((long double)(m + 1) * B) - sqrtl((long double)m * B)) / q0; double dv = fabs((double)(w[m - mlo] - om)); if (dv > maxdev) maxdev = dv; if (om / omstar > maxratio) maxratio = om / omstar; nm++; }
    printf("  steps: every m in [m0,m1] hit=%s; interior m=%ld max|w-omega|=%.6f (<1?) max omega/omega*=%.4f (<=1?)\n", stepbad ? "NO" : "yes", nm, maxdev, maxratio);
    /* Step 5 for the final factors */
    double Pi[64]; double sumPi = 0; for (int j = 0; j < Dd; j++) { double pr = pow(b, j); for (int i = 0; i < j; i++) { double complex mu = 0; for (int d = 0; d < b; d++) mu += best[p + i][d]; pr *= cabs(mu) / b; } Pi[j] = pr; sumPi += pr; }
    double worst = 0; long bD = (long)pow(b, Dd);
    for (int it = 0; it < 2000; it++) { long Y = (long)(urand() * bD); if (it == 0) Y = bD - 1; double complex s = 0;
      for (long m = 0; m < Y; m++) { long x = m; double complex q = 1; for (int i = 0; i < Dd; i++) { q *= best[p + i][x % b]; x /= b; } s += q; }
      double r = cabs(s) / ((b - 1) * sumPi); if (r > worst) worst = r; if (bD > 20000 && it >= 40) break; }
    printf("  step5: max |sum_{m<Y} Phi| / ((b-1) sum Pi_j) = %.4f (<=1?)\n", worst);
  }
  return 0;
}
