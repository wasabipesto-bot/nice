/* fib2.c (C4-M8): one-fibre rectangles with |Y| = 2 at e = 1.  By Lemma W0 (C4-M8 s.2) a rectangle X x Y with X in
   one fibre F of x -> x^3 mod b may be taken with 0 in Y; every such rectangle with |Y| >= 2 has X inside
   {x in F valid : w(x, y) = c} for some y != 0 and c.  This program computes, for every fibre value kappa,
   M2(kappa) = max over y in [1, B), c of #{x in F_kappa valid : w(x, y) = c}, exactly (direct windows), and reports
   the largest 2*M2 / b^(s+1/3) with its fibre, y, and the number of classes mod b met by the maximising set.
   Usage: fib2 b s [KAPPA]   (KAPPA: only that fibre).  B = b^s, U = b^(s+1), N = B U, valid x in [B, bB). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]); long only = argc > 3 ? atol(argv[3]) : -1;
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, PW = N * B;
    u64 *xs = malloc(8 * U); uint32_t *cnt = calloc(B, 4); char *seen = calloc(b, 1);
    double r13 = pow((double)b, s + 1.0 / 3);
    u64 gbest = 0, gk = 0, gy = 0, gcls = 0; double gratio = 0;
    for (u64 k = 0; k < b; k++) {
        if (only >= 0 && (long)k != only) continue;
        u64 nf = 0; for (u64 x = B; x < U; x++) if ((u64)(((u128)x * x % b) * x % b) == k) xs[nf++] = x;
        if (nf < 2) continue;
        u64 best = 0, by = 0, bc = 0;
        for (u64 y = 1; y < B; y++) {
            for (u64 i = 0; i < nf; i++) { u128 n = (u128)xs[i] * B + y; u64 w = (u64)(((n * n % PW) * n % PW) / N); cnt[w]++; }
            for (u64 i = 0; i < nf; i++) { u128 n = (u128)xs[i] * B + y; u64 w = (u64)(((n * n % PW) * n % PW) / N); if (cnt[w] > best) { best = cnt[w]; by = y; bc = w; } }
            for (u64 i = 0; i < nf; i++) { u128 n = (u128)xs[i] * B + y; u64 w = (u64)(((n * n % PW) * n % PW) / N); cnt[w] = 0; }
        }
        memset(seen, 0, b); u64 ncls = 0;
        for (u64 i = 0; i < nf; i++) { u128 n = (u128)xs[i] * B + by; u64 w = (u64)(((n * n % PW) * n % PW) / N); if (w == bc && !seen[xs[i] % b]) { seen[xs[i] % b] = 1; ncls++; } }
        double ratio = 2.0 * best / r13;
        printf("  kappa=%llu |F|=%llu M2=%llu (y=%llu) 2*M2/b^(s+1/3)=%.4f classes mod b %llu\n", (unsigned long long)k, (unsigned long long)nf, (unsigned long long)best, (unsigned long long)by, ratio, (unsigned long long)ncls);
        if (ratio > gratio) { gratio = ratio; gbest = best; gk = k; gy = by; gcls = ncls; }
    }
    printf("b=%llu s=%d: max 2*M2 = %llu = %.4f b^(s+1/3) = %.4f b^s (kappa %llu, y %llu, classes mod b %llu)\n", (unsigned long long)b, s, (unsigned long long)(2 * gbest), gratio, 2.0 * gbest / pow((double)b, s), (unsigned long long)gk, (unsigned long long)gy, (unsigned long long)gcls);
    return 0;
}
