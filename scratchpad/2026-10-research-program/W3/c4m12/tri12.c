/* tri12.c (C4-M12, Part 4): the largest number of common columns of a triple of valid prefixes meeting two fibres, at
   e = 1, and the largest rectangle meeting two fibres with |X| >= 3; exact.
   Usage: tri12 b s.  B = b^s, U = bB, N = BU, valid x in [B, bB), w(x, y) = floor(n^3/N) mod B (n = xB + y), stored as
   16-bit (needs B <= 65536).  Depth-first search over column sets y1 < y2 < ... (as en5.c of [M5]): a node is the set C of
   prefixes with equal windows at the chosen columns; only nodes with |C| >= 3 meeting two fibres are expanded (a subset of
   a one-fibre set is one-fibre, so nothing meeting two fibres is lost).  Every triple T meeting two fibres with k common
   columns lies in the node of those k columns, whose closure Y(C) has >= k columns; conversely every expanded node
   contains such a triple with |Y(C)| common columns.  So max |Y(C)| over expanded nodes = the largest number of common
   columns of a two-fibre triple, and max |C||Y(C)| over nodes with |Y(C)| >= 2 = the largest two-fibre rectangle with |X| >= 3, |Y| >= 2
   (versions before 16:09 UTC on 2026-12-25 took the maximum over |Y(C)| >= 1).
   Reports both, with examples, and the histogram of |Y(C)| over expanded nodes. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, B, U, N, PW, X0, NX; static uint16_t *W; static u64 *kap;
static u64 nodes = 0, bestY = 0, bestP = 0, exYX[3], exYY[16], exYn = 0, exPX[8], exPnx = 0, exPny = 0, hist[64];
static u64 *Ycl, *CNT, *START;
static int twof(u64 *C, u64 c) { for (u64 i = 1; i < c; i++) if (kap[C[i]] != kap[C[0]]) return 1; return 0; }
static void dfs(u64 *C, u64 c, u64 last, int depth) {
    nodes++;
    if (depth > 0) {
        u64 ny = 0;
        for (u64 y = 0; y < B; y++) { uint16_t v = W[y * NX + C[0]]; u64 i = 1; for (; i < c; i++) if (W[y * NX + C[i]] != v) break; if (i == c) Ycl[ny++] = y; }
        hist[ny > 63 ? 63 : ny]++;
        if (ny > bestY) { bestY = ny; exYn = ny; for (int i = 0; i < 3; i++) exYX[i] = C[i] + X0; for (u64 i = 0; i < ny && i < 16; i++) exYY[i] = Ycl[i]; }
        if (ny >= 2 && c * ny > bestP) { bestP = c * ny; exPnx = c; exPny = ny; for (u64 i = 0; i < c && i < 8; i++) exPX[i] = C[i] + X0; }
    }
    u64 *buf = malloc(c * 8), *touched = malloc(c * 8);
    for (u64 y = (depth == 0 ? 0 : last + 1); y < B; y++) {
        u64 nt = 0;
        for (u64 j = 0; j < c; j++) { uint16_t v = W[y * NX + C[j]]; if (CNT[v]++ == 0) touched[nt++] = v; }
        if (nt == 1 && depth > 0) { CNT[touched[0]] = 0; continue; }   /* column already in the closure */
        u64 acc = 0; for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; START[v] = acc; acc += CNT[v]; }
        for (u64 j = 0; j < c; j++) buf[START[W[y * NX + C[j]]]++] = C[j];
        u64 *bs = malloc(nt * 8), *bz = malloc(nt * 8);
        for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; bz[t] = CNT[v]; bs[t] = START[v] - CNT[v]; CNT[v] = 0; }
        for (u64 t = 0; t < nt; t++) if (bz[t] >= 3 && twof(buf + bs[t], bz[t])) dfs(buf + bs[t], bz[t], y, depth + 1);
        free(bs); free(bz);
    }
    free(buf); free(touched);
}
int main(int argc, char **argv) {
    b = atoi(argv[1]); int s = atoi(argv[2]);
    B = 1; for (int i = 0; i < s; i++) B *= b; U = b * B; N = B * U; PW = N * B; X0 = B; NX = U - B;
    if (B > 65536) { printf("B too large\n"); return 1; }
    W = malloc(2 * NX * B); kap = malloc(8 * NX);
    for (u64 xi = 0; xi < NX; xi++) { u64 x = xi + X0; kap[xi] = (u64)(((u128)x * x % b) * x % b);
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[y * NX + xi] = (uint16_t)(((n * n % PW) * n % PW) / N); } }
    Ycl = malloc(8 * B); CNT = calloc(B + 1, 8); START = malloc(8 * (B + 1));
    u64 *C = malloc(8 * NX); for (u64 i = 0; i < NX; i++) C[i] = i;
    dfs(C, NX, 0, 0);
    printf("TRI12 b=%llu s=%d: nodes %llu; largest number of common columns of a two-fibre triple %llu (b^(1/3) = %.3f, 3.6 b^(2/7) = %.3f) at X ⊇",
           (unsigned long long)b, s, (unsigned long long)nodes, (unsigned long long)bestY, cbrt((double)b), 3.6 * pow((double)b, 2.0 / 7));
    for (int i = 0; i < 3; i++) printf(" %llu", (unsigned long long)exYX[i]); printf(" Y:"); for (u64 i = 0; i < exYn && i < 16; i++) printf(" %llu", (unsigned long long)exYY[i]);
    printf("; largest two-fibre rectangle with |X| >= 3, |Y| >= 2: %llu = %llu x %llu (%.4f b^s, %.5f b^(s+1/3)) X starts", (unsigned long long)bestP, (unsigned long long)exPnx, (unsigned long long)exPny,
           bestP / (double)B, bestP / (B * cbrt((double)b)));
    for (u64 i = 0; i < exPnx && i < 8; i++) printf(" %llu", (unsigned long long)exPX[i]);
    printf("; nodes by |Y|:"); for (int k = 0; k < 64; k++) if (hist[k]) printf(" %d:%llu", k, (unsigned long long)hist[k]); printf("\n");
    return 0;
}
