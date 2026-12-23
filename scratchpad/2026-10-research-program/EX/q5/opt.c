/* Q5 optimiser: alternating maximisation of
     V = | mean_n prod_{i in S} e(c_i d_{L+i}(n^3)^2/b) * prod_{j free} f_j(digit_j(n)) |,  |f_j| <= 1.
   usage: opt data.bin kmin kmax restrictions nrestart maxsweeps modes seed [dumpprefix]
     restrictions: string of letters a (all), c (cube), e (exterior)
     modes: string of letters r (real), u (C1: i.i.d. uniform digits, same M), p (C2: S columns permuted jointly)
   Output lines (stdout):
     RUN b k restr mode cfg restart sweeps value S=... c=...
     CELL b k restr mode max M0
     BEST ... per-position non-constancy of the best real run (1 - |mean_d f_j(d)|)
   Given the others, the optimal f_j is conj(T_j)/|T_j| with T_j(d) = sum_{n: digit_j(n)=d} prod_{k != j} g_k; the
   value after that update is sum_d |T_j(d)| / M, so V is nondecreasing along the sweeps. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <complex.h>
typedef double complex cplx;
static int B, L, L2, L3; static long M;
static unsigned char *real, *unif, *perm[8];
static const unsigned char *colp[300];
static uint64_t sm;
static uint64_t rnd(void) { uint64_t z = (sm += 0x9e3779b97f4a7c15ULL); z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
  z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL; return z ^ (z >> 31); }
static double urand(void) { return (rnd() >> 11) * (1.0 / 9007199254740992.0); }
static cplx g[300][64]; static int isfree[300];
static float *Pr, *Pi; /* running product, float (recomputed from g every 8 sweeps; final value in double) */
/* accumulate S[d] = sum_{n: c[n]=d} P[n] */
static void accum(const unsigned char *c, double *Sr, double *Si) {
  double ar[4][64] = {{0}}, ai[4][64] = {{0}}; long n = 0;
  for (; n + 4 <= M; n += 4) for (int u = 0; u < 4; u++) { ar[u][c[n + u]] += Pr[n + u]; ai[u][c[n + u]] += Pi[n + u]; }
  for (; n < M; n++) { ar[0][c[n]] += Pr[n]; ai[0][c[n]] += Pi[n]; }
  for (int d = 0; d < B; d++) { Sr[d] = ar[0][d] + ar[1][d] + ar[2][d] + ar[3][d]; Si[d] = ai[0][d] + ai[1][d] + ai[2][d] + ai[3][d]; }
}
/* one alternating-maximisation run; returns value, sets *sw.
   Position j's update: T_j(d) = conj(g_j(d)) * S_j(d), S_j(d) = sum_{n: digit_j = d} P(n); new g_j = conj(T)/|T|;
   P *= g_new/g_old; the same pass accumulates S for the next free position. */
