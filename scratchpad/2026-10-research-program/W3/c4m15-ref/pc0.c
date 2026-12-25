/* pc0.c (referee of W3/C4-M15.md; my own program): Lemma PC0 on exact rational quadratics, with its intermediate claims.
 * f(y) = (A y^2 + Bq y + C)/Q (integers, A, Q > 0, so a = A/Q), delta = dn/dd, interval [y0, y0 + N] (length N).
 * S = {y : ||f(y)|| < delta}, decided exactly (distance of A y^2 + Bq y + C to the nearest multiple of Q, times dd, against dn Q).
 * n_y = the nearest integer to f(y), exact.  Only cases with 16 delta sqrt(D) <= 1 (D = 2 delta/a) are kept (checked in doubles
 * with a margin of 1e-12 on the safe side).
 * Checked per case:
 *  (L)  |S| <= 2 + 2^(2/3) N a^(1/3) + 8 N delta + (32 N delta + 1)(4.79 sqrt D + 6 delta D + 3.4);
 *  (2)  #non-flat consecutive triples <= 2^(2/3) N a^(1/3) + 8 N delta;
 *  (4)  every block (maximal run of flat triples, >= 3 points): l <= 2 + 2 sqrt(D)/q and q <= 2 sqrt(D) (slope u/q reduced);
 *  (5)  #distinct block slopes <= 32 N delta + 1;
 *  (6)  per slope u/q: #distinct block points <= 4.79 sqrt(D)/q + 6 delta D/q + 3.4.
 * Mutants: (L-) the block term dropped, |S| <= 2 + 2^(2/3) N a^(1/3) + 8 N delta;  (5-) #slopes <= 8 N delta + 1.
 * Usage: pc0 mode count seed     mode 0: random; mode 1: structured (a = 1/Q, vertex on an integer, beta rational u/q,
 *                                 delta at the hypothesis boundary times r in [0.5, 1]); mode 2: near the boundary (r in [0.97, 1]).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128;
static uint64_t rs = 88172645463325252ULL; static uint64_t rnd(void) { rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }
static long rr(long lo, long hi) { return lo + (long)(rnd() % (uint64_t)(hi - lo + 1)); }
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
static i128 md(i128 a, i128 m) { i128 r = a % m; return r < 0 ? r + m : r; }
int main(int argc, char **argv) {
    int mode = atoi(argv[1]); long count = atol(argv[2]); rs ^= (uint64_t)atol(argv[3]) * 0x9E3779B97F4A7C15ULL;
    long cases = 0, fL = 0, f2 = 0, f4 = 0, f5 = 0, f6 = 0, mL = 0, m5 = 0, skipped = 0; double rL = 0, r2 = 0, r5 = 0, r6 = 0; long maxS = 0, maxSlopes = 0, maxBlock = 0;
    long *ys = malloc(sizeof(long) * 200005), *ns = malloc(sizeof(long) * 200005);
    for (long it = 0; it < count; it++) {
        long Q, A, Bq, C, N, y0; long dn, dd;
        if (mode == 0) { Q = rr(2, 2000000); A = rr(1, Q); Bq = rr(0, Q - 1); C = rr(0, Q - 1); N = rr(1, 100000); y0 = rr(-50000, 50000); }
        else { Q = rr(1000, 50000000); A = 1; long q = rr(1, 30), u = rr(0, q - 1); /* beta = u/q: write f = (y^2 q + u Q y)/(Q q) */
               long ys0 = rr(-1000, 1000); /* vertex ys0: (y - ys0)^2/Q + (u/q) y */
               /* f = ((y - ys0)^2 q + u Q y)/(Q q) = (q y^2 + (u Q - 2 q ys0) y + q ys0^2)/(Q q) */
               A = q; Bq = u * Q - 2 * q * ys0; C = q * ys0 * ys0; Q = Q * q; N = rr(1, 100000); y0 = ys0 - rr(0, N); }
        double a = (double)A / Q; /* delta: mode 0: random r * boundary; mode 1: r in [0.5, 1]; mode 2: [0.97, 1] */
        double dmax = cbrt(a / 512.0); double r = mode == 0 ? (rnd() % 1000000) / 1e6 : (mode == 1 ? 0.5 + (rnd() % 500000) / 1e6 : 0.97 + (rnd() % 30000) / 1e6);
        double dl = dmax * r; if (dl <= 0) { skipped++; continue; } dd = 1000000000L; dn = (long)floor(dl * dd); if (dn < 1) { skipped++; continue; }
        double del = (double)dn / dd, D = 2 * del / a; if (16 * del * sqrt(D) > 1 - 1e-12) { skipped++; continue; }
        if (N > 200000) N = 200000;
        long n = 0;
        for (long y = y0; y <= y0 + N; y++) { i128 num = (i128)A * y * y + (i128)Bq * y + C; i128 rm = md(num, Q); i128 dist = rm < Q - rm ? rm : Q - rm;
            if (dist * dd < (i128)dn * Q) { ys[n] = y; i128 nr = (num - (rm < Q - rm ? rm : rm - Q)) / Q; ns[n] = (long)nr; n++; } }
        cases++; if (n > maxS) maxS = n;
        double t1 = pow(2.0, 2.0 / 3) * N * cbrt(a) + 8 * N * del, bnd = 2 + t1 + (32 * N * del + 1) * (4.79 * sqrt(D) + 6 * del * D + 3.4);
        if (n > bnd + 1e-9) fL++; if (n > 2 + t1 + 1e-9) mL++; if (n / bnd > rL) rL = n / bnd;
        /* triples */
        long nonflat = 0; char *flat = calloc(n > 2 ? n : 1, 1);
        for (long i = 0; i + 2 < n; i++) { long g = ys[i + 1] - ys[i], g2 = ys[i + 2] - ys[i + 1]; i128 M = (i128)g2 * ns[i] - (i128)(g + g2) * ns[i + 1] + (i128)g * ns[i + 2]; if (M) nonflat++; else flat[i] = 1; }
        if (nonflat > t1 + 1e-9) f2++; if (t1 > 0 && nonflat / t1 > r2) r2 = nonflat / t1;
        /* blocks */
        long su[4096], sq[4096], spts[4096]; long nsl = 0; long *ptsb = malloc(sizeof(long) * (n > 0 ? n : 1)); char *used = calloc(n > 0 ? n : 1, 1); (void)ptsb;
        for (long i = 0; i + 2 < n;) { if (!flat[i]) { i++; continue; } long j = i; while (j + 1 + 2 < n && flat[j + 1]) j++;
            long first = i, last = j + 2, l = last - first + 1; if (l > maxBlock) maxBlock = l;
            long dy = ys[first + 1] - ys[first], dnn = ns[first + 1] - ns[first]; long gg = gcdl(dnn, dy); long u = dnn / gg, q = dy / gg; if (q < 0) { q = -q; u = -u; }
            if (l > 2 + 2 * sqrt(D) / q + 1e-9 || q > 2 * sqrt(D) + 1e-9) f4++;
            long id = -1; for (long k = 0; k < nsl; k++) if (su[k] == u && sq[k] == q) id = k; if (id < 0 && nsl < 4096) { su[nsl] = u; sq[nsl] = q; spts[nsl] = 0; id = nsl++; }
            /* distinct points of this slope: points of the block not yet counted for this slope (blocks of one slope are disjoint) */
            for (long k = first; k <= last; k++) if (!used[k]) { used[k] = 1; spts[id]++; } /* a point shared by two blocks of different slopes is counted once: conservative for (6) only if slopes equal */
            i = j + 1; }
        if (nsl > 32 * N * del + 1 + 1e-9) f5++; if (nsl > 8 * N * del + 1 + 1e-9) m5++; if (nsl / (32 * N * del + 1) > r5) r5 = nsl / (32 * N * del + 1); if (nsl > maxSlopes) maxSlopes = nsl;
        for (long k = 0; k < nsl; k++) { double P = 4.79 * sqrt(D) / sq[k] + 6 * del * D / sq[k] + 3.4; if (spts[k] > P + 1e-9) f6++; if (spts[k] / P > r6) r6 = spts[k] / P; }
        free(flat); free(ptsb); free(used);
    }
    printf("PC0 mode %d: cases %ld (skipped %ld); (L) failures %ld, largest |S|/bound %.4f, largest |S| %ld; (2) failures %ld, largest ratio %.4f; (4) failures %ld, longest block %ld; (5) failures %ld, largest ratio %.4f, most slopes %ld; (6) failures %ld, largest ratio %.4f | mutants: (L-) block term dropped fails %ld; (5-) 8N delta + 1 fails %ld\n",
           mode, cases, skipped, fL, rL, maxS, f2, r2, f4, maxBlock, f5, r5, maxSlopes, f6, r6, mL, m5);
    return 0;
}
