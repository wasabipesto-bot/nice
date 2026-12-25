/* fam.c (referee of W3/C4-M9.md): the b = 21 family.  For b with 3 | b and the two columns y1 = B/3, y2 = 2B/3: group all
 * valid x by (w(x, y1), w(x, y2)); among the classes meeting >= 2 fibres of x -> x^3 mod b, the five largest get their full
 * column set Y(X); report the largest |X||Y(X)| (/ b^s, / b^(s+1/3)), its fibres and its classes mod b.  Usage: fam b s */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, s, B, U, N;
static u64 W(u64 x, u64 y) { u128 n = (u128)x * B + y; return (u64)((n * n * n / N) % B); }
static u64 *key; static int cmp(const void *a, const void *c) { u64 p = key[*(const u64 *)a], q = key[*(const u64 *)c]; return p < q ? -1 : (p > q ? 1 : 0); }
int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); B = 1; for (u64 i = 0; i < s; i++) B *= b; U = b * B; N = U * B;
    u64 y1 = B / 3, y2 = 2 * B / 3, nx = U - B; key = malloc(sizeof(u64) * nx); u64 *ord = malloc(sizeof(u64) * nx);
    for (u64 i = 0; i < nx; i++) { key[i] = W(B + i, y1) * B + W(B + i, y2); ord[i] = i; }
    qsort(ord, nx, sizeof(u64), cmp);
    long top[5] = {0}; u64 ts[5] = {0}; /* sizes and start indices in ord */
    char *fk = calloc(b, 1);
    for (u64 a = 0; a < nx;) { u64 c = a; while (c < nx && key[ord[c]] == key[ord[a]]) c++;
        long sz = c - a; if (sz >= 3) { int nf = 0; for (u64 q = a; q < c; q++) { u64 x = B + ord[q]; u64 k = (u64)((u128)x * x % b * x % b); if (!fk[k]) { fk[k] = 1; nf++; } }
            for (u64 q = a; q < c; q++) { u64 x = B + ord[q]; fk[(u64)((u128)x * x % b * x % b)] = 0; }
            if (nf >= 2) { int m = 0; for (int t = 1; t < 5; t++) if (top[t] < top[m]) m = t; if (sz > top[m]) { top[m] = sz; ts[m] = a; } } }
        a = c; }
    long best = 0, bX = 0, bY = 0, bnf = 0, bnc = 0, bx1 = 0;
    for (int t = 0; t < 5; t++) if (top[t]) { u64 a = ts[t]; long sz = top[t]; long yc = 0;
        for (u64 y = 0; y < B; y++) { int ok = 1; u64 w0 = W(B + ord[a], y); for (long q = 1; q < sz; q++) if (W(B + ord[a + q], y) != w0) { ok = 0; break; } if (ok) yc++; }
        if (sz * yc > best) { best = sz * yc; bX = sz; bY = yc; char *f2 = calloc(b, 1), *c2 = calloc(b, 1); bnf = 0; bnc = 0; u64 mn = ~0ULL;
            for (long q = 0; q < sz; q++) { u64 x = B + ord[a + q]; if (x < mn) mn = x; u64 k = (u64)((u128)x * x % b * x % b); if (!f2[k]) { f2[k] = 1; bnf++; } if (!c2[x % b]) { c2[x % b] = 1; bnc++; } }
            bx1 = mn; free(f2); free(c2); } }
    printf("fam b=%lu s=%lu (columns B/3, 2B/3): largest multi-fibre class with its full columns: %ld x %ld = %ld = %.4f b^s = %.4f b^(s+1/3); fibres %ld, classes mod b %ld, smallest x %ld\n",
           (unsigned long)b, (unsigned long)s, bX, bY, best, best / (double)B, best / pow(b, s + 1.0 / 3), bnf, bnc, bx1);
    return 0;
}
