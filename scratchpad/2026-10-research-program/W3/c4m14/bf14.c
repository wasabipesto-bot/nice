/* bf14.c (C4-M14): brute-force check of prof14 at tiny sets. For every nonempty column set Y (all 2^B - 1 of them),
   the joint window classes of the prefixes over Y; best1[c] / best2[c] = the largest class (any / meeting >= 2 fibres)
   over |Y| >= c. Prints m(r) and m1(r) for r >= 2 in the format of prof14's table, for a line-by-line comparison.
   Mutant (to show the comparison bites): the same with the fibre condition "meets >= 2 residues mod b" in place of
   ">= 2 fibres" (x^3 mod b), which must differ from m(r) somewhere.
   Usage: bf14 b s (B <= 25) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    u64 N = b * B * B, PW = N * B, NX = b * B - B;
    uint32_t *W = malloc(4 * NX * B), *kap = malloc(4 * NX), *res = malloc(4 * NX);
    for (u64 i = 0; i < NX; i++) { u64 x = B + i; kap[i] = (uint32_t)((((u128)x * x % b) * x) % b); res[i] = x % b;
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); } }
    long b1[64] = {0}, b2[64] = {0}, b3[64] = {0}; int *lab = malloc(sizeof(int) * NX), *cnt = malloc(sizeof(int) * NX);
    for (u64 Y = 1; Y < (1ULL << B); Y++) {
        int c = __builtin_popcountll(Y);
        /* class labels: compare window vectors pairwise (NX small) */
        int nl = 0;
        for (u64 i = 0; i < NX; i++) { lab[i] = -1;
            for (u64 j = 0; j < i; j++) { if (lab[j] != (int)j) continue; int eq = 1; for (u64 y = 0; y < B && eq; y++) if (((Y >> y) & 1) && W[i * B + y] != W[j * B + y]) eq = 0; if (eq) { lab[i] = (int)j; break; } }
            if (lab[i] < 0) { lab[i] = (int)i; nl++; } }
        for (u64 r = 0; r < NX; r++) { if (lab[r] != (int)r) continue; long sz = 0; int f2 = 0, r2 = 0;
            for (u64 i = 0; i < NX; i++) if (lab[i] == (int)r) { sz++; if (kap[i] != kap[r]) f2 = 1; if (res[i] != res[r]) r2 = 1; }
            if (sz > b1[c]) b1[c] = sz; if (f2 && sz > b2[c]) b2[c] = sz; if (r2 && sz > b3[c]) b3[c] = sz; }
    }
    int cmax = 0; for (int c = 0; c <= (int)B; c++) if (b1[c] >= 2) cmax = c;
    printf("BF14 b=%llu s=%d B=%llu\n", (unsigned long long)b, s, (unsigned long long)B);
    long mutdiff = 0;
    for (int r = 2; r <= cmax; r++) { long m2 = 0, m1 = 0, m3 = 0; for (int c = r; c <= (int)B; c++) { if (b2[c] > m2) m2 = b2[c]; if (b1[c] > m1 && b1[c] >= 2) m1 = b1[c]; if (b3[c] > m3) m3 = b3[c]; }
        if (m3 != m2) mutdiff++;
        printf("  r=%d: %ld | %ld   (mutant residues: %ld)\n", r, m2, m1, m3); }
    printf("mutant differs at %ld values of r\n", mutdiff);
    return 0;
}
