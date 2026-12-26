/* PR 166 referee B: own program from the definition W(x,y) = floor((xB+y)^3/(bB^2)) mod B, x in [B,bB), y in [0,B).
   usage: win b s npairs nsets seed
   npairs = 0: every pair; otherwise that many random pairs plus structured pairs (delta with high b-valuations).
   Tests per pair (y0 < y1), over every joint class (x's with equal windows at both columns) of size >= 2:
    P2  progression step of section 2: Q = bB/gcd(bB,3d), a = 3d/gcd(bB,3d), D = B/gcd(B, a*sigma);
        within a class and a residue x mod Q, the values (x div Q) mod D take at most 2 values.  mutant: at most 1.
    P3  cube rigidity: T = lcd of y0/B, y1/B, U = y0 T/B, V = y1 T/B; if b T^3 <= B then (Tx+U)^3 and (Tx+V)^3
        are constant mod bT^3 on the class.  mutant: modulus p*bT^3 (p least prime of b).
    P4  count: if bT^3 <= B: m <= 3^omega (V-U)^2 ceil(N/(bT^2)).  mutant: no 3^omega.
    P1  (1) for the pair (q = Q, M = G/gcd(3,G)): the pre-absorbed form (pi^2/4)(W/J + Gam W/sqrt q + pi^2 sqrt2 r^3/(4R))
        when J >= 2; the stated m <= 20 F r^2/sqrt q + 24 r when 15 b^3 <= 6 r; m^2 <= 4096 F^2 r^2 M.
        Also the ARC count (max over theta of #{x in [B,bB): phase within b^2/B of theta}) against the pre-absorbed form.
        mutant: the pre-absorbed form divided by 8.
   Single columns: S3: for every y with b T_y^3 <= B, (T_y x + U_y)^3 constant mod bT_y^3 on each class of W(.,y). mutant p*bT^3.
   Sets (nsets random column sets of size 3..5, and the given set if any): selector, combined-phase arc
    (spread of sum c_p((xB+y_p)^3-(xB+y0)^3) mod bB^3 < 2 sum c_p bB^2) on each joint class; (1) with q of the set;
    X3 consequence m <= 3 + 3Q'/B for consecutive triples with h1 h2 >= 4bB/3.  mutant: spread < 2 bB^2.
*/
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 b, s, B, N, bB;
static uint32_t *Wt;
static int np; static u64 ps[16], pv[16];
static double F, r, Gam, tt;
static u64 rngstate;
static u64 rnd(void) { rngstate ^= rngstate << 13; rngstate ^= rngstate >> 7; rngstate ^= rngstate << 17; return rngstate; }
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static u64 Wf(u64 x, u64 y) { u128 n = (u128)x * B + y; u128 n3 = n * n * n; return (u64)((n3 / ((u128)b * B * B)) % B); }
static u64 cubemod(u64 z, u64 K) { u128 zz = z % K; return (u64)((zz * zz % K) * zz % K); }

/* counters */
static u64 c_pairs, c_cls, p2_fail, p2_mut, p3_n, p3_fail, p3_mut, p4_n, p4_fail, p4_mut;
static u64 p1_n, p1_fail, p1s_n, p1s_fail, p1m_fail, p1mut, arc_n, arc_fail, arc_mut;
static double p1_worst, arc_worst, p4_worst;
static u64 s3_n, s3_fail, s3_mut;
static u64 st_n, st_sel_fail, st_arc_fail, st_arc_mut, st_p1_fail, st_x3_n, st_x3_fail;
static double st_p1_worst; static int verbose;

static int cmpu64(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c; return x < y ? -1 : x > y; }

static double preabs(u64 q) {
  u64 J = B / (2 * b * b); double W = 2.0 * N - 1, R = (double)N;
  return (M_PI * M_PI / 4) * (W / J + Gam * W / sqrt((double)q) + M_PI * M_PI * sqrt(2.0) * r * r * r / (4 * R));
}

