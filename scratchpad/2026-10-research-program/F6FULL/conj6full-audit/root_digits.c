/* Auditor's own check of a root of the block-reset family (independent of the package's gen/ code).
 * Usage: root_digits k params.txt [rootfile]
 * params.txt (from root_params.py): "head C S" (C * 2^S), "rep R" ((2^R - 1)/(2^k - 1), floor), "term c s" (c * 2^s).
 * Builds n = head + rep + sum of terms with GMP (system libgmp, prototypes declared by hand: no gmp.h on eventeo),
 * then prints: bit length of n, n mod several moduli, whether n < 2^(k*((2^k-2)/5+1)) (the rootBound bound),
 * the base-2^k lengths of n^2 and n^3 and whether they sum to 2^k, and D = the number of distinct base-2^k digit
 * values of n^2 and n^3 together (a 2^k-bit table). If rootfile is given, compares n with the little-endian bytes
 * of that file (the package's regenerated cert/root<k>.bin) and reports EQUAL or DIFFERENT. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
void __gmpz_clear(mpz *);
int __gmpz_set_str(mpz *, const char *, int);
void __gmpz_set_ui(mpz *, unsigned long);
void __gmpz_mul_2exp(mpz *, const mpz *, unsigned long);
void __gmpz_add(mpz *, const mpz *, const mpz *);
void __gmpz_sub_ui(mpz *, const mpz *, unsigned long);
void __gmpz_mul(mpz *, const mpz *, const mpz *);
void __gmpz_setbit(mpz *, unsigned long);
void __gmpz_tdiv_qr(mpz *, mpz *, const mpz *, const mpz *);
size_t __gmpz_sizeinbase(const mpz *, int);
unsigned long __gmpz_fdiv_ui(const mpz *, unsigned long);
int __gmpz_cmp(const mpz *, const mpz *);
void *__gmpz_export(void *, size_t *, int, size_t, int, size_t, const mpz *);
void __gmpz_import(mpz *, size_t, int, size_t, int, size_t, const void *);
int __gmpz_cmp_ui(const mpz *, unsigned long);

static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + t.tv_nsec * 1e-9; }

/* base-2^k digits of x (x > 0): mark them in the table, return the number of digits */
static uint64_t mark(const mpz *x, unsigned k, uint8_t *tab, uint64_t *newv) {
    size_t bits = __gmpz_sizeinbase(x, 2);
    size_t nw = 0;
    uint64_t *w = __gmpz_export(NULL, &nw, -1, 8, 0, 0, x);
    uint64_t L = (bits + k - 1) / k, mask = (1ULL << k) - 1;
    for (uint64_t i = 0; i < L; i++) {
        uint64_t b0 = i * k, q = b0 >> 6, r = b0 & 63;
        uint64_t v = w[q] >> r;
        if (r + k > 64 && q + 1 < nw) v |= w[q + 1] << (64 - r);
        v &= mask;
        if (!(tab[v >> 3] & (1u << (v & 7)))) { tab[v >> 3] |= (uint8_t)(1u << (v & 7)); (*newv)++; }
    }
    free(w);
    return L;
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage\n"); return 2; }
    unsigned k = (unsigned)atoi(argv[1]);
    FILE *f = fopen(argv[2], "r"); if (!f) { perror(argv[2]); return 2; }
    double t0 = now();
    mpz n, t, a, p, q, r;
    __gmpz_init(&n); __gmpz_init(&t); __gmpz_init(&a); __gmpz_init(&p); __gmpz_init(&q); __gmpz_init(&r);
    __gmpz_set_ui(&n, 0);
    __gmpz_set_ui(&p, 0); __gmpz_setbit(&p, k); __gmpz_sub_ui(&p, &p, 1);
    char kind[16], c[4096]; unsigned long s; int nterms = 0;
    while (fscanf(f, "%15s", kind) == 1) {
        if (kind[0] == '#') { int ch; while ((ch = fgetc(f)) != '\n' && ch != EOF); continue; }
        if (!strcmp(kind, "rep")) {
            if (fscanf(f, "%lu", &s) != 1) return 3;
            __gmpz_set_ui(&a, 0); __gmpz_setbit(&a, s); __gmpz_sub_ui(&a, &a, 1);
            __gmpz_tdiv_qr(&q, &r, &a, &p);
            printf("rep 2^%lu-1 over p: remainder %s\n", s, __gmpz_cmp_ui(&r, 0) == 0 ? "0" : "NONZERO");
            __gmpz_add(&n, &n, &q);
        } else {
            if (fscanf(f, "%4095s %lu", c, &s) != 2) return 3;
            if (__gmpz_set_str(&a, c, 10) != 0) return 4;
            __gmpz_mul_2exp(&t, &a, s);
            __gmpz_add(&n, &n, &t);
            if (!strcmp(kind, "term")) nterms++;
        }
    }
    fclose(f);
    size_t nb = __gmpz_sizeinbase(&n, 2);
    printf("k %u terms %d bits(n) %zu built in %.1f s\n", k, nterms, nb, now() - t0);
    unsigned long mods[] = {1000000007UL, 1000000009UL, 998244353UL, 2305843009213693951UL /* 2^61-1 */,
                            4294967291UL, 18446744073709551557UL};
    for (int i = 0; i < 6; i++) printf("n mod %lu = %lu\n", mods[i], __gmpz_fdiv_ui(&n, mods[i]));
    /* bound: n < 2^(k*((2^k-2)/5+1)) */
    unsigned long RB = ((1UL << k) - 2) / 5 + 1;
    printf("rootBound %lu: n < b^rootBound: %s\n", RB, nb <= (size_t)k * RB ? "yes" : "NO");
    if (argc > 3) {
        FILE *rf = fopen(argv[3], "rb"); if (!rf) { perror(argv[3]); return 2; }
        fseek(rf, 0, SEEK_END); long len = ftell(rf); fseek(rf, 0, SEEK_SET);
        uint8_t *buf = malloc(len); if (fread(buf, 1, len, rf) != (size_t)len) return 5; fclose(rf);
        mpz m; __gmpz_init(&m); __gmpz_import(&m, (size_t)len, -1, 1, 0, 0, buf); free(buf);
        printf("root file %s: %ld bytes, equal to my n: %s\n", argv[3], len, __gmpz_cmp(&m, &n) == 0 ? "EQUAL" : "DIFFERENT");
        __gmpz_clear(&m);
    }
    double t1 = now();
    mpz sq, cu; __gmpz_init(&sq); __gmpz_init(&cu);
    __gmpz_mul(&sq, &n, &n);
    __gmpz_mul(&cu, &sq, &n);
    printf("products in %.1f s; bits n^2 %zu, n^3 %zu\n", now() - t1, __gmpz_sizeinbase(&sq, 2), __gmpz_sizeinbase(&cu, 2));
    uint64_t B = 1ULL << k;
    uint8_t *tab = calloc(B / 8, 1); uint64_t D = 0;
    uint64_t l2 = mark(&sq, k, tab, &D);
    uint64_t l3 = mark(&cu, k, tab, &D);
    printf("l2 %lu l3 %lu sum %lu b %lu: %s\n", (unsigned long)l2, (unsigned long)l3, (unsigned long)(l2 + l3),
           (unsigned long)B, l2 + l3 == B ? "sum = b" : "SUM != b");
    printf("D %lu, 3b/4 %lu, D - 3b/4 = %ld, 0 is a digit: %s\n", (unsigned long)D, (unsigned long)(3 * B / 4),
           (long)D - (long)(3 * B / 4), (tab[0] & 1) ? "yes" : "no");
    printf("total %.1f s\n", now() - t0);
    return 0;
}
