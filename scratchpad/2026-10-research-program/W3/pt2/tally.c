/* tally.c -- exact tallies at depth J of the digit tree for an even base b = 2q (b <= 126).
 *
 * usage: tally b J
 *   node of depth i: residue R mod b^i whose low i digits of R^2 and of R^3 are 2i distinct values.
 *   Every node of depth < J is visited with its digits taken from R^2, R^3 mod b^(i+1) in 128-bit arithmetic
 *   (requires b^(J+1) < 2^62); the nodes of depth J are produced as the surviving children of depth J-1.
 * output:
 *   T i n          number of nodes of depth i (1 <= i <= J)
 *   U e n          unit nodes (odd r0) of depth J with e even letters among their 2J letters
 *   P e pi n       the same split by pi = parity of digit J of R^2 (the next square digit of the node)
 *   E m e n        even nodes of depth J of class m = min(v2(R), J) with e even letters
 *   X r0 m n       even nodes of depth J above the residue r0, class m
 *   V n vch vA vB rn vrule   checks at the unit nodes of depth < J (Lemma V of W3/P1T-SMALL-PRIMES.md):
 *                  n nodes; vch of them with more than f_pi + min(f0,f1) children; vA with more than f_pi children
 *                  of type A (d2, d3 of equal parity); vB with more than min(f0,f1) of type B; rn children of
 *                  unit nodes of depth >= 2 tested for the parity rule, vrule of them violating it
 */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
static int b, q, J;
static u64 pw[20];
static u128 EVEN;
static u64 T[20], U[260], UP[260][2], E[20][260], X[130][20];
static u64 vn, vch, vA, vB, vrn, vrule;

static int pc(u128 m) { return __builtin_popcountll((u64)m) + __builtin_popcountll((u64)(m >> 64)); }

/* c, cp = digit i of R^2, R^3; if c1 != NULL also *c1 = digit i+1 of R^2 */
static void digs(u64 R, int i, int *c, int *cp, int *c1) {
    u64 M = pw[i + 1];
    u64 sq = (u64)(((u128)R * R) % M);
    u64 cu = (u64)(((u128)sq * R) % M);
    *c = (int)(sq / pw[i]);
    *cp = (int)(cu / pw[i]);
    if (c1) {
        u64 M2 = pw[i + 2];
        u64 s2 = (u64)(((u128)R * R) % M2);
        *c1 = (int)(s2 / pw[i + 1]);
    }
}

static void dfs(u64 R, int i, u128 mask) {
    int r0 = (int)(R % b), unit = r0 & 1, e = pc(mask & EVEN);
    T[i]++;
    if (i == J) {
        if (unit) { int c, cp; digs(R, i, &c, &cp, NULL); U[e]++; UP[e][c & 1]++; }
        else {
            int m = 0; u64 x = R;
            while (m < i && !(x & 1)) { m++; x >>= 1; }
            E[m][e]++; X[r0][m]++;
        }
        return;
    }
    int c, cp, c1;
    digs(R, i, &c, &cp, &c1);
    int a2 = (2 * r0) % b, a3 = (int)((3LL * r0 * r0) % b);
    int f0 = q - e, f1 = q - (2 * i - e);
    int nA = 0, nB = 0;
    for (int t = 0; t < b; t++) {
        int d2 = (c + a2 * t) % b, d3 = (cp + a3 * t) % b;
        if (d2 == d3) continue;
        if ((mask >> d2) & 1) continue;
        if ((mask >> d3) & 1) continue;
        u64 R2 = R + (u64)t * pw[i];
        if (unit) {
            if (((d2 ^ d3) & 1) == 0) nA++; else nB++;
            if (i >= 2) {
                int cc, ccp;
                digs(R2, i + 1, &cc, &ccp, NULL);
                int a = (c + 2 * c1) & 3;
                int pred = ((((d2 - a - 2 * t) % 4) + 4) % 4) >> 1;
                vrn++;
                if ((cc & 1) != pred) vrule++;
            }
        }
        dfs(R2, i + 1, mask | ((u128)1 << d2) | ((u128)1 << d3));
    }
    if (unit) {
        int fp = (c & 1) ? f1 : f0, mn = f0 < f1 ? f0 : f1;
        vn++;
        if (nA + nB > fp + mn) vch++;
        if (nA > fp) vA++;
        if (nB > mn) vB++;
    }
}

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: tally b J\n"); return 1; }
    b = atoi(argv[1]); J = atoi(argv[2]); q = b / 2;
    if (b > 126 || (b & 1) || J > 16 || J < 1) { fprintf(stderr, "range\n"); return 1; }
    pw[0] = 1;
    for (int j = 1; j <= J + 1; j++) {
        if (pw[j - 1] > (1ULL << 62) / b) { fprintf(stderr, "overflow\n"); return 1; }
        pw[j] = pw[j - 1] * b;
    }
    for (int x = 0; x < b; x += 2) EVEN |= (u128)1 << x;
    for (int r0 = 0; r0 < b; r0++) {
        int x = (r0 * r0) % b, y = (int)(((long)r0 * r0 * r0) % b);
        if (x == y) continue;
        dfs((u64)r0, 1, ((u128)1 << x) | ((u128)1 << y));
    }
    for (int i = 1; i <= J; i++) printf("T %d %llu\n", i, T[i]);
    for (int e = 0; e < 260; e++) if (U[e]) printf("U %d %llu\n", e, U[e]);
    for (int e = 0; e < 260; e++) for (int pi = 0; pi < 2; pi++) if (UP[e][pi]) printf("P %d %d %llu\n", e, pi, UP[e][pi]);
    for (int m = 0; m <= J; m++) for (int e = 0; e < 260; e++) if (E[m][e]) printf("E %d %d %llu\n", m, e, E[m][e]);
    for (int r0 = 0; r0 < b; r0++) for (int m = 0; m <= J; m++) if (X[r0][m]) printf("X %d %d %llu\n", r0, m, X[r0][m]);
    printf("V %llu %llu %llu %llu %llu %llu\n", vn, vch, vA, vB, vrn, vrule);
    return 0;
}
