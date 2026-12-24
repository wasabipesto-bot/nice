/* tlbig.c -- T_k(b) for k <= K, any even b up to 1000 (letters kept as a short list), for assignment TL2Q.
   Nodes of depth K-1 are not expanded: their children are only counted (T_K = sum of those counts).
   Usage: tlbig b K   (b^K < 2^63).  Output: T k N_unit N_even for k = 1..K. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static int b, K;
static u64 MOD, pw[40];
static u64 cnt[40][2];
static int L[80];
static inline u64 mulm(u64 x, u64 y) { return (u64)(((u128)x * y) % MOD); }
static inline int used(int d, int n) { for (int i = 0; i < n; i++) if (L[i] == d) return 1; return 0; }

static void dfs(int j, u64 R, u64 R2, u64 R3, int r0, int ev) {
    cnt[j][ev]++;
    if (j == K) return;
    int n = 2 * j;
    int c = (int)((R2 / pw[j]) % b), c3 = (int)((R3 / pw[j]) % b);
    int s2 = (2 * r0) % b, s3 = (int)((3ULL * r0 * r0) % b);
    int d2 = c, d3 = c3; u64 tb = 0;
    for (int t = 0; t < b; t++) {
        if (d2 != d3 && !used(d2, n) && !used(d3, n)) {
            if (j + 1 == K) cnt[K][ev]++;
            else {
                u64 Rn = (R + tb) % MOD, Rn2 = mulm(Rn, Rn), Rn3 = mulm(Rn2, Rn);
                L[n] = d2; L[n + 1] = d3;
                dfs(j + 1, Rn, Rn2, Rn3, r0, ev);
            }
        }
        d2 += s2; if (d2 >= b) d2 -= b;
        d3 += s3; if (d3 >= b) d3 -= b;
        tb = (tb + pw[j]) % MOD;
    }
}

int main(int argc, char **argv) {
    b = atoi(argv[1]); K = atoi(argv[2]);
    pw[0] = 1; for (int i = 1; i <= K; i++) pw[i] = pw[i - 1] * b;
    MOD = pw[K];
    for (int r0 = 0; r0 < b; r0++) {
        int a2 = (r0 * r0) % b, a3 = (int)(((u64)r0 * r0 % b) * r0 % b);
        if (a2 == a3) continue;
        L[0] = a2; L[1] = a3;
        u64 R = r0;
        dfs(1, R, mulm(R, R), mulm(mulm(R, R), R), r0, r0 % 2 == 0);
    }
    printf("# tlbig b=%d K=%d\n", b, K);
    for (int j = 1; j <= K; j++) printf("T %d %llu %llu\n", j, (unsigned long long)cnt[j][0], (unsigned long long)cnt[j][1]);
    printf("END\n");
    return 0;
}
