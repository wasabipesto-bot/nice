/* C6-KERNEL2 certificate generator (untrusted). Builds n (row form or C6M form) with GMP (prototypes declared,
 * no gmp.h on the host), the base-2^k digits of n^2 then n^3 as b = 2^k fields, the stable sorting permutation,
 * and a Beneš routing of it: 2k-1 stages, stage s at distance 2^j(s), j(s) = k-1-s for s < k, s-(k-1) after.
 * Mask bit i of stage s (i with bit j clear) = swap fields i and i+2^j. It then replays the stages on the fields,
 * checks the result is sorted and prints l2, l3, D, the change count and n mod 1e9+7.
 * Output: <out>: (2k-1) * 2^k/8 bytes, stage s at offset s*2^k/8, bit i = byte i/8 bit i%8.
 * Usage: benes out k m s f A B Delta M C        (row form)
 *        benes out k a E c                       (C6M form a b^E + (b^E-1)/(b-1) + c)
 *        benes out k @rootfile                   (k = 27 leg: n read from a file of little-endian bytes, as
 *                                                 written by gen/rootgen.c) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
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
void __gmpz_import(mpz *, size_t, int, size_t, int, size_t, const void *);

typedef unsigned __int128 u128;
static unsigned long K, Mb, S, B, DL, MOD;
static unsigned long coef(unsigned long i) { return (unsigned long)(((u128)B + (u128)(i - 1) * DL) % MOD); }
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

static int k; static unsigned long N; static uint8_t **mask;
static void setbit(int s, unsigned long i) { mask[s][i >> 3] |= (uint8_t)(1u << (i & 7)); }

/* dest: local permutation of size n (element at local input i goes to local output dest[i]); block offset off. */
static void route(unsigned long off, unsigned long n, int lvl, uint32_t *dest) {
    if (n == 2) { if (dest[0] == 1) setbit(lvl, off); return; }
    unsigned long h = n / 2; int last = 2 * k - 2 - lvl;
    uint32_t *inv = malloc(n * 4); int8_t *col = malloc(n);
    for (unsigned long i = 0; i < n; i++) { inv[dest[i]] = i; col[i] = -1; }
    for (unsigned long st = 0; st < n; st++) {
        if (col[st] != -1) continue;
        unsigned long i = st; col[i] = 0;
        for (;;) {
            unsigned long i2 = i ^ h; col[i2] = 1 - col[i];
            unsigned long i3 = inv[dest[i2] ^ h];
            if (col[i3] != -1) { if (col[i3] != col[i]) { fprintf(stderr, "loop conflict\n"); exit(5); } break; }
            col[i3] = col[i]; i = i3;
        }
    }
    for (unsigned long a = 0; a < h; a++) {
        if (col[a]) setbit(lvl, off + a);
        if (col[inv[a]]) setbit(last, off + a);
    }
    uint32_t *sub = malloc(n * 4);           /* sub[0..h) upper, sub[h..n) lower */
    for (unsigned long i = 0; i < n; i++) sub[col[i] * h + (i & (h - 1))] = dest[i] & (h - 1);
    free(inv); free(col);
    route(off, h, lvl + 1, sub);
    route(off + h, h, lvl + 1, sub + h);
    free(sub);
}

