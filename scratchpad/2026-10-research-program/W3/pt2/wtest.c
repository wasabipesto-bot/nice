/* wtest.c -- per-node test of the two value functions of W3/P1T-SMALL-PRIMES.md on the exact tree of b = 2q.
 *
 * usage: wtest b K          (even b <= 62, b^(K+1) < 2^62, K <= 14)
 *   Depth-first search of all nodes of depth <= K.  Every node returns cnt[n] = its number of descendants n levels
 *   below (0 <= n <= K - depth).  Tested at every node of depth i (all n with i + n <= K):
 *     even node, state (f0, f1):                cnt[n] <= D_n(f0, f1)                       (Lemma D)
 *     even node with 2^i | R ("capped"):        its descendants R' with 2^(i+n) | R', n levels below, <= D_n / 2^n
 *     unit node of depth >= 2, state, parity:   cnt[n] <= W_n(f0, f1, pi)                   (Lemma W)
 *     unit node of depth 1:                     reported separately (the lemma does not cover it)
 * output: one line per kind: nodes tested, comparisons, violations, and the number of comparisons with equality.
 */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
#define NMAX 16
#define FMAX 40
static int b, q, K;
static u64 pw[20];
static u64 EVEN;
static u64 Dv[NMAX][FMAX][FMAX], Wv[NMAX][FMAX][FMAX][2];
static u64 nE, cE, vE, eqE, nC, cC, vC, eqC, nU, cU, vU, eqU, nU1, cU1, vU1;

static u64 mx(u64 a, u64 c) { return a > c ? a : c; }

static void tables(void) {
    for (int f0 = 0; f0 < FMAX; f0++) for (int f1 = 0; f1 < FMAX; f1++) {
        Dv[0][f0][f1] = 1; Wv[0][f0][f1][0] = Wv[0][f0][f1][1] = 1;
    }
    for (int n = 1; n < NMAX; n++) for (int f0 = 0; f0 < FMAX; f0++) for (int f1 = 0; f1 < FMAX; f1++) {
        u64 best = 0;
        if (f0 >= 2) best = mx(best, 2ULL * f0 * Dv[n - 1][f0 - 2][f1]);
        if (f1 >= 2) best = mx(best, 2ULL * f1 * Dv[n - 1][f0][f1 - 2]);
        if (f0 >= 1 && f1 >= 1) best = mx(best, 2ULL * (f0 < f1 ? f0 : f1) * Dv[n - 1][f0 - 1][f1 - 1]);
        Dv[n][f0][f1] = best;
        for (int pi = 0; pi < 2; pi++) {
            int fp = pi ? f1 : f0, fo = pi ? f0 : f1, m = fp < fo ? fp : fo;
            u64 a0 = 0, a1 = 0, b0 = 0, b1 = 0;
            if (fp >= 2) {
                int g0 = pi ? f0 : f0 - 2, g1 = pi ? f1 - 2 : f1;
                a0 = Wv[n - 1][g0][g1][0]; a1 = Wv[n - 1][g0][g1][1];
            }
            if (m >= 1) { b0 = Wv[n - 1][f0 - 1][f1 - 1][0]; b1 = Wv[n - 1][f0 - 1][f1 - 1][1]; }
            Wv[n][f0][f1][pi] = (u64)m * mx(a0 + b1, a1 + b0) + (u64)(fp - m) * mx(a0, a1);
        }
    }
}

