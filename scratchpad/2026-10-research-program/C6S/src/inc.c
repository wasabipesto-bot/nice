/* C6S incremental searcher. State n with n^2, n^3 and a digit-count table. A move (i, u) sets
 * n' = n + u*M*b^i. Because n*M (and n^2*M, n*M^2) are what the deltas need, a candidate is scored in time linear in
 * the size of n^3 plus the number of changed digits, instead of two full multiplications:
 *   n'^2 = n^2 + 2u (nM) b^i + u^2 M^2 b^2i
 *   n'^3 = n^3 + 3u (n^2 M) b^i + 3u^2 (n M^2) b^2i + u^3 M^3 b^3i.
 * Membership in I_b (n' < b^R, len(n'^2)+len(n'^3) = b) is checked exactly for every candidate.
 * Modes:
 *   greedy: sweeps over the columns in random order, apply the best move of a column if it is >= D (equal moves
 *           with probability peq); a sweep without strict improvement = local optimum -> restart from the seed with a
 *           new order (logs one line per restart: the best D of that descent).
 *   tabu:   each step evaluates every u in [-T,T] for `cs` random non-tabu columns, applies the best move even if it
 *           is worse; a column used stays tabu for `tt` steps. Logs the best D periodically.
 * Checkpoint: "D hex" lines for current and best; resume if present.
 * Usage: inc mode k n0hex M imin imax T p1 p2 seed seconds ckpt log [verify]
 *   greedy: p1 = peq (x1000), p2 unused; tabu: p1 = cs, p2 = tt; beam: p1 = width W, p2 = children per state C (<= 64).
 *   beam checkpoint: line 1 best, then the beam states (visited set is not saved).
 *   beam: environment FRAC (default 1) = probability that a column is expanded for a given state.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
int __gmpz_set_str(mpz *, const char *, int);
char *__gmpz_get_str(char *, int, const mpz *);
void __gmpz_set(mpz *, const mpz *);
void __gmpz_set_si(mpz *, long);
void __gmpz_mul(mpz *, const mpz *, const mpz *);
void __gmpz_mul_si(mpz *, const mpz *, long);
void __gmpz_mul_2exp(mpz *, const mpz *, unsigned long);
void __gmpz_add(mpz *, const mpz *, const mpz *);
size_t __gmpz_sizeinbase(const mpz *, int);
int __gmpz_cmp(const mpz *, const mpz *);

static int K; static uint32_t B; static long Rbits; static long M;
static mpz n, sq, cu, A1, A2, A3, M2, M3;      /* state */
static mpz n2, sq2, cu2, t1;                    /* scratch */
static uint32_t *cnt; static int D, L2, L3;
static uint64_t rs;
static inline uint64_t rnd(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }

static inline uint32_t field(const mpz *x, uint64_t p) {
  uint64_t bit = p * K, w = bit >> 6, o = bit & 63;
  if ((int64_t)w >= x->size) return 0;
  uint64_t v = x->d[w] >> o;
  if (o + K > 64 && (int64_t)(w + 1) < x->size) v |= x->d[w + 1] << (64 - o);
  return (uint32_t)(v & (B - 1));
}
static int lenb(const mpz *x) { return (int)((__gmpz_sizeinbase(x, 2) + K - 1) / K); }

