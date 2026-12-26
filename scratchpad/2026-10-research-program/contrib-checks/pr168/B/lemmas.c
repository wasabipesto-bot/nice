/* PR 168 referee B: the intermediate statements of the proof on exact data, own code from the definition.
   w(x,y) = floor((xB+y)^3/(bB^2)) mod B, x in [B,bB), y in [0,B).
   T2 (inequality (1), |Y| = 2): for every pair y<y': G = gcd(bB, 3(y'-y)), M = G/gcd(G,3); check M | (y'-y),
      1 <= M < B; m = largest class of x under (w(.,y), w(.,y')); ratio m / sqrt(bB*M) against 75 (and mutant c1).
   T3 (inequality (2) and its parts): for every pair x < x' = x+d with d >= 400 and at least NMIN common columns,
      for every modulus 1 <= M <= B and every residue class mod M: n = common columns in the class against
      RHS = 2.3 (dB/(bM))^(1/3) + (2/M) sqrt(bB/d) + 2 + 20/M (and mutant: 2.3 -> c2, additive terms dropped);
      on each class with >= 3 points: |f(z) - k| < eps exactly (f = P_y(x') - P_y(x), eps = 1/B, k nearest integer),
      nonflat consecutive triples <= 2^(2/3) L a^(1/3) + 8 L eps, flat consecutive triples <= 2R + (48/5) L eps,
      at most one line per slope among lines carrying a consecutive flat triple.
   Usage: lemmas b s c1 c2 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128;
static long b, s, B, M_;
static uint32_t *W;
static long gcdl(long a, long c) { if (a < 0) a = -a; if (c < 0) c = -c; while (c) { long t = a % c; a = c; c = t; } return a; }
static i128 cube(i128 v) { return v * v * v; }
int main(int argc, char **argv) {
  b = atol(argv[1]); s = atol(argv[2]); double c1 = atof(argv[3]), c2 = atof(argv[4]);
  B = 1; for (int i = 0; i < s; i++) B *= b;
  M_ = (b - 1) * B; long bB = b * B;
  W = malloc(sizeof(uint32_t) * (size_t)M_ * B);
  u128 N = (u128)b * B * B, NB = N * B;
  for (long y = 0; y < B; y++) for (long i = 0; i < M_; i++) { u128 n = (u128)(B + i) * B + y; W[y * M_ + i] = (uint32_t)((n * n * n % NB) / N); }
  /* ---- T2 ---- */
  if (B >= 45) {
    long K = B * B; int *pc = calloc(K, sizeof(int)); long *keys = malloc(sizeof(long) * M_);
    double worst = 0; long wy = 0, wy2 = 0, wm = 0, wM = 0, bad_class = 0, viol75 = 0, violc1 = 0, pairs = 0;
    for (long y = 0; y < B; y++) for (long y2 = y + 1; y2 < B; y2++) {
      long G = gcdl(bB, 3 * (y2 - y)), M = G / gcdl(G, 3);
      if ((y2 - y) % M != 0 || M < 1 || M >= B) bad_class++;
      long mx = 0;
      for (long i = 0; i < M_; i++) { long k = (long)W[y * M_ + i] * B + W[y2 * M_ + i]; keys[i] = k; if (++pc[k] > mx) mx = pc[k]; }
      for (long i = 0; i < M_; i++) pc[keys[i]] = 0;
      double r = mx / sqrt((double)bB * M); pairs++;
      if (r > 75) viol75++; if (r > c1) violc1++;
      if (r > worst) { worst = r; wy = y; wy2 = y2; wm = mx; wM = M; }
    }
    printf("T2 b=%ld s=%ld pairs=%ld class_claim_failures=%ld max m/sqrt(bBM)=%.4f (y=%ld y'=%ld m=%ld M=%ld) viol(75)=%ld mutant c1=%.4f viol=%ld\n",
           b, s, pairs, bad_class, worst, wy, wy2, wm, wM, viol75, c1, violc1);
    free(pc); free(keys);
  } else printf("T2 b=%ld s=%ld skipped (B < 45)\n", b, s);
  /* ---- T3 ---- */
  if (M_ <= 400) { printf("T3 b=%ld s=%ld skipped (no pair with d >= 400)\n", b, s); return 0; }
  int NMIN = argc > 5 ? atoi(argv[5]) : 5;
  /* candidate pairs: count agreements by bucket per y; pairs stored only when count reaches NMIN */
  uint8_t *A = calloc((size_t)M_ * (M_ - 1) / 2 + 1, 1);
  long *cnt = calloc(B + 1, sizeof(long)), *ord = malloc(sizeof(long) * M_), *pos = malloc(sizeof(long) * (B + 1));
  for (long y = 0; y < B; y++) {
    memset(cnt, 0, sizeof(long) * (B + 1));
    for (long i = 0; i < M_; i++) cnt[W[y * M_ + i] + 1]++;
    for (long v = 0; v < B; v++) cnt[v + 1] += cnt[v];
    memcpy(pos, cnt, sizeof(long) * (B + 1));
    for (long i = 0; i < M_; i++) ord[pos[W[y * M_ + i]]++] = i;
    for (long v = 0; v < B; v++) for (long p = cnt[v]; p < cnt[v + 1]; p++) for (long q = p + 1; q < cnt[v + 1]; q++) {
      long i = ord[p], j = ord[q]; if (j - i < 400) continue; size_t t = (size_t)j * (j - 1) / 2 + i; if (A[t] < 255) A[t]++; }
  }
  long npairs = 0, classes = 0, viol2 = 0, violmut = 0, epsfail = 0, nfviol = 0, fviol = 0, slopeviol = 0, tri_flat = 0, tri_nonflat = 0;
  double minslack = 1e9, maxratio_mut = 0, rnf = 0, rfl = 0; long ms_i = 0, ms_d = 0, ms_M = 0, ms_n = 0;
  long *ag = malloc(sizeof(long) * B), *bc = calloc(B + 1, sizeof(long));
  long *pts = malloc(sizeof(long) * B); i128 *kk = malloc(sizeof(i128) * B);
  i128 den = (i128)b * B * B * B; /* P_y(x) = (xB+y)^3 / (bB^3) */
  for (long j = 1; j < M_; j++) for (long i = 0; i < j; i++) {
    if (A[(size_t)j * (j - 1) / 2 + i] < NMIN) continue;
    long x = B + i, xp = B + j, d = j - i; npairs++;
    long na = 0; for (long y = 0; y < B; y++) if (W[y * M_ + i] == W[y * M_ + j]) ag[na++] = y;
    for (long M = 1; M <= B; M++) {
      for (long t = 0; t < na; t++) bc[ag[t] % M]++;
      double rhs = 2.3 * cbrt((double)d * B / ((double)b * M)) + 2.0 / M * sqrt((double)bB / d) + 2 + 20.0 / M;
      double rmut = c2 * cbrt((double)d * B / ((double)b * M));
      for (long t0 = 0; t0 < na; t0++) {
        long r = ag[t0] % M; long n = bc[r]; if (n == 0) continue; bc[r] = 0; classes++;
        if (n > rhs) viol2++; if (n > rmut) violmut++;
        if (rhs - n < minslack) { minslack = rhs - n; ms_i = x; ms_d = d; ms_M = M; ms_n = n; }
        if (n < 3) continue;
        /* the points of this class, in increasing z = (y - r)/M */
        long np = 0; for (long t = 0; t < na; t++) if (ag[t] % M == r) pts[np++] = (ag[t] - r) / M;
        for (long t = 0; t < np; t++) {
          long y = r + M * pts[t];
          i128 D = cube((i128)xp * B + y) - cube((i128)x * B + y); /* f = D/den */
          i128 k = (D + den / 2) / den; /* nearest integer (D > 0) */
          i128 e = D - k * den; if (e < 0) e = -e;
          if (!(e * B < den)) epsfail++;          /* |f - k| < 1/B */
          kk[t] = k;
        }
        double a = 3.0 * d * (double)M * M / ((double)b * B * B), L = (double)B / M, eps = 1.0 / B, R = sqrt(2.0 * b * B / (3.0 * d * (double)M * M));
        long nf = 0, fl = 0;
        /* lines of consecutive flat triples: slope (du, dq) reduced, intercept numerator q*k - u*z */
        long nl = 0; long lu[4096], lq[4096]; i128 lc[4096];
        for (long t = 0; t + 2 < np; t++) {
          long h = pts[t + 1] - pts[t], g = pts[t + 2] - pts[t + 1];
          i128 I = (i128)g * kk[t] - (i128)(h + g) * kk[t + 1] + (i128)h * kk[t + 2];
          if (I != 0) { nf++; continue; }
          fl++;
          i128 du = kk[t + 2] - kk[t]; long dz = pts[t + 2] - pts[t];
          long gg = gcdl((long)(du < 0 ? -du : du), dz); long u = (long)(du / gg), q = dz / gg;
          i128 c = (i128)q * kk[t] - (i128)u * pts[t];
          int found = 0;
          for (long l = 0; l < nl; l++) if (lu[l] == u && lq[l] == q) { if (lc[l] != c) slopeviol++; found = 1; }
          if (!found && nl < 4096) { lu[nl] = u; lq[nl] = q; lc[nl] = c; nl++; }
        }
        tri_flat += fl; tri_nonflat += nf;
        { double q1 = nf / (pow(2.0, 2.0 / 3) * L * cbrt(a) + 8 * L * eps), q2 = fl / (2 * R + 9.6 * L * eps); if (q1 > rnf) rnf = q1; if (q2 > rfl) rfl = q2; }
        if (nf > pow(2.0, 2.0 / 3) * L * cbrt(a) + 8 * L * eps + 1e-9) nfviol++;
        if (fl > 2 * R + 9.6 * L * eps + 1e-9) fviol++;
      }
    }
  }
  printf("T3 b=%ld s=%ld pairs(d>=400, >=%d common)=%ld classes=%ld viol(2)=%ld min slack=%.3f (x=%ld d=%ld M=%ld n=%ld) eps_fail=%ld nonflat_viol=%ld flat_viol=%ld two_lines_one_slope=%ld flat_triples=%ld nonflat_triples=%ld max nonflat/bound=%.3f max flat/bound=%.3f mutant(n<=%.3f u)=viol %ld\n",
         b, s, NMIN, npairs, classes, viol2, minslack, ms_i, ms_d, ms_M, ms_n, epsfail, nfviol, fviol, slopeviol, tri_flat, tri_nonflat, rnf, rfl, c2, violmut);
  return 0;
}
