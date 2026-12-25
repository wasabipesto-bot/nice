/* fam10.c (C4-M10): rectangles X x {k1 B/t, k2 B/t} at e = 1, directly from the windows (every valid x), and a test of
   Lemma T: w(x, kB/t) = floor(B * ((t x + k)^3 mod t^3 b) / (t^3 b)) for t | B.
   Usage: fam10 b s t k1 k2 TOP.   Groups all valid x by (w(x, k1 B/t), w(x, k2 B/t)); prints the TOP largest groups that
   meet >= 2 fibres of x -> x^3 mod b: |X|, |X||Y|/b^s with Y = the two columns, the number of fibres, of classes mod b and
   mod t*b, the residues mod t*b, and |Y(X)| (all y < B with w(., y) constant on X).  B = b^s, U = bB, N = BU. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, B, N, PW;
static u64 win(u64 x, u64 y) { u128 n = (u128)x * B + y; return (u64)(((n * n % PW) * n % PW) / N); }
static int cmp(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c; return x < y ? -1 : x > y; }
int main(int argc, char **argv) {
    b = atoll(argv[1]); int s = atoi(argv[2]); u64 t = atoll(argv[3]), k1 = atoll(argv[4]), k2 = atoll(argv[5]); int TOP = atoi(argv[6]);
    B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B; N = B * U; PW = N * B; u64 NX = U - B;
    if (B % t) { printf("t does not divide B\n"); return 1; }
    u64 y1 = k1 * (B / t), y2 = k2 * (B / t), M = t * t * t * b; long lfail = 0;
    u64 *key = malloc(8 * NX * 2);   /* pairs (key, x) */
    for (u64 i = 0; i < NX; i++) { u64 x = B + i, w1 = win(x, y1), w2 = win(x, y2);
        u64 u1 = (t * x + k1) % M, u2 = (t * x + k2) % M;
        u64 f1 = (u64)(((u128)B * (u64)(((u128)u1 * u1 % M) * u1 % M)) / M), f2 = (u64)(((u128)B * (u64)(((u128)u2 * u2 % M) * u2 % M)) / M);
        if (f1 != w1 || f2 != w2) lfail++;
        key[2 * i] = w1 * B + w2; key[2 * i + 1] = x; }
    qsort(key, NX, 16, cmp);
    printf("b=%llu s=%d t=%llu columns %llu %llu: Lemma T failures %ld (of %llu x, 2 columns)\n", (unsigned long long)b, s, (unsigned long long)t,
           (unsigned long long)y1, (unsigned long long)y2, lfail, (unsigned long long)NX);
    /* collect groups */
    u64 ng = 0, *gs = malloc(8 * NX), *gl = malloc(8 * NX);
    for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && key[2 * j] == key[2 * i]) j++; gs[ng] = i; gl[ng] = j - i; ng++; i = j; }
    char *seen = calloc(t * b, 1);
    int printed = 0; u64 bestmf = 0;
    for (int pass = 0; pass < TOP; pass++) {
        u64 bi = UINT64_MAX, bl = 0;
        for (u64 g = 0; g < ng; g++) if (gl[g] > bl && gl[g] >= 2) {
            u64 k0 = 0; int two = 0; for (u64 q = 0; q < gl[g]; q++) { u64 x = key[2 * (gs[g] + q) + 1]; u64 kk = (u64)(((u128)x * x % b) * x % b); if (q == 0) k0 = kk; else if (kk != k0) { two = 1; break; } }
            if (two) { bl = gl[g]; bi = g; } }
        if (bi == UINT64_MAX) break;
        u64 g = bi, L = gl[g]; gl[g] = 0;
        if (pass == 0) bestmf = L;
        memset(seen, 0, t * b); u64 ct = 0, cb = 0, cf = 0; char *sb = calloc(b, 1), *sf = calloc(b, 1);
        printf("  #%d |X| = %llu, |X||Y|/b^s = %.4f, /b^(s+1/3) = %.4f; residues mod t*b:", pass + 1, (unsigned long long)L, 2.0 * L / pow((double)b, s), 2.0 * L / pow((double)b, s + 1.0 / 3));
        for (u64 q = 0; q < L; q++) { u64 x = key[2 * (gs[g] + q) + 1]; u64 r = x % (t * b); if (!seen[r]) { seen[r] = 1; ct++; if (ct <= 12) printf(" %llu", (unsigned long long)r); }
            if (!sb[x % b]) { sb[x % b] = 1; cb++; } u64 kk = (u64)(((u128)x * x % b) * x % b); if (!sf[kk]) { sf[kk] = 1; cf++; } }
        u64 ny = 0; for (u64 y = 0; y < B; y++) { u64 w0 = win(key[2 * gs[g] + 1], y), q = 1; for (; q < L; q++) if (win(key[2 * (gs[g] + q) + 1], y) != w0) break; if (q == L) ny++; }
        printf("; classes mod t*b %llu, mod b %llu, fibres %llu, |Y(X)| = %llu\n", (unsigned long long)ct, (unsigned long long)cb, (unsigned long long)cf, (unsigned long long)ny);
        free(sb); free(sf); printed++;
    }
    printf("  largest group meeting >= 2 fibres: %llu\n", (unsigned long long)bestmf);
    return 0;
}