static void do_class(u64 *xs, int k, u64 y0, u64 y1, u64 Q, u64 D, u64 T, u64 U, u64 V, int rig) {
  c_cls++;
  /* P2 */
  int any2 = 0, any1 = 0;
  for (int i = 0; i < k; i++) {
    u64 ri = xs[i] % Q; u64 ks[3]; int nk = 0;
    for (int j = 0; j < k; j++) if (xs[j] % Q == ri) {
      u64 kk = (xs[j] / Q) % D; int seen = 0;
      for (int z = 0; z < nk; z++) if (ks[z] == kk) seen = 1;
      if (!seen) { if (nk < 3) ks[nk] = kk; nk++; }
    }
    if (nk > 2) any2 = 1;
    if (nk > 1) any1 = 1;
  }
  p2_fail += any2; p2_mut += any1;
  if (rig) {
    u64 K = b * T * T * T, K2 = K * ps[0];
    p3_n++;
    u64 a0 = cubemod(T * xs[0] + U, K), b0 = cubemod(T * xs[0] + V, K);
    u64 a2 = cubemod(T * xs[0] + U, K2), b2 = cubemod(T * xs[0] + V, K2);
    int f = 0, m = 0;
    for (int i = 1; i < k; i++) {
      if (cubemod(T * xs[i] + U, K) != a0 || cubemod(T * xs[i] + V, K) != b0) f = 1;
      if (cubemod(T * xs[i] + U, K2) != a2 || cubemod(T * xs[i] + V, K2) != b2) m = 1;
    }
    p3_fail += f; p3_mut += m;
  }
}

static void pair(u64 y0, u64 y1, u64 *ord, u64 *buf, u64 *tmp) {
  /* ord: indices i (x = B+i) sorted by W(.,y0) */
  c_pairs++;
  u64 d = y1 - y0, sg = y0 + y1;
  u64 G = gcdu(bB, 3 * d), Q = bB / G, a = 3 * d / G;
  u64 aS = (a * sg) % B; u64 D = B / gcdu(B, aS);
  u64 T0 = B / gcdu(B, y0), T1 = B / gcdu(B, y1);
  u64 T = T0 / gcdu(T0, T1) * T1, U = y0 * T / B, V = y1 * T / B;
  int rig = 0;
  if (T <= 2000000) { u128 K = (u128)b * T * T * T; if (K <= B) rig = 1; }
  u64 mmax = 1;
  u64 i = 0;
  while (i < N) {
    u64 j = i; uint32_t w0 = Wt[y0 * N + ord[i]];
    while (j < N && Wt[y0 * N + ord[j]] == w0) j++;
    if (j - i >= 2) {
      int k = (int)(j - i);
      for (int z = 0; z < k; z++) tmp[z] = ((u64)Wt[y1 * N + ord[i + z]] << 32) | (ord[i + z]);
      qsort(tmp, k, sizeof(u64), cmpu64);
      int z = 0;
      while (z < k) {
        int e = z; while (e < k && (tmp[e] >> 32) == (tmp[z] >> 32)) e++;
        if (e - z >= 2) {
          for (int c = z; c < e; c++) buf[c - z] = B + (tmp[c] & 0xffffffffu);
          do_class(buf, e - z, y0, y1, Q, D, T, U, V, rig);
          if ((u64)(e - z) > mmax) mmax = e - z;
        }
        z = e;
      }
    }
    i = j;
  }
  if (rig) {
    double bnd = pow(3.0, np) * (double)(V - U) * (double)(V - U) * ceil((double)N / ((double)b * T * T));
    p4_n++; if (mmax > bnd) p4_fail++;
    if (mmax > (double)(V - U) * (V - U) * ceil((double)N / ((double)b * T * T))) p4_mut++;
    if (mmax / bnd > p4_worst) p4_worst = mmax / bnd;
  }
  u64 J = B / (2 * b * b);
  u64 M = G / gcdu(3, G);
  if (J >= 2) {
    double pb = preabs(Q); p1_n++;
    if (mmax > pb) p1_fail++;
    if (mmax > pb / 8) p1mut++;
    if (mmax / pb > p1_worst) p1_worst = mmax / pb;
  }
  if (15.0 * b * b * b <= 6 * r) { p1s_n++; if (mmax > 20 * F * r * r / sqrt((double)Q) + 24 * r) p1s_fail++; }
  if ((double)mmax * mmax > 4096 * F * F * r * r * M) p1m_fail++;
}

