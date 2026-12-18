/* PR 84 referee B: exact ends J, K and first window collision for units x = Z + a*N, m = h*N.
   Digits from the definitions: high digits of (x/m)^2, (x/m)^3 by long division; low (b-adic) digits of
   x^2/m^2 and -x^3/m^3 via r_i = b^-(i+1) p mod q, digit_i = floor(b r_i / q) (validated against plain b-adic
   division in check_small.py). Residues mod m^n kept in base m (n <= 3), exact for m < 2^60.
   Usage: arcs_b MODE [args]; see main(). One process, single thread. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;

static u64 M, B;
typedef struct { int n; u64 r[4]; } bn;

static u64 hstep(bn *x) { /* d = floor(r*b/m^n); r <- r*b mod m^n */
  u64 carry = 0, prev = 0;
  for (int i = 0; i < x->n; i++) { u64 old = x->r[i]; u64 t = old + prev + carry; carry = t / M; x->r[i] = t % M; prev = old; }
  return prev + carry;
}
static u64 hdigit(const bn *x) { bn y = *x; return hstep(&y); }
static void lstep(bn *x) { /* r <- r * b^-1 mod m^n */
  i128 v = 0; for (int i = 0; i < x->n; i++) v += (i & 1) ? -(i128)x->r[i] : (i128)x->r[i];
  i64 vb = (i64)(v % (i128)B); if (vb < 0) vb += B;
  u64 t = (x->n & 1) ? (u64)vb : (B - (u64)vb) % B;   /* r + t q = 0 mod b, q = (-1)^n mod b */
  u64 c[5]; for (int i = 0; i < x->n; i++) c[i] = x->r[i]; c[x->n] = t;
  u128 rem = 0; u64 out[5];
  for (int i = x->n; i >= 0; i--) { u128 cur = rem * M + c[i]; out[i] = (u64)(cur / B); rem = cur % B; }
  if (rem != 0 || out[x->n] != 0) { fprintf(stderr, "lstep invariant broken\n"); exit(3); }
  for (int i = 0; i < x->n; i++) x->r[i] = out[i];
}
static bn from_u128(u128 v, int n) { bn x; x.n = n; for (int i = 0; i < 4; i++) { x.r[i] = (u64)(v % M); v /= M; } return x; }

/* hash set with stamps */
#define HB 24
#define HS (1u << HB)
static u64 *hk; static uint32_t *hst; static uint32_t stamp = 0;
static int hins(u64 v) { /* 1 if present */
  u64 h = (v * 0x9E3779B97F4A7C15ULL) >> (64 - HB);
  while (hst[h] == stamp) { if (hk[h] == v) return 1; h = (h + 1) & (HS - 1); }
  hst[h] = stamp; hk[h] = v; return 0;
}
static void hclear(void) { stamp++; if (stamp == 0) { memset(hst, 0, sizeof(uint32_t) * HS); stamp = 1; } }

static u64 x2q, x2s; /* x^2 = x2q*m + x2s */
static bn X3; /* x^3 base m */
static void setx(u64 x) {
  u128 sq = (u128)x * x; x2q = (u64)(sq / M); x2s = (u64)(sq % M);
  u128 a = (u128)x * x2s, c = (u128)x * x2q; /* x^3 = c*m + a */
  u64 a0 = (u64)(a % M), a1 = (u64)(a / M); u64 c0 = (u64)(c % M), c1 = (u64)(c / M);
  u64 t = c0 + a1; X3.n = 3; X3.r[0] = a0; X3.r[1] = t % M; X3.r[2] = c1 + t / M; X3.r[3] = 0;
}

