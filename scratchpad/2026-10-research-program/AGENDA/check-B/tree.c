// tree.c: exact T_k(b) = #{r mod b^k : the low k digits of r^2 and of r^3 (zero-padded) are 2k distinct values},
// for k = 1..K, by depth-first search.  Written independently of AGENDA/treecount.py (which was read, not run).
// Children of a node r (mod b^i, i >= 1) are r + t*b^i; their digit i of r^2 and r^3 is computed by FULL 128-bit
// arithmetic (rr*rr mod b^K), not by the linear formula, so the linear formula of the claim is tested, not assumed:
// with -c the program also checks digit_i((r+t b^i)^2) == (c + 2 r0 t) mod b and digit_i((r+t b^i)^3) == (c' + 3 r0^2 t)
// mod b at every child and aborts on a mismatch.
// Also splits T_k by the class of r0: unit (gcd(r0,b)=1) or non-unit.
// check=0 (fast): children digits by the linear formula, full 128-bit arithmetic for survivors only.
// Also reports nodes (depth i >= 1) with more than b - 2i children: the per-node step of the agenda's proof.
// Usage: tree b K [check]   (needs b <= 64 and b^K < 2^63)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b, K, check;
static uint64_t M, pw[40];
static unsigned long long T[40], Tunit[40];
static int r0unit;
static long long maxexc[40]; static unsigned long long excnodes[40]; static uint64_t exr[40];
static int gcd(int a, int c) { while (c) { int t = a % c; a = c; c = t; } return a; }
static void dfs(uint64_t r, uint64_t sq, uint64_t cu, uint64_t used, int i) {
    // r is a residue mod b^i with i >= 1, sq = r^2 mod M, cu = r^3 mod M
    uint64_t bi = pw[i];
    int c2 = (int)((sq / bi) % b), c3 = (int)((cu / bi) % b);
    int r0 = (int)(r % b);
    int nch = 0;
    for (int t = 0; t < b; t++) {
        uint64_t rr = r + (uint64_t)t * bi;
        uint64_t s2 = 0, s3 = 0; int d2, d3;
        if (check) {
            s2 = (uint64_t)(((u128)rr * rr) % M);
            s3 = (uint64_t)(((u128)s2 * rr) % M);
            d2 = (int)((s2 / bi) % b); d3 = (int)((s3 / bi) % b);
        } else {  // fast mode: the linear formula (verified at every child in check mode), full arithmetic for survivors only
            d2 = (int)((c2 + 2LL * r0 * t) % b); d3 = (int)((c3 + 3LL * r0 * r0 % b * t) % b);
        }
        if (check) {
            int l2 = (int)((c2 + 2LL * r0 * t) % b), l3 = (int)((c3 + 3LL * r0 * r0 % b * t) % b);
            if (l2 != d2 || l3 != d3) { fprintf(stderr, "LINEAR FORMULA FAILS b=%d i=%d r=%llu t=%d\n", b, i, (unsigned long long)r, t); exit(3); }
        }
        if (d2 == d3) continue;
        uint64_t m = (1ULL << d2) | (1ULL << d3);
        if (used & m) continue;
        T[i + 1]++; nch++;
        if (r0unit) Tunit[i + 1]++;
        if (!check && i + 1 < K) { s2 = (uint64_t)(((u128)rr * rr) % M); s3 = (uint64_t)(((u128)s2 * rr) % M); }
        if (i + 1 < K) dfs(rr, s2, s3, used | m, i + 1);
    }
    // per-node step of the proof: at most b - 2i children
    long long exc = (long long)nch - (b - 2 * i);
    if (exc > 0) { excnodes[i]++; }
    if (exc > maxexc[i] || maxexc[i] == 0) { if (exc > maxexc[i]) { maxexc[i] = exc; exr[i] = r; } }
}
int main(int argc, char **argv) {
    b = atoi(argv[1]); K = atoi(argv[2]); check = argc > 3 ? atoi(argv[3]) : 0;
    pw[0] = 1; for (int i = 1; i <= K; i++) pw[i] = pw[i - 1] * (uint64_t)b;
    M = pw[K];
    if ((double)b * 0 + 1.0 * M > 9.2e18 || b > 64) { fprintf(stderr, "too large\n"); return 2; }
    for (int t = 0; t < b; t++) {
        uint64_t rr = t;
        uint64_t s2 = (uint64_t)(((u128)rr * rr) % M), s3 = (uint64_t)(((u128)s2 * rr) % M);
        int d2 = (int)(s2 % b), d3 = (int)(s3 % b);
        if (d2 == d3) continue;
        r0unit = gcd(t, b) == 1;
        T[1]++; if (r0unit) Tunit[1]++;
        if (K > 1) dfs(rr, s2, s3, (1ULL << d2) | (1ULL << d3), 1);
    }
    for (int k = 1; k <= K; k++) {
        // bound (b-2) * prod_{1<=i<k} (b-2i), exact in long double and in 128-bit when nonnegative factors
        long double ub = b - 2, model = 1;
        for (int i = 1; i < k; i++) ub *= (b - 2 * i);
        for (int j = 0; j < 2 * k; j++) model *= (1.0L - (long double)j / b);
        for (int j = 0; j < k; j++) model *= b;
        printf("b=%d k=%d T=%llu T_unit_r0=%llu T_nonunit_r0=%llu bound=%.0Lf exceeds=%d T/model=%.4Lf\n", b, k, T[k], Tunit[k],
               T[k] - Tunit[k], ub, (long double)T[k] > ub, model > 0 ? T[k] / model : -1.0L);
    }
    for (int i = 1; i < K; i++) if (maxexc[i] > 0)
        printf("b=%d depth i=%d: %llu nodes with more than b-2i children; max excess %lld at r=%llu (r0=%llu)\n", b, i,
               excnodes[i], maxexc[i], (unsigned long long)exr[i], (unsigned long long)(exr[i] % b));
    return 0;
}
