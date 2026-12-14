/* PR6 check, program B (GMP, written differently from A). n is laid out in a plain limb array by our own
 * carry-propagating adds (repunit = a 1 at every k-bit position below kE; each correction added at its bit
 * offset), then imported. n^2 by mpz_mul, n^3 by mpz_pow_ui(n,3). Each product is cross-checked against n by our
 * own residues modulo the Mersenne prime 2^61-1 and modulo 1e9+7 (independent of GMP's multiplication).
 * Digits come from mpz_export with nails (one k-bit digit per 32-bit word, least significant first), so the
 * length of each power is the exported word count; distinct values counted in a byte array.
 * Usage: chkB k m s f A B Delta M C */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
void __gmpz_import(mpz *, size_t, int, size_t, int, size_t, const void *);
void *__gmpz_export(void *, size_t *, int, size_t, int, size_t, const mpz *);
void __gmpz_mul(mpz *, const mpz *, const mpz *);
void __gmpz_pow_ui(mpz *, const mpz *, unsigned long);

typedef unsigned __int128 u128;
static uint64_t *lim; static size_t NL;

static void add_at(uint64_t bitoff, u128 v) {
    size_t i = bitoff / 64; unsigned sh = bitoff % 64;
    uint64_t w[3] = { (uint64_t)(v << sh), sh ? (uint64_t)(v >> (64 - sh)) : (uint64_t)(v >> 64),
                      sh ? (uint64_t)(v >> (128 - sh)) : 0 };
    unsigned c = 0;
    for (size_t q = 0; q < 3 || c; q++) {
        if (i + q >= NL) { fprintf(stderr, "overflow\n"); exit(4); }
        uint64_t a = q < 3 ? w[q] : 0, o = lim[i + q], s1 = o + a, s2 = s1 + c;
        c = (s1 < o) + (s2 < s1);
        lim[i + q] = s2;
    }
}

static const uint64_t Q61 = ((uint64_t)1 << 61) - 1;
static uint64_t mulq(uint64_t a, uint64_t b) { u128 x = (u128)a * b; uint64_t r = (uint64_t)(x & Q61) + (uint64_t)(x >> 61); r = (r & Q61) + (r >> 61); return r >= Q61 ? r - Q61 : r; }
static void res(const mpz *x, uint64_t *r61, uint64_t *r7) {
    /* Horner from the top limb: value = sum d[i] 2^{64 i} */
    uint64_t a = 0, c = 0, t64q = ((uint64_t)1 << 3) % Q61; /* 2^64 = 2^3 mod 2^61-1 */
    const uint64_t P7 = 1000000007ULL;
    for (long i = x->size - 1; i >= 0; i--) {
        uint64_t d = x->d[i];
        a = mulq(a, t64q); uint64_t dm = (d & Q61) + (d >> 61); dm = dm >= Q61 ? dm - Q61 : dm;
        a += dm; if (a >= Q61) a -= Q61;
        c = (uint64_t)((((u128)c << 64) + d) % P7);
    }
    *r61 = a; *r7 = c;
}

static uint32_t *digits(const mpz *x, size_t *cnt, unsigned k) {
    size_t words = (size_t)x->size * 64 / k + 2;
    uint32_t *buf = malloc(words * 4);
    __gmpz_export(buf, cnt, -1, 4, 0, 32 - k, x);
    if (*cnt > words) { fprintf(stderr, "export overrun\n"); exit(5); }
    return buf;
}

int main(int argc, char **argv) {
    if (argc != 10) return 2;
    unsigned long k = strtoul(argv[1], 0, 10), m = strtoul(argv[2], 0, 10), s = strtoul(argv[3], 0, 10);
    uint64_t f = strtoull(argv[4], 0, 10), A = strtoull(argv[5], 0, 10), B = strtoull(argv[6], 0, 10),
             Dl = strtoull(argv[7], 0, 10), M = strtoull(argv[8], 0, 10), C = strtoull(argv[9], 0, 10);
    time_t t0 = time(0);
    uint64_t b = (uint64_t)1 << k, p = b - 1, L = (b + 3) / 5, E = (uint64_t)s * m, RB = (b - 2) / 5 + 1;
    NL = (size_t)(k * L) / 64 + 8;
    lim = calloc(NL, 8);
    for (uint64_t j = 0; j < E; j++) add_at(j * k, 1);
    add_at(0, C);
    uint64_t cur = B % M;                                      /* (B + (i-1) Delta) mod M, stepped */
    uint64_t dstep = Dl % M;
    for (uint64_t i = 1; i <= s - 1; i++) {
        add_at((E - i * m) * k, cur);
        cur += dstep; if (cur >= M) cur -= M;
    }
    add_at(E * k, A);
    add_at((L - 3) * k, (u128)f * p * p);
    mpz n, n2, n3; __gmpz_init(&n); __gmpz_init(&n2); __gmpz_init(&n3);
    __gmpz_import(&n, NL, -1, 8, 0, 0, lim); free(lim);
    __gmpz_mul(&n2, &n, &n);
    __gmpz_pow_ui(&n3, &n, 3);
    uint64_t a1, c1, a2, c2, a3, c3;
    res(&n, &a1, &c1); res(&n2, &a2, &c2); res(&n3, &a3, &c3);
    int ok61 = a2 == mulq(a1, a1) && a3 == mulq(mulq(a1, a1), a1);
    int ok7 = c2 == (uint64_t)((u128)c1 * c1 % 1000000007ULL) && c3 == (uint64_t)((u128)((u128)c1 * c1 % 1000000007ULL) * c1 % 1000000007ULL);
    size_t ln, l2, l3;
    uint32_t *dn = digits(&n, &ln, k);
    int below = ln >= 1 && ln <= RB;                           /* n < b^RB  <=>  #digits(n) <= RB */
    free(dn);
    uint8_t *seen = calloc(b, 1);
    uint32_t *d2 = digits(&n2, &l2, k);
    for (size_t y = 0; y < l2; y++) seen[d2[y]] = 1;
    int top2 = d2[l2 - 1] != 0; free(d2);
    uint32_t *d3 = digits(&n3, &l3, k);
    for (size_t y = 0; y < l3; y++) seen[d3[y]] = 1;
    int top3 = d3[l3 - 1] != 0; free(d3);
    uint64_t D = 0;
    for (uint64_t v = 0; v < b; v++) D += seen[v];
    uint64_t c9 = 0; for (long i = n.size - 1; i >= 0; i--) c9 = (uint64_t)((((u128)c9 << 64) + n.d[i]) % 1000000009ULL);
    printf("B k=%lu len(n)=%zu rootBound=%lu n<b^rootBound=%d len2=%zu len3=%zu sum=%zu sum==b=%d topdigits_nonzero=%d D=%lu "
           "3b/4=%lu 4D>=3b=%d surplus=%ld modcheck61=%d modcheck1e9+7=%d n%%1e9+7=%lu n%%1e9+9=%lu time=%lds\n",
           k, ln, RB, below, l2, l3, l2 + l3, (uint64_t)(l2 + l3) == b, top2 && top3, D, 3 * b / 4, 4 * D >= 3 * b,
           (long)D - (long)(3 * b / 4), ok61, ok7, c1, c9, (long)(time(0) - t0));
    return 0;
}