#define CAPD 6000000ULL
/* K: largest u <= L-1 with forced digits distinct, >= 7 by convention. -1 if undetermined (cap). */
static i64 endK(u64 L) {
  bn s = from_u128((u128)x2q * M + x2s, 2), c = X3;
  u64 sd[4], cd[4]; for (int i = 1; i <= 3; i++) { sd[i] = hstep(&s); cd[i] = hstep(&c); }
  int z2 = 0; while (z2 < 3 && sd[z2 + 1] == 0) z2++;
  int z3 = 0; while (z3 < 3 && cd[z3 + 1] == 0) z3++;
  u64 spos = 3, cpos = 3; /* positions already generated */
  hclear();
  for (u64 u = 1;; u++) {
    if (u - 1 >= L - 1) return (i64)(L - 1);
    if (u > CAPD) return -1;
    if (u >= 4 && u - 3 >= (u64)z2 + 1) { u64 p = u - 3, d; if (p <= 3) d = sd[p]; else { d = hstep(&s); spos++; if (spos != p) exit(5); } if (hins(d)) return (i64)((u - 1) > 7 ? (u - 1) : 7); }
    if (u >= 5 && u - 4 >= (u64)z3 + 1) { u64 p = u - 4, d; if (p <= 3) d = cd[p]; else { d = hstep(&c); cpos++; if (cpos != p) exit(5); } if (hins(d)) return (i64)((u - 1) > 7 ? (u - 1) : 7); }
  }
}
static u64 sq_y0, sq_run;
static void set_run(void) { bn s = from_u128((u128)M * M - ((u128)x2q * M + x2s), 2); lstep(&s); sq_run = 0;
  while (hdigit(&s) == M) { sq_run++; lstep(&s); if (sq_run > 60) { fprintf(stderr, "long carry run\n"); exit(7); } } }
static i64 endJ(u64 L) {
  bn s = from_u128((u128)M * M - ((u128)x2q * M + x2s), 2); lstep(&s); /* r_0 for -p/m^2, p = m^2 - x^2 */
  bn c = X3; lstep(&c);
  int carry = 1; hclear();
  for (u64 v = 1;; v++) {
    if (v - 1 >= L - 1) return (i64)(L - 1);
    if (v > CAPD) return -1;
    u64 ds = hdigit(&s) + carry; if (ds == B) { ds = 0; carry = 1; } else carry = 0;
    if (v == 1) sq_y0 = hdigit(&s);
    u64 dc = hdigit(&c);
    lstep(&s); lstep(&c);
    if (hins(ds)) return (i64)(v - 1);
    if (hins(dc)) return (i64)(v - 1);
  }
}
static u64 invmod(u64 a, u64 n) { i128 t = 0, nt = 1, r = n, nr = a % n; while (nr) { i128 q = r / nr, tmp; tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; } if (r != 1) return 0; if (t < 0) t += n; return (u64)t; }
static u128 mulmod(u128 a, u128 b, u128 n) { u128 r = 0; a %= n; while (b) { if (b & 1) { r += a; if (r >= n) r -= n; } a += a; if (a >= n) a -= n; b >>= 1; } return r; }
static u128 powmod(u128 a, u64 e, u128 n) { u128 r = 1 % n; a %= n; while (e) { if (e & 1) r = mulmod(r, a, n); a = mulmod(a, a, n); e >>= 1; } return r; }

/* first window collision. eps=1: k in [2, min(lim,E-5)], cube digit pos k+1 vs square digit j=rho+1, rho in [1,E-4].
   eps=-1: k in [-min(lim,E), -1], cube low pos -k-1 vs low square kappa = rho-1, rho in [3,E-2].
   returns |k| or 0 if none; *rho out. The match is re-verified from the definitions (powmod). */
