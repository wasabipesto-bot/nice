// rref.c -- second referee's exact tree for b = 2q, written from the definitions of P1T §1:
//   a node of depth k is R mod b^k whose low k digits of R^2 and of R^3 are 2k pairwise distinct values.
// Shares no code with W3/pt2/tally.c, cert.py, hybrid.py, cert_check.py, W3/pt/ptree.c or W3/pt-ref/rt.c.
// Method: every node of depth k carries R (exact, < b^k) and the quotients H2 = floor(R^2/b^k), H3 = floor(R^3/b^k)
// reduced mod b^(K-k) (only the digits k..K-1 are ever needed).  A child R' = R + t b^k has the exact quotients
//   floor(R'^2/b^k) = H2 + 2Rt + t^2 b^k,   floor(R'^3/b^k) = H3 + 3R^2 t + 3R t^2 b^k + t^3 b^(2k);
// the new digits are these mod b, and the child's quotients are these divided by b (all mod b^(K-k)).
// The survival test uses the quotient mod b (the terms with b^k vanish mod b for k >= 1); with "check" every child
// digit is also recomputed from (R')^2 mod b^(k+1), (R')^3 mod b^(k+1) directly and compared.
// usage: rref b K [r0|-1] [check]
// output: T k N | U k N | X k m N (m = 1..k, m = k capped) | E k m e N (even nodes, e even letters) | F k e N (units)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
#define MK 64
#define MB 128
static int b, q, K, check;
static u64 bp[MK + 2];
static u64 cntT[MK + 1], cntU[MK + 1], cntX[MK + 1][MK + 1], cntE[MK + 1][MK + 1][2 * MK + 1], cntF[MK + 1][2 * MK + 1];
static u64 evenLo, evenHi, mism;

static int popc(u64 a, u64 c) { return __builtin_popcountll(a) + __builtin_popcountll(c); }

