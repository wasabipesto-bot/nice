/* pc15.c (C4-M15): test of the pair count (PC) at e = 1 from the pinned definition
   (B = b^s, N = bB^2, prefixes x in [B, bB), columns y in [0, B), w = floor((xB + y)^3/N) mod B).
   For every pair of prefixes x < x + d: c(x, d) = the number of common columns (equal windows).
   (PC) as proved in C4-M15 §1, for d B >= 171 b (the hypothesis 16 delta sqrt(D) <= 1):
        c <= 2.29 (d/b)^(1/3) B^(1/3) + 262 sqrt(bB/d) + 123.
   The exact form before rounding is also tested:
        c <= 2 + 2^(2/3)(3d/b)^(1/3)B^(1/3) + 8 + 33 (4.79 sqrt(2bB/(3d)) + 4b/d + 3.4).
   Mutants: (M1) the first term dropped: c <= 262 sqrt(bB/d) + 123;
            (M2) the shape with constants 1 and no additive term: c <= (d/b)^(1/3)B^(1/3) + sqrt(bB/d).
   Reports, by d in dyadic blocks [2^k, 2^(k+1)): pairs, largest c, largest c/bound, largest c/shape (shape = (M2)'s right side).
   Usage: pc15 b s */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    u64 N = b * B * B, PW = N * B, NX = b * B - B;
    uint32_t *W = malloc(4 * NX * B);
    for (u64 i = 0; i < NX; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); }
    long cases = 0, fail = 0, failx = 0, m1 = 0, m2 = 0; double rmax = 0, smax = 0; u64 rx = 0, rd = 0, rc = 0, sx = 0, sd = 0, sc = 0;
    long kp[64] = {0}, kc[64] = {0}; double kr[64] = {0}, ks[64] = {0};
    double cb = cbrt((double)B);
    for (u64 d = 1; d < NX; d++) {
        int ok = ((double)d * B >= 171.0 * b);
        double bound = 2.29 * cbrt((double)d / b) * cb + 262.0 * sqrt((double)b * B / d) + 123.0;
        double bx = 10.0 + pow(2.0, 2.0 / 3) * cbrt(3.0 * d / b) * cb + 33.0 * (4.79 * sqrt(2.0 * b * B / (3.0 * d)) + 4.0 * b / d + 3.4);
        double mb1 = 262.0 * sqrt((double)b * B / d) + 123.0, shape = cbrt((double)d / b) * cb + sqrt((double)b * B / d);
        int k = 63 - __builtin_clzll(d);
        for (u64 i = 0; i + d < NX; i++) {
            long c = 0; const uint32_t *P = W + i * B, *Q = W + (i + d) * B;
            for (u64 y = 0; y < B; y++) c += (P[y] == Q[y]);
            kp[k]++; if (c > kc[k]) kc[k] = c; if (c / shape > ks[k]) ks[k] = c / shape;
            if (c > shape) m2++;
            if (c / shape > smax) { smax = c / shape; sx = B + i; sd = d; sc = c; }
            if (!ok) continue;
            cases++; if (c > bound) fail++; if (c > bx) failx++; if (c > mb1) m1++;
            if (c / bound > kr[k]) kr[k] = c / bound;
            if (c / bound > rmax) { rmax = c / bound; rx = B + i; rd = d; rc = c; }
        }
    }
    printf("PC15 b=%llu s=%d B=%llu: pairs with dB>=171b %ld, (PC) failures %ld, exact-form failures %ld, mutant M1 (first term dropped) failures %ld, mutant M2 (shape, constants 1) failures over all pairs %ld\n",
           (unsigned long long)b, s, (unsigned long long)B, cases, fail, failx, m1, m2);
    printf("  largest c/bound %.4f at x=%llu d=%llu (c=%llu); largest c/shape %.4f at x=%llu d=%llu (c=%llu)\n", rmax, (unsigned long long)rx, (unsigned long long)rd, (unsigned long long)rc, smax, (unsigned long long)sx, (unsigned long long)sd, (unsigned long long)sc);
    for (int k = 0; k < 64; k++) if (kp[k]) printf("  d in [%llu,%llu): pairs %ld, largest c %ld, largest c/bound %.4f, largest c/shape %.4f\n", 1ULL << k, 2ULL << k, kp[k], kc[k], kr[k], ks[k]);
    return 0;
}
