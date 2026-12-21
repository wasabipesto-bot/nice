/* Referee B, PR 158: exact T_k(b) by depth-first search of the digit tree, with
   per-(depth, g = gcd(r mod b, b)) node counts, child counts, max children and
   the number of nodes whose children exceed b - 2k.
   usage: tk b K   (needs b^K < 2^64, b <= 127)
   output lines: "T b k T_k" for k = 1..K, and
                 "G b k g nodes children maxchildren nodes_over(b-2k)" for k = 1..K-1
   Also: "brute b k T_k" by direct enumeration when b^k <= 2e7 (independent check). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static int b, K;
static u64 pw[40], M;            /* pw[i] = b^i, M = b^K */
static u64 T[40];
static u64 N[40][128], CH[40][128], MX[40][128], OV[40][128];
static int gtab[128];
static int gcd(int x, int y) { while (y) { int t = x % y; x = y; y = t; } return x; }
static inline u64 mulmod(u64 x, u64 y) { return (u64)(((u128)x * y) % M); }

/* node r at depth i (r < b^i), U = used digits, S = r^2 mod M, C = r^3 mod M */
static void dfs(int i, u64 r, u128 U, u64 S, u64 C) {
    int r0 = (int)(r % b);
    int ds = (int)((S / pw[i]) % b), dc = (int)((C / pw[i]) % b);
    int a2 = (2 * r0) % b, a3 = (int)((3ULL * r0 * r0) % b);
    int g = gtab[r0];
    u64 nch = 0;
    int s = ds, c = dc;
    for (int t = 0; t < b; t++) {
        if (s != c && !((U >> s) & 1) && !((U >> c) & 1)) {
            nch++;
            if (i + 1 < K) {
                u64 r2 = r + (u64)t * pw[i];
                u64 S2 = mulmod(r2, r2);
                u64 C2 = mulmod(S2, r2);
                dfs(i + 1, r2, U | ((u128)1 << s) | ((u128)1 << c), S2, C2);
            }
        }
        s += a2; if (s >= b) s -= b;
        c += a3; if (c >= b) c -= b;
    }
    T[i + 1] += nch;
    N[i][g]++; CH[i][g] += nch;
    if (nch > MX[i][g]) MX[i][g] = nch;
    if ((long long)nch > (long long)(b - 2 * i)) OV[i][g]++;
}

static void digits(u128 x, int k, int *d) { for (int j = 0; j < k; j++) { d[j] = (int)(x % b); x /= b; } }

int main(int argc, char **argv) {
    b = atoi(argv[1]); K = atoi(argv[2]);
    pw[0] = 1; for (int i = 1; i <= K; i++) pw[i] = pw[i - 1] * b;
    M = pw[K];
    for (int x = 0; x < b; x++) gtab[x] = gcd(x, b);
    /* depth 1 */
    for (int r = 0; r < b; r++) {
        int s = (r * r) % b, c = (int)(((u64)r * r * r) % b);
        if (s == c) continue;
        T[1]++;
        if (K >= 2) {
            u64 S = mulmod(r, r), C = mulmod(S, r);
            dfs(1, r, ((u128)1 << s) | ((u128)1 << c), S, C);
        }
    }
    for (int k = 1; k <= K; k++) printf("T %d %d %llu\n", b, k, (unsigned long long)T[k]);
    for (int k = 1; k < K; k++)
        for (int g = 1; g <= b; g++)
            if (N[k][g]) printf("G %d %d %d %llu %llu %llu %llu\n", b, k, g, (unsigned long long)N[k][g],
                                (unsigned long long)CH[k][g], (unsigned long long)MX[k][g], (unsigned long long)OV[k][g]);
    /* brute force for small cases */
    for (int k = 1; k <= K; k++) {
        if (pw[k] > 20000000ULL) break;
        u64 cnt = 0; int d2[40], d3[40];
        for (u64 r = 0; r < pw[k]; r++) {
            u128 x = (u128)r * r; digits(x, k, d2); digits(x * r, k, d3);
            u128 seen = 0; int ok = 1;
            for (int j = 0; j < k && ok; j++) {
                if ((seen >> d2[j]) & 1) ok = 0; seen |= (u128)1 << d2[j];
                if ((seen >> d3[j]) & 1) ok = 0; seen |= (u128)1 << d3[j];
            }
            cnt += ok;
        }
        printf("brute %d %d %llu\n", b, k, (unsigned long long)cnt);
    }
    fflush(stdout);
    return 0;
}
