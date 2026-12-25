/* ap14.c (C4-M14, ask 1): tests of the prefix-side progression bound and of the small-ratio form of Lemma Y3,
   at e = 1 from the pinned definition (B = b^s, N = bB^2, x in [B, bB), y in [0, B), w = floor(n^3/N) mod B).
   (AP) every x and h with b/4 <= h^2 <= 4b, x + 2h < bB: Y' = common columns of x, x + h, x + 2h; check |Y'| <= 24.
        Mutant: |Y'| <= ceil(4b/(3h^2)) (one cluster).
   (SR) every triple x, x + g1, x + g1 + g2 with 1 <= g1, g2 <= G: P = (g1 + g2)/gcd, Pi = g1 g2;
        check |Y'| <= (3 Pi P/b + 1 + 2P/B) (4b/(3 Pi) + 1).  Mutant: |Y'| <= (1 + 2P/B)(4b/(3 Pi) + 1) (the lattice term dropped).
   Usage: ap14 b s G */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 G = atoll(argv[3]); u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    u64 N = b * B * B, PW = N * B, NX = b * B - B;
    uint32_t *W = malloc(4 * NX * B);
    for (u64 i = 0; i < NX; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); }
    long ca = 0, fa = 0, ma = 0, mxa = 0; u64 mxax = 0, mxah = 0;
    for (u64 h = 1; 2 * h < NX; h++) { if (4 * h * h < b || h * h > 4 * b) continue;
        for (u64 i = 0; i + 2 * h < NX; i++) { long c = 0; for (u64 y = 0; y < B; y++) { uint32_t w0 = W[i * B + y]; if (W[(i + h) * B + y] == w0 && W[(i + 2 * h) * B + y] == w0) c++; }
            ca++; if (c > 24) fa++; if (c > (long)ceil(4.0 * b / (3.0 * h * h) - 1e-12)) ma++; if (c > mxa) { mxa = c; mxax = B + i; mxah = h; } } }
    long cs = 0, fs = 0, ms = 0; double rs = 0; u64 rsx = 0, rg1 = 0, rg2 = 0; long rsc = 0;
    for (u64 i = 0; i < NX; i++) for (u64 g1 = 1; g1 <= G && i + g1 < NX; g1++) for (u64 g2 = 1; g2 <= G && i + g1 + g2 < NX; g2++) {
        long c = 0; u64 j = i + g1, k = j + g2; for (u64 y = 0; y < B; y++) { uint32_t w0 = W[i * B + y]; if (W[j * B + y] == w0 && W[k * B + y] == w0) c++; }
        double P = (double)((g1 + g2) / gcdu(g1, g2)), Pi = (double)g1 * g2;
        double bound = (3 * Pi * P / b + 1 + 2 * P / B) * (4.0 * b / (3 * Pi) + 1), mb = (1 + 2 * P / B) * (4.0 * b / (3 * Pi) + 1);
        cs++; if (c > bound) fs++; if (c > mb) ms++; if (c / bound > rs) { rs = c / bound; rsx = B + i; rg1 = g1; rg2 = g2; rsc = c; } }
    printf("AP14 b=%llu s=%d: AP cases %ld failures(>24) %ld mutant %ld, largest |Y'| %ld at x=%llu h=%llu | SR cases %ld failures %ld mutant %ld, max ratio %.4f at x=%llu g=%llu,%llu (|Y'|=%ld)\n",
           (unsigned long long)b, s, ca, fa, ma, mxa, (unsigned long long)mxax, (unsigned long long)mxah, cs, fs, ms, rs, (unsigned long long)rsx, (unsigned long long)rg1, (unsigned long long)rg2, rsc);
    return 0;
}