static void full_state(void) {          /* recompute everything from n */
  __gmpz_mul(&sq, &n, &n); __gmpz_mul(&cu, &sq, &n);
  __gmpz_mul_si(&A1, &n, M); __gmpz_mul_si(&A2, &sq, M); __gmpz_mul(&A3, &n, &M2);
  L2 = lenb(&sq); L3 = lenb(&cu);
  memset(cnt, 0, sizeof(uint32_t) * B); D = 0;
  for (int p = 0; p < L2; p++) if (cnt[field(&sq, p)]++ == 0) D++;
  for (int p = 0; p < L3; p++) if (cnt[field(&cu, p)]++ == 0) D++;
}
static int full_score(const mpz *x) {
  static mpz s, c; static int init = 0; static uint32_t *st; static uint32_t g = 0;
  if (!init) { __gmpz_init(&s); __gmpz_init(&c); st = calloc(B, 4); init = 1; }
  if (x->size <= 0 || (long)__gmpz_sizeinbase(x, 2) > Rbits) return -1;
  __gmpz_mul(&s, x, x); __gmpz_mul(&c, &s, x);
  int l2 = lenb(&s), l3 = lenb(&c); if (l2 + l3 != (int)B) return -1;
  g++; int d = 0;
  for (int p = 0; p < l2; p++) { uint32_t v = field(&s, p); if (st[v] != g) { st[v] = g; d++; } }
  for (int p = 0; p < l3; p++) { uint32_t v = field(&c, p); if (st[v] != g) { st[v] = g; d++; } }
  return d;
}

/* changed digits between x (old) and y (new), both of nd digits, starting at limb w0 */
static int *chg_old, *chg_new; static int nchg;
static void diff(const mpz *x, const mpz *y, int nd, uint64_t w0) {
  int64_t ws = x->size > y->size ? x->size : y->size;
  int64_t last = -1;
  for (int64_t w = (int64_t)w0; w < ws; w++) {
    uint64_t a = w < x->size ? x->d[w] : 0, c = w < y->size ? y->d[w] : 0;
    if (a == c) continue;
    int64_t p0 = (w * 64) / K, p1 = (w * 64 + 63) / K;
    if (p0 <= last) p0 = last + 1;
    for (int64_t p = p0; p <= p1 && p < nd; p++) {
      uint32_t o = field(x, p), q = field(y, p);
      if (o != q) { chg_old[nchg] = o; chg_new[nchg] = q; nchg++; }
    }
    if (p1 > last) last = p1;
  }
}
/* evaluate move; returns D' or -1. Leaves n2, sq2, cu2 and the change list for apply(). */
static int eval(int i, long u) {
  unsigned long sh = (unsigned long)K * i;
  __gmpz_set_si(&t1, u * M); __gmpz_mul_2exp(&t1, &t1, sh); __gmpz_add(&n2, &n, &t1);
  if (n2.size <= 0 || (long)__gmpz_sizeinbase(&n2, 2) > Rbits) return -1;
  __gmpz_mul_si(&t1, &A1, 2 * u); __gmpz_mul_2exp(&t1, &t1, sh); __gmpz_add(&sq2, &sq, &t1);
  __gmpz_mul_si(&t1, &M2, u * u); __gmpz_mul_2exp(&t1, &t1, 2 * sh); __gmpz_add(&sq2, &sq2, &t1);
  __gmpz_mul_si(&t1, &A2, 3 * u); __gmpz_mul_2exp(&t1, &t1, sh); __gmpz_add(&cu2, &cu, &t1);
  __gmpz_mul_si(&t1, &A3, 3 * u * u); __gmpz_mul_2exp(&t1, &t1, 2 * sh); __gmpz_add(&cu2, &cu2, &t1);
  __gmpz_mul_si(&t1, &M3, u * u); __gmpz_mul_si(&t1, &t1, u); __gmpz_mul_2exp(&t1, &t1, 3 * sh); __gmpz_add(&cu2, &cu2, &t1);
  int l2 = lenb(&sq2), l3 = lenb(&cu2);
  if (l2 != L2 || l3 != L3) { if (l2 + l3 != (int)B) return -1; return -2; } /* length shift: score fully */
  nchg = 0;
  diff(&sq, &sq2, L2, sh / 64); diff(&cu, &cu2, L3, sh / 64);
  int d = D;
  for (int j = 0; j < nchg; j++) { if (--cnt[chg_old[j]] == 0) d--; if (cnt[chg_new[j]]++ == 0) d++; }
  for (int j = 0; j < nchg; j++) { cnt[chg_old[j]]++; cnt[chg_new[j]]--; }
  return d;
}
static int evalx(int i, long u) {   /* handles a length change by full scoring */
  int d = eval(i, u);
  if (d == -2) d = full_score(&n2);
  return d;
}
static void apply(int i, long u) {
  int d = eval(i, u);
  __gmpz_set(&n, &n2);
  if (d == -2) { full_state(); return; }
  __gmpz_set(&sq, &sq2); __gmpz_set(&cu, &cu2);
  for (int j = 0; j < nchg; j++) { cnt[chg_old[j]]--; cnt[chg_new[j]]++; }
  D = d;
  __gmpz_mul_si(&A1, &n, M); __gmpz_mul_si(&A2, &sq, M); __gmpz_mul(&A3, &n, &M2);
}

