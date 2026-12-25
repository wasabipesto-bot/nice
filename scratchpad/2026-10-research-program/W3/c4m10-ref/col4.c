/* col4.c (referee of W3/C4-M10.md; my own program from the pinned definitions, e = 1: B = b^s, U = bB, N = bB^2, valid x in
 * [B, bB), w(x, y) = floor(n^3/N) mod B, n = xB + y, kappa(x) = x^3 mod b).
 * Usage: col4 b s T
 * EXACT search over rectangles whose columns are all multiples of B/t (t | B, t <= T), meeting >= 2 fibres, |X| >= 3, |Y| >= 2.
 * For each t (only t with no multiple t' <= T, t' | B, since C_t is contained in C_t'): the columns C_t = {kB/t : 1 <= k < t}
 * (the column 0 is never shared across fibres, Corollary W0).  Depth-first search over column sets Y (increasing k) with the
 * window classes: at each node the class X(Y) of prefixes with equal windows on Y; a node is kept only if X(Y) meets >= 2
 * fibres and |X(Y)| >= 3 (a subset of a one-fibre set is one-fibre, so nothing is lost).  Every rectangle X x Y with Y in C_t,
 * |Y| >= 2, X meeting two fibres, |X| >= 3 has X inside the class of a node, so the maxima are exact.
 * Reported: for each t and overall, the largest |X||Y| by |Y| = 2, 3, >= 4 (with the columns as k and the fibres), / b^s,
 * / b^(s+1/3).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, s, B, U, N, nx; static int nc; static uint32_t **Wc; static long *kap; static long cols[64];
static long nodes = 0; static long bestv[5]; static int bestk[5][64], bestnk[5]; static long bestX[5], bestF[5], bestt[5], bestx1[5];
static long gbest[5]; static int gk[5][64], gnk[5]; static long gX[5], gF[5], gt[5];
static long curt; static int path[64];
static char *seen;
static int nfib(const u64 *m, long n) { int f = 0; long first = -1; for (long i = 0; i < n; i++) { if (first < 0) first = kap[m[i]]; else if (kap[m[i]] != first) { f = 1; break; } } return f; }
static uint32_t *keyarr; static int cmpk(const void *a, const void *c) { uint32_t p = keyarr[*(const u64 *)a], q = keyarr[*(const u64 *)c]; return p < q ? -1 : p > q; }
static void dfs(u64 *mem, long n, int depth, int start) {
    for (int c = start; c < nc; c++) {
        keyarr = Wc[c]; u64 *m = malloc(sizeof(u64) * n); memcpy(m, mem, sizeof(u64) * n); qsort(m, n, sizeof(u64), cmpk);
        for (long a = 0; a < n;) { long e = a; while (e < n && Wc[c][m[e]] == Wc[c][m[a]]) e++;
            long sz = e - a;
            if (sz >= 3 && nfib(m + a, sz)) { nodes++; path[depth] = c; int ny = depth + 1;
                if (ny >= 2) { int cat = ny >= 4 ? 4 : ny; long v = sz * ny;
                    if (v > bestv[cat]) { bestv[cat] = v; bestX[cat] = sz; bestnk[cat] = ny; for (int i = 0; i < ny; i++) bestk[cat][i] = path[i] + 1; bestt[cat] = curt;
                        long f = 0; memset(seen, 0, b); for (long i = a; i < e; i++) if (!seen[kap[m[i]]]) { seen[kap[m[i]]] = 1; f++; } bestF[cat] = f; u64 mn = ~0ULL; for (long i = a; i < e; i++) if (m[i] < mn) mn = m[i]; bestx1[cat] = (long)(B + mn); } }
                dfs(m + a, sz, depth + 1, c + 1); }
            a = e; }
        free(m);
    }
}
int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); long T = atol(argv[3]); B = 1; for (u64 i = 0; i < s; i++) B *= b; U = b * B; N = U * B; nx = U - B;
    kap = malloc(sizeof(long) * nx); for (u64 i = 0; i < nx; i++) { u64 x = B + i; kap[i] = (long)((u128)x * x % b * x % b); }
    seen = malloc(b); u64 *all = malloc(sizeof(u64) * nx); for (u64 i = 0; i < nx; i++) all[i] = i;
    for (int c = 0; c < 5; c++) gbest[c] = 0;
    for (long t = 2; t <= T; t++) { if (B % t) continue; int maximal = 1; for (long t2 = 2 * t; t2 <= T; t2 += t) if (B % t2 == 0) maximal = 0; if (!maximal) continue;
        curt = t; nc = (int)(t - 1); Wc = malloc(sizeof(uint32_t *) * nc);
        for (int c = 0; c < nc; c++) { Wc[c] = malloc(sizeof(uint32_t) * nx); u64 y = (u64)(c + 1) * (B / t); for (u64 i = 0; i < nx; i++) { u128 n = (u128)(B + i) * B + y; Wc[c][i] = (uint32_t)((n * n * n / N) % B); } }
        for (int c = 0; c < 5; c++) bestv[c] = 0; nodes = 0;
        dfs(all, nx, 0, 0);
        printf("b=%lu s=%lu t=%ld: nodes %ld;", (unsigned long)b, (unsigned long)s, t, nodes);
        for (int cat = 2; cat < 5; cat++) { printf(" [|Y|%s] %ld", cat == 2 ? "=2" : cat == 3 ? "=3" : ">=4", bestv[cat]);
            if (bestv[cat]) { printf(" (%ld x %d, %ld fibres, x1=%ld, k = {", bestX[cat], bestnk[cat], bestF[cat], bestx1[cat]); for (int i = 0; i < bestnk[cat]; i++) printf("%s%d", i ? "," : "", bestk[cat][i]); printf("}, %.4f b^s)", bestv[cat] / (double)B); }
            printf(";");
            if (bestv[cat] > gbest[cat]) { gbest[cat] = bestv[cat]; gX[cat] = bestX[cat]; gF[cat] = bestF[cat]; gt[cat] = t; gnk[cat] = bestnk[cat]; memcpy(gk[cat], bestk[cat], sizeof(int) * 64); } }
        printf("\n"); fflush(stdout);
        for (int c = 0; c < nc; c++) free(Wc[c]); free(Wc);
    }
    printf("SUMMARY b=%lu s=%lu T=%ld:", (unsigned long)b, (unsigned long)s, T);
    for (int cat = 2; cat < 5; cat++) { printf(" [|Y|%s] %ld", cat == 2 ? "=2" : cat == 3 ? "=3" : ">=4", gbest[cat]);
        if (gbest[cat]) { printf(" (%ld x %d, %ld fibres, t=%ld, k = {", gX[cat], gnk[cat], gF[cat], gt[cat]); for (int i = 0; i < gnk[cat]; i++) printf("%s%d", i ? "," : "", gk[cat][i]); printf("}) = %.4f b^s = %.4f b^(s+1/3)", gbest[cat] / (double)B, gbest[cat] / pow(b, s + 1.0 / 3)); }
        printf(";"); }
    printf("\n");
    return 0;
}
