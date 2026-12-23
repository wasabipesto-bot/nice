// tk.c (W2/P1T): T_k(b) for 1 <= k <= K by depth-first search, any base 3 <= b <= 4000 with b^K < 2^62,
// written for P1T.  Every child's square and cube are computed by full 128-bit arithmetic mod b^K and its
// digit i extracted directly; survival = the 2k low digits of r^2 and r^3 (zero-padded) pairwise distinct.
// Prints, per level i, T_i, T_{i+1}, ratio T_{i+1}/((b-2i)T_i) and the margin b*(1 - ratio).
// Usage: tk b0 b1 K   (all bases b0..b1)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b, K;
static uint64_t M, pw[40];
static unsigned long long T[40];
static unsigned char used[4096];
static void dfs(uint64_t r, int i) {
    T[i]++;
    if (i >= K) return;
    uint64_t bi = pw[i];
    for (int t = 0; t < b; t++) {
        uint64_t rr = r + (uint64_t)t * bi;
        uint64_t s2 = (uint64_t)(((u128)rr * rr) % M);
        uint64_t s3 = (uint64_t)(((u128)s2 * rr) % M);
        int d2 = (int)((s2 / bi) % b), d3 = (int)((s3 / bi) % b);
        if (d2 == d3 || used[d2] || used[d3]) continue;
        used[d2] = used[d3] = 1;
        dfs(rr, i + 1);
        used[d2] = used[d3] = 0;
    }
}
int main(int argc, char **argv) {
    int b0 = atoi(argv[1]), b1 = atoi(argv[2]); K = atoi(argv[3]);
    for (b = b0; b <= b1; b++) {
        if (b < 3 || b > 4000 || K < 2 || K > 30) { fprintf(stderr, "bad args\n"); return 2; }
        pw[0] = 1;
        for (int i = 1; i <= K; i++) { if (pw[i-1] > (UINT64_MAX/4) / (uint64_t)b) { fprintf(stderr, "too large\n"); return 2; } pw[i] = pw[i-1] * b; }
        M = pw[K];
        for (int k = 0; k <= K; k++) T[k] = 0;
        for (int t = 0; t < b; t++) {
            uint64_t s2 = ((u128)t * t) % M, s3 = ((u128)s2 * t) % M;
            int d2 = s2 % b, d3 = s3 % b;
            if (d2 == d3) continue;
            used[d2] = used[d3] = 1;
            dfs(t, 1);
            used[d2] = used[d3] = 0;
        }
        printf("b=%d", b);
        for (int k = 1; k <= K; k++) printf(" T%d=%llu", k, T[k]);
        for (int i = 1; i < K; i++) {
            double ratio = T[i] ? (double)T[i+1] / ((double)(b - 2*i) * (double)T[i]) : 0.0;
            long long ex = (long long)T[i+1] - (long long)(b - 2*i) * (long long)T[i];
            printf(" | i=%d ratio=%.6f margin=%.4f excess=%lld", i, ratio, b * (1 - ratio), ex);
        }
        printf("\n");
        fflush(stdout);
    }
    return 0;
}
