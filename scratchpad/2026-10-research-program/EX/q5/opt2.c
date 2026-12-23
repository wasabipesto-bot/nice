/* Q5 second search (opt2): relation-(R) twist starts + C3 control; the alternating maximisation is copied from opt.c.
   Original opt.c header follows: alternating maximisation of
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
/* F(phi) for phi(d) = e(c d^2 / b): sup over real beta of |mean_d phi(d) e(beta d)|, grid 200000 then refinement */
static double Fq(int c) {
  double best = 0, bb = 0; int G = 200000;
  for (int t = 0; t < G; t++) { double be = (double)t / G; cplx s = 0;
    for (int d = 0; d < B; d++) s += cexp(2 * M_PI * I * ((double)((long)c * d * d % B) / B + be * d));
    double v = cabs(s) / B; if (v > best) { best = v; bb = be; } }
  double h = 1.0 / G;
  while (h > 1e-9) { for (int sgn = -1; sgn <= 1; sgn += 2) { double be = bb + sgn * h; cplx s = 0;
      for (int d = 0; d < B; d++) s += cexp(2 * M_PI * I * ((double)((long)c * d * d % B) / B + be * d));
      double v = cabs(s) / B; if (v > best) { best = v; bb = be; } } h /= 2; }
  return best;
}
/* usage: opt2 data.bin k S(e.g. 3,2) c(e.g. 14,4) nperm maxsweeps seed [dumpfile] */
int main(int argc, char **argv) {
  if (argc < 8) { fprintf(stderr, "usage\n"); return 1; }
  FILE *f = fopen(argv[1], "rb"); int h[5]; if (fread(h, sizeof h, 1, f) != 1) return 1;
  B = h[0]; L = h[1]; L2 = h[2]; L3 = h[3]; M = h[4];
  real = malloc((size_t)M * B); if (fread(real, 1, (size_t)M * B, f) != (size_t)M * B) return 1; fclose(f);
  int k = atoi(argv[2]); int Sx[8], Cx[8];
  { char *p = argv[3]; for (int t = 0; t < k; t++) { Sx[t] = strtol(p, &p, 10); p++; } }
  { char *p = argv[4]; for (int t = 0; t < k; t++) { Cx[t] = strtol(p, &p, 10); p++; } }
  int nperm = atoi(argv[5]), maxsw = atoi(argv[6]); uint64_t seed = strtoull(argv[7], 0, 10);
  const char *dump = argc > 8 ? argv[8] : 0;
  Pr = malloc(sizeof(float) * M); Pi = malloc(sizeof(float) * M);
  int Spos[8]; for (int t = 0; t < k; t++) Spos[t] = L2 + L + Sx[t];
  int isS[300] = {0}; for (int t = 0; t < k; t++) isS[Spos[t]] = 1;
  for (int j = 0; j < B; j++) colp[j] = real + (size_t)j * M;
  /* distinct digit values per free position */
  long sumb = 0; for (int j = 0; j < B; j++) { if (isS[j]) continue; int seen[64] = {0}, cnt = 0;
    for (long n = 0; n < M; n++) if (!seen[colp[j][n]]) { seen[colp[j][n]] = 1; cnt++; } sumb += cnt - 1; }
  /* ceiling */
  double Phi = 1; printf("b=%d k=%d S=%s c=%s N=%ld sum(b_j-1)=%ld\n", B, k, argv[3], argv[4], M, sumb);
  for (int t = 0; t < k; t++) { double F = Fq(Cx[t]); Phi *= F; printf("  F(e(%d d^2/b)) = %.6f\n", Cx[t], F); }
  printf("  Phi = prod F = %.6e   model b^(-k/2) = %.6e\n", Phi, pow(B, -k / 2.0));
  /* twist start values, exact: prod_{j free} e(a d_j/(b-1)) = e(a * sfree / (b-1)) */
  int *sfree = malloc(sizeof(int) * M); int *qph = malloc(sizeof(int) * M); int *skey = malloc(sizeof(int) * M);
  for (long n = 0; n < M; n++) { int s = 0, q = 0, sk = 0;
    for (int j = 0; j < B; j++) { int d = colp[j][n]; if (isS[j]) { sk += d; } else s += d; }
    for (int t = 0; t < k; t++) { int z = colp[Spos[t]][n]; q = (int)((q + (long)Cx[t] * z * z) % B); }
    sfree[n] = s % (B - 1); qph[n] = q; skey[n] = sk % (B - 1); }
  double tv[64]; int order[64];
  for (int a = 0; a < B - 1; a++) { cplx tot = 0;
    for (long n = 0; n < M; n++) tot += cexp(2 * M_PI * I * ((double)qph[n] / B + (double)a * sfree[n] / (B - 1)));
    tv[a] = cabs(tot) / M; order[a] = a; }
  for (int x = 0; x < B - 1; x++) for (int y = x + 1; y < B - 1; y++) if (tv[order[y]] > tv[order[x]]) { int t = order[x]; order[x] = order[y]; order[y] = t; }
  printf("  twist start values (top 5): "); for (int x = 0; x < 5; x++) printf("a=%d %.6e  ", order[x], tv[order[x]]); printf("\n");
  printf("  twist start a=0 (plain) %.6e\n", tv[0]);
  /* maximise from the two best a */
  static cplx bestg[300][64]; double bestv = 0; int besta = -1; double bestV0 = 0;
  for (int x = 0; x < 2; x++) { int a = order[x];
    for (int j = 0; j < B; j++) { isfree[j] = !isS[j];
      for (int d = 0; d < B; d++) g[j][d] = isS[j] ? 1 : cexp(2 * M_PI * I * (double)a * d / (B - 1)); }
    for (int t = 0; t < k; t++) for (int d = 0; d < B; d++) g[Spos[t]][d] = cexp(2 * M_PI * I * (double)((long)Cx[t] * d * d % B) / B);
    int sw; double v = run(maxsw, &sw);
    printf("  RUN2 a=%d start=%.6e after=%.6e gain=%.3e sweeps=%d\n", a, tv[a], v, v - tv[a], sw);
    if (v > bestv) { bestv = v; besta = a; bestV0 = tv[a]; memcpy(bestg, g, sizeof g); } }
  double G = sumb / (4 * bestV0 * M), sdG = sqrt(2.0 * sumb) / (4 * bestV0 * M);
  printf("  best=%.6e (a=%d)  E_F=best/Phi=%.4f  null gain G=%.3e sd_G=%.3e\n", bestv, besta, bestv / Phi, G, sdG);
  /* structure: distance of best factors from the twist e(a d/(b-1)) up to a constant phase */
  { double worst = 1; int wj = -1; for (int j = 0; j < B; j++) { if (isS[j]) continue; cplx m = 0;
      for (int d = 0; d < B; d++) m += bestg[j][d] * cexp(-2 * M_PI * I * (double)besta * d / (B - 1));
      double c = cabs(m) / B; if (c < worst) { worst = c; wj = j; } }
    printf("  structure: min over free j of |mean_d f_j(d) conj(e(a d/(b-1)))| = %.4f (at position %d)\n", worst, wj); }
  if (dump) { FILE *o = fopen(dump, "w"); fprintf(o, "%d %d %d %d %ld\n", B, L, L2, L3, M);
    for (int j = 0; j < B; j++) for (int d = 0; d < B; d++) fprintf(o, "%d %d %.17g %.17g\n", j, d, creal(bestg[j][d]), cimag(bestg[j][d])); fclose(o); }
  /* C3: flat block permuted jointly within strata of (sum_S z mod (b-1)); keeps (R) */
  if (nperm > 0) {
    for (int t = 0; t < k; t++) perm[t] = malloc(M);
    long *idx = malloc(sizeof(long) * M), *start = calloc(B + 1, sizeof(long)), *pos = calloc(B, sizeof(long));
    for (long n = 0; n < M; n++) start[skey[n] + 1]++;
    for (int x = 0; x < B - 1; x++) start[x + 1] += start[x];
    double gsum = 0, gsq = 0;
    for (int p = 0; p < nperm; p++) {
      for (int x = 0; x < B; x++) pos[x] = start[x];
      for (long n = 0; n < M; n++) idx[pos[skey[n]]++] = n;
      sm = seed * 7919 + p * 104729;
      for (int x = 0; x < B - 1; x++) { long lo = start[x], hi = start[x + 1];
        for (long q = hi - 1; q > lo; q--) { long r = lo + rnd() % (q - lo + 1); long tmp = idx[q]; idx[q] = idx[r]; idx[r] = tmp; } }
      /* the root at sorted slot q of stratum x receives the flat block of the root originally there */
      for (int x = 0; x < B; x++) pos[x] = start[x];
      long *orig = malloc(sizeof(long) * M); for (long n = 0; n < M; n++) orig[pos[skey[n]]++] = n;
      for (long q = 0; q < M; q++) for (int t = 0; t < k; t++) perm[t][orig[q]] = colp[Spos[t]][idx[q]];
      free(orig);
      for (int t = 0; t < k; t++) colp[Spos[t]] = perm[t];
      int a = besta;
      for (int j = 0; j < B; j++) { isfree[j] = !isS[j];
        for (int d = 0; d < B; d++) g[j][d] = isS[j] ? 1 : cexp(2 * M_PI * I * (double)a * d / (B - 1)); }
      for (int t = 0; t < k; t++) for (int d = 0; d < B; d++) g[Spos[t]][d] = cexp(2 * M_PI * I * (double)((long)Cx[t] * d * d % B) / B);
      /* start value on C3 data (exact, double) */
      cplx s0 = 0; for (long n = 0; n < M; n++) { cplx pp = 1; for (int j = 0; j < B; j++) pp *= g[j][colp[j][n]]; s0 += pp; }
      int sw; double v = run(maxsw, &sw); double v0 = cabs(s0) / M;
      printf("  C3 perm %d: start=%.6e after=%.6e gain=%.3e\n", p, v0, v, v - v0); gsum += v - v0; gsq += (v - v0) * (v - v0);
      for (int t = 0; t < k; t++) colp[Spos[t]] = real + (size_t)Spos[t] * M;
    }
    double mg = gsum / nperm, sdg = sqrt(fmax(0, (gsq - nperm * mg * mg) / (nperm - 1)));
    printf("  C3 gains: mean=%.3e sd=%.3e  (real gain %.3e)\n", mg, sdg, bestv - bestV0);
  }
  return 0;
}
