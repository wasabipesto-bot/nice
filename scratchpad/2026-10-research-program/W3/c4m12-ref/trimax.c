/* trimax.c (referee of W3/C4-M12.md; my own program from the pinned definition, e = 1, b = p prime, s given).
 * EXACT largest number of common columns of a triple of valid prefixes meeting two fibres (x^3 mod p not all equal).
 * Usage: trimax p s T0
 * Tables: for every column y, the valid x sorted by window w(x, y).  For each x1, the columns shared with x1 by every x2 > x1
 * are collected from the window classes of x1 (one class per column); a triple x1 < x2 < x3 with m common columns needs
 * |Y(x1, x2)| >= m and |Y(x1, x3)| >= m, so only x2 with at least T columns are kept, T = max(T0, best + 1) (the threshold
 * rises with the best found, which keeps the result exact: a triple with more columns than the best passes every threshold).
 * Reported: the largest m >= T0 (exact), the number of triples reaching it, one example; or "< T0". */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef uint32_t u32;
static u64 B, N, nx, p; static u32 *Wv, *Wx; /* per column y: sorted windows and their x indices, nx entries each */
static u32 W(u64 i, u64 y) { u128 n = (u128)(B + i) * B + y; return (u32)(n * n * n / N % B); }
static u32 *tmpw; static int cmpi(const void *a, const void *c) { u32 p1 = tmpw[*(const u32 *)a], q = tmpw[*(const u32 *)c]; return p1 < q ? -1 : (p1 > q ? 1 : (*(const u32 *)a < *(const u32 *)c ? -1 : 1)); }
int main(int argc, char **argv) {
    p = atol(argv[1]); u64 s = atol(argv[2]); int T0 = atoi(argv[3]); B = 1; for (u64 i = 0; i < s; i++) B *= p; N = p * B * B; nx = p * B - B;
    Wv = malloc(sizeof(u32) * nx * B); Wx = malloc(sizeof(u32) * nx * B); tmpw = malloc(sizeof(u32) * nx); u32 *idx = malloc(sizeof(u32) * nx);
    u32 *kap = malloc(sizeof(u32) * nx); for (u64 i = 0; i < nx; i++) { u64 x = B + i; kap[i] = (u32)((u128)x * x % p * x % p); }
    for (u64 y = 0; y < B; y++) { for (u64 i = 0; i < nx; i++) { tmpw[i] = W(i, y); idx[i] = i; } qsort(idx, nx, sizeof(u32), cmpi);
        for (u64 i = 0; i < nx; i++) { Wv[y * nx + i] = tmpw[idx[i]]; Wx[y * nx + i] = idx[i]; } }
    u32 *cnt = calloc(nx, sizeof(u32)); u32 *touched = malloc(sizeof(u32) * nx * 4 + 16); u64 cap = nx * 4 + 16;
    u64 pcap = 16ULL * 1024 * 1024; u32 *pairy = malloc(sizeof(u32) * pcap); /* (x2, y) records */ u32 *pairx = malloc(sizeof(u32) * pcap);
    int best = 0; long nbest = 0; u64 e1 = 0, e2 = 0, e3 = 0; u32 eY[512]; int neY = 0;
    u32 *start = malloc(sizeof(u32) * nx), *len = malloc(sizeof(u32) * nx), *L = malloc(sizeof(u32) * nx), *ys = malloc(sizeof(u32) * pcap / 1);
    for (u64 i1 = 0; i1 < nx; i1++) {
        u64 nt = 0, np = 0; int T = best + 1 > T0 ? best + 1 : T0;
        for (u64 y = 0; y < B; y++) { u32 w = W(i1, y); u32 *wv = Wv + y * nx, *wx = Wx + y * nx;
            u64 lo = 0, hi = nx; while (lo < hi) { u64 m = (lo + hi) / 2; if (wv[m] < w) lo = m + 1; else hi = m; }
            for (u64 k = lo; k < nx && wv[k] == w; k++) { u32 x2 = wx[k]; if (x2 <= i1) continue; if (!cnt[x2]) { if (nt < cap) touched[nt++] = x2; } cnt[x2]++; if (np < pcap) { pairx[np] = x2; pairy[np] = (u32)y; np++; } } }
        /* keep x2 with cnt >= T; gather their columns */
        u64 nL = 0; for (u64 k = 0; k < nt; k++) { u32 x2 = touched[k]; if ((int)cnt[x2] >= T) { start[x2] = 0; len[x2] = 0; L[nL++] = x2; } }
        if (nL >= 2) {
            /* offsets */ u64 off = 0; for (u64 k = 0; k < nL; k++) { start[L[k]] = off; off += cnt[L[k]]; len[L[k]] = 0; }
            for (u64 k = 0; k < np; k++) { u32 x2 = pairx[k]; if ((int)cnt[x2] >= T) ys[start[x2] + len[x2]++] = pairy[k]; } /* y increasing per x2 */
            for (u64 a = 0; a < nL; a++) for (u64 c = a + 1; c < nL; c++) { u32 x2 = L[a], x3 = L[c];
                if (kap[i1] == kap[x2] && kap[x2] == kap[x3]) continue;
                u32 *A = ys + start[x2], *C = ys + start[x3]; u32 na = len[x2], nc = len[x3]; int m = 0; u32 ia = 0, ic = 0; u32 tmpY[512]; int nty = 0;
                while (ia < na && ic < nc) { if (A[ia] == C[ic]) { if (nty < 512) tmpY[nty++] = A[ia]; m++; ia++; ic++; } else if (A[ia] < C[ic]) ia++; else ic++; }
                if (m > best && m >= T0) { best = m; nbest = 1; e1 = B + i1; e2 = B + (x2 < x3 ? x2 : x3); e3 = B + (x2 < x3 ? x3 : x2); neY = nty; memcpy(eY, tmpY, sizeof(u32) * nty); T = best + 1; }
                else if (m == best && m >= T0) nbest++; }
        }
        for (u64 k = 0; k < nt; k++) cnt[touched[k]] = 0;
        if (np >= pcap || nt >= cap) { printf("buffer overflow at x1 = %lu\n", (unsigned long)(B + i1)); return 1; }
    }
    printf("trimax p=%lu s=%lu T0=%d: ", (unsigned long)p, (unsigned long)s, T0);
    if (best >= T0) { printf("largest common columns of a two-fibre triple = %d (exact); triples with this count met during the search %ld (not a full count); e.g. (%lu, %lu, %lu), fibres %u %u %u, Y = {", best, nbest, (unsigned long)e1, (unsigned long)e2, (unsigned long)e3, kap[e1 - B], kap[e2 - B], kap[e3 - B]); for (int i = 0; i < neY; i++) printf("%s%u", i ? "," : "", eY[i]); printf("}\n"); }
    else printf("largest < %d\n", T0);
    return 0;
}
