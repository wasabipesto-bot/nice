// t23.c (W2/P1C): T_1, T_2 (and T_3 if K=3) by direct enumeration of n mod b^K with full arithmetic (no tree,
// no linear formula), for bases b in [b0, b1]; prints T_2/((b-2) T_1) and T_3/((b-4) T_2).
// Usage: t23 b0 b1 K   (K = 2 or 3; b <= 4000 for K=2, b <= 1000 for K=3)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
int main(int argc, char **argv) {
    int b0 = atoi(argv[1]), b1 = atoi(argv[2]), K = atoi(argv[3]);
    static unsigned char seen[4096];
    for (int b = b0; b <= b1; b++) {
        uint64_t M = 1; for (int i = 0; i < K; i++) M *= b;
        unsigned long long T[4] = {0, 0, 0, 0};
        for (uint64_t n = 0; n < M; n++) {
            uint64_t s = (uint64_t)(((u128)n * n) % M), c = (uint64_t)(((u128)s * n) % M);
            int ds[3], dc[3];
            uint64_t x = s, y = c;
            for (int i = 0; i < K; i++) { ds[i] = x % b; x /= b; dc[i] = y % b; y /= b; }
            // depth j: digits 0..j-1 of both distinct; count n mod b^K with E_j, then divide by b^(K-j)
            for (int j = 1; j <= K; j++) {
                int ok = 1;
                memset(seen, 0, (size_t)b);
                for (int i = 0; i < j && ok; i++) {
                    if (seen[ds[i]]) ok = 0; seen[ds[i]] = 1;
                    if (seen[dc[i]]) ok = 0; seen[dc[i]] = 1;
                }
                if (!ok) break;
                T[j]++;
            }
        }
        uint64_t pw = M;
        for (int j = 1; j <= K; j++) { pw /= b; T[j] /= pw; }
        printf("b=%d T1=%llu T2=%llu", b, T[1], T[2]);
        printf(" r1=%.6f", T[1] && b > 2 ? (double)T[2] / ((double)(b - 2) * T[1]) : 0.0);
        if (K == 3) printf(" T3=%llu r2=%.6f", T[3], T[2] && b > 4 ? (double)T[3] / ((double)(b - 4) * T[2]) : 0.0);
        printf("\n");
        fflush(stdout);
    }
    return 0;
}
