/* Referee B, PR 78: longest Z-injective run of the cube digit Z(k) = floor(b*{F(k)/m}) (own code).
 * r(k) = X*(C(k,2) m^2 + k m + 1) mod m^3, Z(k) = floor(b r / m^3), b = m+1.
 * r kept as u*m^2 + v (0<=u<m, 0<=v<m^2); Z = u + [u m^2 + (m+1) v >= m^3].
 * Two-pointer sweep with a bitset: for every start a in a block, run(a) = first j - a with Z(j) in Z[a, j).
 * Window [a, a + m/12) has ceil(m/12) positions; it is collision-free iff run(a) >= W = ceil(m/12).
 * usage: scan tasks.txt nrand seed   (task line: tag m x Q T e)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 m, m2; static u128 M3, X;

static u128 mulmod(u128 a, u128 b, u128 M) { u128 r = 0; a %= M; b %= M;
  while (b) { if (b & 1) { r += a; if (r >= M) r -= M; } a += a; if (a >= M) a -= M; b >>= 1; } return r; }
static u128 smod(i128 a, u128 M) { i128 r = a % (i128)M; if (r < 0) r += (i128)M; return (u128)r; }

typedef struct { u64 ru, rv, du, dv; } stream;
static u64 su, sv; /* s = X m^2 mod m^3 */

static void split(u128 r, u64 *u, u64 *v) { *u = (u64)(r / m2); *v = (u64)(r % m2); }
static u128 r_at(i64 k) {
  i128 c2 = ((i128)k * ((i128)k - 1)) / 2;
  u128 t = mulmod(smod(c2, M3), (u128)m2, M3);
  t = (t + smod((i128)k * (i128)m, M3)) % M3;
  t = (t + 1) % M3;
  return mulmod(X, t, M3);
}
static void init(stream *s, i64 k) {
  split(r_at(k), &s->ru, &s->rv);
  u128 t = (mulmod(smod((i128)k, M3), (u128)m2, M3) + (u128)m) % M3;
  split(mulmod(X, t, M3), &s->du, &s->dv);
}
static inline void addto(u64 *u, u64 *v, u64 au, u64 av) {
  u64 nv = *v + av, c = 0; if (nv >= m2) { nv -= m2; c = 1; }
  u64 nu = *u + au + c; if (nu >= m) nu -= m; *u = nu; *v = nv;
}
static inline u64 zof(u64 u, u64 v) {
  u128 t = (u128)u * m2 + (u128)(m + 1) * v; return u + (t >= M3 ? 1 : 0);
}
static inline u64 cur(stream *s) { return zof(s->ru, s->rv); }
static inline void step(stream *s) { addto(&s->ru, &s->rv, s->du, s->dv); addto(&s->du, &s->dv, su, sv); }
static u64 zdirect(i64 k) { u128 r = r_at(k); return (u64)(((u128)(m + 1) * r) / M3); }

static u64 *bits; static u64 nwords;
static u64 rng = 88172645463325252ULL;
static u64 xr(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return rng; }

/* sweep starts a in [a0, a1]; returns max run, its start; counts windows with run >= W */
static void sweep(i64 a0, i64 a1, u64 W, u64 *best, i64 *bestA, u64 *nfail, u64 *minrun) {
  stream lead, trail; init(&lead, a0); init(&trail, a0);
  i64 j = a0; *best = 0; *bestA = a0; *nfail = 0; *minrun = UINT64_MAX;
  memset(bits, 0, nwords * 8);
  for (i64 a = a0; a <= a1; a++) {
    for (;;) {
      if ((u64)(j - a) >= W) break;           /* window already collision-free: refutation */
      u64 z = cur(&lead);
      if (bits[z >> 6] >> (z & 63) & 1) break;
      bits[z >> 6] |= 1ULL << (z & 63); step(&lead); j++;
    }
    u64 run = (u64)(j - a);
    if (run > *best) { *best = run; *bestA = a; }
    if (run < *minrun) *minrun = run;
    if (run >= W) (*nfail)++;
    u64 z = cur(&trail); bits[z >> 6] &= ~(1ULL << (z & 63)); step(&trail);
  }
}

int main(int argc, char **argv) {
  FILE *f = fopen(argv[1], "r"); int nrand = atoi(argv[2]); rng ^= (u64)atoll(argv[3]) * 0x9E3779B97F4A7C15ULL;
  double blockmul = argc > 4 ? atof(argv[4]) : 2.0;  /* central block half-width in units of m (capped) */
  char tag[64]; unsigned long long mm, xx; int Q, T, e;
  while (fscanf(f, "%63s %llu %llu %d %d %d", tag, &mm, &xx, &Q, &T, &e) == 6) {
    m = mm; m2 = m * m; M3 = (u128)m2 * m; X = (u128)xx * xx * xx;
    split(mulmod(X, (u128)m2, M3), &su, &sv);
    u64 W = (m + 11) / 12;
    nwords = (m + 1 + 63) / 64; bits = calloc(nwords, 8);
    /* validation of the stream against direct evaluation */
    int bad = 0; for (int t = 0; t < 3; t++) {
      i64 k0 = (i64)(xr() % (2 * m2)) - (i64)m2; stream s; init(&s, k0);
      for (int i = 0; i < 1000; i++) { if (i % 333 == 0 && cur(&s) != zdirect(k0 + i)) bad++; step(&s); }
    }
    /* central block: all starts in [-H0, H0] */
    double hw = blockmul * (double)m; double cap = argc > 5 ? atof(argv[5]) : 6e8; if (hw > cap) hw = cap;
    i64 H0 = (i64)hw;
    u64 best, nfail, minrun; i64 bestA;
    sweep(-H0, H0, W, &best, &bestA, &nfail, &minrun);
    printf("%s m=%llu x=%llu Q=%d T=%d e=%d W=%llu valbad=%d z(-1)=%llu z(0)=%llu | central[-%lld,%lld] maxrun=%llu at a=%lld margin=%lld fails=%llu\n",
      tag, mm, xx, Q, T, e, (unsigned long long)W, bad, (unsigned long long)zdirect(-1), (unsigned long long)zdirect(0),
      (long long)H0, (long long)H0, (unsigned long long)best, (long long)bestA, (long long)W - (long long)best, (unsigned long long)nfail);
    u64 rbest = 0; i64 rbestA = 0; u64 rfail = 0;
    for (int t = 0; t < nrand; t++) {
      i64 a0 = (i64)(xr() % (4 * m2)) - 2 * (i64)m2;
      u64 b2, nf2, mr2; i64 bA2; sweep(a0, a0 + (i64)(2 * W), W, &b2, &bA2, &nf2, &mr2);
      if (b2 > rbest) { rbest = b2; rbestA = bA2; } rfail += nf2;
    }
    printf("%s m=%llu x=%llu Q=%d T=%d e=%d   random %d blocks of %llu starts: maxrun=%llu at a=%lld margin=%lld fails=%llu\n",
      tag, mm, xx, Q, T, e, nrand, (unsigned long long)(2 * W + 1), (unsigned long long)rbest, (long long)rbestA,
      (long long)W - (long long)rbest, (unsigned long long)rfail);
    fflush(stdout); free(bits);
  }
  return 0;
}
