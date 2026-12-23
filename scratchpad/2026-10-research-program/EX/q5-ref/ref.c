/* Referee's independent program for Q5 (written before reading EX/q5/opt.c).
   ref <b> <cmd> [args]
   Generates A_b exhaustively in memory (I_b = L-digit n with len(n^2)+len(n^3) = b; A_b = residue condition),
   then runs <cmd>:
     count                      counts |I_b|, |A_b|, checks relation (R), Q_full support (X, Y', X and Y)
     plain  S c                 |mean prod_{i in S} e(c_i d_{L+i}(n^3)^2/b)|, all free factors 1   (S,c comma lists)
     alt    S c start maxsw     alternating maximisation, free = all non-S positions; start = "one" or "tw<a>"
                                (all free factors e(a d/(b-1))) ; prints value per sweep
     twist  S c                 for every a in [0,b-2]: value with free factors e(a d/(b-1)) at all free positions
                                (computed directly) and the prediction prod_i |mean_d e(c_i d^2/b - a d/(b-1))|
     single S c                 exact optimum of ONE free factor at position j (others 1), every j
     pair   S c j1 j2 starts    alternating maximisation with only positions j1, j2 free, from several starts
     c2     S c seeds maxsw     C2 control: flat columns permuted jointly (one permutation per seed), alt from one
   Positions: square digits 0..len2-1, then cube digits len2+0 .. len2+len3-1. Flat index i means cube position L+i. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <complex.h>
#include <stdint.h>

typedef unsigned __int128 u128;
static int b, L, len2, len3, NP;
static long N;
static uint8_t *D;          /* N x NP digits */
static double complex *Pp; /* running product */

static int len_of(u128 x) { int k = 0; while (x) { x /= b; k++; } return k; }
static int tot(u128 n) { return len_of(n * n) + len_of(n * n * n); }

static void gen(int verbose) {
  L = (b + 4) / 5;
  u128 lo = 1, hi = 1; for (int i = 0; i < L - 1; i++) lo *= b; hi = lo * b; /* L-digit n in [lo,hi) */
  /* tot nondecreasing in n: find first n with tot>=b and first with tot>=b+1 */
  u128 a = lo, z = hi;  /* first n in [lo,hi) with tot(n) >= b */
  while (a < z) { u128 m = a + (z - a) / 2; if (tot(m) >= b) z = m; else a = m + 1; }
  u128 s = a; a = s; z = hi;
  while (a < z) { u128 m = a + (z - a) / 2; if (tot(m) >= b + 1) z = m; else a = m + 1; }
  u128 e = a;
  long nI = (long)(e - s);
  len2 = len_of(s * s); len3 = len_of(s * s * s);
  if (nI > 0 && (len_of((e - 1) * (e - 1)) != len2 || len_of((e - 1) * (e - 1) * (e - 1)) != len3)) { fprintf(stderr, "lengths not constant\n"); exit(1); }
  NP = len2 + len3;
  if (NP != b) { fprintf(stderr, "NP != b\n"); exit(1); }
  long target = ((long)b * (b - 1) / 2) % (b - 1);
  long cnt = 0;
  for (u128 n = s; n < e; n++) { long r = (long)(n % (b - 1)); if ((r * r % (b - 1)) * ((r + 1) % (b - 1)) % (b - 1) == target) cnt++; }
  N = cnt;
  D = malloc((size_t)N * NP);
  long k = 0;
  for (u128 n = s; n < e; n++) {
    long r = (long)(n % (b - 1)); if ((r * r % (b - 1)) * ((r + 1) % (b - 1)) % (b - 1) != target) continue;
    uint8_t *row = D + (size_t)k * NP;
    u128 x = n * n; for (int j = 0; j < len2; j++) { row[j] = (uint8_t)(x % b); x /= b; }
    x = n * n * n; for (int j = 0; j < len3; j++) { row[len2 + j] = (uint8_t)(x % b); x /= b; }
    k++;
  }
  if (verbose) printf("b=%d L=%d len2=%d len3=%d |I_b|=%ld |A_b|=%ld\n", b, L, len2, len3, nI, N);
}