static char *buf;
static int readst(FILE *f, mpz *x) { int d; if (fscanf(f, "%d %s", &d, buf) != 2) return -1; __gmpz_set_str(x, buf, 16); return d; }
static void save(const char *fn, const mpz *cur, int Dc, const mpz *best, int Db) {
  char tmp[4096]; snprintf(tmp, sizeof tmp, "%s.tmp", fn);
  FILE *f = fopen(tmp, "w"); char *h;
  h = __gmpz_get_str(NULL, 16, cur); fprintf(f, "%d %s\n", Dc, h); free(h);
  h = __gmpz_get_str(NULL, 16, best); fprintf(f, "%d %s\n", Db, h); free(h);
  fclose(f); rename(tmp, fn);
}
static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + 1e-9 * t.tv_nsec; }


/* ---------- beam mode ---------- */
typedef struct { int d; int par; int i; long u; uint64_t r; } cand_t;
static int cmpc(const void *a, const void *b) {
  const cand_t *x = a, *y = b;
  if (x->d != y->d) return y->d - x->d;
  return (x->r < y->r) ? -1 : (x->r > y->r);
}
static uint64_t hashz(const mpz *x) {
  uint64_t h = 1469598103934665603ull ^ (uint64_t)x->size;
  for (int j = 0; j < x->size; j++) { h ^= x->d[j]; h *= 1099511628211ull; h ^= h >> 29; }
  return h | 1;
}
static uint64_t *vis; static uint64_t vmask;
static int vis_has(uint64_t h) { for (uint64_t j = h & vmask; vis[j]; j = (j + 1) & vmask) if (vis[j] == h) return 1; return 0; }
static void vis_add(uint64_t h) { uint64_t j = h & vmask; while (vis[j] && vis[j] != h) j = (j + 1) & vmask; vis[j] = h; }

