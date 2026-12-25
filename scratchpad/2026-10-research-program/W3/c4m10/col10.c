/* col10.c (C4-M10, Part 3): rectangles meeting two fibres whose columns all lie in (B/t)Z, at e = 1.
   Usage: col10 b s tmax.  For every t with 2 <= t <= tmax, t | B: the windows at the columns kB/t (k = 1 .. t-1) of
   every valid x, by Lemma T (w = floor(B * ((t x + k)^3 mod t^3 b) / (t^3 b))).  For every pair k1 < k2 the prefixes
   are grouped by their two windows; every group G with |G| >= 3 meeting >= 2 fibres gives the rectangle
   G x Y_t(G) (Y_t(G) = all columns kB/t constant on G); every such group is also split by each third column k3 and the
   parts with >= 3 prefixes meeting >= 2 fibres give G' x Y_t(G').  Every rectangle meeting two fibres with |X| >= 3 and
   >= 2 columns, all in (B/t)Z \ {0}, lies in one of these (its X lies in the group of any two of its columns), so the
   maxima below are exact for "|X| >= 3, |Y| >= 2" and for "|X| >= 3, |Y| >= 3".
   Reports per t: the largest |X||Y| (÷ b^s, ÷ b^(s+1/3)) with |X| and |Y|, and the largest with |Y| >= 3. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static uint32_t **Wk; static u64 cK1, cK2;
static int cmpx(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c;
    uint32_t a1 = Wk[cK1][x], a2 = Wk[cK2][x], c1 = Wk[cK1][y], c2 = Wk[cK2][y];
    if (a1 != c1) return a1 < c1 ? -1 : 1; if (a2 != c2) return a2 < c2 ? -1 : 1; return 0; }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 tmax = atoll(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 NX = b * B - B;
    u64 *kap = malloc(8 * NX); for (u64 i = 0; i < NX; i++) { u64 x = B + i; kap[i] = (u64)(((u128)x * x % b) * x % b); }
    u64 *idx = malloc(8 * NX), *tmp = malloc(8 * NX);
    double bs = pow((double)b, s), b13 = pow((double)b, s + 1.0 / 3);
    printf("b=%llu s=%d tmax=%llu\n", (unsigned long long)b, s, (unsigned long long)tmax);
    for (u64 t = 2; t <= tmax; t++) { if (B % t) continue;
        u64 M = t * t * t * b; Wk = malloc(sizeof(uint32_t *) * t);
        for (u64 k = 1; k < t; k++) { Wk[k] = malloc(4 * NX); for (u64 i = 0; i < NX; i++) { u64 u = (t * (B + i) + k) % M; u64 R = (u64)(((u128)u * u % M) * u % M); Wk[k][i] = (uint32_t)(((u128)B * R) / M); } }
        u64 best = 0, bx = 0, by = 0, best3 = 0, bx3 = 0, by3 = 0, bk1 = 0, bk2 = 0; char cols[256] = "", cols3[256] = "";
        for (u64 k1 = 1; k1 < t; k1++) for (u64 k2 = k1 + 1; k2 < t; k2++) {
            cK1 = k1; cK2 = k2; for (u64 i = 0; i < NX; i++) idx[i] = i; qsort(idx, NX, 8, cmpx);
            for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && Wk[k1][idx[j]] == Wk[k1][idx[i]] && Wk[k2][idx[j]] == Wk[k2][idx[i]]) j++;
                u64 L = j - i;
                if (L >= 3) { int two = 0; for (u64 q = i + 1; q < j; q++) if (kap[idx[q]] != kap[idx[i]]) { two = 1; break; }
                    if (two) {
                        u64 ny = 0; for (u64 k = 1; k < t; k++) { u64 q = i + 1; for (; q < j; q++) if (Wk[k][idx[q]] != Wk[k][idx[i]]) break; if (q == j) ny++; }
                        if (L * ny > best || (ny >= 3 && L * ny > best3)) { char tmpc[256]; int o = 0; for (u64 k = 1; k < t && o < 240; k++) { u64 q = i + 1; for (; q < j; q++) if (Wk[k][idx[q]] != Wk[k][idx[i]]) break; if (q == j) o += snprintf(tmpc + o, 256 - o, "%llu,", (unsigned long long)k); }
                            if (L * ny > best) { best = L * ny; bx = L; by = ny; bk1 = k1; bk2 = k2; strcpy(cols, tmpc); }
                            if (ny >= 3 && L * ny > best3) { best3 = L * ny; bx3 = L; by3 = ny; strcpy(cols3, tmpc); } }
                        /* split by each third column */
                        for (u64 k3 = 1; k3 < t; k3++) { if (k3 == k1 || k3 == k2) continue;
                            for (u64 q = i; q < j; q++) tmp[q - i] = idx[q];
                            /* sort tmp[0..L) by Wk[k3] (insertion-free: counting by qsort on pairs) */
                            cK1 = k3; cK2 = k3; qsort(tmp, L, 8, cmpx);
                            for (u64 a = 0; a < L; ) { u64 c = a; while (c < L && Wk[k3][tmp[c]] == Wk[k3][tmp[a]]) c++;
                                u64 L2 = c - a;
                                if (L2 >= 3 && L2 < L) { int tw = 0; for (u64 q = a + 1; q < c; q++) if (kap[tmp[q]] != kap[tmp[a]]) { tw = 1; break; }
                                    if (tw) { u64 n2 = 0; for (u64 k = 1; k < t; k++) { u64 q = a + 1; for (; q < c; q++) if (Wk[k][tmp[q]] != Wk[k][tmp[a]]) break; if (q == c) n2++; }
                                        if (L2 * n2 > best || (n2 >= 3 && L2 * n2 > best3)) { char tmpc[256]; int o = 0; for (u64 k = 1; k < t && o < 240; k++) { u64 q = a + 1; for (; q < c; q++) if (Wk[k][tmp[q]] != Wk[k][tmp[a]]) break; if (q == c) o += snprintf(tmpc + o, 256 - o, "%llu,", (unsigned long long)k); }
                                            if (L2 * n2 > best) { best = L2 * n2; bx = L2; by = n2; strcpy(cols, tmpc); }
                                            if (n2 >= 3 && L2 * n2 > best3) { best3 = L2 * n2; bx3 = L2; by3 = n2; strcpy(cols3, tmpc); } } } }
                                a = c; }
                            cK1 = k1; cK2 = k2; }
                    } }
                i = j; } }
        printf("  b=%llu s=%d t=%llu exact-columns=%s: best %llu = %llu x %llu (%.4f b^s, %.4f b^(s+1/3); k = %s); best with |Y|>=3: %llu = %llu x %llu (%.4f b^s; k = %s)\n",
               (unsigned long long)b, s, (unsigned long long)t, B >= M ? "yes" : "no", (unsigned long long)best, (unsigned long long)bx, (unsigned long long)by, best / bs, best / b13,
               cols, (unsigned long long)best3, (unsigned long long)bx3, (unsigned long long)by3, best3 / bs, cols3);
        fflush(stdout);
        for (u64 k = 1; k < t; k++) free(Wk[k]); free(Wk);
    }
    return 0;
}
