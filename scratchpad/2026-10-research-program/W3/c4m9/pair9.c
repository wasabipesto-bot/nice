/* pair9.c (C4-M9): common columns of PAIRS of prefixes at e = 1, and test of Lemma P.
   Usage: pair9 b s Dcap.  For every pair x < x' of valid prefixes with d = x' - x <= Dcap:
   Y(x, x') = {y < B : w(x, y) = w(x', y)} (direct windows).  Reports, separately for pairs in different fibres ("cross")
   and in one fibre ("same"): the largest |Y(x, x')|, the largest |Y| * sqrt(d / (bB)) (|Y| >= 2), an example with its
   first columns.  Lemma P check on every cross pair and every common y: B^2 dk + 3 d y (B m + y) == r (mod bB^2) with
   |r| < bB (dk = x'^3 - x^3 mod b, m = x + x'), r computed as H(x') - H(x) from the lifts of Lemma 0.  Mutant: |r| < B.
   B = b^s, U = bB, N = BU, valid x in [B, bB). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]); u64 Dcap = atoll(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, PW = N * B, NX = U - B;
    uint32_t *W = malloc(4 * NX * B); u64 *kap = malloc(8 * NX);
    for (u64 i = 0; i < NX; i++) { u64 x = B + i; kap[i] = (u64)(((u128)x * x % b) * x % b);
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); } }
    u64 mx[2] = {0, 0}, ex[2][3] = {{0}}; double mr[2] = {0, 0}; u64 er[2][3] = {{0}}; long npairs[2] = {0, 0}, hist[2][8] = {{0}};
    long pc = 0, pf = 0, pm = 0;
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i <= Dcap; j++) {
        int cr = kap[i] != kap[j]; u64 ny = 0, y0 = 0;
        for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y]) { if (!ny) y0 = y; ny++;
            if (cr) { u64 x = B + i, x2 = B + j, d = x2 - x; u128 n = (u128)x * B + y, n2 = (u128)x2 * B + y;
                i128 H = (i128)(((n * n % PW) * n % PW)) - (i128)y * y * y, H2 = (i128)(((n2 * n2 % PW) * n2 % PW)) - (i128)y * y * y;
                i128 r = (H2 - H) / (i128)B;   /* lift difference */
                u64 dk = (kap[j] + b - kap[i]) % b;
                i128 lhs = ((i128)B * B * dk + (i128)3 * d * y * ((i128)B * (x + x2) + y)) % (i128)N;
                i128 diff = (lhs - r) % (i128)N; if (diff < 0) diff += N;
                pc++; if (diff != 0 || r >= (i128)U || r <= -(i128)U) pf++; if (r < (i128)B && r > -(i128)B) pm++; } }
        npairs[cr]++; hist[cr][ny > 7 ? 7 : ny]++;
        if (ny > mx[cr]) { mx[cr] = ny; ex[cr][0] = B + i; ex[cr][1] = B + j; ex[cr][2] = y0; }
        if (ny >= 2) { double r = ny * sqrt((double)(j - i) / (double)U); if (r > mr[cr]) { mr[cr] = r; er[cr][0] = B + i; er[cr][1] = B + j; er[cr][2] = ny; } }
    }
    const char *nm[2] = {"same", "cross"};
    printf("b=%llu s=%d Dcap=%llu\n", (unsigned long long)b, s, (unsigned long long)Dcap);
    for (int c = 1; c >= 0; c--) {
        printf("  %s: pairs %ld, largest |Y| %llu (x=%llu x'=%llu first y %llu), largest |Y| sqrt(d/(bB)) %.3f (x=%llu x'=%llu |Y|=%llu); |Y| histogram 0..6,>=7:",
               nm[c], npairs[c], (unsigned long long)mx[c], (unsigned long long)ex[c][0], (unsigned long long)ex[c][1], (unsigned long long)ex[c][2], mr[c],
               (unsigned long long)er[c][0], (unsigned long long)er[c][1], (unsigned long long)er[c][2]);
        for (int k = 0; k < 8; k++) printf(" %ld", hist[c][k]); printf("\n");
    }
    printf("  Lemma P on cross pairs: (pair, y) cases %ld, failures %ld; mutant (|r| < B) holds in %ld (fails in %ld)\n", pc, pf, pm, pc - pm);
    return 0;
}
