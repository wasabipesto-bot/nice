/* mc2.c (C4-M10; mc.c plus the largest |X||Y| among the rectangles with T > TMAX, and its rectangle): from en5.c of C4-M5, pruning changed to |X| >= XMIN only (so every
   maximal (W*) rectangle with |X| >= XMIN, |Y| >= 2 is visited); for those meeting >= 2 fibres: T = lcm over y in Y of
   B/gcd(y, B) (the least t with Y in (B/t)Z); reports the largest T and its rectangle, and the number with T > TMAX.
   Usage: mc b s e XMIN TMAX.  Original header: exact enumeration of maximal (W*) rectangles (both sides >= 2), any (b, s, e), with the shape of X.
   Usage: en5 b s e TOP KMAX
   Definitions (pinned, W3/C4-Q.md s.1): B = b^s, U = b^(s+e), N = B U; valid x in [U/b, U), y in [0, B);
   window w(x, y) = floor(n^3 / N) mod B, n = x B + y.  (W*): for each y in Y, w(., y) constant on X.
   Search: depth-first over Y = {y1 < y2 < ...}, node class C = prefixes with equal windows on the chosen y's, closure
   Ycl = every y < B constant on C; every maximal rectangle with |X| >= 2 is some C x Ycl.
   For each node rectangle with |Ycl| >= 2: kappa = number of residue classes of X mod b.
   Aggregates: best[k] = largest |X||Y| over rectangles with kappa = k (k = 1 .. KMAX, last bucket = ">= KMAX"); and
   bestone = largest |X||Y| restricted to ONE class: for every rectangle and every class mod b, |X cap class| * |Y|
   (only classes with >= 2 prefixes).  Pruning: a child class C' is skipped when |C'| * B <= the smallest of all
   tracked maxima (so every tracked maximum is exact).  Top list: the TOP largest rectangles with their shapes. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, B, U, N, PW, X0, NX; static int s, e, TOP, KMAX; static u64 vprod = 0, vnx = 0, vny = 0, vX[12], vY[12]; static u64 XMIN, TMAX, maxT = 0, nbad = 0, nrec = 0, exX[40], exnx = 0, exY[40], exny = 0;
static uint32_t *W;
static u64 *best, bestone = 0, nodes = 0;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
typedef struct { u64 prod, nx, ny, kappa, g, maxcl; u64 X[40], Y[40]; } Rec;
static Rec *top; static int ntop = 0;
static u64 thr(void) {
    u64 m = bestone; for (int k = 1; k <= KMAX; k++) if (best[k] < m) m = best[k];
    if (ntop == TOP && top[TOP - 1].prod < m) m = top[TOP - 1].prod;
    if (ntop < TOP) m = 0;
    return m;
}
static u64 *Ycl, *CNT, *START, *clsz;
static void record(u64 *C, u64 c, u64 ny) {
    if (ny < 2 || c < XMIN) return;
    u64 k0 = (u64)(((u128)(C[0] + X0) * (C[0] + X0) % b) * (C[0] + X0) % b); int two = 0;
    for (u64 i = 1; i < c; i++) { u64 x = C[i] + X0; if ((u64)(((u128)x * x % b) * x % b) != k0) { two = 1; break; } }
    if (!two) return;
    nrec++;
    u64 T = 1; for (u64 i = 0; i < ny; i++) { u64 y = Ycl[i]; u64 tY = B / gcdu(y, B); T = T / gcdu(T, tY) * tY; if (T > B) T = B; }
    if (T > TMAX) { nbad++; if (c * ny > vprod) { vprod = c * ny; vnx = c; vny = ny; for (u64 i = 0; i < 12 && i < c; i++) vX[i] = C[i] + X0; for (u64 i = 0; i < 12 && i < ny; i++) vY[i] = Ycl[i]; } }
    if (T > maxT) { maxT = T; exnx = c; exny = ny; for (u64 i = 0; i < 40 && i < c; i++) exX[i] = C[i] + X0; for (u64 i = 0; i < 40 && i < ny; i++) exY[i] = Ycl[i]; }
}
static void dfs(u64 *C, u64 c, u64 last, int depth) {
    nodes++;
    u64 ny = 0;
    for (u64 y = 0; y < B; y++) { uint32_t v = W[C[0] * B + y]; u64 i = 1; for (; i < c; i++) if (W[C[i] * B + y] != v) break; if (i == c) Ycl[ny++] = y; }
    record(C, c, ny);
    u64 *buf = malloc(c * 8), *touched = malloc(c * 8);
    for (u64 y = (depth == 0 ? 0 : last + 1); y < B; y++) {
        uint32_t v1 = W[C[0] * B + y]; u64 i = 1; for (; i < c; i++) if (W[C[i] * B + y] != v1) break; if (i == c) continue;
        u64 nt = 0;
        for (u64 j = 0; j < c; j++) { uint32_t v = W[C[j] * B + y]; if (CNT[v]++ == 0) touched[nt++] = v; }
        u64 acc = 0; for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; START[v] = acc; acc += CNT[v]; }
        for (u64 j = 0; j < c; j++) buf[START[W[C[j] * B + y]]++] = C[j];
        u64 *bs = malloc(nt * 8), *bz = malloc(nt * 8);
        for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; bz[t] = CNT[v]; bs[t] = START[v] - CNT[v]; CNT[v] = 0; }
        for (u64 t = 0; t < nt; t++) if (bz[t] >= XMIN) dfs(buf + bs[t], bz[t], y, depth + 1);
        free(bs); free(bz);
    }
    free(buf); free(touched);
}
int main(int argc, char **argv) {
    b = atoi(argv[1]); s = atoi(argv[2]); e = atoi(argv[3]); XMIN = atoll(argv[4]); TMAX = atoll(argv[5]);
    B = 1; for (int i = 0; i < s; i++) B *= b; U = 1; for (int i = 0; i < s + e; i++) U *= b; N = B * U; PW = N * B;
    X0 = U / b; NX = U - X0;
    W = malloc(sizeof(uint32_t) * NX * B);
    for (u64 xi = 0; xi < NX; xi++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(xi + X0) * B + y; u128 c3 = (n * n % PW) * n % PW; W[xi * B + y] = (uint32_t)(c3 / N); }
    Ycl = malloc(8 * B); CNT = calloc(B + 1, 8); START = malloc(8 * (B + 1));
    u64 *C = malloc(8 * NX); for (u64 i = 0; i < NX; i++) C[i] = i;
    dfs(C, NX, 0, 0);
    printf("MC b=%llu s=%d e=%d XMIN=%llu: nodes %llu; maximal rectangles meeting >= 2 fibres with |X| >= XMIN, |Y| >= 2: %llu; with T > %llu: %llu; largest T %llu",
           (unsigned long long)b, s, e, (unsigned long long)XMIN, (unsigned long long)nodes, (unsigned long long)nrec, (unsigned long long)TMAX, (unsigned long long)nbad, (unsigned long long)maxT);
    if (exnx) { printf(" at %llu x %llu, X:", (unsigned long long)exnx, (unsigned long long)exny); for (u64 i = 0; i < exnx && i < 12; i++) printf(" %llu", (unsigned long long)exX[i]);
        printf(" Y:"); for (u64 i = 0; i < exny && i < 12; i++) printf(" %llu", (unsigned long long)exY[i]); }
    printf("\n  largest |X||Y| with T > TMAX: %llu = %llu x %llu (%.4f b^s)", (unsigned long long)vprod, (unsigned long long)vnx, (unsigned long long)vny, (double)vprod / (double)B);
    if (vnx) { printf(" X:"); for (u64 i = 0; i < vnx && i < 12; i++) printf(" %llu", (unsigned long long)vX[i]); printf(" Y:"); for (u64 i = 0; i < vny && i < 12; i++) printf(" %llu", (unsigned long long)vY[i]); }
    printf("\n");
    return 0;
}
