/* Auditor's own exact computation of the k = 26 root (conj6k2-26 audit). Independent of the package's code.
 * Row (k,m,s,f,A,B,Delta,M,C) from the contribution's Replay.lean; formula from its NOTES.md:
 *   n = f p^2 b^(L-3) + (b^E - 1)/p + A b^E + sum_{i=1}^{s-1} ((B + (i-1) Delta) mod M) b^(E - i m) + C,
 *   b = 2^k, p = b - 1, L = floor((b+3)/5), E = s m.
 * Checks: (b^E-1)/p exact; each interior value < b^m (no overlap); n < b^(floor((b-2)/5)+1);
 * len_b(n^2) + len_b(n^3) = b; D = number of distinct values among the base-b digits of n^2 and n^3.
 * Prints bit length of n, n mod 2^61-1, n mod 1e9+7, 1e9+9, lengths, D, D - 3b/4, whether 0 is a digit.
 * GMP prototypes declared by hand (no gmp.h on eventeo); struct = GMP's __mpz_struct.
 * Build: cc -O2 -o root26 root26.c /usr/lib/x86_64-linux-gnu/libgmp.so.10
 * Usage: root26 k m s f A B Delta M C */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

typedef unsigned long mp_limb_t;
typedef struct { int alloc; int size; mp_limb_t *d; } mpz_struct;
typedef mpz_struct mpz_t[1];
void __gmpz_init(mpz_struct *);
void __gmpz_clear(mpz_struct *);
void __gmpz_set_ui(mpz_struct *, unsigned long);
int __gmpz_set_str(mpz_struct *, const char *, int);
void __gmpz_mul(mpz_struct *, const mpz_struct *, const mpz_struct *);
void __gmpz_mul_ui(mpz_struct *, const mpz_struct *, unsigned long);
void __gmpz_add(mpz_struct *, const mpz_struct *, const mpz_struct *);
void __gmpz_sub_ui(mpz_struct *, const mpz_struct *, unsigned long);
void __gmpz_mul_2exp(mpz_struct *, const mpz_struct *, unsigned long);
void __gmpz_tdiv_qr(mpz_struct *, mpz_struct *, const mpz_struct *, const mpz_struct *);
int __gmpz_cmp(const mpz_struct *, const mpz_struct *);
int __gmpz_cmp_ui(const mpz_struct *, unsigned long);
size_t __gmpz_sizeinbase(const mpz_struct *, int);
unsigned long __gmpz_fdiv_ui(const mpz_struct *, unsigned long);
void __gmpz_import(mpz_struct *, size_t, int, size_t, int, size_t, const void *);

static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + 1e-9 * t.tv_nsec; }

/* bits [pos, pos+k) of z (k <= 32), from its limbs */
static inline unsigned long field(const mpz_struct *z, unsigned long pos, unsigned k) {
    unsigned long li = pos >> 6, sh = pos & 63, n = (unsigned long)z->size;
    unsigned long lo = li < n ? z->d[li] : 0, hi = li + 1 < n ? z->d[li + 1] : 0;
    unsigned long v = sh ? (lo >> sh) | (hi << (64 - sh)) : lo;
    return v & ((1UL << k) - 1);
}

