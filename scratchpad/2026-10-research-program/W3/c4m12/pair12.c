/* pair12.c (C4-M12, Parts 3, 4): common columns of pairs of prefixes in different fibres, at e = 1: runs.
   Usage: pair12 b s Dcap QMAX.  For every pair x < x' in different fibres with d = x' - x <= Dcap: Y(x, x') from the windows.
   For each step q = 1 .. QMAX, the longest run along q: the most terms y, y + q, y + 2q, ... all in Y(x, x').
   Lemma RUN (C4-M12 §3): if 6 d q^2 + 4 b B < b B^2, a run along q has at most 2 sqrt(2 bB / (3 d q^2)) + 1 terms.
   Checks Lemma RUN on every run (counting failures), mutant: the cap with 2 sqrt(...) replaced by sqrt(...).
   Reports: the largest |Y(x, x')| (pair, d, m - bB, |Y|), the longest run along q = 1 (pair, d, length, cap),
   and for the record pair the decomposition of Y into maximal runs along q = 1. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef int64_t i64;
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 Dcap = atoll(argv[3]); int QMAX = atoi(argv[4]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, PW = N * B, NX = U - B;
    uint16_t *W = malloc(2 * NX * B); u64 *kap = malloc(8 * NX); char *in = malloc(B);
    for (u64 i = 0; i < NX; i++) { u64 x = B + i; kap[i] = (u64)(((u128)x * x % b) * x % b);
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[i * B + y] = (uint16_t)(((n * n % PW) * n % PW) / N); } }
    u64 bestY = 0, bx = 0, bd = 0; u64 bestR = 0, rx = 0, rd = 0; double rcap = 0; long cases = 0, fail = 0, mut = 0; u64 bestRq[16] = {0}, bRqx[16] = {0}, bRqd[16] = {0};
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i <= Dcap; j++) { if (kap[i] == kap[j]) continue;
        u64 ny = 0; for (u64 y = 0; y < B; y++) { in[y] = (W[i * B + y] == W[j * B + y]); ny += in[y]; }
        if (ny == 0) continue;
        u64 d = j - i;
        if (ny > bestY) { bestY = ny; bx = B + i; bd = d; }
        for (int q = 1; q <= QMAX; q++) {
            if (!(6.0 * d * q * q + 4.0 * b * B < (double)b * B * B)) continue;
            double cap = 2 * sqrt(2.0 * b * B / (3.0 * d * q * q)) + 1, mcap = sqrt(2.0 * b * B / (3.0 * d * q * q)) + 1;
            for (u64 r = 0; r < (u64)q; r++) { u64 run = 0; for (u64 y = r; y < B; y += q) { if (in[y]) { run++;
                        if (run >= 3) { cases++; } } else { if (run >= 3) { if (run > cap + 1e-9) fail++; if (run > mcap + 1e-9) mut++; } if (run > bestRq[q]) { bestRq[q] = run; bRqx[q] = B + i; bRqd[q] = d; } run = 0; } }
                if (run >= 3) { if (run > cap + 1e-9) fail++; if (run > mcap + 1e-9) mut++; } if (run > bestRq[q]) { bestRq[q] = run; bRqx[q] = B + i; bRqd[q] = d; } }
            if (q == 1 && bestRq[1] > bestR) { bestR = bestRq[1]; rx = bRqx[1]; rd = bRqd[1]; rcap = cap; } }
    }
    printf("PAIR12 b=%llu s=%d Dcap=%llu: largest |Y(x,x')| across fibres %llu (= %.3f sqrt(B)) at x=%llu d=%llu (x/(bB) = %.4f, 2x+d-bB = %lld)\n",
           (unsigned long long)b, s, (unsigned long long)Dcap, (unsigned long long)bestY, bestY / sqrt((double)B), (unsigned long long)bx, (unsigned long long)bd,
           (double)bx / (double)U, (long long)(2 * bx + bd) - (long long)U);
    printf("  longest run of consecutive common columns %llu at x=%llu d=%llu (cap of Lemma RUN %.1f); runs along q:", (unsigned long long)bestR, (unsigned long long)rx, (unsigned long long)rd, rcap);
    for (int q = 1; q <= QMAX; q++) printf(" q=%d:%llu(d=%llu)", q, (unsigned long long)bestRq[q], (unsigned long long)bRqd[q]); printf("\n");
    printf("  Lemma RUN: runs of >= 3 terms checked (term-cases) %ld, failures %ld; mutant (sqrt without the 2) fails %ld\n", cases, fail, mut);
    /* decomposition for the record pair */
    { u64 i = bx - B, j = i + bd; printf("  record pair: Y ="); u64 run = 0, start = 0; int first = 1;
      for (u64 y = 0; y <= B; y++) { int c = (y < B) && (W[i * B + y] == W[j * B + y]); if (c) { if (!run) start = y; run++; } else if (run) { printf("%s[%llu..%llu]", first ? " " : ",", (unsigned long long)start, (unsigned long long)(start + run - 1)); first = 0; run = 0; } }
      printf("\n"); }
    return 0;
}
