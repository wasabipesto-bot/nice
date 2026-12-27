/* pr206 referee B: the mean square of TRANSFER.md (2), per dyadic shell, on a real grid t = (j + xi)/N in [1/2,3/4).
   Usage: ms Rstar N xi nJ Kmax
   J = nJ equal intervals of [1/2,3/4) (w = 1/(4 nJ)); S_J(k) = mean over grid points of J of e(Rstar*(u t^2 + v t^3)).
   Prints per shell K <= |k|_inf < 2K:  Q_K = sum_J Pr(J) sum_k |S_J(k)|^2, the claimed shell bound
   B_K = K(1+log(1/w))/(w^2 R) + K^(8/3)/(w R^2) + K/(w R^(2/3)), their ratio, and the largest single term with
   its J, k, whether t0 = -u/(3v) lies in J, and the distance of the vertex derivative beta*u^2/(3v) to Z.
   Memory: nJ*(2Kmax+1)^2 complex doubles; refused above 1 GB. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <sys/resource.h>
int main(int argc, char **argv) {
  struct rlimit rl = {(rlim_t)2 << 30, (rlim_t)2 << 30}; setrlimit(RLIMIT_DATA, &rl);
  if (argc < 6) return 1;
  long double Rs = strtold(argv[1], 0), N = strtold(argv[2], 0), xi = strtold(argv[3], 0);
  int nJ = atoi(argv[4]), K = atoi(argv[5]), W = 2 * K + 1;
  double mem = (double)nJ * W * W * sizeof(double complex);
  if (mem > 1e9) { fprintf(stderr, "memory bound\n"); return 2; }
  double complex *S = calloc((size_t)nJ * W * W, sizeof(double complex));
  long *cnt = calloc(nJ, sizeof(long));
  double complex *p1 = malloc(W * sizeof(double complex)), *p2 = malloc(W * sizeof(double complex));
  long double w = 0.25L / nJ, beta = Rs / N;
  long j0 = (long)floorl(N / 2 - xi) - 1, j1 = (long)ceill(3 * N / 4 - xi) + 1;
  for (long j = j0; j <= j1; j++) {
    long double t = (j + xi) / N;
    if (t < 0.5L || t >= 0.75L) continue;
    int J = (int)((t - 0.5L) / w); if (J >= nJ) J = nJ - 1;
    long double a = fmodl(Rs * t * t, 1.0L), c = fmodl(Rs * t * t * t, 1.0L);
    double complex z1 = cexp(2 * M_PI * I * (double)a), z2 = cexp(2 * M_PI * I * (double)c);
    p1[K] = 1; p2[K] = 1;
    for (int u = 1; u <= K; u++) { p1[K + u] = p1[K + u - 1] * z1; p1[K - u] = conj(p1[K + u]);
                                   p2[K + u] = p2[K + u - 1] * z2; p2[K - u] = conj(p2[K + u]); }
    double complex *row = S + (size_t)J * W * W;
    for (int u = 0; u < W; u++) for (int v = 0; v < W; v++) row[u * W + v] += p1[u] * p2[v];
    cnt[J]++;
  }
  long tot = 0; for (int J = 0; J < nJ; J++) tot += cnt[J];
  printf("R*=%Lg N=%Lg beta=%Lg w=%Lg nJ=%d points=%ld (Nw=%Lg) Kmax=%d\n", Rs, N, beta, w, nJ, tot, N * w, K);
  for (int K0 = 1; K0 <= K; K0 *= 2) {
    double Q = 0, best = 0; int bJ = 0, bu = 0, bv = 0;
    for (int J = 0; J < nJ; J++) {
      if (!cnt[J]) continue;
      double pr = (double)cnt[J] / tot;
      for (int u = -K; u <= K; u++) for (int v = -K; v <= K; v++) {
        int m = abs(u) > abs(v) ? abs(u) : abs(v);
        if (m < K0 || m >= 2 * K0) continue;
        double complex sj = S[(size_t)J * W * W + (u + K) * W + (v + K)] / cnt[J];
        double term = pr * creal(sj * conj(sj));
        Q += term;
        if (term > best) { best = term; bJ = J; bu = u; bv = v; }
      }
    }
    double Rd = (double)Rs, wd = (double)w, Kd = K0;
    double BK = Kd * (1 + log(1 / wd)) / (wd * wd * Rd) + pow(Kd, 8.0 / 3) / (wd * Rd * Rd) + Kd / (wd * pow(Rd, 2.0 / 3));
    double t0 = bv ? -(double)bu / (3.0 * bv) : -1, lo = 0.5 + bJ * wd;
    double vd = bv ? (double)beta * bu * bu / (3.0 * bv) : 0; vd -= floor(vd); if (vd > 0.5) vd = 1 - vd;
    printf("K=%4d Q_K=%.4e B_K=%.4e ratio=%.4f  max term %.3e at J=[%.4f,%.4f) k=(%d,%d) t0=%.4f in J:%d ||vertex deriv||=%.4f\n",
           K0, Q, BK, Q / BK, best, lo, lo + wd, bu, bv, t0, t0 >= lo && t0 < lo + wd, vd);
  }
  return 0;
}
