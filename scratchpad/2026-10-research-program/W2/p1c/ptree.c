// ptree.c (W2/P1C): exact T_k(b) = #{r mod b^k : the low k digits of r^2 and of r^3, zero-padded, are 2k distinct
// values}, k = 1..K, by depth-first search; written for P1C, after reading AGENDA/check-B/tree.c.
// Children of a node r mod b^i (i >= 1) are r + t*b^i, t = 0..b-1; their new digits are
//   d2 = (digit_i(r^2) + 2*r0*t) mod b,  d3 = (digit_i(r^3) + 3*r0^2*t) mod b,  r0 = r mod b
// (CHECK-B 1.2 (a), every base).  With check=1 every child's two digits are ALSO computed by full 128-bit arithmetic
// and compared (abort on mismatch).
// Splits every T_k by g = gcd(r0, b) (fixed along a branch) and prints, for each level, the aggregate ratio
// T_{k}/T_{k-1} against b - 2(k-1), the same per class g, and the candidate bounds
//   A_k = (b-2) * prod_{1<=i<k} (b-2i)     and     B_k = T_1 * prod_{1<=i<k} (b-2i).
// Usage: ptree b K [check]    (b <= 120, b^K < 2^64)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b, K, check;
static uint64_t M, pw[70];
static unsigned long long T[70], TG[130][70];
static int g0;
static int gcd(int a, int c) { while (c) { int t = a % c; a = c; c = t; } return a; }
static void dfs(uint64_t r, uint64_t sq, uint64_t cu, u128 used, int i) {
    uint64_t bi = pw[i];
    int c2 = (int)((sq / bi) % b), c3 = (int)((cu / bi) % b);
    int r0 = (int)(r % b);
    int a2 = (2 * r0) % b, a3 = (int)((3LL * r0 * r0) % b);
    int d2 = c2, d3 = c3;  // values at t = 0, then stepped by a2, a3
    for (int t = 0; t < b; t++) {
        uint64_t rr = r + (uint64_t)t * bi;
        uint64_t s2 = 0, s3 = 0;
        if (check) {
            s2 = (uint64_t)(((u128)rr * rr) % M);
            s3 = (uint64_t)(((u128)s2 * rr) % M);
            int e2 = (int)((s2 / bi) % b), e3 = (int)((s3 / bi) % b);
            if (e2 != d2 || e3 != d3) { fprintf(stderr, "MISMATCH b=%d i=%d r=%llu t=%d\n", b, i, (unsigned long long)r, t); exit(3); }
            // lower digits unchanged
            if (s2 % bi != sq % bi || s3 % bi != cu % bi) { fprintf(stderr, "LOW MISMATCH\n"); exit(3); }
        }
        if (d2 != d3) {
            u128 m = ((u128)1 << d2) | ((u128)1 << d3);
            if (!(used & m)) {
                T[i + 1]++; TG[g0][i + 1]++;
                if (i + 1 < K) {
                    if (!check) { s2 = (uint64_t)(((u128)rr * rr) % M); s3 = (uint64_t)(((u128)s2 * rr) % M); }
                    dfs(rr, s2, s3, used | m, i + 1);
                }
            }
        }
        d2 += a2; if (d2 >= b) d2 -= b;
        d3 += a3; if (d3 >= b) d3 -= b;
    }
}
int main(int argc, char **argv) {
    b = atoi(argv[1]); K = atoi(argv[2]); check = argc > 3 ? atoi(argv[3]) : 0;
    if (b < 2 || b > 120 || K < 1 || K > 60) { fprintf(stderr, "bad args\n"); return 2; }
    pw[0] = 1;
    for (int i = 1; i <= K; i++) {
        if (pw[i - 1] > UINT64_MAX / (uint64_t)b) { fprintf(stderr, "b^K too large\n"); return 2; }
        pw[i] = pw[i - 1] * (uint64_t)b;
    }
    M = pw[K];
    for (int t = 0; t < b; t++) {
        uint64_t rr = t;
        uint64_t s2 = (uint64_t)(((u128)rr * rr) % M), s3 = (uint64_t)(((u128)s2 * rr) % M);
        int d2 = (int)(s2 % b), d3 = (int)(s3 % b);
        if (d2 == d3) continue;
        g0 = gcd(t, b);
        T[1]++; TG[g0][1]++;
        if (K > 1) dfs(rr, s2, s3, ((u128)1 << d2) | ((u128)1 << d3), 1);
    }
    long double A = b - 2, B = (long double)T[1];
    for (int k = 1; k <= K; k++) {
        if (k > 1) { A *= (b - 2 * (k - 1)); B *= (b - 2 * (k - 1)); }
        printf("b=%d k=%d T=%llu A=%.0Lf B=%.0Lf T/A=%.6Lf T/B=%.6Lf", b, k, T[k], A, B,
               A > 0 ? T[k] / A : -1.0L, B > 0 ? T[k] / B : -1.0L);
        if (k > 1) printf(" ratio=%.6f vs %d", T[k - 1] ? (double)T[k] / T[k - 1] : 0.0, b - 2 * (k - 1));
        printf("\n");
    }
    for (int g = 1; g <= b; g++) {
        if (b % g || TG[g][1] == 0) continue;
        printf("b=%d class g=%d:", b, g);
        for (int k = 1; k <= K; k++) printf(" %llu", TG[g][k]);
        printf(" | ratio-excess:");
        for (int k = 2; k <= K; k++) {
            // excess of T^g_k over (b-2(k-1)) T^g_{k-1}
            long long ex = (long long)TG[g][k] - (long long)(b - 2 * (k - 1)) * (long long)TG[g][k - 1];
            printf(" %lld", ex);
        }
        printf("\n");
    }
    printf("done b=%d K=%d check=%d\n", b, K, check);
    return 0;
}