/* returns cnt[] (all descendants) and cap[] (descendants divisible by 2^(their depth)) */
static void dfs(u64 R, int i, u64 mask, u64 *cnt, u64 *cap) {
    int r0 = (int)(R % b), unit = r0 & 1, e = __builtin_popcountll(mask & EVEN);
    int f0 = q - e, f1 = q - (2 * i - e);
    int capped = !unit && (R % (1ULL << i)) == 0;
    for (int n = 0; n <= K - i; n++) cnt[n] = cap[n] = 0;
    cnt[0] = 1; cap[0] = capped;
    u64 M = pw[i + 1];
    u64 sq = (u64)(((u128)R * R) % M), cu = (u64)(((u128)sq * R) % M);
    int c = (int)(sq / pw[i]), cp = (int)(cu / pw[i]);
    if (i < K) {
        int a2 = (2 * r0) % b, a3 = (int)((3LL * r0 * r0) % b);
        u64 sub[NMAX], subc[NMAX];
        for (int t = 0; t < b; t++) {
            int d2 = (c + a2 * t) % b, d3 = (cp + a3 * t) % b;
            if (d2 == d3 || ((mask >> d2) & 1) || ((mask >> d3) & 1)) continue;
            dfs(R + (u64)t * pw[i], i + 1, mask | (1ULL << d2) | (1ULL << d3), sub, subc);
            for (int n = 0; n <= K - i - 1; n++) { cnt[n + 1] += sub[n]; cap[n + 1] += subc[n]; }
        }
    }
    if (!unit) {
        nE++;
        for (int n = 0; n <= K - i; n++) {
            cE++;
            if (cnt[n] > Dv[n][f0][f1]) vE++;
            if (cnt[n] == Dv[n][f0][f1]) eqE++;
        }
        if (capped) {
            nC++;
            for (int n = 0; n <= K - i; n++) {
                cC++;
                if ((cap[n] << n) > Dv[n][f0][f1]) vC++;
                if ((cap[n] << n) == Dv[n][f0][f1]) eqC++;
            }
        }
    } else if (i >= 2) {
        nU++;
        for (int n = 0; n <= K - i; n++) {
            cU++;
            if (cnt[n] > Wv[n][f0][f1][c & 1]) vU++;
            if (cnt[n] == Wv[n][f0][f1][c & 1]) eqU++;
        }
    } else {
        nU1++;
        for (int n = 0; n <= K - i; n++) { cU1++; if (cnt[n] > Wv[n][f0][f1][c & 1]) vU1++; }
    }
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: wtest b K\n"); return 1; }
    b = atoi(argv[1]); K = atoi(argv[2]); q = b / 2;
    if (b > 62 || (b & 1) || K > 14 || K < 1 || q >= FMAX) { fprintf(stderr, "range\n"); return 1; }
    pw[0] = 1;
    for (int j = 1; j <= K + 1; j++) {
        if (pw[j - 1] > (1ULL << 62) / b) { fprintf(stderr, "overflow\n"); return 1; }
        pw[j] = pw[j - 1] * b;
    }
    for (int x = 0; x < b; x += 2) EVEN |= 1ULL << x;
    tables();
    u64 tot[NMAX] = {0}, cnt[NMAX], cap[NMAX];
    for (int r0 = 0; r0 < b; r0++) {
        int x = (r0 * r0) % b, y = (int)(((long)r0 * r0 * r0) % b);
        if (x == y) continue;
        dfs((u64)r0, 1, (1ULL << x) | (1ULL << y), cnt, cap);
        for (int n = 0; n <= K - 1; n++) tot[n + 1] += cnt[n];
    }
    for (int i = 1; i <= K; i++) printf("T %d %llu\n", i, tot[i]);
    printf("even nodes: %llu tested, %llu comparisons cnt[n] <= D_n, %llu violations, %llu equalities\n", nE, cE, vE, eqE);
    printf("capped nodes: %llu tested, %llu comparisons 2^n cap[n] <= D_n, %llu violations, %llu equalities\n", nC, cC, vC, eqC);
    printf("unit nodes of depth >= 2: %llu tested, %llu comparisons cnt[n] <= W_n, %llu violations, %llu equalities\n", nU, cU, vU, eqU);
    printf("unit nodes of depth 1 (not covered by the lemma): %llu, %llu comparisons, %llu above W_n\n", nU1, cU1, vU1);
    return 0;
}