static long long nverify = 0;
static u64 coll(int eps, u64 E, u64 lim, u64 *rho_out) {
  u64 s = x2s, q2 = x2q, si = invmod(s, M); if (!si) { fprintf(stderr, "s not unit\n"); exit(4); }
  if (eps == 1) {
    bn c = X3; u64 kmax = lim < E - 5 ? lim : E - 5;
    hstep(&c); hstep(&c); /* positions 1,2 */
    for (u64 k = 2; k <= kmax; k++) {
      u64 D = hstep(&c); /* position k+1 */
      u64 N;
      if (D + s < M) N = D; else if (D >= 1 && D - 1 + s >= M) N = D - 1; else continue;
      u64 jm1 = (u64)((u128)((N + M - q2) % M) * si % M);
      if (jm1 >= 1 && jm1 <= E - 4) {
        /* verify: digit j of (x/m)^2 = floor(b * (x^2 b^(j-1) mod m^2) / m^2) */
        u128 m2 = (u128)M * M; u128 r = mulmod(((u128)q2 * M + s), powmod(B, jm1, m2), m2);
        bn rb = from_u128(r, 2); u64 y = hdigit(&rb); nverify++;
        if (y != D) { fprintf(stderr, "VERIFY FAIL high m=%llu k=%llu\n", (unsigned long long)M, (unsigned long long)k); exit(6); }
        *rho_out = jm1; return k;
      }
    }
    return 0;
  } else {
    bn c = X3; lstep(&c); u64 kmax = lim < E ? lim : E;
    for (u64 kk = 1; kk <= kmax; kk++) {
      u64 D = hdigit(&c); lstep(&c); /* low position kk-1, k = -kk */
      u64 N;
      if (D < s) N = D; else if (D >= s + 1) N = D - 1; else continue;
      u64 rho = (u64)((u128)((N + q2 + 1) % M) * si % M);
      if (rho >= 3 && rho <= E - 2) {
        u128 m2 = (u128)M * M; u128 p = m2 - ((u128)q2 * M + s);
        u128 binv = m2 - M + 1; /* (1+m)(1-m) = 1 mod m^2 */
        u128 r = mulmod(p, powmod(binv, rho, m2), m2); /* r_kappa = b^-(kappa+1) p, kappa+1 = rho */
        bn rb = from_u128(r, 2); u64 y = hdigit(&rb);
        if (rho - 1 < sq_run) y = 0; else if (rho - 1 == sq_run) { y = y + 1; if (y == B) exit(7); } /* +1 of x^2/m^2 = 1 + (-p/m^2) */
        nverify++;
        if (y != D) { fprintf(stderr, "VERIFY FAIL low m=%llu k=%llu\n", (unsigned long long)M, (unsigned long long)kk); exit(6); }
        *rho_out = rho; return kk;
      }
    }
    return 0;
  }
}
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }

/* stats */
typedef struct { long long units, ends, longend, nocoll, undet; double worst_ratio; u64 wm, wx; int weps; double worst_end; u64 em, ex; } stat_t;
static void stat0(stat_t *st) { memset(st, 0, sizeof *st); }

/* run all units of (h,N). doends: compute J,K. Returns number of failures. verbose: print each end. */
static int do_base(u64 h, u64 N, int doends, stat_t *st, FILE *fail, int verbose) {
  M = h * N; B = M + 1; u64 E = (M + 9) / 10, L = (B + 4) / 5;
  double Ks = sqrt(2.0 * (double)M) + 3.0 * (double)(h * h) + 1.0; u64 Kst = (u64)floor(Ks);
  int nf = 0;
  for (u64 a = 1; a < h; a++) {
    if (gcdu(a, h) != 1) continue;
    for (int zi = 0; zi < 2; zi++) {
      i64 Z = zi ? -1 : 1; u64 x = (u64)((i64)(a * N) + Z);
      if (gcdu(x, M) != 1) continue;
      st->units++; setx(x);
      i64 J = 0, K = 0;
      set_run();
      if (doends) { K = endK(L); J = endJ(L); }
      for (int e = 0; e < 2; e++) {
        int eps = e ? -1 : 1; st->ends++;
        u64 rho = 0; u64 lim = 4 * Kst + 100; /* look beyond K* to locate the first collision */
        u64 k = coll(eps, E, lim, &rho);
        i64 end = doends ? (eps == 1 ? K : J) : 0;
        double ratio = k ? (double)k / Ks : 1e9;
        if (k == 0 || (double)k > Ks) { st->nocoll++; nf++; if (fail) fprintf(fail, "NOCOLL h=%llu N=%llu m=%llu a=%llu Z=%lld eps=%d k=%llu Kstar=%.1f end=%lld E=%llu\n", (unsigned long long)h, (unsigned long long)N, (unsigned long long)M, (unsigned long long)a, (long long)Z, eps, (unsigned long long)k, Ks, (long long)end, (unsigned long long)E); }
        if (ratio > st->worst_ratio) { st->worst_ratio = ratio; st->wm = M; st->wx = x; st->weps = eps; }
        if (doends) {
          if (end < 0) { st->undet++; nf++; if (fail) fprintf(fail, "UNDET h=%llu m=%llu x=%llu eps=%d\n", (unsigned long long)h, (unsigned long long)M, (unsigned long long)x, eps); }
          else {
            if ((u64)end >= E) { st->longend++; nf++; if (fail) fprintf(fail, "LONG h=%llu N=%llu m=%llu a=%llu Z=%lld eps=%d end=%lld E=%llu k=%llu\n", (unsigned long long)h, (unsigned long long)N, (unsigned long long)M, (unsigned long long)a, (long long)Z, eps, (long long)end, (unsigned long long)E, (unsigned long long)k); }
            double fr = (double)end / (double)M; if (fr > st->worst_end) { st->worst_end = fr; st->em = M; st->ex = x; }
            /* consistency: a window collision at cube index k forces end < k+5 (high) or < k+1... checked loosely */
            if (k && eps == 1 && (u64)end > (k + 4 > rho + 3 ? k + 4 : rho + 3) && end > 7) { fprintf(stderr, "INCONSISTENT K m=%llu x=%llu K=%lld k=%llu rho=%llu\n", (unsigned long long)M, (unsigned long long)x, (long long)end, (unsigned long long)k, (unsigned long long)rho); exit(8); }
            if (k && eps == -1 && (u64)end > (k > rho ? k - 1 : rho - 1)) { fprintf(stderr, "INCONSISTENT J m=%llu x=%llu J=%lld k=%llu rho=%llu\n", (unsigned long long)M, (unsigned long long)x, (long long)end, (unsigned long long)k, (unsigned long long)rho); exit(8); }
          }
        }
        if (verbose) printf("h=%llu m=%llu x=%llu eps=%d end=%lld k=%llu rho=%llu Kstar=%.1f E=%llu\n", (unsigned long long)h, (unsigned long long)M, (unsigned long long)x, eps, (long long)end, (unsigned long long)k, (unsigned long long)rho, Ks, (unsigned long long)E);
      }
    }
  }
  return nf;
}
static u64 bound(u64 h) { u64 t = h * h + 2; return 2048 * t * t; }
static u64 rng = 88172645463325252ULL; static u64 xr(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return rng; }
static int isprime(u64 n) { if (n < 2) return 0; for (u64 p = 2; p * p <= n; p++) if (n % p == 0) return 0; return 1; }
static void pstat(const char *tag, u64 h, stat_t *st) {
  printf("%s h=%llu units=%lld ends=%lld long=%lld nocoll=%lld undet=%lld worst_k/K*=%.4f (m=%llu x=%llu eps=%d) worst_end/m=%.3g (m=%llu x=%llu)\n", tag, (unsigned long long)h, st->units, st->ends, st->longend, st->nocoll, st->undet, st->worst_ratio, (unsigned long long)st->wm, (unsigned long long)st->wx, st->weps, st->worst_end, (unsigned long long)st->em, (unsigned long long)st->ex);
  fflush(stdout);
}

