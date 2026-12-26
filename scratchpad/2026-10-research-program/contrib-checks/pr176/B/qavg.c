/* Referee B, PR 176: exact averages of e(sum_{j in S} c_j d_{L+j}(n^3)^2 / b) over A_b and over each class
   mod b-1 of I_b, EXHAUSTIVE over all S subset [0,L) and all unit vectors c on S, from our definitions:
   L = ceil(b/5); I_b = {n : len(n^2) + len(n^3) = b}; A_b = {n in I_b : n^2(n+1) = b(b-1)/2 mod b-1}.
   Method: histogram of the vector (d_{L+j}(n^3)^2 mod b)_j over square residues, then a separable transform
   to frequency vectors c in F^L, F = {0} u units mod b.  Output per mask S: max |avg| over unit vectors,
   its argmax, rms over unit vectors, max over constant vectors, value at c = 1.
   usage: qavg b [memlimit_MB] */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <complex.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
static int b, L, Q, A;
static int res[64], sqidx[64], F[64];
static double complex W[64][64]; /* W[c][q] = e(F[c]*res[q]/b) */
static int len128(u128 x) { int k = 0; while (x) { x /= (u128)b; k++; } return k; }
static int lensum(u64 n) { u128 x = (u128)n * n; return len128(x) + len128(x * n); }
static u64 firstge(u64 lo, u64 hi, int t) { /* first n in [lo,hi] with lensum >= t, hi+1 if none */
  u64 a = lo, z = hi + 1;
  while (a < z) { u64 m = a + (z - a) / 2; if (lensum(m) >= t) z = m; else a = m + 1; }
  return a;
}
static int gcd(int x, int y) { while (y) { int t = x % y; x = y; y = t; } return x; }
/* transform axis k from size Q to size A */
static void taxis(const double complex *in, double complex *out, const int *dims, int k) {
  long inner = 1, outer = 1; for (int j = 0; j < k; j++) inner *= dims[j];
  for (int j = k + 1; j < L; j++) outer *= dims[j];
  for (long o = 0; o < outer; o++) for (int c = 0; c < A; c++) {
    double complex *op = out + (o * A + c) * inner; for (long i = 0; i < inner; i++) op[i] = 0;
    for (int q = 0; q < Q; q++) { const double complex *ip = in + (o * Q + q) * inner; double complex w = W[c][q];
      for (long i = 0; i < inner; i++) op[i] += ip[i] * w; }
  }
}
typedef struct { double mx, s2, cmx, one; long arg; long nvec; } MS;
static void run(const unsigned *H, long cnt, const char *label, long memMB) {
  long QL = 1; for (int j = 0; j < L; j++) QL *= Q;
  int L2 = 0; /* number of high axes transformed in stage 1 */
  for (int l2 = L; l2 >= 0; l2--) { double sz = 16.0 * pow(Q, L - l2) * pow(A, l2); if (sz * 2 <= memMB * 1e6) { L2 = l2; break; } }
  int L1 = L - L2;
  long big = (long)(pow(Q, L1) * pow(A, L2) + 0.5); if (big < QL) big = QL;
  double complex *b1 = malloc(sizeof(double complex) * big), *b2 = malloc(sizeof(double complex) * big);
  for (long i = 0; i < QL; i++) b1[i] = H[i];
  int dims[16]; for (int j = 0; j < L; j++) dims[j] = Q;
  for (int k = L1; k < L; k++) { taxis(b1, b2, dims, k); dims[k] = A; double complex *t = b1; b1 = b2; b2 = t; }
  long QL1 = 1, AL1 = 1, AL2 = 1; for (int j = 0; j < L1; j++) { QL1 *= Q; AL1 *= A; } for (int j = 0; j < L2; j++) AL2 *= A;
  long sm = AL1 > QL1 ? AL1 : QL1; sm = sm * 1; /* buffers for stage 2 sized by max intermediate */
  long smax = 1; { long s = QL1; for (int k = 0; k < L1; k++) { s = s / Q * A; if (s > smax) smax = s; } if (QL1 > smax) smax = QL1; }
  double complex *s1 = malloc(sizeof(double complex) * smax), *s2 = malloc(sizeof(double complex) * smax);
  int nm = 1 << L; MS *ms = calloc(nm, sizeof(MS)); for (int m = 0; m < nm; m++) ms[m].one = -1;
  int *mlow = malloc(sizeof(int) * AL1), *clow = malloc(sizeof(int) * AL1), *olow = malloc(sizeof(int) * AL1);
  for (long x = 0; x < AL1; x++) { long y = x; int m = 0, cv = -1, cs = 1, on = 1;
    for (int j = 0; j < L1; j++) { int d = y % A; y /= A; if (d) { m |= 1 << j; if (cv < 0) cv = d; else if (cv != d) cs = 0; if (d != 1) on = 0; } }
    mlow[x] = m; clow[x] = cs ? cv : -2; olow[x] = on; }
  for (long h = 0; h < AL2; h++) {
    long y = h; int mh = 0, cv = -1, cs = 1, on = 1;
    for (int j = 0; j < L2; j++) { int d = y % A; y /= A; if (d) { mh |= 1 << (L1 + j); if (cv < 0) cv = d; else if (cv != d) cs = 0; if (d != 1) on = 0; } }
    memcpy(s1, b1 + h * QL1, sizeof(double complex) * QL1);
    int d2[16]; for (int j = 0; j < L1; j++) d2[j] = Q;
    int sL = L; L = L1; /* taxis uses L for the number of axes */
    for (int k = 0; k < L1; k++) { taxis(s1, s2, d2, k); d2[k] = A; double complex *t = s1; s1 = s2; s2 = t; }
    L = sL;
    for (long x = 0; x < AL1; x++) {
      int m = mlow[x] | mh; double v = cabs(s1[x]) / (double)cnt; MS *p = &ms[m];
      p->nvec++; p->s2 += v * v; if (v > p->mx) { p->mx = v; p->arg = h * AL1 + x; }
      int c1 = clow[x];
      int cst = cs && c1 != -2 && (cv < 0 || c1 < 0 || cv == c1);
      if (cst && v > p->cmx) p->cmx = v;
      if (on && olow[x]) p->one = v;
    }
  }
  printf("# %s b=%d L=%d count=%ld count^-1/2=%.4e L1=%d L2=%d\n", label, b, L, cnt, 1 / sqrt((double)cnt), L1, L2);
  printf("# mask |S| maxabs argmax(c_0..c_{L-1}) rms_over_units maxconst at_c1 prodGauss_at_argmax\n");
  for (int m = 1; m < nm; m++) { MS *p = &ms[m]; int sz = __builtin_popcount(m);
    long a = p->arg; int cv[16]; for (int j = 0; j < L; j++) { cv[j] = F[a % A]; a /= A; }
    double pg = 1; for (int j = 0; j < L; j++) if (m >> j & 1) { double complex g = 0; for (int d = 0; d < b; d++) g += cexp(2 * M_PI * I * (double)((long)cv[j] * d * d % b) / b); pg *= cabs(g) / b; }
    printf("%d %d %.4e (", m, sz, p->mx); for (int j = 0; j < L; j++) printf("%d%s", cv[j], j < L - 1 ? "," : ")");
    printf(" %.4e %.4e %.4e %.4e\n", sqrt(p->s2 / p->nvec), p->cmx, p->one, pg); }
  fflush(stdout);
  free(b1); free(b2); free(s1); free(s2); free(ms); free(mlow); free(clow); free(olow);
}
int main(int argc, char **argv) {
  b = atoi(argv[1]); long memMB = argc > 2 ? atol(argv[2]) : 600; L = (b + 4) / 5;
  int seen[64] = {0}; Q = 0; for (int d = 0; d < b; d++) { int r = d * d % b; if (!seen[r]) { seen[r] = 1; res[Q++] = r; } }
  for (int d = 0; d < b; d++) { int r = d * d % b; for (int q = 0; q < Q; q++) if (res[q] == r) sqidx[d] = q; }
  A = 0; F[A++] = 0; for (int c = 1; c < b; c++) if (gcd(c, b) == 1) F[A++] = c;
  for (int c = 0; c < A; c++) for (int q = 0; q < Q; q++) W[c][q] = cexp(2 * M_PI * I * (double)((long)F[c] * res[q] % b) / b);
  u64 bL = 1, bL1 = 1; for (int j = 0; j < L; j++) bL *= b; bL1 = bL / b;
  u64 lo = firstge(bL1, bL - 1, b), hi = firstge(bL1, bL - 1, b + 1); /* I_b = [lo, hi) */
  int M = b - 1; long tgt = ((long)b * (b - 1) / 2) % M;
  printf("# b=%d L=%d Q=%d A=%d I_b=[%llu,%llu) |I_b|=%llu b^L/|I_b|=%.3f\n", b, L, Q, A, lo, hi, hi - lo, (double)bL / (double)(hi - lo));
  /* sanity: lengths constant on I_b and the n-digit count is L */
  if (hi > lo) { u128 x = (u128)lo * lo; int a2 = len128(x), a3 = len128(x * lo); x = (u128)(hi - 1) * (hi - 1);
    printf("# len(n^2),len(n^3) at lo: %d %d ; at hi-1: %d %d ; len(n)=%d\n", a2, a3, len128(x), len128(x * (hi - 1)), len128(lo)); }
  int allc = argc > 3; int ncl = 0, cls[64]; for (int a = 0; a < M; a++) { long t = (long)a * a % M * ((a + 1) % M) % M; if (allc || t == tgt) cls[ncl++] = a; }
  printf("# classes mod %d:", M); for (int i = 0; i < ncl; i++) printf(" %d", cls[i]); printf("\n");
  if (!ncl || hi <= lo) { printf("# A_b empty\n"); return 0; }
  long QL = 1; for (int j = 0; j < L; j++) QL *= Q;
  unsigned *Ht = calloc(QL, sizeof(unsigned)), *Hc = calloc(QL, sizeof(unsigned)); long ct = 0;
  long *cc = calloc(ncl, sizeof(long));
  for (int pass = 0; pass <= ncl; pass++) {
    if (pass < ncl) { memset(Hc, 0, QL * sizeof(unsigned)); long c = 0; int a = cls[pass];
      u64 n0 = lo + ((a - (long)(lo % M)) % M + M) % M;
      for (u64 n = n0; n < hi; n += M) { u128 x = (u128)n * n * n; u64 r = (u64)((x / bL) % bL); long idx = 0, pw = 1;
        for (int j = 0; j < L; j++) { idx += sqidx[r % b] * pw; pw *= Q; r /= b; } Hc[idx]++; Ht[idx]++; c++; }
      cc[pass] = c; ct += c; char lab[64]; snprintf(lab, 64, "class %d mod %d", a, M);
      if (c) run(Hc, c, lab, memMB);
    } else run(Ht, ct, "A_b", memMB);
  }
  return 0;
}
