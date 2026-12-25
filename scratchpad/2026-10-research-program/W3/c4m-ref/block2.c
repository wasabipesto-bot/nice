/* Referee of W3/C4-M.md: exhaustive search for blocks of >= 3 prefixes (Theorem S0), e = 0, by the definition,
 * reduced by Corollary LY0 / Lemma AF (both proved and tested): a block contains three consecutive prefixes
 * x, x + g1, x + g1 + g2 with max(g1, g2) <= k/6, k = |Y|; then (S0 (a)) g := gcd(3Q, B) >= P and Y lies in the
 * subgroup {y < B : 3Qy = 0 mod B}, which has g elements, so g >= k >= 6 max(g1, g2) is necessary.
 * For every (g1, g2) with g1, g2 <= B/6 and gcd(3Q, B) >= 6 max(g1, g2), and every valid x, the program counts the
 * y in that subgroup with equal windows at the three prefixes (by the pinned window: digits L..L+s-1 of n^3).
 * A block triple exists iff some count reaches 6 max(g1, g2).  Usage: block2 b s
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]);
    u64 B = ipow(b, s), U = B, N = B * B, M3 = N * B; /* e = 0: L = 2s, window = floor(n^3 / N) mod B = floor((n^3 mod BN)/N) */
    u64 x0 = U / b;
    long pairs = 0, qual = 0, blocks = 0; double best = 0; long bg1 = 0, bg2 = 0, bk = 0; u64 bx = 0; u64 work = 0;
    for (u64 g1 = 1; g1 <= B / 6; g1++) for (u64 g2 = 1; g2 <= B / 6; g2++) {
        pairs++;
        u64 h = gcdu(g1, g2), al = g1 / h, be = g2 / h;
        u128 Q = (u128)h * h * al * be * (al + be);
        u64 g = gcdu((u64)((3 * Q) % B), B); if (g == 0) g = B;
        u64 mg = g1 > g2 ? g1 : g2;
        if (g < 6 * mg) continue;
        qual++;
        u64 step = B / g;
        for (u64 x = x0; x + g1 + g2 < U; x++) {
            long k = 0;
            for (u64 y = 0; y < B; y += step) {
                u128 n1 = (u128)x * B + y, n2 = n1 + (u128)g1 * B, n3 = n2 + (u128)g2 * B;
                u64 w1 = (u64)(((n1 * n1 % M3) * n1 % M3) / N), w2 = (u64)(((n2 * n2 % M3) * n2 % M3) / N), w3 = (u64)(((n3 * n3 % M3) * n3 % M3) / N);
                if (w1 == w2 && w2 == w3) k++;
            }
            work += g;
            double r = k / (6.0 * mg);
            if (r > best) { best = r; bg1 = g1; bg2 = g2; bk = k; bx = x; }
            if ((u64)k >= 6 * mg) { blocks++; if (blocks <= 5) printf("BLOCK b=%ld s=%ld x=%llu g1=%llu g2=%llu k=%ld\n", b, s, (unsigned long long)x, (unsigned long long)g1, (unsigned long long)g2, k); }
        }
    }
    printf("b=%ld s=%ld: gap pairs %ld, passing the gcd filter %ld, window evaluations %llu, block triples %ld; largest k/(6 maxgap) on the filtered pairs %.3f (x=%llu, g=(%ld,%ld), k=%ld)\n",
           b, s, pairs, qual, (unsigned long long)work * 3, blocks, best, (unsigned long long)bx, bg1, bg2, bk);
    return 0;
}