int main(int argc, char **argv) {
  hk = malloc(sizeof(u64) * HS); hst = calloc(HS, sizeof(uint32_t)); if (!hk || !hst) return 2;
  if (argc < 2) return 1;
  const char *mode = argv[1];
  FILE *fail = stdout;
  if (!strcmp(mode, "one")) { /* one h N : verbose */
    u64 h = strtoull(argv[2], 0, 10), N = strtoull(argv[3], 0, 10); stat_t st; stat0(&st);
    do_base(h, N, 1, &st, fail, 1); pstat("one", h, &st);
  } else if (!strcmp(mode, "small")) { /* every unit-form digit for every h, N with m <= mmax: for check_small.py */
    u64 mmax = strtoull(argv[2], 0, 10);
    for (u64 h = 2; h <= 40; h++) for (u64 N = 2; h * N <= mmax; N++) if (h * N >= 80) { stat_t st; stat0(&st); do_base(h, N, 1, &st, NULL, 1); }
  } else if (!strcmp(mode, "above")) { /* h from h0 to h1 */
    u64 h0 = strtoull(argv[2], 0, 10), h1 = strtoull(argv[3], 0, 10);
    stat_t all; stat0(&all);
    for (u64 h = h0; h <= h1; h++) {
      stat_t st; stat0(&st); u64 N0 = (bound(h) + h - 1) / h; int nb = 0;
      for (u64 i = 0; i < 48; i++) { do_base(h, N0 + i, 1, &st, fail, 0); nb++; }                 /* just above, consecutive */
      for (int i = 0; i < 24; i++) { do_base(h, N0 + xr() % (2 * N0), 1, &st, fail, 0); nb++; }      /* random in [N0, 3N0) */
      { u64 n = N0; while (!isprime(n)) n++; do_base(h, n, 1, &st, fail, 0); nb++; }                  /* N prime */
      { u64 n = 1; while (n < N0) n <<= 1; do_base(h, n, 1, &st, fail, 0); nb++; }                    /* N power of 2 */
      { u64 n = ((N0 + h * h * h - 1) / (h * h * h)) * h * h * h; do_base(h, n, 1, &st, fail, 0); do_base(h, n + 1, 1, &st, fail, 0); nb += 2; } /* h^3 | N, N = 1 mod h^3 */
      { u64 n = ((N0 + 720719) / 720720) * 720720; do_base(h, n, 1, &st, fail, 0); nb++; }            /* smooth N */
      { u64 n = (u64)ceil(sqrt((double)N0)); u64 sq = n * n; do_base(h, sq, 1, &st, fail, 0); nb++; } /* N square */
      u64 far[3] = { 100000000000ULL, 1000000000000ULL, 4000000000000ULL };
      for (int f = 0; f < 3; f++) { u64 n = far[f] / h + (xr() % 1000); do_base(h, n, 1, &st, fail, 0); nb++; }
      pstat("above", h, &st);
      all.units += st.units; all.ends += st.ends; all.longend += st.longend; all.nocoll += st.nocoll; all.undet += st.undet;
      if (st.worst_ratio > all.worst_ratio) { all.worst_ratio = st.worst_ratio; all.wm = st.wm; all.wx = st.wx; all.weps = st.weps; }
      if (st.worst_end > all.worst_end) { all.worst_end = st.worst_end; all.em = st.em; all.ex = st.ex; }
    }
    pstat("ABOVE-ALL", 0, &all);
  } else if (!strcmp(mode, "below")) { /* h, Nlo, exhaustive N from Nlo to N0-1, or sampled */
    u64 h = strtoull(argv[2], 0, 10); int exh = atoi(argv[3]);
    u64 N0 = (bound(h) + h - 1) / h; stat_t st; stat0(&st);
    u64 lastlong = 0, lastnoc = 0;
    if (exh) {
      for (u64 N = 2; N < N0; N++) { stat_t t; stat0(&t); do_base(h, N, 1, &t, NULL, 0);
        if (t.longend) lastlong = h * N; if (t.nocoll) lastnoc = h * N;
        st.units += t.units; st.longend += t.longend; st.nocoll += t.nocoll; st.undet += t.undet; }
    } else {
      for (int i = 0; i < 600; i++) { double f = pow(10.0, -4.0 * i / 600.0); u64 N = (u64)(N0 * f); if (N < 2) continue; stat_t t; stat0(&t); do_base(h, N, 1, &t, NULL, 0);
        if (t.longend && h * N > lastlong) lastlong = h * N; if (t.nocoll && h * N > lastnoc) lastnoc = h * N;
        st.units += t.units; st.longend += t.longend; st.nocoll += t.nocoll; st.undet += t.undet; }
      for (u64 N = N0 - 1; N + 200 >= N0 && N >= 2; N--) { stat_t t; stat0(&t); do_base(h, N, 1, &t, NULL, 0);
        if (t.longend && h * N > lastlong) lastlong = h * N; if (t.nocoll && h * N > lastnoc) lastnoc = h * N;
        st.units += t.units; st.longend += t.longend; st.nocoll += t.nocoll; st.undet += t.undet; }
    }
    printf("below h=%llu bound=%llu exhaustive=%d units=%lld long=%lld nocoll(k>K* or none)=%lld undet=%lld largest_m_long=%llu largest_m_nocoll=%llu\n", (unsigned long long)h, (unsigned long long)bound(h), exh, st.units, st.longend, st.nocoll, st.undet, (unsigned long long)lastlong, (unsigned long long)lastnoc);
    fflush(stdout);
  } else if (!strcmp(mode, "prop6")) { /* every class N mod h^3 for h in {2,3,9}, m ~ 1e12, collision only */
    u64 hs[3] = { 2, 3, 9 };
    for (int hi = 0; hi < 3; hi++) { u64 h = hs[hi], h3 = h * h * h; u64 Nb = (1000000000000ULL / h / h3 + 1) * h3; stat_t st; stat0(&st);
      for (u64 r = 0; r < h3; r++) do_base(h, Nb + r, 0, &st, fail, 0);
      pstat("prop6", h, &st); }
  }
  fprintf(stderr, "verified collisions: %lld\n", nverify);
  return 0;
}