/* arc count for a pair: phase numerator mod bB^2: 3d x^2 B + 3 d sigma x ; arc radius b^2/B -> b^3 B in these units */
static void arc_pair(u64 y0, u64 y1, u64 *vals) {
  u64 d = y1 - y0, sg = y0 + y1; u64 mod = bB * B;
  for (u64 i = 0; i < N; i++) {
    u64 x = B + i;
    u128 v = (u128)3 * d % mod * ((u128)x * x % mod) % mod * B % mod + (u128)3 * d * sg % mod * x % mod;
    vals[i] = (u64)(v % mod);
  }
  qsort(vals, N, sizeof(u64), cmpu64);
  u64 width = 2 * b * b * b * B; /* open arc of length 2 b^2/B: count points with spread < width */
  u64 best = 0, j = 0;
  for (u64 i = 0; i < N; i++) { /* window starting at vals[i], circular */
    if (j < i) j = i;
    while (1) {
      u64 nj = j + 1; if (nj >= i + N) break;
      u64 vj = nj < N ? vals[nj] : vals[nj - N] + mod;
      if (vj - vals[i] < width) j = nj; else break;
    }
    if (j - i + 1 > best) best = j - i + 1;
  }
  u64 G = gcdu(bB, 3 * d), Q = bB / G;
  double pb = preabs(Q);
  arc_n++; if (best > pb) arc_fail++; if (best > pb / 8) arc_mut++;
  if (best / pb > arc_worst) arc_worst = best / pb;
}

static void single_cols(void) {
  u64 *ord = malloc(N * sizeof(u64));
  for (u64 y = 0; y < B; y++) {
    u64 T = B / gcdu(B, y); u128 K = (u128)b * T * T * T; if (K > B) continue;
    u64 U = y * T / B, Kk = (u64)K, K2 = Kk * ps[0];
    /* group by window value: use a hash by sorting */
    for (u64 i = 0; i < N; i++) ord[i] = ((u64)Wt[y * N + i] << 32) | i;
    qsort(ord, N, sizeof(u64), cmpu64);
    u64 i = 0;
    while (i < N) {
      u64 j = i; while (j < N && (ord[j] >> 32) == (ord[i] >> 32)) j++;
      if (j - i >= 2) {
        s3_n++;
        u64 x0 = B + (ord[i] & 0xffffffffu);
        u64 c0 = cubemod(T * x0 + U, Kk), c2 = cubemod(T * x0 + U, K2); int f = 0, m = 0;
        for (u64 z = i + 1; z < j; z++) { u64 x = B + (ord[z] & 0xffffffffu);
          if (cubemod(T * x + U, Kk) != c0) f = 1; if (cubemod(T * x + U, K2) != c2) m = 1; }
        s3_fail += f; s3_mut += m;
      }
      i = j;
    }
  }
  free(ord);
}

static u64 vpu(u64 n, u64 p) { u64 v = 0; if (!n) return 99; while (n % p == 0) { n /= p; v++; } return v; }

