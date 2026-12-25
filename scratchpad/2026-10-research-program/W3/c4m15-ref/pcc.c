/* pcc.c (referee of W3/C4-M15.md; my own program from the pinned definition, e = 1, any b): Corollary PC on every pair of
 * prefixes x < x + d with dB >= 171 b: the number c of common columns against the exact form
 * 10 + 2^(2/3)(3d/b)^(1/3) B^(1/3) + 33(4.79 sqrt(2bB/(3d)) + 4b/d + 3.4) and the rounded form 2.29 (d/b)^(1/3) B^(1/3) +
 * 262 sqrt(bB/d) + 123.  Mutant: c <= (1/2)((d/b)^(1/3) B^(1/3) + sqrt(bB/d)) (the shape with constants 1/2).  Usage: pcc b s */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef uint32_t u32;
int main(int argc, char **argv) {
    u64 b = atol(argv[1]), s = atol(argv[2]), B = 1; for (u64 i = 0; i < s; i++) B *= b; u64 N = b * B * B, nx = b * B - B;
    u32 *W = malloc(sizeof(u32) * nx * B); for (u64 i = 0; i < nx; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (u32)(n * n * n / N % B); }
    long pairs = 0, f1 = 0, f2 = 0, mut = 0; double r1 = 0, r2 = 0; long cmax = 0, dmaxc = 0;
    for (u64 i = 0; i < nx; i++) for (u64 j = i + 1; j < nx; j++) { u64 d = j - i; if (d * B < 171 * b) continue; long c = 0; for (u64 y = 0; y < B; y++) c += W[i * B + y] == W[j * B + y];
        double e1 = 10 + pow(2.0, 2.0 / 3) * cbrt(3.0 * d / b) * cbrt((double)B) + 33 * (4.79 * sqrt(2.0 * b * B / (3.0 * d)) + 4.0 * b / d + 3.4);
        double e2 = 2.29 * cbrt((double)d / b) * cbrt((double)B) + 262 * sqrt((double)b * B / d) + 123;
        double sh = cbrt((double)d / b) * cbrt((double)B) + sqrt((double)b * B / d);
        pairs++; if (c > e1) f1++; if (c > e2) f2++; if (c > 0.5 * sh) mut++; if (c / e1 > r1) r1 = c / e1; if (c / e2 > r2) r2 = c / e2; if (c > cmax) { cmax = c; dmaxc = d; } }
    printf("PCC b=%lu s=%lu: pairs with dB >= 171b %ld; failures exact form %ld (largest ratio %.4f), rounded form %ld (largest ratio %.4f); largest c %ld (d = %ld); mutant half-shape fails %ld\n",
           (unsigned long)b, (unsigned long)s, pairs, f1, r1, f2, r2, cmax, dmaxc, mut);
    return 0;
}
