/* ptree.c -- exact digit tree for an even base b = 2q, with tallies per (depth, r0, class).
 *
 * usage: ptree b K [groupcheck]
 *   nodes at depth i (1 <= i <= K): residues r mod b^i whose low i digits of r^2 and of r^3 are 2i distinct values.
 *   For every node the number of children ch is computed (so T_{K+1} is known without descending).
 *   class: -1 for odd r0 (unit); otherwise m = min(v2(r), i).
 *   Output lines:  T i r0 m N sumch              (tally per depth, residue r0 = r mod b, class)
 *                  G i r0 groups zero bad lbfail (class-1 groups at depth i >= 5, when groupcheck = 1):
 *                       groups = number of groups {r + u*b^i/4}, zero = groups with sum_G L = 8i exactly,
 *                       bad = groups where sum_G ch != 4*#{x : x, psi(x) not in U, psi(x) != x},
 *                       lbfail = groups with sum_G ch < 4*(b-4i-2)
 *   Every digit is computed from R^2 mod b^(i+1) and R^3 mod b^(i+1) in 128-bit arithmetic (requires b^(K+1) < 2^62).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;

static int b, K, gc;
static u64 pw[40];
#define MAXB 64
#define MAXK 16
static u64 tN[MAXK + 1][MAXB][MAXK + 2], tS[MAXK + 1][MAXB][MAXK + 2];
static u64 gG[MAXK + 1][MAXB], gZ[MAXK + 1][MAXB], gBad[MAXK + 1][MAXB], gLb[MAXK + 1][MAXB];

/* digits i of R^2 and R^3 (R < b^i <= b^K) */
static void nextdig(u64 R, int i, int *c, int *cp) {
    u64 M = pw[i + 1];
    u64 sq = (u64)(((u128)R * R) % M);
    u64 cu = (u64)(((u128)sq * R) % M);
    *c = (int)(sq / pw[i]);
    *cp = (int)(cu / pw[i]);
}

/* full recomputation: is R mod b^i a node; letter mask */
static int letters(u64 R, int i, u64 *mask) {
    u64 M = pw[i];
    u64 sq = (u64)(((u128)R * R) % M);
    u64 cu = (u64)(((u128)sq * R) % M);
    u64 m = 0;
    for (int j = 0; j < i; j++) {
        int a = (int)(sq % b), d = (int)(cu % b);
        sq /= b; cu /= b;
        if ((m >> a) & 1) return 0;
        m |= 1ULL << a;
        if ((m >> d) & 1) return 0;
        m |= 1ULL << d;
    }
    *mask = m;
    return 1;
}

static int children(u64 R, int i, u64 mask, int *cc, int *ccp) {
    int c, cp;
    nextdig(R, i, &c, &cp);
    int r0 = (int)(R % b);
    int a2 = (2 * r0) % b, a3 = (3 * r0 * r0) % b;
    int n = 0;
    for (int t = 0; t < b; t++) {
        int d2 = (c + a2 * t) % b, d3 = (cp + a3 * t) % b;
        if (d2 == d3) continue;
        if ((mask >> d2) & 1) continue;
        if ((mask >> d3) & 1) continue;
        n++;
    }
    if (cc) *cc = c;
    if (ccp) *ccp = cp;
    return n;
}

static void dfs(u64 R, int i, u64 mask) {
    int c, cp;
    nextdig(R, i, &c, &cp);
    int r0 = (int)(R % b);
    int a2 = (2 * r0) % b, a3 = (3 * r0 * r0) % b;
    int cls;
    if (r0 & 1) cls = -1;
    else {
        cls = 0;
        u64 x = R;
        while (cls < i && (x & 1) == 0) { cls++; x >>= 1; }
    }
    int ch = 0;
    int ts[MAXB];
    for (int t = 0; t < b; t++) {
        int d2 = (c + a2 * t) % b, d3 = (cp + a3 * t) % b;
        if (d2 == d3) continue;
        if ((mask >> d2) & 1) continue;
        if ((mask >> d3) & 1) continue;
        ts[ch++] = t;
    }
    tN[i][r0][cls + 1]++;
    tS[i][r0][cls + 1] += ch;
    if (gc && cls == 1 && i >= 5 && R < pw[i] / 4) {
        /* the group R + u*b^i/4, u = 0..3 */
        u64 J = pw[i] / 4;
        long sum = 0;
        int ok = 1;
        for (int u = 0; u < 4; u++) {
            u64 Ru = R + (u64)u * J;
            u64 mk;
            if (!letters(Ru, i, &mk) || mk != mask) { ok = 0; break; }
            sum += children(Ru, i, mk, NULL, NULL);
        }
        int A = (int)((R / 2) % b);
        int cnt = 0;
        for (int x = 0; x < b; x++) {
            int z = (int)(((long)cp + 3L * A * ((x - c + b) % b)) % b);
            if (z == x) continue;
            if ((mask >> x) & 1) continue;
            if ((mask >> z) & 1) continue;
            cnt++;
        }
        gG[i][r0]++;
        if (!ok || sum != 4L * cnt) gBad[i][r0]++;
        if (ok && 4L * b - sum == 8L * i) gZ[i][r0]++;
        if (ok && sum < 4L * (b - 4 * i - 2)) gLb[i][r0]++;
    }
    if (i < K) {
        for (int k = 0; k < ch; k++) {
            int t = ts[k];
            int d2 = (c + a2 * t) % b, d3 = (cp + a3 * t) % b;
            dfs(R + (u64)t * pw[i], i + 1, mask | (1ULL << d2) | (1ULL << d3));
        }
    }
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: ptree b K [groupcheck] [r0]\n"); return 1; }
    b = atoi(argv[1]); K = atoi(argv[2]); gc = argc > 3 ? atoi(argv[3]) : 0;
    int only = argc > 4 ? atoi(argv[4]) : -1;
    if (b > 62 || K > MAXK) { fprintf(stderr, "range\n"); return 1; }
    pw[0] = 1;
    for (int j = 1; j <= K + 1; j++) {
        if (pw[j - 1] > (1ULL << 62) / b) { fprintf(stderr, "overflow: b^(K+1) too large\n"); return 1; }
        pw[j] = pw[j - 1] * b;
    }
    for (int r0 = 0; r0 < b; r0++) {
        if (only >= 0 && r0 != only) continue;
        int x = (r0 * r0) % b, y = (r0 * r0 * r0) % b;
        if (x == y) continue;
        dfs((u64)r0, 1, (1ULL << x) | (1ULL << y));
    }
    for (int i = 1; i <= K; i++)
        for (int r0 = 0; r0 < b; r0++)
            for (int m = 0; m <= K + 1; m++)
                if (tN[i][r0][m]) printf("T %d %d %d %llu %llu\n", i, r0, m - 1, tN[i][r0][m], tS[i][r0][m]);
    if (gc)
        for (int i = 5; i <= K; i++)
            for (int r0 = 0; r0 < b; r0++)
                if (gG[i][r0]) printf("G %d %d %llu %llu %llu %llu\n", i, r0, gG[i][r0], gZ[i][r0], gBad[i][r0], gLb[i][r0]);
    return 0;
}
