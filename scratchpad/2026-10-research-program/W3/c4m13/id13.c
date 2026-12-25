/* id13.c (C4-M13): tests of Identities 1, 2 and Lemmas Y3, X3 at e = 1, any base b, any s, from the pinned definition
   (B = b^s, U = bB, N = BU = bB^2, valid x in [B, bB), y in [0, B), w(x, y) = floor(n^3/N) mod B, n = xB + y).
   Usage: id13 b s DcapP DcapT CLS
   All four in the REDUCED form (C4-M13 §1, §2): with k = gcd of the two gaps of the triple, the weights are divided by k.
   (I1) every pair x < x' (d = x' - x <= DcapP) and every triple y1 < y2 < y3 of its common columns (d1 = y2 - y1,
        d2 = y3 - y1): the centred residue r of 3 d d1 d2 (d2 - d1) mod bB^2 has |r| < 2 d2 bB.  Mutant: |r| < d2 bB.
   (I2) every pair of columns y < y' (delta = y' - y), every joint window class C (x with equal windows at y and at y'),
        every triple x1 < x2 < x3 in C (classes larger than CLS: only consecutive triples of C): the centred residue of
        3 delta g1 g2 (g1 + g2) mod bB (g1 = x2 - x1, g2 = x3 - x2) is < 2 (g1 + g2) b in absolute value.  Mutant: (g1 + g2) b.
   (Y3) every triple of prefixes with x3 - x1 <= DcapT and >= 1 common column: |Y(triple)| <= KY * ceil(2w),
        w = 2b/(3 g1 g2), Lam = bB/(3 g1 g2 (g1 + g2)), KY = floor((B - 1 + w)/Lam) + 1.  Mutant: one cluster only (|Y| <= ceil(2w)).
   (X3) (only when B <= 125) every triple of columns y1 < y2 < y3 (h1 = y2 - y1, h2 = y3 - y2) and its largest joint window class X (all
        prefixes with equal windows at the three columns): |X| <= KX * ceil(2w'), w' = 2bB/(3 h1 h2),
        Lam' = bB^2/(3 h1 h2 (h1 + h2)), KX = floor(((b - 1)B - 1 + w')/Lam') + 1.  Mutant: one cluster only (|X| <= ceil(2w')).
   Reports cases, failures, mutant failures, and the largest ratio true/bound for Y3 and X3 with its triple. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 b, B, N, PW, NX;
static i64 gcdl(i64 a, i64 c) { while (c) { i64 t = a % c; a = c; c = t; } return a; }
static i128 cres(i128 v, i128 M) { v %= M; if (v < 0) v += M; if (v > M / 2) v -= M; return v; }
static double ceil2(double v) { return ceil(v - 1e-12); }
static u64 *keyg; static int cmpk(const void *a, const void *c) { u64 x = keyg[*(const u64 *)a], y = keyg[*(const u64 *)c]; return x < y ? -1 : x > y; }
int main(int argc, char **argv) {
    b = atoll(argv[1]); int s = atoi(argv[2]); u64 DcapP = atoll(argv[3]), DcapT = atoll(argv[4]), CLS = atoll(argv[5]);
    B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B; N = B * U; PW = N * B; NX = U - B;
    uint32_t *W = malloc(4 * NX * B);
    for (u64 i = 0; i < NX; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); }
    i128 bB2 = (i128)b * B * B, bBi = (i128)b * B;
    /* I1 */
    long c1 = 0, f1 = 0, m1 = 0; u64 *L = malloc(8 * B);
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i <= DcapP; j++) {
        u64 nl = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y]) L[nl++] = y;
        i128 d = j - i;
        for (u64 a = 0; a < nl; a++) for (u64 c = a + 1; c < nl; c++) for (u64 e = c + 1; e < nl; e++) {
            i128 d1 = L[c] - L[a], d2 = L[e] - L[a]; i128 kk = gcdl((i64)d1, (i64)(d2 - d1)); i128 r = cres(3 * d * d1 * d2 * (d2 - d1) / kk, bB2); c1++;
            if (!(r < 2 * (d2 / kk) * bBi && r > -2 * (d2 / kk) * bBi)) f1++; if (!(r < (d2 / kk) * bBi && r > -(d2 / kk) * bBi)) m1++; } }
    /* I2 and X3 need joint classes */
    long c2 = 0, f2 = 0, m2 = 0; u64 *ord = malloc(8 * NX); keyg = malloc(8 * NX);
    for (u64 y = 0; y < B; y++) for (u64 y2 = y + 1; y2 < B; y2++) {
        for (u64 i = 0; i < NX; i++) { keyg[i] = (u64)W[i * B + y] * B + W[i * B + y2]; ord[i] = i; }
        qsort(ord, NX, 8, cmpk); i128 dl = y2 - y;
        for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && keyg[ord[j]] == keyg[ord[i]]) j++;
            u64 L2 = j - i; if (L2 >= 3) {
                /* members sorted by x: ord within class is sorted by index? qsort not stable: sort the class */
                u64 *cl = malloc(8 * L2); for (u64 q = 0; q < L2; q++) cl[q] = ord[i + q];
                for (u64 q = 1; q < L2; q++) { u64 v = cl[q]; u64 r = q; while (r > 0 && cl[r - 1] > v) { cl[r] = cl[r - 1]; r--; } cl[r] = v; }
                if (L2 <= CLS) { for (u64 a = 0; a < L2; a++) for (u64 c = a + 1; c < L2; c++) for (u64 e = c + 1; e < L2; e++) {
                        i128 g1 = cl[c] - cl[a], g2 = cl[e] - cl[c]; i128 hh = gcdl((i64)g1, (i64)g2); i128 r = cres(3 * dl * g1 * g2 * (g1 + g2) / hh, bBi); c2++;
                        if (!(r < 2 * ((g1 + g2) / hh) * (i128)b && r > -2 * ((g1 + g2) / hh) * (i128)b)) f2++; if (!(r < ((g1 + g2) / hh) * (i128)b && r > -((g1 + g2) / hh) * (i128)b)) m2++; } }
                else { for (u64 a = 0; a + 2 < L2; a++) { i128 g1 = cl[a + 1] - cl[a], g2 = cl[a + 2] - cl[a + 1]; i128 hh = gcdl((i64)g1, (i64)g2); i128 r = cres(3 * dl * g1 * g2 * (g1 + g2) / hh, bBi); c2++;
                        if (!(r < 2 * ((g1 + g2) / hh) * (i128)b && r > -2 * ((g1 + g2) / hh) * (i128)b)) f2++; if (!(r < ((g1 + g2) / hh) * (i128)b && r > -((g1 + g2) / hh) * (i128)b)) m2++; } }
                free(cl); }
            i = j; } }
    /* X3: every triple of columns, largest joint class */
    long c4 = 0, f4 = 0, m4 = 0; double r4 = 0; u64 r4t[4] = {0};
    if (B <= 125) for (u64 y1 = 0; y1 < B; y1++) for (u64 y2 = y1 + 1; y2 < B; y2++) for (u64 y3 = y2 + 1; y3 < B; y3++) {
        for (u64 i = 0; i < NX; i++) { keyg[i] = ((u64)W[i * B + y1] * B + W[i * B + y2]) * B + W[i * B + y3]; ord[i] = i; }
        qsort(ord, NX, 8, cmpk); u64 mx = 0;
        for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && keyg[ord[j]] == keyg[ord[i]]) j++; if (j - i > mx) mx = j - i; i = j; }
        double h1 = y2 - y1, h2 = y3 - y2, kk = (double)gcdl((i64)(y2 - y1), (i64)(y3 - y2)), wp = 2.0 * b * B / (3 * h1 * h2), Lp = (double)b * B * B * kk / (3 * h1 * h2 * (h1 + h2));
        double KX = floor(((double)(b - 1) * B - 1 + wp) / Lp) + 1, bound = KX * ceil2(2 * wp), mb = ceil2(2 * wp);
        c4++; if (mx > bound) f4++; if (mx > mb) m4++; if (mx / bound > r4) { r4 = mx / bound; r4t[0] = y1; r4t[1] = y2; r4t[2] = y3; r4t[3] = mx; } }
    /* Y3: triples of prefixes with span <= DcapT */
    long c3 = 0, f3 = 0, m3 = 0; double r3 = 0; u64 r3t[4] = {0};
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i < DcapT; j++) {
        u64 nl = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y]) L[nl++] = y;
        if (!nl) continue;
        for (u64 k = j + 1; k < NX && k - i <= DcapT; k++) { u64 ny = 0; for (u64 t = 0; t < nl; t++) if (W[k * B + L[t]] == W[i * B + L[t]]) ny++;
            if (!ny) continue;
            double g1 = j - i, g2 = k - j, hh = (double)gcdl((i64)(j - i), (i64)(k - j)), w = 2.0 * b / (3 * g1 * g2), La = (double)b * B * hh / (3 * g1 * g2 * (g1 + g2));
            double KY = floor(((double)B - 1 + w) / La) + 1, bound = KY * ceil2(2 * w), mb = ceil2(2 * w);
            c3++; if (ny > bound) f3++; if (ny > mb) m3++; if (ny / bound > r3) { r3 = ny / bound; r3t[0] = B + i; r3t[1] = B + j; r3t[2] = B + k; r3t[3] = ny; } } }
    printf("ID13 b=%llu s=%d: I1 cases %ld failures %ld mutant %ld | I2 cases %ld failures %ld mutant %ld | Y3 cases %ld failures %ld mutant %ld, max |Y|/bound %.4f at %llu %llu %llu (|Y|=%llu) | X3 cases %ld failures %ld mutant %ld, max |X|/bound %.4f at y=%llu %llu %llu (|X|=%llu)\n",
           (unsigned long long)b, s, c1, f1, m1, c2, f2, m2, c3, f3, m3, r3, (unsigned long long)r3t[0], (unsigned long long)r3t[1], (unsigned long long)r3t[2], (unsigned long long)r3t[3],
           c4, f4, m4, r4, (unsigned long long)r4t[0], (unsigned long long)r4t[1], (unsigned long long)r4t[2], (unsigned long long)r4t[3]);
    return 0;
}