static int run_beam(int W, int C, int imin, int imax, long T, double secs, const char *ck, FILE *lg,
                    mpz *n0, int D0) {
  mpz *bs = malloc(sizeof(mpz) * W), *nb = malloc(sizeof(mpz) * W), bestz;
  int *bd = malloc(sizeof(int) * W), *nbd = malloc(sizeof(int) * W), nbs = 0;
  for (int j = 0; j < W; j++) { __gmpz_init(&bs[j]); __gmpz_init(&nb[j]); }
  __gmpz_init(&bestz);
  vmask = (1u << 22) - 1; vis = calloc(vmask + 1, 8);
  int Db = D0; __gmpz_set(&bestz, n0);
  FILE *cf = fopen(ck, "r");
  if (cf) {
    Db = readst(cf, &bestz);
    while (nbs < W && (bd[nbs] = readst(cf, &bs[nbs])) >= 0) nbs++;
    fclose(cf);
  } else { __gmpz_set(&bs[0], n0); bd[0] = D0; nbs = 1; }
  cand_t *cands = malloc(sizeof(cand_t) * W * C);
  double frac = getenv("FRAC") ? atof(getenv("FRAC")) : 1.0;   /* each state evaluates a random fraction of columns */
  double t0 = now(); int round = 0; long evals = 0;
  while (now() - t0 < secs && nbs > 0) {
    int nc = 0;
    for (int s = 0; s < nbs; s++) {
      vis_add(hashz(&bs[s]));
      __gmpz_set(&n, &bs[s]); full_state();
      cand_t top[64]; int nt = 0;
      for (int i = imin; i <= imax; i++) for (long u = -T; u <= T; u++) {
        if (u == -T && frac < 1.0 && (rnd() >> 11) * (1.0 / 9007199254740992.0) >= frac) break;
        if (!u) continue;
        int d = evalx(i, u); evals++;
        if (d < 0) continue;
        if (nt < C || d > top[nt - 1].d) {
          cand_t c = { d, s, i, u, rnd() };
          int p = nt < C ? nt++ : C - 1;
          while (p > 0 && cmpc(&top[p - 1], &c) > 0) { top[p] = top[p - 1]; p--; }
          top[p] = c;
        }
      }
      for (int j = 0; j < nt; j++) cands[nc++] = top[j];
    }
    qsort(cands, nc, sizeof(cand_t), cmpc);
    int m = 0;
    for (int j = 0; j < nc && m < W; j++) {
      __gmpz_set_si(&t1, cands[j].u * M); __gmpz_mul_2exp(&t1, &t1, (unsigned long)K * cands[j].i);
      __gmpz_add(&nb[m], &bs[cands[j].par], &t1);
      uint64_t h = hashz(&nb[m]);
      if (vis_has(h)) continue;
      int dup = 0; for (int q = 0; q < m; q++) if (!__gmpz_cmp(&nb[q], &nb[m])) dup = 1;
      if (dup) continue;
      nbd[m] = cands[j].d; m++;
    }
    for (int j = 0; j < m; j++) { __gmpz_set(&bs[j], &nb[j]); bd[j] = nbd[j]; }
    nbs = m; round++;
    if (m && bd[0] > Db) { Db = bd[0]; __gmpz_set(&bestz, &bs[0]); }
    fprintf(lg, "round %d top %d bottom %d best %d evals %ld t %.1f\n", round, m ? bd[0] : -1, m ? bd[m - 1] : -1, Db, evals, now() - t0);
    fflush(lg);
    char tmp[4096]; snprintf(tmp, sizeof tmp, "%s.tmp", ck);
    FILE *f = fopen(tmp, "w"); char *h = __gmpz_get_str(NULL, 16, &bestz); fprintf(f, "%d %s\n", Db, h); free(h);
    for (int j = 0; j < nbs; j++) { h = __gmpz_get_str(NULL, 16, &bs[j]); fprintf(f, "%d %s\n", bd[j], h); free(h); }
    fclose(f); rename(tmp, ck);
  }
  fprintf(lg, "beam chunk end best %d rounds %d evals %ld sec %.1f\n", Db, round, evals, now() - t0);
  return Db;
}