static double complex ee(double x) { return cexp(2 * M_PI * I * x); }
static int nS, Spos[16], Sc[16];
static void parseS(const char *s, const char *c) {
  nS = 0; char buf[256]; strcpy(buf, s);
  for (char *t = strtok(buf, ","); t; t = strtok(NULL, ",")) Spos[nS++] = len2 + L + atoi(t);
  int m = 0; strcpy(buf, c); for (char *t = strtok(buf, ","); t; t = strtok(NULL, ",")) Sc[m++] = atoi(t);
}
static int isS(int j) { for (int i = 0; i < nS; i++) if (Spos[i] == j) return 1; return 0; }
static double complex qtab[16][64];
static void mkq(void) { for (int i = 0; i < nS; i++) for (int d = 0; d < b; d++) qtab[i][d] = ee((double)Sc[i] * d * d / b); }
static double complex gval(const uint8_t *row) { double complex g = 1; for (int i = 0; i < nS; i++) g *= qtab[i][row[Spos[i]]]; return g; }

static double complex F[64][64]; /* free factors, F[j][d] */
static int freej[64], nfree;

static double fullvalue(void) {
  double complex s = 0;
  for (long n = 0; n < N; n++) { const uint8_t *row = D + (size_t)n * NP; double complex g = gval(row); for (int q = 0; q < nfree; q++) g *= F[freej[q]][row[freej[q]]]; Pp[n] = g; s += g; }
  return cabs(s) / N;
}
static double altmax(int maxsw, int pr) {
  double v = fullvalue(), vold = v;
  if (pr) printf("  sweep 0 value %.6e\n", v);
  for (int sw = 1; sw <= maxsw; sw++) {
    for (int q = 0; q < nfree; q++) {
      int j = freej[q]; double complex T[64] = {0};
      for (long n = 0; n < N; n++) { int d = D[(size_t)n * NP + j]; T[d] += Pp[n] * conj(F[j][d]); }
      double complex nf[64], ratio[64];
      for (int d = 0; d < b; d++) { double m = cabs(T[d]); nf[d] = m > 0 ? conj(T[d]) / m : F[j][d]; ratio[d] = nf[d] * conj(F[j][d]); }
      for (long n = 0; n < N; n++) Pp[n] *= ratio[D[(size_t)n * NP + j]];
      for (int d = 0; d < b; d++) F[j][d] = nf[d];
    }
    v = fullvalue();
    if (pr) printf("  sweep %d value %.6e\n", sw, v);
    if (v - vold < 1e-6 * vold) break;
    vold = v;
  }
  return v;
}
static void setfree_all(void) { nfree = 0; for (int j = 0; j < NP; j++) if (!isS(j)) freej[nfree++] = j; }
static void setstart(const char *st) {
  for (int j = 0; j < NP; j++) for (int d = 0; d < b; d++) F[j][d] = 1;
  if (!strncmp(st, "tw", 2)) { int a = atoi(st + 2); for (int q = 0; q < nfree; q++) for (int d = 0; d < b; d++) F[freej[q]][d] = ee((double)a * d / (b - 1)); }
  else if (!strncmp(st, "rnd", 3)) { srand(atoi(st + 3)); for (int q = 0; q < nfree; q++) for (int d = 0; d < b; d++) F[freej[q]][d] = ee(rand() / (RAND_MAX + 1.0)); }
}

