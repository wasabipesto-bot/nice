/* ap13.c (C4-M13, note after the referee's report): the largest joint window class |X'| over column triples in
   arithmetic progression y, y + k, y + 2k with B/4 <= k^2 <= 4B, at e = 1 from the pinned definition
   (B = b^s, N = bB^2, x in [B, bB), y in [0, B), w = floor(n^3/N) mod B, n = xB + y).
   Compares with Lemma X3's exact bound for the triple and with 140b and 165b. Mutant: one cluster only (|X'| <= ceil(2w')).
   Usage: ap13 b s */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 *keyg; static int cmpk(const void *a, const void *c) { u64 x = keyg[*(const u64 *)a], y = keyg[*(const u64 *)c]; return x < y ? -1 : x > y; }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    u64 N = b * B * B, PW = N * B, NX = b * B - B;
    uint32_t *W = malloc(4 * NX * B);
    for (u64 i = 0; i < NX; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); }
    u64 *ord = malloc(8 * NX); keyg = malloc(8 * NX);
    long cases = 0, fail = 0, f140 = 0, mut = 0; u64 best = 0, bk = 0, by = 0; double bestbound = 0;
    for (u64 k = 1; 2 * k < B; k++) { if (4 * k * k < B || k * k > 4 * B) continue;
        for (u64 y = 0; y + 2 * k < B; y++) {
            for (u64 i = 0; i < NX; i++) { keyg[i] = ((u64)W[i * B + y] * B + W[i * B + y + k]) * B + W[i * B + y + 2 * k]; ord[i] = i; }
            qsort(ord, NX, 8, cmpk); u64 mx = 0;
            for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && keyg[ord[j]] == keyg[ord[i]]) j++; if (j - i > mx) mx = j - i; i = j; }
            double wp = 2.0 * b * B / (3.0 * k * k), Lp = (double)b * B * B / (6.0 * k * k);
            double bound = (floor(((double)(b - 1) * B - 1 + wp) / Lp) + 1) * ceil(wp * 2 - 1e-12);
            cases++; if (mx > bound) fail++; if (mx > 140 * b) f140++; if (mx > ceil(2 * wp - 1e-12)) mut++;
            if (mx > best) { best = mx; bk = k; by = y; bestbound = bound; } } }
    printf("AP13 b=%llu s=%d B=%llu: AP triples %ld, X3 failures %ld, >140b %ld, mutant(one cluster) failures %ld; largest |X'| %llu at y=%llu k=%llu (X3 bound %.0f, 140b=%llu, 165b=%llu)\n",
           (unsigned long long)b, s, (unsigned long long)B, cases, fail, f140, mut, (unsigned long long)best, (unsigned long long)by, (unsigned long long)bk, bestbound,
           (unsigned long long)(140 * b), (unsigned long long)(165 * b));
    return 0;
}