static void visit(int k, u64 R, u64 h2, u64 h3, u64 mlo, u64 mhi) {
    // record node of depth k (k >= 1)
    cntT[k]++;
    int r0 = (int)(R % b);
    int e = popc(mlo & evenLo, mhi & evenHi);
    if (r0 & 1) { cntU[k]++; cntF[k][e]++; }
    else {
        int v = __builtin_ctzll(R);
        int m = v < k ? v : k;
        cntX[k][m]++;
        cntE[k][m][e]++;
    }
    if (k == K) return;
    u64 M = bp[K - k];           // h2, h3 are mod M; children's quotients mod M / b
    u64 Bk = bp[k];
    int rb = r0;                 // R mod b
    int s2 = (int)(h2 % b), s3 = (int)(h3 % b);
    int a2 = (2 * rb) % b, a3 = (int)((3ULL * rb * rb) % b);
    u64 Rm = R % M;
    u64 R2m = (u64)(((u128)Rm * Rm) % M);
    u64 BkM = Bk % M;
    u64 B2kM = (u64)(((u128)BkM * BkM) % M);
    for (int t = 0; t < b; t++) {
        int d2 = (s2 + a2 * t) % b, d3 = (int)((s3 + (u64)a3 * t) % b);
        if (d2 == d3) continue;
        if (d2 < 64 ? (mlo >> d2) & 1 : (mhi >> (d2 - 64)) & 1) continue;
        if (d3 < 64 ? (mlo >> d3) & 1 : (mhi >> (d3 - 64)) & 1) continue;
        u128 x2, x3;
        if (M < (1ULL << 32)) {  // same arithmetic in 64 bits (every product < 2^64 when M < 2^32, b <= 128)
            u64 y2 = h2 + 2ULL * Rm * t + (u64)t * t * BkM;
            u64 y3 = h3 + (3ULL * R2m * t) % M + ((3ULL * Rm % M) * ((u64)t * t) % M) * BkM % M
                     + (((u64)t * t * t) % M) * B2kM % M;
            x2 = y2 % M; x3 = y3 % M;
        } else {
            x2 = (u128)h2 + (u128)2 * Rm * t + (u128)t * t * BkM;
            x2 %= M;
            x3 = (u128)h3 + ((u128)3 * R2m * t) % M + (((u128)3 * Rm % M) * ((u64)t * t) % M) * BkM % M
                 + ((u128)((u64)t * t * t) % M) * B2kM % M;
            x3 %= M;
        }
        if ((int)(x2 % b) != d2 || (int)(x3 % b) != d3) { mism++; continue; }
        u64 Rn = R + (u64)t * Bk;
        if (check) {
            u64 Mk = bp[k + 1];
            u64 sq = (u64)(((u128)Rn * Rn) % Mk), cu = (u64)(((u128)sq * Rn) % Mk);
            if ((int)(sq / Bk) != d2 || (int)(cu / Bk) != d3) mism++;
        }
        u64 nlo = mlo, nhi = mhi;
        if (d2 < 64) nlo |= 1ULL << d2; else nhi |= 1ULL << (d2 - 64);
        if (d3 < 64) nlo |= 1ULL << d3; else nhi |= 1ULL << (d3 - 64);
        visit(k + 1, Rn, (u64)(x2 / b), (u64)(x3 / b), nlo, nhi);
    }
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: rref b K [r0|-1] [check]\n"); return 1; }
    b = atoi(argv[1]); K = atoi(argv[2]);
    int only = argc > 3 ? atoi(argv[3]) : -1;
    check = argc > 4;
    q = b / 2;
    if (b % 2 || b > MB || K > MK || K < 1) { fprintf(stderr, "bad args\n"); return 1; }
    bp[0] = 1;
    for (int j = 1; j <= K; j++) {
        if ((u128)bp[j - 1] * b >= ((u128)1 << 63)) { fprintf(stderr, "b^K too large\n"); return 1; }
        bp[j] = bp[j - 1] * b;
    }
    for (int x = 0; x < b; x += 2) { if (x < 64) evenLo |= 1ULL << x; else evenHi |= 1ULL << (x - 64); }
    printf("# rref b=%d q=%d K=%d r0=%d check=%d\n", b, q, K, only, check);
    // depth 1: R = r0, digits r0^2 mod b, r0^3 mod b computed directly
    for (int r0 = 0; r0 < b; r0++) {
        if (only >= 0 && r0 != only) continue;
        u64 sq = (u64)r0 * r0, cu = sq * r0;
        int d2 = (int)(sq % b), d3 = (int)(cu % b);
        if (d2 == d3) continue;
        u64 lo = 0, hi = 0;
        if (d2 < 64) lo |= 1ULL << d2; else hi |= 1ULL << (d2 - 64);
        if (d3 < 64) lo |= 1ULL << d3; else hi |= 1ULL << (d3 - 64);
        u64 M = bp[K - 1];
        visit(1, (u64)r0, (u64)((sq / b) % M), (u64)((cu / b) % M), lo, hi);
    }
    for (int k = 1; k <= K; k++) printf("T %d %llu\n", k, (unsigned long long)cntT[k]);
    for (int k = 1; k <= K; k++) printf("U %d %llu\n", k, (unsigned long long)cntU[k]);
    for (int k = 1; k <= K; k++)
        for (int m = 1; m <= k; m++) printf("X %d %d %llu\n", k, m, (unsigned long long)cntX[k][m]);
    for (int k = 1; k <= K; k++)
        for (int m = 1; m <= k; m++)
            for (int e = 0; e <= 2 * k; e++)
                if (cntE[k][m][e]) printf("E %d %d %d %llu\n", k, m, e, (unsigned long long)cntE[k][m][e]);
    for (int k = 1; k <= K; k++)
        for (int e = 0; e <= 2 * k; e++)
            if (cntF[k][e]) printf("F %d %d %llu\n", k, e, (unsigned long long)cntF[k][e]);
    printf("M %llu\n", (unsigned long long)mism);
    printf("END\n");
    return 0;
}
