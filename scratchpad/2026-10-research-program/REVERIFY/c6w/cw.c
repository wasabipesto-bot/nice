/* Path C: own number-theoretic-transform multiplication and base-2^k digit count. No GMP, no external code.
 *
 *   cw mul A.bin B.bin OUT.bin        OUT = A*B (files: little-endian bytes; A == B path means squaring)
 *   cw count k n.bin n2.bin n3.bin    lengths, I_b test, D, residue checks n2 = n*n and n3 = n2*n mod 3 primes
 *
 * Multiplication: 18-bit limbs, one transform modulo P = 2^64 - 2^32 + 1 (generator 7). A coefficient of the
 * product is a sum of at most N terms below 2^36, so it is exact while N <= 2^27 (N 2^36 <= 2^63 < P); the
 * program refuses larger N.  Products are checked afterwards in `count` by residues computed from the bits.
 * cc -O2 -o cw cw.c
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

typedef uint64_t u64;
typedef unsigned __int128 u128;
#define P 0xFFFFFFFF00000001ULL
#define EPS 0xFFFFFFFFULL
#define LB 18
#define LMASK ((1ULL << LB) - 1)

static inline u64 red(u128 x) {
    u64 lo = (u64)x, hi = (u64)(x >> 64);
    u64 hh = hi >> 32, hl = hi & EPS;
    u64 t0 = lo - hh;
    if (lo < hh) t0 -= EPS;            /* wrapped by 2^64 = EPS (mod P) */
    u64 t1 = hl * EPS;                 /* hl 2^64 = hl EPS */
    u64 r = t0 + t1;
    if (r < t0) r += EPS;
    if (r >= P) r -= P;
    return r;
}
static inline u64 mulm(u64 a, u64 b) { return red((u128)a * b); }
static inline u64 addm(u64 a, u64 b) { u64 s = a + b; if (s < a || s >= P) s -= P; return s; }
static inline u64 subm(u64 a, u64 b) { return a >= b ? a - b : a - b + P; }
static u64 powm(u64 a, u64 e) { u64 r = 1; while (e) { if (e & 1) r = mulm(r, a); a = mulm(a, a); e >>= 1; } return r; }

static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + 1e-9 * t.tv_nsec; }

static u64 *tw; static size_t twn = 0;
static void ntt(u64 *a, size_t n) {  /* forward, natural order in and out */
    if (twn != n) {
        free(tw); tw = malloc(sizeof(u64) * (n / 2)); if (!tw) { fprintf(stderr, "oom tw\n"); exit(2); }
        u64 w = powm(7, (P - 1) / n); tw[0] = 1;
        for (size_t j = 1; j < n / 2; j++) tw[j] = mulm(tw[j - 1], w);
        twn = n;
    }
    for (size_t i = 1, j = 0; i < n; i++) {
        size_t bit = n >> 1;
        for (; j & bit; bit >>= 1) j ^= bit;
        j ^= bit;
        if (i < j) { u64 t = a[i]; a[i] = a[j]; a[j] = t; }
    }
    for (size_t len = 2; len <= n; len <<= 1) {
        size_t half = len / 2, step = n / len;
        for (size_t i = 0; i < n; i += len)
            for (size_t j = 0; j < half; j++) {
                u64 u = a[i + j], v = mulm(a[i + j + half], tw[j * step]);
                a[i + j] = addm(u, v); a[i + j + half] = subm(u, v);
            }
    }
}
static void intt(u64 *a, size_t n) {
    ntt(a, n);
    for (size_t i = 1, j = n - 1; i < j; i++, j--) { u64 t = a[i]; a[i] = a[j]; a[j] = t; }
    u64 ni = powm(n % P, P - 2);
    for (size_t i = 0; i < n; i++) a[i] = mulm(a[i], ni);
}

/* packed little-endian words of a file; nw words, plus one zero word of padding */
static u64 *load(const char *fn, size_t *nw) {
    FILE *f = fopen(fn, "rb"); if (!f) { perror(fn); exit(2); }
    fseek(f, 0, SEEK_END); long sz = ftell(f); fseek(f, 0, SEEK_SET);
    size_t w = (sz + 7) / 8;
    u64 *a = calloc(w + 2, 8); if (!a) { fprintf(stderr, "oom load\n"); exit(2); }
    unsigned char *buf = (unsigned char *)a;   /* x86-64 is little-endian: bytes land in place */
    if (fread(buf, 1, sz, f) != (size_t)sz) { fprintf(stderr, "short read\n"); exit(2); }
    fclose(f);
    while (w > 0 && a[w - 1] == 0) w--;
    *nw = w; return a;
}
static inline u64 getbits(const u64 *w, u64 pos, unsigned k) {  /* k <= 32; w padded */
    u64 i = pos >> 6; unsigned o = pos & 63;
    u64 v = w[i] >> o;
    if (o + k > 64) v |= w[i + 1] << (64 - o);
    return v & ((1ULL << k) - 1);
}
static u64 bitlen(const u64 *w, size_t nw) { return nw ? 64 * (nw - 1) + (64 - __builtin_clzll(w[nw - 1])) : 0; }

