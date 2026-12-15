/* C6S exhaustive seed scan of the rational family n = (a*b^m + r)/d (C6C.3 family A/F, no sieve):
 * for each row "d amin amax" of the rows file, every a in [amin, amax] with gcd(a, d) = 1 and every r with |r| <= 30 d^2,
 * d | a b^m + r; exact D for members of I_b; keeps the top KEEP by D. Rows with index % nproc == part are done.
 * Usage: scan k m rowsfile part nproc out */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
void __gmpz_set_si(mpz *, long);
void __gmpz_set_ui(mpz *, unsigned long);
void __gmpz_mul(mpz *, const mpz *, const mpz *);
void __gmpz_mul_si(mpz *, const mpz *, long);
void __gmpz_mul_2exp(mpz *, const mpz *, unsigned long);
void __gmpz_add(mpz *, const mpz *, const mpz *);
void __gmpz_divexact_ui(mpz *, const mpz *, unsigned long);
size_t __gmpz_sizeinbase(const mpz *, int);

static int K; static uint32_t B; static long Rbits;
static inline uint32_t field(const mpz *x, uint64_t p) {
  uint64_t bit = p * K, w = bit >> 6, o = bit & 63;
  uint64_t v = x->d[w] >> o;
  if (o + K > 64 && (int64_t)(w + 1) < x->size) v |= x->d[w + 1] << (64 - o);
  return (uint32_t)(v & (B - 1));
}
static int lenb(const mpz *x) { return (int)((__gmpz_sizeinbase(x, 2) + K - 1) / K); }
static mpz s, c; static uint32_t *st, g;
static int full_score(const mpz *x) {
  if (x->size <= 0 || (long)__gmpz_sizeinbase(x, 2) > Rbits) return -1;
  __gmpz_mul(&s, x, x); __gmpz_mul(&c, &s, x);
  int l2 = lenb(&s), l3 = lenb(&c); if (l2 + l3 != (int)B) return -1;
  g++; int d = 0;
  for (int p = 0; p < l2; p++) { uint32_t v = field(&s, p); if (st[v] != g) { st[v] = g; d++; } }
  for (int p = 0; p < l3; p++) { uint32_t v = field(&c, p); if (st[v] != g) { st[v] = g; d++; } }
  return d;
}
static long gcdl(long a, long b) { while (b) { long t = a % b; a = b; b = t; } return a < 0 ? -a : a; }
#define KEEP 400
typedef struct { int D; long d, a, r; } row_t;
static row_t top[KEEP]; static int nt;
static void push(int D, long d, long a, long r) {
  if (nt == KEEP && D <= top[nt - 1].D) return;
  int p = nt < KEEP ? nt++ : KEEP - 1;
  while (p > 0 && top[p - 1].D < D) { top[p] = top[p - 1]; p--; }
  top[p] = (row_t){D, d, a, r};
}
int main(int argc, char **argv) {
  K = atoi(argv[1]); B = 1u << K; int m = atoi(argv[2]);
  int part = atoi(argv[4]), np = atoi(argv[5]);
  Rbits = (long)K * (long)((B - 2) / 5 + 1);
  __gmpz_init(&s); __gmpz_init(&c); st = calloc(B, 4);
  mpz N, Bm, t; __gmpz_init(&N); __gmpz_init(&Bm); __gmpz_init(&t);
  __gmpz_set_ui(&Bm, 1); __gmpz_mul_2exp(&Bm, &Bm, (unsigned long)K * m);
  FILE *rf = fopen(argv[3], "r"); long d, amin, amax; int idx = 0; long ev = 0, hist[1 << 16] = {0};
  while (fscanf(rf, "%ld %ld %ld", &d, &amin, &amax) == 3) {
    if (idx++ % np != part) continue;
    long bm = 1; for (int j = 0; j < m; j++) bm = (bm * (long)B) % d;   /* b^m mod d */
    long R = 30 * d * d;
    for (long a = amin; a <= amax; a++) {
      if (gcdl(a, d) != 1) continue;
      long r0 = ((-(a % d) * bm) % d + d) % d;   /* r = r0 mod d */
      long start = -R + (((r0 - (-R)) % d) + d) % d;
      for (long r = start; r <= R; r += d) {
        __gmpz_mul_si(&N, &Bm, a); __gmpz_set_si(&t, r); __gmpz_add(&N, &N, &t);
        __gmpz_divexact_ui(&N, &N, (unsigned long)d);
        int D = full_score(&N); ev++;
        if (D < 0) continue;
        hist[D]++;
        push(D, d, a, r);
      }
    }
  }
  FILE *o = fopen(argv[6], "w");
  fprintf(o, "# evaluated %ld\n", ev);
  for (int j = 0; j < nt; j++) fprintf(o, "%d %ld %ld %ld\n", top[j].D, top[j].d, top[j].a, top[j].r);
  for (int D = 0; D < (1 << 16); D++) if (hist[D]) fprintf(o, "h %d %ld\n", D, hist[D]);
  fclose(o);
  return 0;
}
