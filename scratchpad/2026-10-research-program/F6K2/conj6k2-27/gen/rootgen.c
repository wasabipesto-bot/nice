/* conj6k2 (k = 27 leg): writes a root as little-endian bytes (UNTRUSTED, like gen/benes.c: the root is the witness
 * the theorem is about, whatever its origin; the kernel checks its property).
 * Input: a spec file (format of ASSESS/c6mid/mkspec.py): line 1 "k L E m nterms", then nterms lines "pos value"
 * (0 <= value < 2^127), meaning n = sum value * b^pos + (b^E - 1)/(b - 1), b = 2^k.
 * The terms are summed by a balanced tree over the positions (each term shifted by k*pos bits).
 * Prints k, the bit length, n mod 2^61-1, n mod 1e9+7, and whether n < b^((b-2)/5+1) (the root bound of I_b).
 * Usage: rootgen <spec> <out.bin> */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef struct { int alloc; int size; uint64_t *d; } mpz;
void __gmpz_init(mpz *);
void __gmpz_clear(mpz *);
void __gmpz_set_ui(mpz *, unsigned long);
void __gmpz_mul_2exp(mpz *, const mpz *, unsigned long);
void __gmpz_add(mpz *, const mpz *, const mpz *);
void __gmpz_add_ui(mpz *, const mpz *, unsigned long);
void __gmpz_sub_ui(mpz *, const mpz *, unsigned long);
void __gmpz_divexact_ui(mpz *, const mpz *, unsigned long);
size_t __gmpz_sizeinbase(const mpz *, int);
unsigned long __gmpz_fdiv_ui(const mpz *, unsigned long);
void *__gmpz_export(void *, size_t *, int, size_t, int, size_t, const mpz *);

typedef unsigned __int128 u128;
static unsigned long K;
static unsigned long *pos; static u128 *val; static long nt;

static int cmp(const void *a, const void *b) {
    long i = *(const long *)a, j = *(const long *)b;
    return pos[i] < pos[j] ? -1 : pos[i] > pos[j];
}
static void set128(mpz *x, u128 v) {
    __gmpz_set_ui(x, (unsigned long)(v >> 64)); __gmpz_mul_2exp(x, x, 64);
    __gmpz_add_ui(x, x, (unsigned long)(uint64_t)v);
}
static long *ord;
/* sum of terms ord[i..j) relative to position pos[ord[i]] */
static void tree(long i, long j, mpz *out) {
    if (j - i == 1) { set128(out, val[ord[i]]); return; }
    long h = i + (j - i) / 2;
    mpz r; __gmpz_init(&r);
    tree(i, h, out); tree(h, j, &r);
    __gmpz_mul_2exp(&r, &r, K * (pos[ord[h]] - pos[ord[i]]));
    __gmpz_add(out, out, &r);
    __gmpz_clear(&r);
}
static u128 parse128(const char *s) {
    u128 v = 0;
    for (; *s >= '0' && *s <= '9'; s++) v = v * 10 + (u128)(*s - '0');
    return v;
}

int main(int argc, char **argv) {
    if (argc != 3) { fprintf(stderr, "usage: rootgen spec out\n"); return 2; }
    FILE *f = fopen(argv[1], "r");
    if (!f) { perror(argv[1]); return 2; }
    unsigned long L, E, m;
    if (fscanf(f, "%lu %lu %lu %lu %ld", &K, &L, &E, &m, &nt) != 5 || K < 3 || K > 30 || nt < 1) {
        fprintf(stderr, "bad header\n"); return 3;
    }
    pos = malloc(nt * sizeof *pos); val = malloc(nt * sizeof *val); ord = malloc(nt * sizeof *ord);
    char buf[128];
    for (long i = 0; i < nt; i++) {
        if (fscanf(f, "%lu %127s", &pos[i], buf) != 2) { fprintf(stderr, "bad term %ld\n", i); return 3; }
        size_t l = strlen(buf);
        if (l > 39) { fprintf(stderr, "value too long\n"); return 3; }
        val[i] = parse128(buf);
        ord[i] = i;
    }
    if (fscanf(f, "%127s", buf) == 1) { fprintf(stderr, "trailing data\n"); return 3; }
    fclose(f);
    qsort(ord, nt, sizeof *ord, cmp);
    unsigned long b = 1UL << K, p = b - 1;
    mpz n, t; __gmpz_init(&n); __gmpz_init(&t);
    tree(0, nt, &n);
    __gmpz_mul_2exp(&n, &n, K * pos[ord[0]]);
    __gmpz_set_ui(&t, 1); __gmpz_mul_2exp(&t, &t, K * E); __gmpz_sub_ui(&t, &t, 1);
    __gmpz_divexact_ui(&t, &t, p); __gmpz_add(&n, &n, &t);
    size_t bits = __gmpz_sizeinbase(&n, 2);
    unsigned long rb = K * ((b - 2) / 5 + 1);   /* n < b^((b-2)/5+1) iff bits <= rb */
    size_t cnt = 0;
    size_t nbytes = (bits + 7) / 8;
    uint8_t *out = calloc(nbytes, 1);
    __gmpz_export(out, &cnt, -1, 1, 0, 0, &n);
    if (cnt != nbytes) { fprintf(stderr, "export size %zu != %zu\n", cnt, nbytes); return 4; }
    FILE *o = fopen(argv[2], "wb");
    if (!o || fwrite(out, 1, nbytes, o) != nbytes || fclose(o) != 0) { perror(argv[2]); return 4; }
    printf("rootgen k=%lu terms=%ld E=%lu m=%lu bits=%zu bytes=%zu mod_2^61-1=%lu mod_1e9+7=%lu root_bound_bits=%lu below_root_bound=%d\n",
           K, nt, E, m, bits, nbytes, __gmpz_fdiv_ui(&n, (1UL << 61) - 1), __gmpz_fdiv_ui(&n, 1000000007UL), rb,
           bits <= rb);
    return bits <= rb ? 0 : 5;
}