int main(int argc, char **argv) {
    if (argc != 11 && argc != 6 && !(argc == 4 && argv[3][0] == '@')) { fprintf(stderr, "usage\n"); return 2; }
    time_t t0 = time(0);
    const char *out = argv[1]; K = strtoul(argv[2], 0, 10); k = (int)K;
    unsigned long b = 1UL << K, p = b - 1;
    mpz n, t; __gmpz_init(&n); __gmpz_init(&t);
    if (argc == 11) {
        unsigned long F, A, C, L = (b + 3) / 5, E;
        Mb = strtoul(argv[3], 0, 10); S = strtoul(argv[4], 0, 10); F = strtoul(argv[5], 0, 10);
        A = strtoul(argv[6], 0, 10); B = strtoul(argv[7], 0, 10); DL = strtoul(argv[8], 0, 10);
        MOD = strtoul(argv[9], 0, 10); C = strtoul(argv[10], 0, 10); E = S * Mb;
        __gmpz_set_ui(&n, F); __gmpz_mul_ui(&n, &n, p); __gmpz_mul_ui(&n, &n, p); __gmpz_mul_2exp(&n, &n, K * (L - 3));
        __gmpz_set_ui(&t, 1); __gmpz_mul_2exp(&t, &t, K * E); __gmpz_sub_ui(&t, &t, 1);
        __gmpz_divexact_ui(&t, &t, p); __gmpz_add(&n, &n, &t);
        __gmpz_set_ui(&t, A); __gmpz_mul_2exp(&t, &t, K * E); __gmpz_add(&n, &n, &t);
        tree(1, S - 1, &t); __gmpz_mul_2exp(&t, &t, K * Mb); __gmpz_add(&n, &n, &t);
        __gmpz_add_ui(&n, &n, C);
    } else if (argc == 4) {
        FILE *rf = fopen(argv[3] + 1, "rb");
        if (!rf) { perror(argv[3] + 1); return 2; }
        fseek(rf, 0, SEEK_END); long nbytes = ftell(rf); fseek(rf, 0, SEEK_SET);
        uint8_t *rb = malloc(nbytes > 0 ? nbytes : 1);
        if (nbytes <= 0 || fread(rb, 1, nbytes, rf) != (size_t)nbytes) { fprintf(stderr, "root file\n"); return 2; }
        fclose(rf);
        __gmpz_import(&n, (size_t)nbytes, -1, 1, 0, 0, rb);
        free(rb);
    } else {
        unsigned long a = strtoul(argv[3], 0, 10), E = strtoul(argv[4], 0, 10), c = strtoul(argv[5], 0, 10);
        __gmpz_set_ui(&t, 1); __gmpz_mul_2exp(&t, &t, K * E); __gmpz_sub_ui(&t, &t, 1);
        __gmpz_divexact_ui(&t, &t, p); __gmpz_add(&n, &n, &t);
        __gmpz_set_ui(&t, a); __gmpz_mul_2exp(&t, &t, K * E); __gmpz_add(&n, &n, &t);
        __gmpz_add_ui(&n, &n, c);
    }
    mpz n2, n3; __gmpz_init(&n2); __gmpz_init(&n3);
    __gmpz_mul(&n2, &n, &n); __gmpz_mul(&n3, &n2, &n);
    size_t b2 = __gmpz_sizeinbase(&n2, 2), b3 = __gmpz_sizeinbase(&n3, 2);
    unsigned long l2 = (b2 + K - 1) / K, l3 = (b3 + K - 1) / K;
    if (l2 + l3 != b) { fprintf(stderr, "l2+l3 != b\n"); return 3; }
    N = b;
    uint32_t *x = malloc(N * 4);
    for (unsigned long i = 0; i < l2; i++) x[i] = field(&n2, i);
    for (unsigned long i = 0; i < l3; i++) x[l2 + i] = field(&n3, i);
    /* stable counting sort: dest[i] = rank */
    uint32_t *cnt = calloc(b + 1, 4), *dest = malloc(N * 4);
    for (unsigned long i = 0; i < N; i++) cnt[x[i] + 1]++;
    for (unsigned long v = 0; v < b; v++) cnt[v + 1] += cnt[v];
    for (unsigned long i = 0; i < N; i++) dest[i] = cnt[x[i]]++;
    unsigned long D = 0; for (unsigned long v = 0; v < b; v++) D += (cnt[v] > (v ? cnt[v - 1] : 0));
    int ns = 2 * k - 1; unsigned long nb = N / 8;
    mask = malloc(ns * sizeof(uint8_t *));
    for (int s = 0; s < ns; s++) mask[s] = calloc(nb, 1);
    route(0, N, 0, dest);
    /* replay */
    for (int s = 0; s < ns; s++) {
        int j = s < k ? k - 1 - s : s - (k - 1); unsigned long d = 1UL << j;
        for (unsigned long i = 0; i < N; i++)
            if (!(i & d) && (mask[s][i >> 3] >> (i & 7) & 1)) { uint32_t u = x[i]; x[i] = x[i + d]; x[i + d] = u; }
    }
    unsigned long ch = 0; int sorted = 1; uint32_t prev = 0;
    for (unsigned long i = 0; i < N; i++) { if (x[i] < prev) sorted = 0; if (x[i] != prev) ch++; prev = x[i]; }
    FILE *f = fopen(out, "wb");
    for (int s = 0; s < ns; s++) fwrite(mask[s], 1, nb, f);
    fclose(f);
    printf("k=%d l2=%lu l3=%lu D=%lu changes=%lu sorted=%d 4*changes>=3b=%d margin=%ld n%%1e9+7=%lu stages=%d bytes=%lu time=%lds\n",
           k, l2, l3, D, ch, sorted, 4 * ch >= 3 * b, (long)ch - (long)(3 * b / 4), __gmpz_fdiv_ui(&n, 1000000007UL),
           ns, ns * nb, (long)(time(0) - t0));
    return sorted ? 0 : 4;
}
