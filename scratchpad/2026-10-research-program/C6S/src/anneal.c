/* C6S annealer: maximise D(n) = #distinct base-2^k digits of n^2 and n^3 over n = n0 + M*H, H sparse signed,
 * subject to n in I_b (n < b^R, R = (b-2)/5 + 1, len(n^2) + len(n^3) = b).
 * Moves: n += t * M * b^i. Metropolis acceptance on D, linear temperature schedule per restart.
 * Restarts run until the time budget is spent; one line per restart appended to the log; the best root of the
 * chunk (hex) is appended to the roots file whenever a restart ends at or above `report`.
 * No gmp.h on the host: prototypes declared here, linked against libgmp.so.10.
 * Usage: anneal k n0hex M imin imax steps T0 T1 tmax seed seconds report log roots [start_hex_file]
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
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

static int K; static uint32_t B;
static uint32_t *stamp; static uint32_t gen;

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
static mpz sq, cu;
static long Rbits;
/* returns D, or -1 if n not in I_b */
static int score(const mpz *n) {
  if (n->size <= 0) return -1;
  long nb = (long)__gmpz_sizeinbase(n, 2);
  if (nb > Rbits) return -1;
  __gmpz_mul(&sq, n, n);
  __gmpz_mul(&cu, &sq, n);
  int l2 = (int)((__gmpz_sizeinbase(&sq, 2) + K - 1) / K);
  int l3 = (int)((__gmpz_sizeinbase(&cu, 2) + K - 1) / K);
  if (l2 + l3 != (int)B) return -1;
  gen++;
  if (gen == 0) { memset(stamp, 0, sizeof(uint32_t) * B); gen = 1; }
  return count_into(&sq, l2) + count_into(&cu, l3);
}
static uint64_t rs;
static inline uint64_t rnd(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }
static inline double urand(void) { return (rnd() >> 11) * (1.0 / 9007199254740992.0); }

int main(int argc, char **argv) {
  if (argc < 15) { fprintf(stderr, "usage\n"); return 2; }
  K = atoi(argv[1]); B = 1u << K;
  mpz n0, n, cand, del, Mz, best;
  __gmpz_init(&n0); __gmpz_init(&n); __gmpz_init(&cand); __gmpz_init(&del); __gmpz_init(&Mz); __gmpz_init(&best);
  __gmpz_init(&sq); __gmpz_init(&cu);
  if (__gmpz_set_str(&n0, argv[2], 16)) { fprintf(stderr, "bad n0\n"); return 2; }
  long M = atol(argv[3]); int imin = atoi(argv[4]), imax = atoi(argv[5]);
  long steps = atol(argv[6]); double T0 = atof(argv[7]), T1 = atof(argv[8]); long tmax = atol(argv[9]);
  rs = strtoull(argv[10], 0, 10) * 0x9E3779B97F4A7C15ull + 12345; double secs = atof(argv[11]);
  int report = atoi(argv[12]);
  FILE *lg = fopen(argv[13], "a"), *rf = fopen(argv[14], "a");
  if (argc > 15) { /* optional start state */
    FILE *sf = fopen(argv[15], "r"); static char buf[1 << 22];
    if (!sf || !fgets(buf, sizeof buf, sf)) { fprintf(stderr, "bad start\n"); return 2; }
    buf[strcspn(buf, "\n ")] = 0; __gmpz_set_str(&n0, buf, 16); fclose(sf);
  }
  Rbits = (long)K * (long)((B - 2) / 5 + 1);
  stamp = calloc(B, sizeof(uint32_t)); gen = 0;
  int D0 = score(&n0);
  if (D0 < 0) { fprintf(stderr, "seed not in I_b\n"); return 3; }
  struct timespec ts0, ts; clock_gettime(CLOCK_MONOTONIC, &ts0);
  int restart = 0;
  for (;;) {
    clock_gettime(CLOCK_MONOTONIC, &ts);
    double el = ts.tv_sec - ts0.tv_sec + 1e-9 * (ts.tv_nsec - ts0.tv_nsec);
    if (el > secs) break;
    __gmpz_set(&n, &n0); int D = D0, bD = D0; long bstep = 0;
    __gmpz_set(&best, &n);
    long ev = 0;
    for (long s = 0; s < steps; s++) {
      double T = T0 + (T1 - T0) * (double)s / (double)steps;
      int i = imin + (int)(rnd() % (uint64_t)(imax - imin + 1));
      long t;
      if (rnd() & 1) t = 1 + (long)(rnd() % 3); else t = 1 + (long)(rnd() % (uint64_t)tmax);
      if (rnd() & 1) t = -t;
      __gmpz_set_si(&del, t * M);
      __gmpz_mul_2exp(&del, &del, (unsigned long)K * i);
      __gmpz_add(&cand, &n, &del);
      int Dn = score(&cand); ev++;
      if (Dn < 0) continue;
      if (Dn >= D || (T > 0 && urand() < exp((Dn - D) / T))) {
        __gmpz_set(&n, &cand); D = Dn;
        if (D > bD) { bD = D; bstep = s; __gmpz_set(&best, &n); }
      }
    }
    clock_gettime(CLOCK_MONOTONIC, &ts);
    double el2 = ts.tv_sec - ts0.tv_sec + 1e-9 * (ts.tv_nsec - ts0.tv_nsec);
    fprintf(lg, "restart %d seed %s D0 %d best %d at_step %ld evals %ld sec %.1f\n", restart, argv[10], D0, bD, bstep, ev, el2 - el);
    fflush(lg);
    if (bD >= report) {
      char *h = __gmpz_get_str(NULL, 16, &best);
      fprintf(rf, "%d %s\n", bD, h); fflush(rf); free(h);
    }
    restart++;
    rs += 0x632BE59BD9B4E019ull;
  }
  fclose(lg); fclose(rf);
  return 0;
}
