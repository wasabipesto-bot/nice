/* C6S coordinate ascent with exhaustive column moves + iterated local search (ILS).
 * State n = n0 + M*H. A column move at position i adds u*M*b^i for u in [-T, T] \ {0}; a sweep visits the columns
 * imin..imax in random order and applies the best move of each column if it strictly improves D (ties among the
 * best broken at random; with probability `peq` an equal-score best move is also applied, to drift on plateaus).
 * When a sweep makes no strict improvement the state is a local optimum: it is recorded, compared with the ILS
 * incumbent (accepted if >= incumbent - slack), and a kick of `kick` random column moves is applied to the incumbent.
 * Checkpoint file (rewritten after every sweep): line 1 "D hex" of the current state, line 2 "D hex" of the
 * incumbent, line 3 "D hex" of the best ever. Resume reads it if present. Log: one line per local optimum.
 * Usage: coord k n0hex M imin imax T kick slack peq seed seconds ckpt log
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
void __gmpz_mul_2exp(mpz *, const mpz *, unsigned long);
void __gmpz_add(mpz *, const mpz *, const mpz *);
size_t __gmpz_sizeinbase(const mpz *, int);

static int K; static uint32_t B;
static uint32_t *stamp; static uint32_t gen;
static mpz sq, cu; static long Rbits;

static inline uint32_t field(const mpz *x, uint64_t bit) {
  uint64_t w = bit >> 6, o = bit & 63;
  uint64_t v = x->d[w] >> o;
  if (o + K > 64 && (int64_t)(w + 1) < x->size) v |= x->d[w + 1] << (64 - o);
  return (uint32_t)(v & (B - 1));
}
static int count_into(const mpz *x, int nd) {
  int c = 0;
  for (int p = 0; p < nd; p++) {
    uint32_t v = field(x, (uint64_t)p * K);
    if (stamp[v] != gen) { stamp[v] = gen; c++; }
  }
  return c;
}
static int score(const mpz *n) {
  if (n->size <= 0) return -1;
  if ((long)__gmpz_sizeinbase(n, 2) > Rbits) return -1;
  __gmpz_mul(&sq, n, n);
  __gmpz_mul(&cu, &sq, n);
  int l2 = (int)((__gmpz_sizeinbase(&sq, 2) + K - 1) / K);
  int l3 = (int)((__gmpz_sizeinbase(&cu, 2) + K - 1) / K);
  if (l2 + l3 != (int)B) return -1;
  if (++gen == 0) { memset(stamp, 0, sizeof(uint32_t) * B); gen = 1; }
  return count_into(&sq, l2) + count_into(&cu, l3);
}
static uint64_t rs;
static inline uint64_t rnd(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }
static long M; static mpz del, cand;
static void addmove(mpz *dst, const mpz *src, int i, long u) {
  __gmpz_set_si(&del, u * M);
  __gmpz_mul_2exp(&del, &del, (unsigned long)K * i);
  __gmpz_add(dst, src, &del);
}
static void save(const char *fn, int D, const mpz *n, int Di, const mpz *inc, int Db, const mpz *best) {
  char tmp[4096]; snprintf(tmp, sizeof tmp, "%s.tmp", fn);
  FILE *f = fopen(tmp, "w");
  char *h;
  h = __gmpz_get_str(NULL, 16, n); fprintf(f, "%d %s\n", D, h); free(h);
  h = __gmpz_get_str(NULL, 16, inc); fprintf(f, "%d %s\n", Di, h); free(h);
  h = __gmpz_get_str(NULL, 16, best); fprintf(f, "%d %s\n", Db, h); free(h);
  fclose(f); rename(tmp, fn);
}
static char *buf;
static int readline(FILE *f, mpz *x) {
  int D; if (fscanf(f, "%d %s", &D, buf) != 2) return -1;
  __gmpz_set_str(x, buf, 16); return D;
}

int main(int argc, char **argv) {
  if (argc != 14) { fprintf(stderr, "usage\n"); return 2; }
  K = atoi(argv[1]); B = 1u << K;
  mpz n, inc, best, tmpz;
  __gmpz_init(&n); __gmpz_init(&inc); __gmpz_init(&best); __gmpz_init(&tmpz);
  __gmpz_init(&sq); __gmpz_init(&cu); __gmpz_init(&del); __gmpz_init(&cand);
  M = atol(argv[3]); int imin = atoi(argv[4]), imax = atoi(argv[5]); long T = atol(argv[6]);
  int kick = atoi(argv[7]), slack = atoi(argv[8]); double peq = atof(argv[9]);
  rs = strtoull(argv[10], 0, 10) * 0x9E3779B97F4A7C15ull + 777; double secs = atof(argv[11]);
  const char *ck = argv[12]; FILE *lg = fopen(argv[13], "a");
  Rbits = (long)K * (long)((B - 2) / 5 + 1);
  stamp = calloc(B, sizeof(uint32_t)); buf = malloc(1 << 22);
  int D, Di, Db;
  FILE *cf = fopen(ck, "r");
  if (cf) {
    D = readline(cf, &n); Di = readline(cf, &inc); Db = readline(cf, &best); fclose(cf);
    rs ^= (uint64_t)time(NULL) * 0x2545F4914F6CDD1Dull;
  } else {
    __gmpz_set_str(&n, argv[2], 16); D = score(&n);
    if (D < 0) { fprintf(stderr, "seed not in I_b\n"); return 3; }
    __gmpz_set(&inc, &n); __gmpz_set(&best, &n); Di = Db = D;
  }
  if (score(&n) != D) { fprintf(stderr, "checkpoint score mismatch\n"); return 4; }
  int nc = imax - imin + 1; int *ord = malloc(sizeof(int) * nc);
  struct timespec ts0, ts; clock_gettime(CLOCK_MONOTONIC, &ts0);
  long evals = 0; int sweeps = 0;
  for (;;) {
    clock_gettime(CLOCK_MONOTONIC, &ts);
    double el = ts.tv_sec - ts0.tv_sec + 1e-9 * (ts.tv_nsec - ts0.tv_nsec);
    if (el > secs) break;
    for (int j = 0; j < nc; j++) ord[j] = imin + j;
    for (int j = nc - 1; j > 0; j--) { int r = (int)(rnd() % (uint64_t)(j + 1)); int x = ord[j]; ord[j] = ord[r]; ord[r] = x; }
    int improved = 0;
    for (int j = 0; j < nc; j++) {
      int i = ord[j]; int bd = -1; long bu = 0; int nt = 0;
      for (long u = -T; u <= T; u++) {
        if (!u) continue;
        addmove(&cand, &n, i, u); int s = score(&cand); evals++;
        if (s > bd) { bd = s; bu = u; nt = 1; }
        else if (s == bd && (rnd() % (uint64_t)(++nt)) == 0) bu = u;
      }
      if (bd > D || (bd == D && (rnd() >> 11) * (1.0 / 9007199254740992.0) < peq)) {
        addmove(&tmpz, &n, i, bu); __gmpz_set(&n, &tmpz);
        if (bd > D) improved = 1;
        D = bd;
        if (D > Db) { Db = D; __gmpz_set(&best, &n); }
      }
    }
    sweeps++;
    if (!improved) { /* local optimum */
      int acc = (D >= Di - slack);
      fprintf(lg, "localopt D %d incumbent %d best %d accept %d evals %ld sweeps %d\n", D, Di, Db, acc, evals, sweeps);
      fflush(lg);
      if (acc) { Di = D; __gmpz_set(&inc, &n); }
      __gmpz_set(&n, &inc);
      for (int q = 0; q < kick;) {
        int i = imin + (int)(rnd() % (uint64_t)nc); long u = 1 + (long)(rnd() % (uint64_t)T); if (rnd() & 1) u = -u;
        addmove(&cand, &n, i, u); if (score(&cand) >= 0) { __gmpz_set(&n, &cand); q++; }
      }
      D = score(&n);
    }
    save(ck, D, &n, Di, &inc, Db, &best);
  }
  clock_gettime(CLOCK_MONOTONIC, &ts);
  fprintf(lg, "chunk end D %d incumbent %d best %d evals %ld sweeps %d sec %.1f\n", D, Di, Db, evals, sweeps,
          ts.tv_sec - ts0.tv_sec + 1e-9 * (ts.tv_nsec - ts0.tv_nsec));
  fclose(lg);
  return 0;
}