int main(int argc, char **argv) {
  if (argc < 14) { fprintf(stderr, "usage\n"); return 2; }
  const char *mode = argv[1]; K = atoi(argv[2]); B = 1u << K;
  mpz n0, best;
  mpz *all[] = {&n, &sq, &cu, &A1, &A2, &A3, &M2, &M3, &n2, &sq2, &cu2, &t1, &n0, &best};
  for (unsigned j = 0; j < sizeof all / sizeof *all; j++) __gmpz_init(all[j]);
  M = atol(argv[4]); int imin = atoi(argv[5]), imax = atoi(argv[6]); long T = atol(argv[7]);
  long p1 = atol(argv[8]), p2 = atol(argv[9]);
  rs = strtoull(argv[10], 0, 10) * 0x9E3779B97F4A7C15ull + 99991; double secs = atof(argv[11]);
  const char *ck = argv[12]; FILE *lg = fopen(argv[13], "a"); int verify = argc > 14;
  Rbits = (long)K * (long)((B - 2) / 5 + 1);
  __gmpz_set_si(&M2, M); __gmpz_mul_si(&M2, &M2, M); __gmpz_mul_si(&M3, &M2, M);
  cnt = calloc(B, 4); buf = malloc(1 << 23);
  chg_old = malloc(sizeof(int) * 4 * B); chg_new = malloc(sizeof(int) * 4 * B);
  __gmpz_set_str(&n0, argv[3], 16);
  int D0 = full_score(&n0); if (D0 < 0) { fprintf(stderr, "seed not in I_b\n"); return 3; }
  int Db = D0; __gmpz_set(&best, &n0); __gmpz_set(&n, &n0);
  FILE *cf = strcmp(mode, "beam") ? fopen(ck, "r") : NULL;
  if (cf) { readst(cf, &n); Db = readst(cf, &best); fclose(cf); rs ^= (uint64_t)time(NULL) * 0x2545F4914F6CDD1Dull; }
  full_state();
  if (full_score(&best) != Db) { fprintf(stderr, "checkpoint mismatch\n"); return 4; }
  int nc = imax - imin + 1; int *ord = malloc(sizeof(int) * nc);
  double t0 = now(); long evals = 0;
  if (!strcmp(mode, "beam")) {
    run_beam((int)p1, (int)p2, imin, imax, T, secs, ck, lg, &n0, D0); fclose(lg); return 0;
  }
  if (!strcmp(mode, "greedy")) {
    double peq = p1 / 1000.0; int restart = 0;
    while (now() - t0 < secs) {
      int improved = 0;
      for (int j = 0; j < nc; j++) ord[j] = imin + j;
      for (int j = nc - 1; j > 0; j--) { int r = (int)(rnd() % (uint64_t)(j + 1)); int x = ord[j]; ord[j] = ord[r]; ord[r] = x; }
      for (int j = 0; j < nc; j++) {
        int i = ord[j], bd = -1, nt = 0; long bu = 0;
        for (long u = -T; u <= T; u++) {
          if (!u) continue;
          int s = evalx(i, u); evals++;
          if (s > bd) { bd = s; bu = u; nt = 1; } else if (s == bd && rnd() % (uint64_t)(++nt) == 0) bu = u;
        }
        if (bd > D || (bd == D && (rnd() % 1000) < (uint64_t)(peq * 1000))) {
          if (bd > D) improved = 1;
          apply(i, bu);
          if (verify && full_score(&n) != D) { fprintf(stderr, "VERIFY FAIL\n"); return 5; }
          if (D > Db) { Db = D; __gmpz_set(&best, &n); }
        }
      }
      if (!improved) {
        fprintf(lg, "descent %d end D %d best %d evals %ld t %.1f\n", restart++, D, Db, evals, now() - t0); fflush(lg);
        __gmpz_set(&n, &n0); full_state();
      }
      save(ck, &n, D, &best, Db);
    }
  } else { /* tabu */
    int cs = (int)p1, tt = (int)p2; long step = 0; long *last = calloc(imax + 1, sizeof(long));
    for (int j = 0; j <= imax; j++) last[j] = -1000000000L;
    double tl = now();
    while (now() - t0 < secs) {
      int bd = -1, bi = -1, nt = 0; long bu = 0;
      for (int c = 0; c < cs; c++) {
        int i = imin + (int)(rnd() % (uint64_t)nc);
        if (step - last[i] < tt) continue;
        for (long u = -T; u <= T; u++) {
          if (!u) continue;
          int s = evalx(i, u); evals++;
          if (s > bd) { bd = s; bu = u; bi = i; nt = 1; } else if (s == bd && rnd() % (uint64_t)(++nt) == 0) { bu = u; bi = i; }
        }
      }
      if (bi < 0) { step++; continue; }
      apply(bi, bu); last[bi] = step; step++;
      if (verify && full_score(&n) != D) { fprintf(stderr, "VERIFY FAIL\n"); return 5; }
      if (D > Db) { Db = D; __gmpz_set(&best, &n); fprintf(lg, "step %ld new best %d evals %ld t %.1f\n", step, Db, evals, now() - t0); fflush(lg); }
      if (now() - tl > 30) { save(ck, &n, D, &best, Db); tl = now(); fprintf(lg, "step %ld D %d best %d\n", step, D, Db); fflush(lg); }
    }
    save(ck, &n, D, &best, Db);
  }
  save(ck, &n, D, &best, Db);
  fprintf(lg, "chunk end D %d best %d evals %ld sec %.1f\n", D, Db, evals, now() - t0);
  fclose(lg);
  return 0;
}