static int cmd_mul(const char *fa, const char *fb, const char *fo) {
    double t0 = now();
    int sq = strcmp(fa, fb) == 0;
    size_t wa, wb; u64 *pa = load(fa, &wa), *pb = sq ? pa : load(fb, &wb);
    if (sq) wb = wa;
    u64 la = (bitlen(pa, wa) + LB - 1) / LB, lb = (bitlen(pb, wb) + LB - 1) / LB;
    size_t N = 1; while (N < la + lb) N <<= 1;
    if (N > (1ULL << 27)) { fprintf(stderr, "N = %zu exceeds 2^27: coefficients would not be exact\n", N); return 3; }
    u64 *A = calloc(N, 8), *B = sq ? NULL : calloc(N, 8);
    if (!A || (!sq && !B)) { fprintf(stderr, "oom\n"); return 2; }
    for (u64 i = 0; i < la; i++) A[i] = getbits(pa, i * LB, LB);
    if (!sq) for (u64 i = 0; i < lb; i++) B[i] = getbits(pb, i * LB, LB);
    free(pa); if (!sq) free(pb);
    ntt(A, N);
    if (sq) for (size_t i = 0; i < N; i++) A[i] = mulm(A[i], A[i]);
    else { ntt(B, N); for (size_t i = 0; i < N; i++) A[i] = mulm(A[i], B[i]); free(B); }
    intt(A, N);
    /* carry into 18-bit limbs, pack bits */
    size_t ow = (N * LB) / 64 + 2;
    u64 *out = calloc(ow, 8); if (!out) { fprintf(stderr, "oom out\n"); return 2; }
    u128 carry = 0;
    for (size_t i = 0; i < N; i++) {
        if (A[i] >= (1ULL << 63)) { fprintf(stderr, "coefficient %zu out of exact range\n", i); return 4; }
        u128 acc = carry + A[i];
        u64 limb = (u64)acc & LMASK; carry = acc >> LB;
        u64 pos = (u64)i * LB, wi = pos >> 6; unsigned o = pos & 63;
        out[wi] |= limb << o;
        if (o + LB > 64) out[wi + 1] |= limb >> (64 - o);
    }
    if (carry) { fprintf(stderr, "nonzero final carry\n"); return 4; }
    free(A);
    size_t nw = ow; while (nw > 0 && out[nw - 1] == 0) nw--;
    u64 bl = bitlen(out, nw);
    FILE *f = fopen(fo, "wb"); fwrite(out, 1, (bl + 7) / 8, f); fclose(f);
    printf("{\"mul\":\"%s\",\"N\":%zu,\"bits\":%llu,\"secs\":%.1f}\n", fo, N, (unsigned long long)bl, now() - t0);
    return 0;
}

static u64 resid(const u64 *w, size_t nw, u64 q) {
    u128 r = 0;
    for (size_t i = nw; i-- > 0;) r = ((r << 64) + w[i]) % q;
    return (u64)r;
}

static int cmd_count(int k, const char *fn, const char *f2, const char *f3) {
    double t0 = now();
    size_t w1, w2, w3; u64 *a = load(fn, &w1), *a2 = load(f2, &w2), *a3 = load(f3, &w3);
    u64 qs[3] = {(1ULL << 61) - 1, 1000000007ULL, 1000000009ULL};
    int ok = 1; u64 r1[3], r2[3], r3[3];
    for (int t = 0; t < 3; t++) {
        r1[t] = resid(a, w1, qs[t]); r2[t] = resid(a2, w2, qs[t]); r3[t] = resid(a3, w3, qs[t]);
        if ((u64)((u128)r1[t] * r1[t] % qs[t]) != r2[t]) ok = 0;
        if ((u64)((u128)r2[t] * r1[t] % qs[t]) != r3[t]) ok = 0;
    }
    u64 b = 1ULL << k;
    u64 bl1 = bitlen(a, w1), bl2 = bitlen(a2, w2), bl3 = bitlen(a3, w3);
    u64 l1 = (bl1 + k - 1) / k, l2 = (bl2 + k - 1) / k, l3 = (bl3 + k - 1) / k;
    u64 bound = (b - 2) / 5 + 1;
    int in_range = bl1 > 0 && bl1 <= (u64)k * bound;
    unsigned char *seen = calloc(b / 8 + 1, 1);
    const u64 *arr[2] = {a2, a3}; u64 lens[2] = {l2, l3};
    for (int t = 0; t < 2; t++)
        for (u64 i = 0; i < lens[t]; i++) { u64 d = getbits(arr[t], i * k, k); seen[d >> 3] |= 1 << (d & 7); }
    u64 D = 0;
    for (u64 i = 0; i < b / 8 + 1; i++) D += __builtin_popcount(seen[i]);
    printf("{\"k\":%d,\"path\":\"C\",\"len_n\":%llu,\"in_range\":%s,\"len_sq\":%llu,\"len_cu\":%llu,"
           "\"len_sum_eq_b\":%s,\"D\":%llu,\"margin\":%.2f,\"4D_ge_3b\":%s,\"residue_checks\":%s,"
           "\"n_mod_2^61-1\":%llu,\"n_mod_1e9+7\":%llu,\"n_mod_1e9+9\":%llu,\"n2_mod_2^61-1\":%llu,"
           "\"n3_mod_2^61-1\":%llu,\"secs\":%.1f}\n",
           k, (unsigned long long)l1, in_range ? "true" : "false", (unsigned long long)l2, (unsigned long long)l3,
           l2 + l3 == b ? "true" : "false", (unsigned long long)D, (double)D - 0.75 * (double)b,
           4 * D >= 3 * b ? "true" : "false", ok ? "true" : "false",
           (unsigned long long)r1[0], (unsigned long long)r1[1], (unsigned long long)r1[2],
           (unsigned long long)r2[0], (unsigned long long)r3[0], now() - t0);
    return ok ? 0 : 5;
}

int main(int argc, char **argv) {
    if (argc == 5 && !strcmp(argv[1], "mul")) return cmd_mul(argv[2], argv[3], argv[4]);
    if (argc == 6 && !strcmp(argv[1], "count")) return cmd_count(atoi(argv[2]), argv[3], argv[4], argv[5]);
    fprintf(stderr, "usage: cw mul A B OUT | cw count k n n2 n3\n");
    return 1;
}