int main(int argc, char **argv) {
    if (argc != 10) { fprintf(stderr, "usage\n"); return 2; }
    double t0 = now();
    unsigned k = atoi(argv[1]);
    unsigned long m = strtoul(argv[2], 0, 10), s = strtoul(argv[3], 0, 10);
    mpz_t f, A, B, Dl, M, C; mpz_struct *pp[6] = {f, A, B, Dl, M, C};
    for (int i = 0; i < 6; i++) { __gmpz_init(pp[i]); if (__gmpz_set_str(pp[i], argv[4 + i], 10)) return 2; }
    unsigned long b = 1UL << k, p = b - 1, L = (b + 3) / 5, E = s * m;
    printf("k=%u b=%lu m=%lu s=%lu L=%lu E=%lu\n", k, b, m, s, L, E);
    mpz_t n, t, u, q, r, pz;
    __gmpz_init(n); __gmpz_init(t); __gmpz_init(u); __gmpz_init(q); __gmpz_init(r); __gmpz_init(pz);
    __gmpz_set_ui(pz, p);
    /* f p^2 b^(L-3) */
    __gmpz_mul_ui(t, f, p); __gmpz_mul_ui(t, t, p); __gmpz_mul_2exp(n, t, (unsigned long)k * (L - 3));
    /* (b^E - 1)/p, exact */
    __gmpz_set_ui(t, 1); __gmpz_mul_2exp(t, t, (unsigned long)k * E); __gmpz_sub_ui(t, t, 1);
    __gmpz_tdiv_qr(q, r, t, pz);
    if (__gmpz_cmp_ui(r, 0) != 0) { printf("REPUNIT DIVISION NOT EXACT\n"); return 1; }
    __gmpz_add(n, n, q);
    /* A b^E */
    __gmpz_mul_2exp(t, A, (unsigned long)k * E); __gmpz_add(n, n, t);
    /* interior: values v_i = (B + (i-1) Delta) mod M at bit k(E - i m), i = 1..s-1; disjoint if v_i < 2^(k m) */
    {
        unsigned long nbits = (unsigned long)k * E, nl = nbits / 64 + 2;
        mp_limb_t *buf = calloc(nl, sizeof(mp_limb_t));
        /* argv layout: 1 k, 2 m, 3 s, 4 f, 5 A, 6 B, 7 Delta, 8 M, 9 C; B, Delta, M must be < 2^63 here */
        unsigned __int128 Bv = strtoull(argv[6], 0, 10), Dv = strtoull(argv[7], 0, 10), Mv = strtoull(argv[8], 0, 10);
        if (Bv >= ((unsigned __int128)1 << 63) || Dv >= ((unsigned __int128)1 << 63) || Mv >= ((unsigned __int128)1 << 63)
            || Mv == 0 || (unsigned long)k * m < 64) { printf("ROW OUT OF THIS PROGRAM'S RANGE\n"); return 1; }
        /* v_i < M < 2^63 <= 2^(k m): the interior values occupy disjoint bit ranges */
        for (unsigned long i = 1; i <= s - 1; i++) {
            unsigned __int128 v = (Bv + (unsigned __int128)(i - 1) * Dv) % Mv;
            unsigned long pos = (unsigned long)k * (E - i * m);
            unsigned long li = pos >> 6, sh = pos & 63;
            /* v < 2^64 (M < 2^64); write 64+63 bits max into 3 limbs, OR (disjoint) */
            unsigned long lo = (unsigned long)v;
            buf[li] |= lo << sh;
            if (sh) buf[li + 1] |= lo >> (64 - sh);
        }
        __gmpz_import(t, nl, -1, sizeof(mp_limb_t), 0, 0, buf);
        free(buf);
        __gmpz_add(n, n, t);
    }
    __gmpz_add(n, n, C);
    double t1 = now();
    unsigned long nb = __gmpz_sizeinbase(n, 2);
    printf("n: bits %lu mod_2^61-1 %lu mod_1e9+7 %lu mod_1e9+9 %lu (built in %.1f s)\n", nb,
           __gmpz_fdiv_ui(n, (1UL << 61) - 1), __gmpz_fdiv_ui(n, 1000000007UL), __gmpz_fdiv_ui(n, 1000000009UL), t1 - t0);
    /* bound: n < b^(floor((b-2)/5)+1) */
    unsigned long R = (b - 2) / 5 + 1;
    __gmpz_set_ui(t, 1); __gmpz_mul_2exp(t, t, (unsigned long)k * R);
    printf("rootBound %lu: n < b^rootBound: %s\n", R, __gmpz_cmp(n, t) < 0 ? "yes" : "NO");
    mpz_t n2, n3; __gmpz_init(n2); __gmpz_init(n3);
    __gmpz_mul(n2, n, n); __gmpz_mul(n3, n2, n);
    double t2 = now();
    unsigned long b2 = __gmpz_sizeinbase(n2, 2), b3 = __gmpz_sizeinbase(n3, 2);
    unsigned long l2 = (b2 + k - 1) / k, l3 = (b3 + k - 1) / k;
    printf("n^2 bits %lu len_b %lu; n^3 bits %lu len_b %lu; sum %lu (= b: %s) (products %.1f s)\n", b2, l2, b3, l3,
           l2 + l3, l2 + l3 == b ? "yes" : "NO", t2 - t1);
    unsigned char *seen = calloc(b, 1);
    unsigned long D = 0;
    for (unsigned long i = 0; i < l2; i++) { unsigned long v = field(n2, i * k, k); if (!seen[v]) { seen[v] = 1; D++; } }
    for (unsigned long i = 0; i < l3; i++) { unsigned long v = field(n3, i * k, k); if (!seen[v]) { seen[v] = 1; D++; } }
    printf("D %lu; 3b/4 %lu; D - 3b/4 %+ld; 4D >= 3b: %s; 0 is a digit: %s; top digits nonzero: %lu %lu\n", D, 3 * b / 4,
           (long)D - (long)(3 * b / 4), 4 * D >= 3 * b ? "yes" : "NO", seen[0] ? "yes" : "no",
           field(n2, (l2 - 1) * k, k), field(n3, (l3 - 1) * k, k));
    printf("total %.1f s\n", now() - t0);
    return 0;
}
