/* id3.c (referee of W3/C4-M13.md; my own program from the pinned definition, e = 1, any base b, any s:
 * B = b^s, N = bB^2, valid x in [B, bB), y in [0, B), n = xB + y, w(x, y) = floor(n^3/N) mod B, exact in 128 bits).
 * Usage: id3 b s capP capT
 *  I1: every pair of prefixes x < x' with d <= capP, every triple of its common columns (all triples when the pair has at most
 *      40 common columns, else the consecutive triples): reduced Identity 1, 3d k^2 al be P centred mod bB^2 in (-2P bB, 2P bB).
 *      Mutant: half the interval.
 *  I2: every pair of columns y < y', every joint window class (|class| >= 3), every triple of the class (all when the class has
 *      at most 40 elements, else consecutive triples and all triples through its first element): reduced Identity 2,
 *      3 delta h^2 al be P centred mod bB in (-2P b, 2P b).  Mutant: half the interval.
 *  Y3: every triple of prefixes with span <= capT and >= 1 common column: |Y(triple)| <= the exact bound
 *      (floor((B - 1 + w)/Lam) + 1) * ceil(2w) (computed exactly in rationals); largest ratio and where.  Mutant: w halved.
 *      Corollary Y3*: the triples with both gaps >= J = ceil(b^(1/3)), span l <= min(4 b^(1/3), B/2), also against
 *      ((3/4)C0^3 + 2)(7/3) b^(1/3) with C0 = l / b^(1/3) (the |Y| bound alone).
 *  X3: EVERY triple of columns (exhaustive: classes of the first two columns refined by the third): the largest joint class
 *      against the exact bound (floor(((b-1)B - 1 + w')/Lam') + 1) * ceil(2w'); largest ratio and where.  Mutant: w' halved.
 *      Corollary X3*: the triples with both gaps in [B^(1/3), 2 B^(1/3)] (B >= 64): largest class <= (350/3) b^(1 + s/3).
 * "ceil(2w) integers in an open interval of length 2w" and floor((B-1+w)/Lam) are evaluated exactly with integer arithmetic:
 *  w = 2b/(3 g1 g2), Lam = bB h/(3 g1 g2 (g1+g2)).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64; typedef uint32_t u32;
static i128 md(i128 a, i128 m) { i128 r = a % m; return r < 0 ? r + m : r; }
static i128 cen(i128 a, i128 m) { i128 r = md(a, m); if (2 * r > m) r -= m; return r; }
static long gcdl(long a, long b) { while (b) { long t = a % b; a = b; b = t; } return a; }
static i128 cdiv(i128 a, i128 b) { return (a + b - 1) / b; } /* a >= 0, b > 0 */
/* exact bound: floor((R - 1 + w)/Lam) + 1 times ceil(2w), with w = wn/wd, Lam = ln/ld (all positive integers) */
static i128 bound(i128 R, i128 wn, i128 wd, i128 ln, i128 ld) {
    /* (R - 1 + wn/wd) / (ln/ld) = ((R - 1) wd + wn) ld / (wd ln) */
    i128 num = ((R - 1) * wd + wn) * ld, den = wd * ln; i128 f = num / den + 1; i128 c = cdiv(2 * wn, wd); return f * c;
}
static u64 B, N, nx, b, s; static u32 *W;
static int cmpu(const void *a, const void *c) { u64 p = *(const u64 *)a, q = *(const u64 *)c; return p < q ? -1 : p > q; }
int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); long capP = atol(argv[3]), capT = atol(argv[4]); B = 1; for (u64 i = 0; i < s; i++) B *= b; N = b * B * B; nx = b * B - B;
    W = malloc(sizeof(u32) * nx * B);
    for (u64 i = 0; i < nx; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (u32)(n * n * n / N % B); }
    double cb = cbrt((double)b), cB = cbrt((double)B); long J = (long)ceil(cb - 1e-12);
    /* I1 */
    long i1c = 0, i1f = 0, i1m = 0; u32 *ys = malloc(sizeof(u32) * B);
    for (u64 i = 0; i < nx; i++) for (u64 j = i + 1; j < nx && (long)(j - i) <= capP; j++) { long d = j - i; int ny = 0;
        for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y]) ys[ny++] = y;
        for (int a = 0; a + 2 < ny; a++) for (int c2 = a + 1; c2 + 1 < ny; c2++) for (int e = c2 + 1; e < ny; e++) {
            if (ny > 40 && !(c2 == a + 1 && e == c2 + 1)) continue;
            long g1 = ys[c2] - ys[a], g2 = ys[e] - ys[c2], k = gcdl(g1, g2), al = g1 / k, be = g2 / k, P = al + be;
            i128 v = cen((i128)3 * d * k * k * al * be * P, (i128)N); i128 r = (i128)2 * P * b * B; i1c++; if (!(v < r && v > -r)) i1f++; if (!(2 * v < r && 2 * v > -r)) i1m++; } }
    /* I2 */
    long i2c = 0, i2f = 0, i2m = 0; u64 *key = malloc(sizeof(u64) * nx), *ord = malloc(sizeof(u64) * nx);
    for (u64 y = 0; y < B; y++) for (u64 y2 = y + 1; y2 < B; y2++) { long dl = y2 - y;
        for (u64 i = 0; i < nx; i++) key[i] = ((u64)W[i * B + y] * B + W[i * B + y2]) * nx + i;
        qsort(key, nx, sizeof(u64), cmpu);
        for (u64 a = 0; a < nx;) { u64 e = a; while (e < nx && key[e] / nx == key[a] / nx) e++; long n = e - a;
            if (n >= 3) { for (long p1 = 0; p1 < n; p1++) for (long p2 = p1 + 1; p2 < n; p2++) for (long p3 = p2 + 1; p3 < n; p3++) {
                    if (n > 40 && !((p2 == p1 + 1 && p3 == p2 + 1) || p1 == 0)) continue;
                    long x1 = key[a + p1] % nx, x2 = key[a + p2] % nx, x3 = key[a + p3] % nx; long g1 = x2 - x1, g2 = x3 - x2, h = gcdl(g1, g2), al = g1 / h, be = g2 / h, P = al + be;
                    i128 v = cen((i128)3 * dl * h * h * al * be * P, (i128)b * B); i128 r = (i128)2 * P * b; i2c++; if (!(v < r && v > -r)) i2f++; if (!(2 * v < r && 2 * v > -r)) i2m++; } }
            a = e; } }
    /* Y3 and Corollary Y3* */
    long y3c = 0, y3f = 0, y3m = 0, ysc = 0, ysf = 0; double y3r = 0; long y3w[4] = {0}; double ysr = 0;
    for (u64 i = 0; i < nx; i++) for (u64 j = i + 1; j < nx && (long)(j - i) < capT; j++) for (u64 k = j + 1; k < nx && (long)(k - i) <= capT; k++) {
        long ny = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y] && W[j * B + y] == W[k * B + y]) ny++;
        if (!ny) continue; long g1 = j - i, g2 = k - j, h = gcdl(g1, g2); i128 Q = (i128)g1 * g2 * (g1 + g2) / h;
        i128 bd = bound(B, 2 * b, 3 * (i128)g1 * g2, (i128)b * B, 3 * Q), bm = bound(B, b, 3 * (i128)g1 * g2, (i128)b * B, 3 * Q);
        y3c++; if (ny > bd) y3f++; if (ny > bm) y3m++; if ((double)ny / (double)bd > y3r) { y3r = (double)ny / (double)bd; y3w[0] = B + i; y3w[1] = B + j; y3w[2] = B + k; y3w[3] = ny; }
        long l = g1 + g2; if (g1 >= J && g2 >= J && l <= 4 * cb + 1e-9 && 2 * l <= (long)B) { double C0 = l / cb; double yb = (0.75 * C0 * C0 * C0 + 2) * (7.0 / 3) * cb; ysc++; if (ny > yb + 1e-9) ysf++; if (ny / yb > ysr) ysr = ny / yb; } }
    /* X3 exhaustive and Corollary X3* */
    long x3c = 0, x3f = 0, x3m = 0, xsc = 0, xsf = 0; double x3r = 0; long x3w[4] = {0}; double xsr = 0, xsb = 350.0 / 3 * b * cB;
    u64 *cls = malloc(sizeof(u64) * nx); u64 *k3 = malloc(sizeof(u64) * nx);
    for (u64 y1 = 0; y1 < B; y1++) for (u64 y2 = y1 + 1; y2 < B; y2++) {
        for (u64 i = 0; i < nx; i++) key[i] = ((u64)W[i * B + y1] * B + W[i * B + y2]) * nx + i;
        qsort(key, nx, sizeof(u64), cmpu);
        /* collect the elements of classes of size >= 2 */
        long nm = 0; long *cst = malloc(sizeof(long) * (nx + 1)); long nc = 0;
        for (u64 a = 0; a < nx;) { u64 e = a; while (e < nx && key[e] / nx == key[a] / nx) e++; if (e - a >= 2) { cst[nc++] = nm; for (u64 q = a; q < e; q++) cls[nm++] = key[q] % nx; } a = e; }
        cst[nc] = nm;
        for (u64 y3 = y2 + 1; y3 < B; y3++) { long h1 = y2 - y1, h2 = y3 - y2, kk = gcdl(h1, h2); i128 Q = (i128)h1 * h2 * (h1 + h2) / kk;
            long best = 1;
            for (long c = 0; c < nc; c++) { long n = cst[c + 1] - cst[c]; for (long q = 0; q < n; q++) k3[q] = (u64)W[cls[cst[c] + q] * B + y3]; qsort(k3, n, sizeof(u64), cmpu);
                for (long a = 0; a < n;) { long e = a; while (e < n && k3[e] == k3[a]) e++; if (e - a > best) best = e - a; a = e; } }
            i128 bd = bound((i128)(b - 1) * B, 2 * (i128)b * B, 3 * (i128)h1 * h2, (i128)b * B * B, 3 * Q), bm = bound((i128)(b - 1) * B, (i128)b * B, 3 * (i128)h1 * h2, (i128)b * B * B, 3 * Q);
            x3c++; if (best > bd) x3f++; if (best > bm) x3m++; if ((double)best / (double)bd > x3r) { x3r = (double)best / (double)bd; x3w[0] = y1; x3w[1] = y2; x3w[2] = y3; x3w[3] = best; }
            if (B >= 64 && h1 >= cB - 1e-9 && h1 <= 2 * cB + 1e-9 && h2 >= cB - 1e-9 && h2 <= 2 * cB + 1e-9) { xsc++; if (best > xsb) xsf++; if (best / xsb > xsr) xsr = best / xsb; } }
        free(cst); }
    printf("ID b=%lu s=%lu (capP %ld, capT %ld): I1 cases %ld failures %ld, mutant (half interval) fails %ld | I2 cases %ld failures %ld, mutant fails %ld | Y3 triples %ld failures %ld, mutant (w/2) fails %ld, largest ratio %.4f (x = %ld, %ld, %ld; |Y| = %ld) | Y3* cases %ld failures %ld, largest ratio %.4f | X3 column triples %ld (all) failures %ld, mutant (w'/2) fails %ld, largest ratio %.4f (y = %ld, %ld, %ld; |X| = %ld) | X3* cases %ld failures %ld, largest ratio %.4f\n",
           (unsigned long)b, (unsigned long)s, capP, capT, i1c, i1f, i1m, i2c, i2f, i2m, y3c, y3f, y3m, y3r, y3w[0], y3w[1], y3w[2], y3w[3], ysc, ysf, ysr, x3c, x3f, x3m, x3r, x3w[0], x3w[1], x3w[2], x3w[3], xsc, xsf, xsr);
    return 0;
}