static void set_test(u64 *Y, int n) {
  /* Y sorted ascending */
  u64 y0 = Y[0]; u64 G = bB;
  for (int i = 1; i < n; i++) G = gcdu(G, 3 * (Y[i] - y0));
  u64 q = bB / G, M = G / gcdu(3, G);
  /* selector */
  u128 asum = 0; u64 csum = 0; u64 sel[16]; u64 cp[16]; int ns = 0;
  for (int k = 0; k < np; k++) if (q % ps[k] == 0) {
    u64 c = b; for (u64 e = 0; e < pv[k]; e++) c /= ps[k];
    int f = -1; for (int i = 1; i < n; i++) if (((3 * (Y[i] - y0)) / G) % ps[k]) { f = i; break; }
    if (f < 0) { st_sel_fail++; return; }
    sel[ns] = Y[f]; cp[ns] = c; ns++; csum += c; asum += (u128)c * 3 * (Y[f] - y0);
  }
  u64 ag = gcdu(bB, (u64)(asum % bB));
  if (ag != G || csum > b * b) st_sel_fail++;
  st_n++;
  /* joint classes over all columns: key = sequence of windows; do by hashing via sort of 64-bit mix plus verify */
  u64 *key = malloc(N * sizeof(u64) * 2);
  for (u64 i = 0; i < N; i++) { u64 h = 1469598103934665603ULL; for (int c = 0; c < n; c++) { h ^= Wt[Y[c] * N + i]; h *= 1099511628211ULL; }
    key[2 * i] = h; key[2 * i + 1] = i; }
  /* sort pairs by h */
  u64 *idx = malloc(N * sizeof(u64)); for (u64 i = 0; i < N; i++) idx[i] = (key[2 * i] & ~0xffffffULL) | i; /* N < 2^24 */
  qsort(idx, N, sizeof(u64), cmpu64);
  u64 mod = bB * B * B; /* bB^3 */
  u64 width = 2 * (csum ? csum : 1) * bB * B, wmut = 2 * bB * B;
  u64 mmax = 1; u64 i = 0; u64 *vals = malloc(N * sizeof(u64));
  while (i < N) {
    u64 j = i; while (j < N && (idx[j] >> 24) == (idx[i] >> 24)) j++;
    if (j - i >= 2) {
      /* verify windows equal (hash collision guard): split by exact compare to first */
      u64 i0 = idx[i] & 0xffffff; int k = 0;
      for (u64 z = i; z < j; z++) { u64 ii = idx[z] & 0xffffff; int eq = 1;
        for (int c = 0; c < n; c++) if (Wt[Y[c] * N + ii] != Wt[Y[c] * N + i0]) eq = 0;
        if (eq) { u64 x = B + ii; u128 v = 0;
          for (int t = 0; t < ns; t++) { u128 a1 = (u128)x * B + sel[t], a0 = (u128)x * B + y0;
            u128 d3 = ((a1 % mod) * (a1 % mod) % mod * (a1 % mod) + mod - (a0 % mod) * (a0 % mod) % mod * (a0 % mod) % mod) % mod;
            v = (v + d3 * cp[t]) % mod; }
          vals[k++] = (u64)v; } }
      if (k >= 2) {
        if ((u64)k > mmax) mmax = k;
        qsort(vals, k, sizeof(u64), cmpu64);
        u64 gap = vals[0] + mod - vals[k - 1];
        for (int z = 1; z < k; z++) if (vals[z] - vals[z - 1] > gap) gap = vals[z] - vals[z - 1];
        u64 spread = mod - gap;
        if (ns > 0 && spread >= width) st_arc_fail++;
        if (ns > 0 && spread >= wmut) st_arc_mut++;
      }
    }
    i = j;
  }
  if (verbose) printf("set:"), ({ for (int c = 0; c < n; c++) printf(" %llu", (unsigned long long)Y[c]); 0; }),
    printf(" | G=%llu q=%llu M=%llu sum c_p=%llu gcd(bB,a)=%llu largest joint class m=%llu ; (1a) 20F r^2/sqrt q + 24r = %.1f ; (1b) 4096F^2 r^2 M = %.1f vs m^2 = %llu\n",
      (unsigned long long)G, (unsigned long long)q, (unsigned long long)M, (unsigned long long)csum, (unsigned long long)ag, (unsigned long long)mmax,
      20 * F * r * r / sqrt((double)q) + 24 * r, 4096 * F * F * r * r * M, (unsigned long long)(mmax * mmax));
  if (15.0 * b * b * b <= 6 * r) { double bd = 20 * F * r * r / sqrt((double)q) + 24 * r; if (mmax > bd) st_p1_fail++; if (mmax / bd > st_p1_worst) st_p1_worst = mmax / bd; }
  if ((double)mmax * mmax > 4096 * F * F * r * r * M) st_p1_fail++;
  /* X3 consequence on consecutive triples */
  for (int c = 0; c + 2 < n; c++) {
    u64 h1 = Y[c + 1] - Y[c], h2 = Y[c + 2] - Y[c + 1];
    if (3.0 * h1 * h2 >= 4.0 * bB) {
      u64 kk = gcdu(h1, h2); double Qp = (double)h1 * h2 * (h1 + h2) / kk;
      /* largest joint class of the three columns */
      u64 m3 = 1;
      u64 *t3 = malloc(N * sizeof(u64));
      for (u64 z = 0; z < N; z++) t3[z] = (((u64)Wt[Y[c] * N + z] * B + Wt[Y[c + 1] * N + z]) * B + Wt[Y[c + 2] * N + z]);
      qsort(t3, N, sizeof(u64), cmpu64);
      u64 z = 0; while (z < N) { u64 e = z; while (e < N && t3[e] == t3[z]) e++; if (e - z > m3) m3 = e - z; z = e; }
      free(t3);
      st_x3_n++; if (m3 > 3 + 3 * Qp / B) st_x3_fail++;
    }
  }
  free(key); free(idx); free(vals);
}