static double run(int maxsweeps, int *sw) {
  double prev = -1, val = 0; int s;
  int F[300], nf = 0; for (int j = 0; j < B; j++) if (isfree[j]) F[nf++] = j;
  double Sr[64], Si[64];
  for (s = 0; s < maxsweeps; s++) {
    if (s % 8 == 0) { /* recompute the product from scratch every 8 sweeps (drift control) */
      for (long n = 0; n < M; n++) { Pr[n] = 1; Pi[n] = 0; }
      for (int j = 0; j < B; j++) { const unsigned char *c = colp[j]; cplx *gj = g[j];
        int triv = 1; for (int d = 0; d < B; d++) if (gj[d] != 1) { triv = 0; break; }
        if (triv) continue;
        float gr[64], gi[64]; for (int d = 0; d < B; d++) { gr[d] = creal(gj[d]); gi[d] = cimag(gj[d]); }
        for (long n = 0; n < M; n++) { float a = Pr[n], b2 = Pi[n], x = gr[c[n]], y = gi[c[n]];
          Pr[n] = a * x - b2 * y; Pi[n] = a * y + b2 * x; } }
      accum(colp[F[0]], Sr, Si);
    }
    for (int t = 0; t < nf; t++) { int j = F[t]; const unsigned char *c = colp[j];
      float rr[64], ri[64]; double tot = 0;
      for (int d = 0; d < B; d++) { cplx S = Sr[d] + I * Si[d]; cplx T = conj(g[j][d]) * S; double a = cabs(T); tot += a;
        cplx ng = a > 0 ? conj(T) / a : g[j][d]; cplx r = ng * conj(g[j][d]); rr[d] = creal(r); ri[d] = cimag(r); g[j][d] = ng; }
      val = tot / M;
      const unsigned char *cn = colp[F[(t + 1) % nf]];
      double ar[4][64] = {{0}}, ai[4][64] = {{0}}; long n = 0;
      for (; n + 4 <= M; n += 4) for (int u = 0; u < 4; u++) { long q = n + u; float a = Pr[q], b2 = Pi[q], x = rr[c[q]], y = ri[c[q]];
        float pr = a * x - b2 * y, pi = a * y + b2 * x; Pr[q] = pr; Pi[q] = pi; ar[u][cn[q]] += pr; ai[u][cn[q]] += pi; }
      for (; n < M; n++) { float a = Pr[n], b2 = Pi[n], x = rr[c[n]], y = ri[c[n]];
        float pr = a * x - b2 * y, pi = a * y + b2 * x; Pr[n] = pr; Pi[n] = pi; ar[0][cn[n]] += pr; ai[0][cn[n]] += pi; }
      for (int d = 0; d < B; d++) { Sr[d] = ar[0][d] + ar[1][d] + ar[2][d] + ar[3][d]; Si[d] = ai[0][d] + ai[1][d] + ai[2][d] + ai[3][d]; }
    }
    if (val - prev <= 1e-6 * val) { s++; break; }
    prev = val;
  }
  /* final exact value (recompute in double) */
  cplx tot = 0; for (long n = 0; n < M; n++) { cplx p = 1; for (int j = 0; j < B; j++) p *= g[j][colp[j][n]]; tot += p; }
  *sw = s; return cabs(tot) / M;
}
int main(int argc, char **argv) {
  if (argc < 9) { fprintf(stderr, "usage\n"); return 1; }
  FILE *f = fopen(argv[1], "rb"); int h[5]; if (fread(h, sizeof h, 1, f) != 1) return 1;
  B = h[0]; L = h[1]; L2 = h[2]; L3 = h[3]; M = h[4];
  int kmin = atoi(argv[2]), kmax = atoi(argv[3]); const char *restr = argv[4]; int nres = atoi(argv[5]);
  int maxsw = atoi(argv[6]); const char *modes = argv[7]; uint64_t seed0 = strtoull(argv[8], 0, 10);
  const char *dump = argc > 9 ? argv[9] : 0;
  /* memory: the real digits only when a mode needs them, the uniform digits only for mode u */
  if (strchr(modes, 'r') || strchr(modes, 'p')) { real = malloc((size_t)M * B);
    if (fread(real, 1, (size_t)M * B, f) != (size_t)M * B) return 1; }
  fclose(f);
  Pr = malloc(sizeof(float) * M); Pi = malloc(sizeof(float) * M); if (strchr(modes, 'u')) unif = malloc((size_t)M * B);
  int32_t *pi = 0; if (strchr(modes, 'p')) { pi = malloc(sizeof(int32_t) * M); for (int t = 0; t < kmax && t < 8; t++) perm[t] = malloc(M); }
  int imax = L - 1; /* middle indices i with .01L <= i < .99L: 1..L-1 for L <= 99 */
  int nmid = imax; /* i = 1..imax */
  for (int k = kmin; k <= kmax && k <= nmid; k++) {
    /* configurations: S (middle indices) and c */
    int ncfg = 4; int Sx[4][8], Cx[4][8];
    sm = seed0 * 1000003 + k * 7919;
    int st = 1 + (nmid - k) / 2;
    for (int t = 0; t < k; t++) { Sx[0][t] = st + t; Cx[0][t] = 1; Sx[1][t] = st + t; Cx[1][t] = 1 + rnd() % (B - 1); }
    { int used[300] = {0}; for (int t = 0; t < k; t++) { int i; do i = 1 + rnd() % nmid; while (used[i]); used[i] = 1; Sx[2][t] = i; Cx[2][t] = 1 + rnd() % (B - 1); } }
    { int used[300] = {0}; int t = 0;
      if (k == 1) { Sx[3][0] = (rnd() & 1) ? 1 : imax; Cx[3][0] = 1 + rnd() % (B - 1); }
      else { Sx[3][t++] = 1; used[1] = 1; Sx[3][t++] = imax; used[imax] = 1;
        while (t < k) { int i; do i = 1 + rnd() % nmid; while (used[i]); used[i] = 1; Sx[3][t++] = i; }
        for (t = 0; t < k; t++) Cx[3][t] = 1 + rnd() % (B - 1); } }
    if (k == 1) { Sx[2][0] = 1; Sx[3][0] = imax; } /* k = 1: centre c=1, centre random c, low edge, high edge */
    for (const char *rs = restr; *rs; rs++) {
      for (const char *md = modes; *md; md++) {
        double cellmax = 0; int bestcfg = -1, bestres = -1; static cplx bestg[300][64];
        if (*md == 'u') { sm = seed0 * 31 + k * 101 + (*rs) * 7; for (size_t q = 0; q < (size_t)M * B; q++) unif[q] = rnd() % B; }
        for (int cf = 0; cf < ncfg; cf++) {
          int Spos[8]; for (int t = 0; t < k; t++) Spos[t] = L2 + L + Sx[cf][t]; /* column index of cube digit L+i */
          const unsigned char *base = *md == 'u' ? unif : real;
          for (int j = 0; j < B; j++) colp[j] = base + (size_t)j * M;
          if (*md == 'p') { sm = seed0 * 977 + k * 13 + cf * 101 + (*rs);
            for (long n = 0; n < M; n++) pi[n] = n;
            for (long n = M - 1; n > 0; n--) { long q = rnd() % (n + 1); int32_t tmp = pi[n]; pi[n] = pi[q]; pi[q] = tmp; }
            for (int t = 0; t < k; t++) { const unsigned char *src = real + (size_t)Spos[t] * M;
              for (long n = 0; n < M; n++) perm[t][n] = src[pi[n]]; colp[Spos[t]] = perm[t]; } }
          for (int r = 0; r < nres; r++) {
            sm = seed0 * 7 + k * 1009 + cf * 10007 + r * 100003 + (*rs) * 3 + (*md) * 11;
            for (int j = 0; j < B; j++) { int cube = j >= L2; int cj = j - L2;
              int ext = !cube || cj < L || cj >= 2 * L;
              isfree[j] = (*rs == 'a') || (*rs == 'c' && cube) || (*rs == 'e' && ext);
              for (int d = 0; d < B; d++) g[j][d] = (r == 0 || !isfree[j]) ? 1 : cexp(2 * M_PI * I * urand()); }
            for (int t = 0; t < k; t++) { int j = Spos[t]; isfree[j] = 0;
              for (int d = 0; d < B; d++) g[j][d] = cexp(2 * M_PI * I * (double)((long)Cx[cf][t] * d * d % B) / B); }
            int sw; double v = run(maxsw, &sw);
            printf("RUN b=%d k=%d restr=%c mode=%c cfg=%d res=%d sweeps=%d value=%.6e S=", B, k, *rs, *md, cf, r, sw, v);
            for (int t = 0; t < k; t++) printf("%d%s", Sx[cf][t], t < k - 1 ? "," : "");
            printf(" c="); for (int t = 0; t < k; t++) printf("%d%s", Cx[cf][t], t < k - 1 ? "," : ""); printf("\n");
            fflush(stdout);
            if (v > cellmax) { cellmax = v; bestcfg = cf; bestres = r; memcpy(bestg, g, sizeof g); }
          }
        }
        printf("CELL b=%d k=%d restr=%c mode=%c max=%.6e M0=%.6e bestcfg=%d bestres=%d\n", B, k, *rs, *md, cellmax,
               pow(B, -k / 2.0), bestcfg, bestres);
        if (*md == 'r') { printf("BEST b=%d k=%d restr=%c nonconst:", B, k, *rs);
          for (int j = 0; j < B; j++) { cplx m = 0; for (int d = 0; d < B; d++) m += bestg[j][d]; printf(" %.2f", 1 - cabs(m) / B); }
          printf("\n");
          if (dump) { char fn[512]; snprintf(fn, sizeof fn, "%s_b%d_k%d_%c.txt", dump, B, k, *rs); FILE *o = fopen(fn, "w");
            fprintf(o, "%d %d %d %d %ld\n", B, L, L2, L3, M);
            for (int j = 0; j < B; j++) for (int d = 0; d < B; d++) fprintf(o, "%d %d %.17g %.17g\n", j, d, creal(bestg[j][d]), cimag(bestg[j][d]));
            fclose(o); } }
        fflush(stdout);
      }
    }
  }
  return 0;
}
