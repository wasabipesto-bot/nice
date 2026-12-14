/* PR6 check, program A (GMP). Builds n with mpz arithmetic straight from the NOTES formula:
 *   n = f p^2 b^(L-3) + (b^E-1)/p (exact division) + A b^E + sum_{i=1}^{s-1} ((B+(i-1)D) mod M) b^(E-im) + C
 * (interior sum by a balanced concatenation tree of mpz shifts/adds), n^2 = n*n, n^3 = n^2*n by mpz_mul,
 * lengths from mpz_sizeinbase(.,2), digits read as k-bit fields straight from the limbs, distinct values in a bitmap.
 * Usage: chkA k m s f A B Delta M C   (decimal, all < 2^64). Prototypes declared here (no gmp.h on the host). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <time.h>

typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
void __gmpz_clear(mpz *);
void __gmpz_set_ui(mpz *, unsigned long);
void __gmpz_mul_ui(mpz *, const mpz *, unsigned long);
void __gmpz_mul_2exp(mpz *, const mpz *, unsigned long);
void __gmpz_add(mpz *, const mpz *, const mpz *);
void __gmpz_add_ui(mpz *, const mpz *, unsigned long);
void __gmpz_sub_ui(mpz *, const mpz *, unsigned long);
void __gmpz_divexact_ui(mpz *, const mpz *, unsigned long);
void __gmpz_mul(mpz *, const mpz *, const mpz *);
size_t __gmpz_sizeinbase(const mpz *, int);
unsigned long __gmpz_fdiv_ui(const mpz *, unsigned long);
int __gmpz_divisible_ui_p(const mpz *, unsigned long);

typedef unsigned __int128 u128;
static unsigned long K, Mb, S, F, A, B, DL, MOD, C;

static unsigned long coef(unsigned long i) { return (unsigned long)(((u128)B + (u128)(i - 1) * DL) % MOD); }

/* out = sum_{j=0}^{cnt-1} coef(lo+j) * b^{m (cnt-1-j)} */
static void tree(unsigned long lo, unsigned long cnt, mpz *out) {
    if (cnt == 1) { __gmpz_set_ui(out, coef(lo)); return; }
    unsigned long t = cnt / 2;
    mpz r; __gmpz_init(&r);
    tree(lo, cnt - t, out);
    tree(lo + cnt - t, t, &r);
    __gmpz_mul_2exp(out, out, K * Mb * t);
    __gmpz_add(out, out, &r);
    __gmpz_clear(&r);
}

static uint64_t field(const mpz *x, unsigned long pos) {
    uint64_t bit = (uint64_t)pos * K; size_t i = bit / 64; unsigned sh = bit % 64;
    size_t n = (size_t)x->size;
    u128 w = i < n ? x->d[i] : 0;
    if (i + 1 < n) w |= ((u128)x->d[i + 1]) << 64;
    return (uint64_t)(w >> sh) & (((uint64_t)1 << K) - 1);
}

int main(int argc, char **argv) {
    if (argc != 10) return 2;
    unsigned long *v[9] = {&K, &Mb, &S, &F, &A, &B, &DL, &MOD, &C};
    for (int i = 0; i < 9; i++) *v[i] = strtoul(argv[i + 1], 0, 10);
    time_t t0 = time(0);
    unsigned long b = 1UL << K, p = b - 1, L = (b + 3) / 5, E = S * Mb, RB = (b - 2) / 5 + 1;
    mpz n, t; __gmpz_init(&n); __gmpz_init(&t);
    /* head */
    __gmpz_set_ui(&n, F); __gmpz_mul_ui(&n, &n, p); __gmpz_mul_ui(&n, &n, p); __gmpz_mul_2exp(&n, &n, K * (L - 3));
    /* repunit */
    __gmpz_set_ui(&t, 1); __gmpz_mul_2exp(&t, &t, K * E); __gmpz_sub_ui(&t, &t, 1);
    if (!__gmpz_divisible_ui_p(&t, p)) { printf("repunit not divisible\n"); return 3; }
    __gmpz_divexact_ui(&t, &t, p); __gmpz_add(&n, &n, &t);
    /* A b^E */
    __gmpz_set_ui(&t, A); __gmpz_mul_2exp(&t, &t, K * E); __gmpz_add(&n, &n, &t);
    /* interior: block i at b^{(s-i) m}, i = 1..s-1 */
    tree(1, S - 1, &t); __gmpz_mul_2exp(&t, &t, K * Mb); __gmpz_add(&n, &n, &t);
    __gmpz_add_ui(&n, &n, C);
    __gmpz_clear(&t);
    size_t bn = __gmpz_sizeinbase(&n, 2);
    int below = n.size > 0 && bn <= K * RB;      /* n < b^RB  <=>  bitlen(n) <= k*RB */
    mpz n2, n3; __gmpz_init(&n2); __gmpz_init(&n3);
    __gmpz_mul(&n2, &n, &n);
    __gmpz_mul(&n3, &n2, &n);
    size_t b2 = __gmpz_sizeinbase(&n2, 2), b3 = __gmpz_sizeinbase(&n3, 2);
    unsigned long l2 = (b2 + K - 1) / K, l3 = (b3 + K - 1) / K, ln = (bn + K - 1) / K;
    uint8_t *bm = calloc(b / 8 + 1, 1);
    for (unsigned long y = 0; y < l2; y++) { uint64_t d = field(&n2, y); bm[d >> 3] |= 1 << (d & 7); }
    for (unsigned long y = 0; y < l3; y++) { uint64_t d = field(&n3, y); bm[d >> 3] |= 1 << (d & 7); }
    unsigned long D = 0;
    for (unsigned long i = 0; i < b / 8 + 1; i++) D += __builtin_popcount(bm[i]);
    long sur = (long)D - (long)(3 * b / 4);
    printf("A k=%lu bits(n)=%zu len(n)=%lu L=%lu rootBound=%lu n<b^rootBound=%d len2=%lu len3=%lu sum=%lu sum==b=%d D=%lu 3b/4=%lu "
           "4D>=3b=%d surplus=%ld n%%1e9+7=%lu n%%1e9+9=%lu time=%lds\n",
           K, bn, ln, L, RB, below, l2, l3, l2 + l3, l2 + l3 == b, D, 3 * b / 4, 4 * D >= 3 * b, sur,
           __gmpz_fdiv_ui(&n, 1000000007UL), __gmpz_fdiv_ui(&n, 1000000009UL), (long)(time(0) - t0));
    return 0;
}
