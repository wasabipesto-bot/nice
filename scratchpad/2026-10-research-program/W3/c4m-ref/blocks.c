/* Referee of W3/C4-M.md: can blocks of >= 3 prefixes (Theorem S0) occur?  My own program, from the definitions.
 * Usage: blocks b s e Gmax mode      (mode 0: all gap pairs g1, g2 <= Gmax; mode 1: progressions g1 = g2 only)
 * Window w(x, y) = floor(n^3 / b^L) mod B, n = xB + y, L = 2s + e; prefixes x in [U/b, U), suffixes y < B.
 * For every triple x1 < x2 = x1 + g1 < x3 = x2 + g2 (g1, g2 <= Gmax) let Y = {y : w equal at x1, x2, x3}, k = |Y|.
 * X = {x1, x2, x3}, Y is then a (W*) rectangle (the largest with this X).  It contains a block of Theorem S0 of >= 3
 * prefixes iff max(g1, g2) <= k/6.  Reported: the number of such triples, and the largest value of
 * k / (6 max(g1, g2)) (>= 1 means a block).  For every triple with k >= 3 the tests of Lemma LY / Corollary LY0 /
 * Lemma AF (e = 0) are also run, with lifts H = (n^3 mod b^(L+s) - y^3)/B as exact integers.
 * For triples that ARE blocks: S0 (a)/(b) (collinear lifts in every column), Lemma AB (slope = 3 M y^2 mod B,
 * |slope| R < U), Corollary C0, and Theorem G0's inequality are checked.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), e = atol(argv[3]), G = atol(argv[4]); int mode = atoi(argv[5]);
    int L = 2 * s + e; u64 U = ipow(b, s + e), B = ipow(b, s), BL = ipow(b, L), BLS = ipow(b, L + s);
    u64 x0 = U / b; long nx = U - x0;
    u64 *W = malloc(nx * B * 8); i128 *H = malloc(nx * B * sizeof(i128));
    for (long i = 0; i < nx; i++) for (u64 y = 0; y < B; y++) {
        u128 n = (u128)(x0 + i) * B + y; u128 c = (n * n % BLS) * n % BLS;
        W[i * B + y] = (u64)(c / BL);
        u128 y3 = ((u128)y * y % BLS) * y % BLS;
        H[i * B + y] = ((i128)c - (i128)y3) / (i128)B;   /* exact: B | c - y^3 as integers?  c - y^3 = n^3 - y^3 mod BLS */
    }
    long trip = 0, blocks = 0, lyfail = 0, ly0fail = 0, affail = 0, s0fail = 0, abfail = 0, c0fail = 0, g0fail = 0, colfail = 0;
    double best = 0; long bx = 0, bg1 = 0, bg2 = 0, bk = 0;
    long *Ys = malloc(B * sizeof(long));
    for (long i = 0; i < nx; i++) for (long g1 = 1; g1 <= G; g1++) for (long g2 = (mode ? g1 : 1); g2 <= (mode ? g1 : G); g2++) {
        long j2 = i + g1, j3 = j2 + g2; if (j3 >= nx) break;
        long k = 0;
        for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j2 * B + y] && W[i * B + y] == W[j3 * B + y]) Ys[k++] = y;
        trip++;
        long mg = g1 > g2 ? g1 : g2;
        double r = k / (6.0 * mg); if (r > best) { best = r; bx = x0 + i; bg1 = g1; bg2 = g2; bk = k; }
        if (k == 0) continue;
        /* Lemma LY and (e = 0) LY0, AF */
        long h = gcdl(g1, g2), al = g1 / h, be = g2 / h, P = al + be; i128 Q = (i128)h * h * al * be * (al + be);
        i128 S = (i128)(3 * (x0 + i)) + 2 * g1 + g2;
        for (long t = 0; t < k; t++) {
            u64 y = Ys[t];
            i128 z = (i128)be * H[i * B + y] - (i128)P * H[j2 * B + y] + (i128)al * H[j3 * B + y];
            if (z % (i128)B) { lyfail++; continue; }
            i128 zp = z / (i128)B; i128 lim = (i128)P * (i128)ipow(b, e);
            if (!(zp < lim && -zp < lim)) lyfail++;
            i128 rhs = ((i128)B * Q % (i128)U * (S % (i128)U) + 3 * Q % (i128)U * y) % (i128)U;
            if (((zp - rhs) % (i128)U) != 0) lyfail++;
            if (e == 0 && zp != 0) { long gg = gcdl((long)((3 * Q) % (i128)B), (long)B); if (gg >= P) affail++; }
        }
        if (e == 0) {
            long gg = gcdl((long)((3 * Q) % (i128)B), (long)B);
            long bound = gg * (2 * ((P - 1) / gg) + 1);
            if (k > bound) ly0fail++;
        }
        if (e == 0 && 6 * mg <= k) {
            blocks++;
            /* S0 (a)/(b): collinear lifts; AB: slope; C0; G0 with K = 3 */
            long M = h, R = (g1 + g2) / h;
            for (long t = 0; t < k; t++) {
                u64 y = Ys[t];
                i128 H1 = H[i * B + y], H2 = H[j2 * B + y], H3 = H[j3 * B + y];
                if ((H2 - H1) * (i128)g2 != (H3 - H2) * (i128)g1) { colfail++; continue; }
                i128 Lam = (H2 - H1) / (g1 / M);
                if ((H2 - H1) % (g1 / M)) abfail++;
                i128 want = ((i128)3 * M % (i128)B) * ((i128)y * y % (i128)B) % (i128)B;
                i128 dl = (Lam - want) % (i128)B; if (dl) abfail++;
                i128 aL = Lam < 0 ? -Lam : Lam; if (!(aL * R < (i128)U)) abfail++;
                int carry = (H1 != H2 || H1 != H3); int crit = (want != 0);
                if (carry != crit) c0fail++;
            }
            long gg = gcdl((long)((3 * Q) % (i128)B), (long)B);
            if (!(3 * k < 12 * (long)B + 3 * gg)) g0fail++;
            if (blocks <= 5) printf("BLOCK x=%llu g1=%ld g2=%ld k=%ld (M=%ld, R=%ld, g=%ld)\n", (unsigned long long)(x0 + i), g1, g2, k, M, R, gg);
        }
        (void)s0fail;
    }
    printf("b=%ld s=%ld e=%ld Gmax=%ld mode=%s: triples %ld; blocks (max gap <= k/6) %ld; largest k/(6 maxgap) %.3f at x=%ld g=(%ld,%ld) k=%ld\n",
           b, s, e, G, mode ? "progressions" : "all gap pairs", trip, blocks, best, bx, bg1, bg2, bk);
    printf("  LY failures %ld, LY0 failures %ld, AF failures %ld; on blocks: non-collinear %ld, AB %ld, C0 %ld, G0 %ld\n",
           lyfail, ly0fail, affail, colfail, abfail, c0fail, g0fail);
    return 0;
}
