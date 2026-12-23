// rq.c (referee of W2/P1T-HIGH-LEVELS.md): for b = 2q, the full digit tree to depth q (written for this check).
// Prints T_k for every k, and at the top level i = q - 1: the sum over R_i (even nodes with v_2(r mod 2^i) = i/2 - 1)
// of (2 - ch), the number of nodes with ch > 2 and whether every such node is even with 3s = -1 (mod q), Pi2 = Pi3,
// both free letters of that parity, and ch = 4 (Proposition 2.2); and the same sum over Y_i and over r0* alone.
// Every child's digits by full 128-bit arithmetic mod b^(q).  Usage: rq q
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b, q, top;
static u128 M, pw[40];
static unsigned long long T[40];
static long long sumR = 0, sumY = 0, sumStar = 0, nfail = 0, failok = 0;
static int dig(u128 x, int k) { return (int)((x / pw[k]) % b); }
static void dfs(u128 r, u128 sq, u128 cu, uint64_t used, int d) {
    T[d]++;
    if (d == top) {
        int ch = 0;
        for (int t = 0; t < b; t++) {
            u128 rr = r + (u128)t * pw[d];
            u128 s2 = (rr * rr) % M, s3 = (s2 * rr) % M;
            int a = dig(s2, d), c = dig(s3, d);
            if (a != c && !(used >> a & 1) && !(used >> c & 1)) ch++;
        }
        int r0 = (int)(r % b);
        if (r0 % 2 == 0) {
            int v = 0; u128 x = r; while (v < d && x % 2 == 0) { x /= 2; v++; }
            int s = r0 / 2, star = ((3 * s + 1) % q) == 0;
            if (v == d / 2 - 1) { sumR += 2 - ch; if (star) sumStar += 2 - ch; }
            if (v >= d / 2) sumY += 2 - ch;
            if (ch > 2) {
                nfail++;
                int P2 = (int)((sq / pw[d]) % 2), P3 = (int)((cu / pw[d]) % 2);
                int nfree = 0;
                for (int L = 0; L < b; L++) if (!(used >> L & 1) && (L % 2) == P2) nfree++;
                if (star && P2 == P3 && nfree == 2 && ch == 4) failok++;
            }
        } else if (ch > 2) { nfail++; }
        return;
    }
    for (int t = 0; t < b; t++) {
        u128 rr = r + (u128)t * pw[d];
        u128 s2 = (rr * rr) % M, s3 = (s2 * rr) % M;
        int a = dig(s2, d), c = dig(s3, d);
        if (a == c || (used >> a & 1) || (used >> c & 1)) continue;
        dfs(rr, s2, s3, used | (1ULL << a) | (1ULL << c), d + 1);
    }
}
int main(int argc, char **argv) {
    q = atoi(argv[1]); b = 2 * q; top = q - 1;
    if (b > 62) return 2;
    pw[0] = 1; for (int k = 1; k <= q; k++) pw[k] = pw[k - 1] * b;
    M = pw[q];
    for (int t = 0; t < b; t++) {
        u128 s2 = ((u128)t * t) % M, s3 = (s2 * t) % M;
        int a = (int)(s2 % b), c = (int)(s3 % b);
        if (a == c) continue;
        dfs(t, s2, s3, (1ULL << a) | (1ULL << c), 1);
    }
    for (int k = 1; k <= top; k++) printf("q=%d T_%d=%llu\n", q, k, T[k]);
    printf("q=%d top level i=%d: sum_R(2-ch)=%lld sum_Y(2-ch)=%lld sum_R at r0*=%lld; nodes with ch>2: %lld, of which "
           "even, 3s=-1, Pi2=Pi3, two free letters of that parity, ch=4: %lld\n", q, top, sumR, sumY, sumStar, nfail, failok);
    return 0;
}
