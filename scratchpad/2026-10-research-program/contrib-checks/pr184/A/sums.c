/* Referee A, PR 184: floating-point tests of (2), (3), (4), (5), (6) at moderate N (b = 10).
   Cube term v*n^3/N^2 reduced exactly mod 1 with 128-bit integers; the rest in double.
   Written from the mathematics of NOTES.md, not from the contributed check.py. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
typedef unsigned __int128 u128;
static unsigned long long rs = 88172645463325252ULL;
static double urand(void){ rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return (rs >> 11) * (1.0/9007199254740992.0); }
static double fr(double x){ return x - floor(x); }
static double complex E(double x){ return cexp(2.0*M_PI*I*fr(x)); }
static long N, B = 10, P0;   /* sums over [P0, N], P0 = N/B */
static double Nd;

static double phase(long n, long v, double r, double th){
  u128 c = (u128)v * (u128)n * (u128)n * (u128)n;
  u128 M = (u128)N * (u128)N;
  double cube = (double)(c % M) / (double)M;
  long q = (long)(((u128)n * n) / (u128)N), rem = (long)(((u128)n * n) % (u128)N);
  return cube + fr(r * (double)q) + r * (double)rem / Nd + fr(th * (double)n);
}

#define K 14
static long pts[K];
static int cmpl(const void *a, const void *b){ long x = *(const long*)a, y = *(const long*)b; return (x > y) - (x < y); }
static void mkpts(void){
  pts[0] = P0; pts[1] = N + 1;
  for (int i = 2; i < K; i++) pts[i] = P0 + (long)(urand() * (double)(N - P0));
  qsort(pts, K, sizeof(long), cmpl);
}
/* max over the subintervals [pts[i], pts[k]) of |sum|/N */
static double scan(long v, double r, double th){
  double complex C[K]; double complex acc = 0; int k = 0;
  for (long n = P0; n <= N; n++){ while (k < K && pts[k] == n){ C[k++] = acc; } acc += E(phase(n, v, r, th)); }
  while (k < K) C[k++] = acc;
  double m = 0;
  for (int i = 0; i < K; i++) for (int j = i + 1; j < K; j++){ double a = cabs(C[j] - C[i]); if (a > m) m = a; }
  return m / Nd;
}
/* (5) and (6) on [P, Q]: returns residual/sqrt(B N/v) of (5) (and the jt-dropped mutant), and max subinterval dual sum/(v Lambda^(1/14)) */
static void dual(long v, double r, double th, long P, long Q, double *res5, double *mut5, double *r6){
  double t = r * Nd / (3.0 * v), beta = th - r * r / (3.0 * v);
  double Ft = -beta * t - v * t * t * t / (Nd * Nd);
  double complex S = 0;
  for (long n = P; n <= Q; n++) S += E(phase(n, v, r, th));
  S -= (E(phase(P, v, r, th)) + E(phase(Q, v, r, th))) / 2.0;
  double fpP = 3.0*v*(double)P*P/(Nd*Nd) + 2.0*r*P/Nd + th, fpQ = 3.0*v*(double)Q*Q/(Nd*Nd) + 2.0*r*Q/Nd + th;
  long j0 = (long)ceil(fpP + 1), j1 = (long)floor(fpQ - 1);
  double complex main = 0, mut = 0, c0 = cexp(2.0*M_PI*I/8.0) / sqrt(2.0);
  double Lam = Nd / ((double)v * v * v), best = 0;
  double complex acc = 0, pre[64]; int np = 0; long step = (j1 - j0 + 1) / 40 + 1;
  for (long j = j0; j <= j1; j++){
    if ((j - j0) % step == 0 && np < 64) pre[np++] = acc;
    double y = Nd * sqrt((j - beta) / (3.0 * v));
    double ph = -2.0 * v * (y / Nd) * (y / Nd) * y + j * t + Ft;
    double lam = 3.0 * v * y / (Nd * Nd);
    main += c0 * E(ph) / sqrt(lam);
    mut += c0 * E(ph - j * t) / sqrt(lam);
    acc += E(ph);
  }
  if (np < 64) pre[np++] = acc;
  for (int i = 0; i < np; i++) for (int k = i + 1; k < np; k++){ double a = cabs(pre[k] - pre[i]); if (a > best) best = a; }
  double nrm = sqrt((double)B * Nd / v);
  *res5 = cabs(S - main) / nrm; *mut5 = cabs(S - mut) / nrm;
  *r6 = (j1 >= j0) ? best / (v * pow(Lam, 1.0/14)) : 0;
}

