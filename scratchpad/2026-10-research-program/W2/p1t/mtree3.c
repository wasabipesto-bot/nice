// mtree3.c (W2/P1T): mtree2.c plus, per class, DN = number of nodes with fewer than b-2i surviving children
// lost, i.e. loss L = b - children < 2i ("deficit nodes"), and DS = sum of (2i - L) over them.
// mtree2.c (W2/P1T): mtree.c plus Q3 = sum over nodes of #{t : new cube digit lies in U}.
// mtree.c (W2/P1T): depth-first digit tree for base b, written for P1T.
// Node r mod b^i survives iff the low i digits of r^2 and of r^3 (zero-padded) are 2i distinct values.
// For every level i (1 <= i < K) and every class of a depth-i node it tallies
//   N = number of surviving nodes, S = total number of surviving children, and
//   Q = sum over nodes of #{t mod b : new square digit lies in U}  (the "square loss" |A|),
// where the class of a node is: u = unit (gcd(r0,b)=1), else "e m" with m = min(v_2(r), i) when b is even.
// (For odd b, or classes with an odd prime in gcd(r0,b), the class is "g<gcd>".)
// Children digits are computed by full 128-bit arithmetic (no linear shortcut), so this is an independent count.
// Usage: mtree b K   (b <= 126, b^K < 2^63)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b, K;
static uint64_t M, pw[64];
#define NC 200
static unsigned long long N[64][NC], S[64][NC], Q[64][NC], Q3[64][NC], DN[64][NC], DS[64][NC], T[64];
static int gcd(int a, int c) { while (c) { int t = a % c; a = c; c = t; } return a; }
static int cls(uint64_t r, int i) {
    int r0 = (int)(r % b), g = gcd(r0, b);
    if (g == 1) return 0;                 // unit
    if (b % 2 == 0 && g == 2) {           // gcd exactly 2: class by v_2
        int m = 0; uint64_t x = r; while (m < i && x % 2 == 0) { x /= 2; m++; }
        return 1 + m;                     // 2..i+1 ; m=i means r = 0 mod 2^i
    }
    return 100 + g;                       // other gcd classes
}
static void dfs(uint64_t r, u128 used, int i) {
    uint64_t bi = pw[i];
    int c = cls(r, i);
    N[i][c]++;
    if (i >= K) return;
    int ch = 0;
    for (int t = 0; t < b; t++) {
        uint64_t rr = r + (uint64_t)t * bi;
        uint64_t s2 = (uint64_t)(((u128)rr * rr) % M);
        uint64_t s3 = (uint64_t)(((u128)s2 * rr) % M);
        int d2 = (int)((s2 / bi) % b), d3 = (int)((s3 / bi) % b);
        if (used >> d2 & 1) Q[i][c]++;
        if (used >> d3 & 1) Q3[i][c]++;
        if (d2 == d3) continue;
        u128 m = ((u128)1 << d2) | ((u128)1 << d3);
        if (used & m) continue;
        S[i][c]++; T[i + 1]++; ch++;
        dfs(rr, used | m, i + 1);
    }
    if (b - ch < 2 * i) { DN[i][c]++; DS[i][c] += 2 * i - (b - ch); }
}
int main(int argc, char **argv) {
    b = atoi(argv[1]); K = atoi(argv[2]);
    if (b < 3 || b > 126 || K < 2 || K > 40) { fprintf(stderr, "bad args\n"); return 2; }
    pw[0] = 1;
    for (int i = 1; i <= K; i++) { if (pw[i-1] > (UINT64_MAX/2) / (uint64_t)b) { fprintf(stderr, "too large\n"); return 2; } pw[i] = pw[i-1] * b; }
    M = pw[K];
    for (int t = 0; t < b; t++) {
        uint64_t s2 = ((u128)t * t) % M, s3 = ((u128)s2 * t) % M;
        int d2 = s2 % b, d3 = s3 % b;
        if (d2 == d3) continue;
        T[1]++;
        dfs(t, ((u128)1 << d2) | ((u128)1 << d3), 1);
    }
    for (int k = 1; k <= K; k++) printf("b=%d T_%d=%llu\n", b, k, T[k]);
    for (int i = 1; i < K; i++) {
        unsigned long long NN = 0, SS = 0;
        for (int c = 0; c < NC; c++) { NN += N[i][c]; SS += S[i][c]; }
        printf("b=%d i=%d ALL N=%llu S=%llu ratio=%.6f excess=%lld\n", b, i, NN, SS, NN ? (double)SS / ((double)(b - 2*i) * NN) : 0.0,
               (long long)SS - (long long)(b - 2*i) * (long long)NN);
        for (int c = 0; c < NC; c++) if (N[i][c]) {
            char nm[32];
            if (c == 0) sprintf(nm, "unit"); else if (c < 100) sprintf(nm, "e2 m=%d%s", c - 1, c - 1 == i ? "+" : ""); else sprintf(nm, "g=%d", c - 100);
            printf("b=%d i=%d class %-8s N=%llu S=%llu Q=%llu excess=%lld Qdef=%lld Q3def=%lld DN=%llu DS=%llu\n", b, i, nm, N[i][c], S[i][c], Q[i][c],
                   (long long)S[i][c] - (long long)(b - 2*i) * (long long)N[i][c], (long long)Q[i][c] - 2LL*i*(long long)N[i][c], (long long)Q3[i][c] - 2LL*i*(long long)N[i][c], DN[i][c], DS[i][c]);
        }
    }
    printf("done b=%d K=%d\n", b, K);
    return 0;
}