int main(int argc, char **argv) {
  b = atoi(argv[1]); const char *cmd = argv[2];
  gen(1);
  if (!strcmp(cmd, "count")) {
    long badR = 0, nX = 0, nYp = 0, nXY = 0; long target = ((long)b * (b - 1) / 2) % (b - 1);
    for (long n = 0; n < N; n++) {
      uint8_t *row = D + (size_t)n * NP; long s = 0; for (int j = 0; j < NP; j++) s += row[j];
      if (s % (b - 1) != target) badR++;
      int seen[64] = {0}, dup = 0;
      for (int j = 0; j < NP; j++) { int cj = j - len2; if (cj >= L && cj < 2 * L) continue; if (seen[row[j]]++) dup = 1; }
      int yp = 1; for (int i = 0; i < L; i++) if (seen[row[len2 + L + i]]) yp = 0;
      if (!dup) nX++; if (yp) nYp++; if (!dup && yp) nXY++;
    }
    printf("relation (R) violations: %ld\n|X|=%ld |Y'|=%ld |X and Y|=%ld\n", badR, nX, nYp, nXY);
    return 0;
  }
  parseS(argv[3], argv[4]); mkq(); setfree_all();
  Pp = malloc(sizeof(double complex) * N);
  if (!strcmp(cmd, "plain")) { nfree = 0; printf("plain S=%s c=%s value %.6e  model %.6e\n", argv[3], argv[4], fullvalue(), pow(b, -nS / 2.0)); }
  else if (!strcmp(cmd, "alt")) { setstart(argv[5]); printf("alt S=%s c=%s start=%s\n", argv[3], argv[4], argv[5]); double v = altmax(atoi(argv[6]), 1); printf("final %.6e\n", v);
    for (int q = 0; q < nfree; q++) { double complex m = 0; for (int d = 0; d < b; d++) m += F[freej[q]][d]; printf("  pos %d |mean f|=%.4f\n", freej[q], cabs(m) / b); } }
  else if (!strcmp(cmd, "twist")) {
    for (int a = 0; a < b - 1; a++) {
      setstart("one"); char st[16]; sprintf(st, "tw%d", a); setstart(st);
      double v = fullvalue(), pred = 1;
      for (int i = 0; i < nS; i++) { double complex m = 0; for (int d = 0; d < b; d++) m += ee((double)Sc[i] * d * d / b - (double)a * d / (b - 1)); pred *= cabs(m) / b; }
      printf("twist a=%2d value %.6e  pred %.6e\n", a, v, pred);
    }
  }
  else if (!strcmp(cmd, "single")) {
    nfree = 0; double base = fullvalue(); double best = 0; int bj = -1;
    for (int j = 0; j < NP; j++) { if (isS(j)) continue; double complex T[64] = {0}; for (long n = 0; n < N; n++) T[D[(size_t)n * NP + j]] += Pp[n];
      double s = 0; for (int d = 0; d < b; d++) s += cabs(T[d]); s /= N; printf("single pos %d opt %.6e (plain %.6e)\n", j, s, base); if (s > best) { best = s; bj = j; } }
    printf("best single pos %d %.6e\n", bj, best);
  }
  else if (!strcmp(cmd, "pair")) {
    int j1 = atoi(argv[5]), j2 = atoi(argv[6]), ns = atoi(argv[7]); double best = 0;
    for (int s = 0; s < ns; s++) {
      nfree = 2; freej[0] = j1; freej[1] = j2;
      for (int j = 0; j < NP; j++) for (int d = 0; d < b; d++) F[j][d] = 1;
      if (s > 0 && s <= 20) { /* quadratic-phase starts e((al d^2 + be d)/b) at both */ srand(s); for (int q = 0; q < 2; q++) { int al = rand() % b, be = rand() % b; for (int d = 0; d < b; d++) F[freej[q]][d] = ee((double)(al * d * d + be * d) / b); } }
      else if (s > 20) { srand(s); for (int q = 0; q < 2; q++) for (int d = 0; d < b; d++) F[freej[q]][d] = ee(rand() / (RAND_MAX + 1.0)); }
      double v = altmax(100, 0); if (v > best) best = v;
    }
    printf("pair %d %d S=%s c=%s best over %d starts %.6e\n", j1, j2, argv[3], argv[4], ns, best);
  }
  else if (!strcmp(cmd, "c2")) {
    int seeds = atoi(argv[5]), maxsw = atoi(argv[6]);
    uint8_t *orig = malloc((size_t)N * nS); for (long n = 0; n < N; n++) for (int i = 0; i < nS; i++) orig[n * nS + i] = D[(size_t)n * NP + Spos[i]];
    for (int s = 1; s <= seeds; s++) {
      /* random permutation (Fisher-Yates with 64-bit LCG) */
      long *perm = malloc(sizeof(long) * N); for (long n = 0; n < N; n++) perm[n] = n;
      uint64_t x = 0x9E3779B97F4A7C15ULL * (uint64_t)s;
      for (long n = N - 1; n > 0; n--) { x = x * 6364136223846793005ULL + 1442695040888963407ULL; long r = (long)((x >> 11) % (uint64_t)(n + 1)); long t = perm[n]; perm[n] = perm[r]; perm[r] = t; }
      for (long n = 0; n < N; n++) for (int i = 0; i < nS; i++) D[(size_t)n * NP + Spos[i]] = orig[perm[n] * nS + i];
      free(perm);
      setstart("one"); double v0 = fullvalue(); double v = altmax(maxsw, 0);
      printf("c2 seed %d plain %.6e opt %.6e gain %.6e\n", s, v0, v, v - v0); fflush(stdout);
    }
  }
  return 0;
}
