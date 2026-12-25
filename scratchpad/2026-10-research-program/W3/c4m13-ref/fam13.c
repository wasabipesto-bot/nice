/* fam13.c (referee of W3/C4-M13.md): the two family checks by program, from the pinned definition (e = 1).
 * (a) b = 21, s = 2: the triple 442, 460, 505: its exact common columns, and Lemma Y3's exact bound for its gaps.
 * (b) b = 24, s = 2: the columns 64, 192, 320 (and 448): the largest class of prefixes with equal windows there, the class
 *     of the 82-prefix rectangle, and Lemma X3's exact bound for the triple 64, 192, 320. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, B, N;
static u64 W(u64 x, u64 y) { u128 n = (u128)x * B + y; return (u64)(n * n * n / N % B); }
static long gcdl(long a, long c) { while (c) { long t = a % c; a = c; c = t; } return a; }
static i128 bound(i128 R, i128 wn, i128 wd, i128 ln, i128 ld) { i128 num = ((R - 1) * wd + wn) * ld, den = wd * ln; i128 f = num / den + 1; i128 c = (2 * wn + wd - 1) / wd; return f * c; }
static u64 *kk; static int cmp(const void *a, const void *c) { u64 p = kk[*(const u64 *)a], q = kk[*(const u64 *)c]; return p < q ? -1 : p > q; }
int main(void) {
    b = 21; B = 441; N = b * B * B; { u64 x1 = 442, x2 = 460, x3 = 505; long ny = 0; printf("(a) b=21 s=2 triple 442, 460, 505: common columns {");
        for (u64 y = 0; y < B; y++) if (W(x1, y) == W(x2, y) && W(x2, y) == W(x3, y)) { printf("%s%lu", ny ? "," : "", (unsigned long)y); ny++; }
        long g1 = x2 - x1, g2 = x3 - x2, h = gcdl(g1, g2); i128 Q = (i128)g1 * g2 * (g1 + g2) / h; i128 bd = bound(B, 2 * b, 3 * (i128)g1 * g2, (i128)b * B, 3 * Q);
        printf("} = %ld columns; gaps %ld, %ld, h = %ld, Q = %ld; Lemma Y3 exact bound %ld; ratio %.4f\n", ny, g1, g2, h, (long)Q, (long)bd, ny / (double)bd); }
    b = 24; B = 576; N = b * B * B; { u64 nx = b * B - B; kk = malloc(sizeof(u64) * nx); u64 *ord = malloc(sizeof(u64) * nx); u64 cols[4] = {64, 192, 320, 448};
        for (int q = 3; q <= 4; q++) { for (u64 i = 0; i < nx; i++) { u64 k = 0; for (int c = 0; c < q; c++) k = k * B + W(B + i, cols[c]); kk[i] = k; ord[i] = i; } qsort(ord, nx, sizeof(u64), cmp);
            long best = 0; for (u64 a = 0; a < nx;) { u64 e = a; while (e < nx && kk[ord[e]] == kk[ord[a]]) e++; if ((long)(e - a) > best) best = e - a; a = e; }
            printf("(b) b=24 s=2 columns 64,192,320%s: largest class of prefixes with equal windows: %ld\n", q == 4 ? ",448" : "", best); }
        long h1 = 128, h2 = 128, k = gcdl(h1, h2); i128 Q = (i128)h1 * h2 * (h1 + h2) / k; i128 bd = bound((i128)(b - 1) * B, 2 * (i128)b * B, 3 * (i128)h1 * h2, (i128)b * B * B, 3 * Q);
        printf("(b) Lemma X3 exact bound for the triple 64, 192, 320: %ld (Q' = %ld)\n", (long)bd, (long)Q); }
    return 0;
}