int main(int argc, char **argv) {
  if (argc < 6) { fprintf(stderr, "usage\n"); return 1; }
  b = atoll(argv[1]); s = atoll(argv[2]); u64 npairs = atoll(argv[3]); int nsets = atoi(argv[4]); rngstate = atoll(argv[5]) | 1;
  B = 1; for (u64 i = 0; i < s; i++) B *= b; N = (b - 1) * B; bB = b * B;
  { u64 n = b; for (u64 p = 2; p * p <= n; p++) if (n % p == 0) { ps[np] = p; pv[np] = 0; while (n % p == 0) { n /= p; pv[np]++; } np++; }
    if (n > 1) { ps[np] = n; pv[np] = 1; np++; } }
  F = pow(1.5, np > 2 ? np - 2 : 0); r = sqrt((double)bB); tt = cbrt((double)b);
  Gam = sqrt(2.0); for (int k = 0; k < np; k++) Gam *= 1 + 1 / sqrt((double)ps[k]);
  Wt = malloc(B * N * sizeof(uint32_t));
  if (!Wt) { fprintf(stderr, "oom\n"); return 1; }
  for (u64 y = 0; y < B; y++) for (u64 i = 0; i < N; i++) Wt[y * N + i] = (uint32_t)Wf(B + i, y);
  single_cols();
  u64 *ord = malloc(N * sizeof(u64)), *buf = malloc(N * sizeof(u64)), *tmp = malloc(N * sizeof(u64)), *vals = malloc(N * sizeof(u64));
  u64 last_y0 = (u64)-1;
  /* pair list */
  u64 cap = npairs ? npairs * 2 + 100000 : 0; u64 *pl = NULL; u64 npl = 0;
  if (npairs) {
    pl = malloc(cap * 2 * sizeof(u64));
    for (u64 i = 0; i < npairs; i++) { u64 a = rnd() % B, c = rnd() % B; if (a == c) continue; if (a > c) { u64 t = a; a = c; c = t; } pl[2 * npl] = a; pl[2 * npl + 1] = c; npl++; }
    /* structured: delta = m * p^e or m * B/b^k, several y0 */
    for (u64 rep = 0; rep < 2000 && npl < cap; rep++) {
      u64 y0 = rnd() % B; int k = rnd() % np; u64 pe = 1; u64 e = rnd() % (pv[k] * s + 2); for (u64 z = 0; z < e && pe * ps[k] < B; z++) pe *= ps[k];
      for (u64 m = 1; m <= 6 && npl < cap; m++) { u64 y1 = y0 + m * pe; if (y1 < B) { pl[2 * npl] = y0; pl[2 * npl + 1] = y1; npl++; } }
    }
    /* sort by y0 to reuse ord */
    qsort(pl, npl, 2 * sizeof(u64), cmpu64);
  }
  u64 total = npairs ? npl : B * (B - 1) / 2;
  u64 y0 = 0, y1 = 0; u64 pi = 0;
  for (u64 t = 0; t < total; t++) {
    if (npairs) { y0 = pl[2 * pi]; y1 = pl[2 * pi + 1]; pi++; }
    else { if (t == 0) { y0 = 0; y1 = 1; } else { y1++; if (y1 >= B) { y0++; y1 = y0 + 1; } } }
    if (y0 != last_y0) {
      for (u64 i = 0; i < N; i++) tmp[i] = ((u64)Wt[y0 * N + i] << 32) | i;
      qsort(tmp, N, sizeof(u64), cmpu64);
      for (u64 i = 0; i < N; i++) ord[i] = tmp[i] & 0xffffffffu;
      last_y0 = y0;
    }
    pair(y0, y1, ord, buf, tmp);
    if (t % 97 == 0 && arc_n < 3000 && B / (2 * b * b) >= 2) arc_pair(y0, y1, vals);
  }
  /* sets */
  for (int z = 0; z < nsets; z++) {
    int n = 3 + rnd() % 3; u64 Y[8]; int k = 0;
    while (k < n) { u64 y = rnd() % B; int dup = 0; for (int c = 0; c < k; c++) if (Y[c] == y) dup = 1; if (!dup) Y[k++] = y; }
    if (z % 2) { /* structured: common difference with high valuation */ u64 st = 1; int kk = rnd() % np; for (u64 e = 0; e < pv[kk] * (s - 1) && st * ps[kk] * n < B; e++) st *= ps[kk];
      u64 base = rnd() % (B - st * n); for (int c = 0; c < n; c++) Y[c] = base + st * (c + 1 + (rnd() % 2) * (c > 0)); }
    for (int a = 0; a < n; a++) for (int c = a + 1; c < n; c++) if (Y[c] < Y[a]) { u64 t = Y[a]; Y[a] = Y[c]; Y[c] = t; }
    int ok = 1; for (int a = 1; a < n; a++) if (Y[a] == Y[a - 1]) ok = 0; for (int a = 0; a < n; a++) if (Y[a] >= B) ok = 0; if (!ok) continue;
    set_test(Y, n);
  }
  if (argc > 6) { verbose = 1; /* explicit set */ u64 Y[8]; int n = 0; for (int a = 6; a < argc && n < 8; a++) Y[n++] = atoll(argv[a]); set_test(Y, n);
    printf("explicit set given: tested\n"); }
  printf("b=%llu s=%llu B=%llu N=%llu omega=%d F=%.3f Gamma=%.4f r=%.2f J=%llu 15b^3<=6r:%d mode=%s\n", (unsigned long long)b, (unsigned long long)s,
    (unsigned long long)B, (unsigned long long)N, np, F, Gam, r, (unsigned long long)(B / (2 * b * b)), 15.0 * b * b * b <= 6 * r, npairs ? "sampled" : "all pairs");
  printf(" pairs=%llu classes(>=2)=%llu\n", (unsigned long long)c_pairs, (unsigned long long)c_cls);
  printf(" P2 progression <=2 k-classes mod D: fails=%llu | mutant(<=1) fails=%llu\n", (unsigned long long)p2_fail, (unsigned long long)p2_mut);
  printf(" P3 pair rigidity mod bT^3 (bT^3<=B): classes=%llu fails=%llu | mutant(p*bT^3) fails=%llu\n", (unsigned long long)p3_n, (unsigned long long)p3_fail, (unsigned long long)p3_mut);
  printf(" P4 count m<=3^w (V-U)^2 ceil(N/bT^2): pairs=%llu fails=%llu worst=%.4f | mutant(no 3^w) fails=%llu\n", (unsigned long long)p4_n, (unsigned long long)p4_fail, p4_worst, (unsigned long long)p4_mut);
  printf(" P1 pre-absorbed (1), pair maxima: n=%llu fails=%llu worst=%.4f | mutant(/8) fails=%llu ; stated (1a) n=%llu fails=%llu ; (1b) m^2 fails=%llu\n",
    (unsigned long long)p1_n, (unsigned long long)p1_fail, p1_worst, (unsigned long long)p1mut, (unsigned long long)p1s_n, (unsigned long long)p1s_fail, (unsigned long long)p1m_fail);
  printf(" ARC count vs pre-absorbed: n=%llu fails=%llu worst=%.4f | mutant(/8) fails=%llu\n", (unsigned long long)arc_n, (unsigned long long)arc_fail, arc_worst, (unsigned long long)arc_mut);
  printf(" S3 single-column rigidity: classes=%llu fails=%llu | mutant fails=%llu\n", (unsigned long long)s3_n, (unsigned long long)s3_fail, (unsigned long long)s3_mut);
  printf(" sets=%llu selector fails=%llu combined-arc fails=%llu | mutant(arc 2/B) fails=%llu ; (1) on sets fails=%llu worst(1a)=%.4f ; X3 m<=3+3Q'/B n=%llu fails=%llu\n",
    (unsigned long long)st_n, (unsigned long long)st_sel_fail, (unsigned long long)st_arc_fail, (unsigned long long)st_arc_mut, (unsigned long long)st_p1_fail, st_p1_worst, (unsigned long long)st_x3_n, (unsigned long long)st_x3_fail);
  return 0;
}