int main(int argc, char **argv){
  int dodual = atoi(argv[2]);
  N = atol(argv[1]); Nd = (double)N; P0 = N / B;
  double vlo = cbrt(Nd), vhi = pow(Nd, 2.0/3);
  double m4 = 0, m2 = 0, m3 = 0, m5 = 0, mm5 = 0, m6 = 0; int mutbig = 0, ncase5 = 0;
  double sx = 0, sy = 0, sxx = 0, sxy = 0; int nfit = 0;
  for (int iv = 0; iv < 20; iv++){
    long v = (iv < 16) ? (long)ceil(vlo * pow(vhi / vlo, iv / 15.0)) : (long)(vlo + urand() * (vhi - vlo));
    if (v > (long)vhi) v = (long)vhi;
    double rr[5] = {0, v / (double)(B*B), -v / (double)(B*B), (2*urand()-1) * v / (double)(B*B), (2*urand()-1) * v / (double)(B*B)};
    double vmax = 0;
    for (int ir = 0; ir < 5; ir++) for (int it = 0; it < 3; it++){
      double th = it == 0 ? 0 : it == 1 ? 0.5 : urand();
      mkpts();
      double s = scan(v, rr[ir], th);
      double b4 = pow(Nd, -3.0/7) * pow((double)v, 2.0/7), b2 = pow(Nd, -1.0/3) + sqrt((v + fabs(rr[ir])) / Nd);
      if (s / b4 > m4) m4 = s / b4; if (s / b2 > m2) m2 = s / b2; if (s > vmax) vmax = s;
      if (dodual){
        for (int w = 0; w < 3; w++){
          long P = P0, Q = N;
          if (w > 0){ P = P0 + (long)(urand() * (N - P0)); Q = P + (long)(urand() * (N - P)); if (Q <= P) Q = P + 1; }
          double a5, am, a6; dual(v, rr[ir], th, P, Q, &a5, &am, &a6); ncase5++;
          if (a5 > m5) m5 = a5; if (am > mm5) mm5 = am; if (am > a5 + 1) mutbig++; if (a6 > m6) m6 = a6;
        }
      }
    }
    printf("N=%ld v=%ld max|S|/N=%.4e  bound4=%.4e ratio=%.3f\n", N, v, vmax, pow(Nd,-3.0/7)*pow((double)v,2.0/7), vmax/(pow(Nd,-3.0/7)*pow((double)v,2.0/7)));
    double x = log((double)v), y = log(vmax); sx += x; sy += y; sxx += x*x; sxy += x*y; nfit++;
  }
  /* (3): v = 0 */
  for (int ir = 0; ir < 24; ir++){
    double r = pow(10.0, -log10(Nd) + (log10(Nd) * 5.0 / 3.0) * ir / 23.0) * (ir % 2 ? -1 : 1);
    for (int it = 0; it < 3; it++){
      double th = it == 0 ? 0 : it == 1 ? 0.5 : urand();
      mkpts(); double s = scan(0, r, th);
      double b3 = sqrt(fabs(r) / Nd) + 1.0 / sqrt(Nd * fabs(r)); if (b3 > 1) b3 = 1;
      if (s / b3 > m3) m3 = s / b3;
    }
  }
  double slope = (nfit*sxy - sx*sy) / (nfit*sxx - sx*sx);
  printf("SUMMARY N=%ld max ratio (4)=%.3f (2)=%.3f (3)=%.3f | fitted slope of max|S|/N vs log v = %.3f (bound 2/7=%.3f)\n", N, m4, m2, m3, slope, 2.0/7);
  if (dodual) printf("SUMMARY5 N=%ld cases=%d max residual(5)/sqrt(bN/v)=%.3f mutant(no jt) max=%.3f mutant worse by >1 in %d cases | max (6) ratio=%.3f\n", N, ncase5, m5, mm5, mutbig, m6);
  return 0;
}
