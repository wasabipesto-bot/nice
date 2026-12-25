/* cm.c (brief C4M): exact search for the largest (W*) rectangles that CONTAIN A CARRY, with structure output.
   Usage: cm b s e [top]      (pinned: s = floor(L/2), e = L - 2s, L = floor((b+3)/5); or virtual (b, s, e)).
   Definitions (pinned, from W3/C4-Q.md s.1 and W3/C4-QW.md s.1):
     B = b^s, U = b^(s+e), N = B*U = b^L (L = 2s+e), valid x in [U/b, U), suffix y in [0, B), n = x*B + y,
     window w(x, y) = floor(n^3 / b^L) mod B, cube c(x, y) = n^3 mod b^(L+s).
     (W*) on X x Y: for each y in Y, w(., y) constant on X.  A carry: some y in Y with c(., y) not constant on X
     (equivalently T(x, y) = (n^3 - y^3)/B not constant mod N on X).
   Search: depth-first over Y = {y1 < y2 < ...}; the node class C = {x : windows agree with each other on the chosen y's}
   (split by window value); at each node the closure Ycl = {y < B : w(., y) constant on C}; the rectangle C x Ycl is
   maximal, and every (W*) rectangle with |X| >= 2 lies in some node's C x Ycl.  A carry in X x Y is inherited by
   any rectangle containing it, so the largest carry rectangles are among the node rectangles that have a carry.
   Pruning: a child class C' is skipped when |C'| * B <= threshold (threshold = product of the top-th best so far),
   so the top list is exact (ties at the threshold may be missing).
   Output: the top rectangles by |X||Y| (both sides >= 2, with a carry): sizes, ratios to b^(s+e/3) and b^((s+e)/2),
   number of carry columns, number m of (C*)-classes, gcd of X - min X, Y, per carry column the largest |r|/U, r the
   least residue of T(x, y) - T(xmin, y) mod N. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef int64_t i64;
static int b, s, e, L, TOP;
static u64 U, B, N, PW, BL, X0, NX;
static uint32_t *W; static u64 *Cb;   /* [xi*B + y] */
static u64 nodes = 0;
typedef struct { u64 prod, nx, ny; u64 *X; u64 *Y; } Rec;
static Rec *top; static int ntop = 0;
static u64 thresh(void) { return ntop < TOP ? 0 : top[TOP - 1].prod; }
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static void insert(u64 *C, u64 c, u64 *Y, u64 ny) {
    u64 p = c * ny;
    if (ntop == TOP && p <= top[TOP - 1].prod) return;
    /* duplicate rectangle? (same X set and Y set arise from different nodes) */
    for (int i = 0; i < ntop; i++) if (top[i].prod == p && top[i].nx == c && top[i].ny == ny
        && memcmp(top[i].Y, Y, ny * 8) == 0 && top[i].X[0] == C[0] + X0 && top[i].X[c - 1] == C[c - 1] + X0) return;
    int pos = ntop < TOP ? ntop : TOP - 1;
    if (ntop == TOP) { free(top[pos].X); free(top[pos].Y); } else ntop++;
    while (pos > 0 && top[pos - 1].prod < p) { top[pos] = top[pos - 1]; pos--; }
    top[pos].prod = p; top[pos].nx = c; top[pos].ny = ny;
    top[pos].X = malloc(c * 8); for (u64 i = 0; i < c; i++) top[pos].X[i] = C[i] + X0;
    top[pos].Y = malloc(ny * 8); memcpy(top[pos].Y, Y, ny * 8);
}
static int cmpu(const void *a, const void *c) { u64 p = *(const u64 *)a, q = *(const u64 *)c; return p < q ? -1 : p > q; }
static u64 *Ycl; static u64 *CNT, *START;
static void dfs(u64 *C, u64 c, u64 last, int depth) {
    nodes++;
    u64 ny = 0; int carry = 0;
    for (u64 y = 0; y < B; y++) {
        uint32_t v = W[C[0] * B + y]; u64 i = 1;
        for (; i < c; i++) if (W[C[i] * B + y] != v) break;
        if (i == c) {
            Ycl[ny++] = y;
            if (!carry) { u64 cv = Cb[C[0] * B + y]; for (u64 j = 1; j < c; j++) if (Cb[C[j] * B + y] != cv) { carry = 1; break; } }
        }
    }
    /* sort C (it is sorted by construction? not after bucket split) */
    if (ny >= 2 && carry) {
        u64 *Cs = malloc(c * 8); memcpy(Cs, C, c * 8); qsort(Cs, c, 8, cmpu);
        insert(Cs, c, Ycl, ny); free(Cs);
    }
    u64 *buf = malloc(c * 8), *touched = malloc(c * 8);
    for (u64 y = (depth == 0 ? 0 : last + 1); y < B; y++) {
        uint32_t v1 = W[C[0] * B + y]; u64 i = 1;
        for (; i < c; i++) if (W[C[i] * B + y] != v1) break;
        if (i == c) continue;
        u64 nt = 0;
        for (u64 j = 0; j < c; j++) { uint32_t v = W[C[j] * B + y]; if (CNT[v]++ == 0) touched[nt++] = v; }
        u64 acc = 0;
        for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; START[v] = acc; acc += CNT[v]; }
        for (u64 j = 0; j < c; j++) buf[START[W[C[j] * B + y]]++] = C[j];
        u64 *bs = malloc(nt * 8), *bz = malloc(nt * 8);
        for (u64 t = 0; t < nt; t++) { u64 v = touched[t]; bz[t] = CNT[v]; bs[t] = START[v] - CNT[v]; CNT[v] = 0; }
        for (u64 t = 0; t < nt; t++) if (bz[t] >= 2 && bz[t] * B > thresh()) dfs(buf + bs[t], bz[t], y, depth + 1);
        free(bs); free(bz);
        /* the recursion reuses CNT/START: they are zero again here */
    }
    free(buf); free(touched);
}
static u64 Tmod(u64 x, u64 y) { /* T(x, y) mod N = (n^3 - y^3)/B mod N, from n^3 mod B*N */
    u128 n = (u128)x * B + y; u128 c = (n * n % PW) * n % PW; u128 y3 = ((u128)y * y % PW) * y % PW;
    return (u64)(((c + PW - y3) % PW) / B);
}
int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "usage: cm b s e [top]\n"); return 1; }
    b = atoi(argv[1]); s = atoi(argv[2]); e = atoi(argv[3]); TOP = argc > 4 ? atoi(argv[4]) : 10;
    L = 2 * s + e;
    U = 1; for (int i = 0; i < s + e; i++) U *= b;
    B = 1; for (int i = 0; i < s; i++) B *= b;
    N = B * U; BL = N; PW = N * B;
    X0 = U / b; NX = U - X0;
    W = malloc(sizeof(uint32_t) * NX * B); Cb = malloc(8 * NX * B);
    for (u64 xi = 0; xi < NX; xi++) for (u64 y = 0; y < B; y++) {
        u128 n = (u128)(xi + X0) * B + y; u128 c = (n * n % PW) * n % PW;
        Cb[xi * B + y] = (u64)c; W[xi * B + y] = (uint32_t)(c / BL);   /* c < B*N so c/N < B is the window */
    }
    top = calloc(TOP, sizeof(Rec)); Ycl = malloc(8 * B);
    u64 MX = B + 1; CNT = calloc(MX, 8); START = malloc(8 * MX);
    u64 *C = malloc(8 * NX); for (u64 i = 0; i < NX; i++) C[i] = i;
    dfs(C, NX, 0, 0);
    double r1 = pow(b, s + e / 3.0), r2 = pow(b, (s + e) / 2.0);
    printf("b=%d s=%d e=%d U=%llu B=%llu nodes=%llu carry-rectangles top %d:\n", b, s, e, (unsigned long long)U, (unsigned long long)B, (unsigned long long)nodes, ntop);
    for (int t = 0; t < ntop; t++) {
        Rec *R = &top[t];
        u64 g = 0; for (u64 i = 1; i < R->nx; i++) g = gcdu(g, R->X[i] - R->X[0]);
        u64 gy = 0; for (u64 j = 1; j < R->ny; j++) gy = gcdu(gy, R->Y[j] - R->Y[0]);
        /* carry columns and lifts */
        int ncarry = 0; double maxr = 0; i64 rmin = 0, rmax = 0;
        u64 *key = malloc(R->nx * 8 * R->ny);
        for (u64 j = 0; j < R->ny; j++) {
            u64 y = R->Y[j]; u64 t0 = Tmod(R->X[0], y); int cj = 0;
            for (u64 i = 0; i < R->nx; i++) {
                u64 tv = Tmod(R->X[i], y); key[i * R->ny + j] = tv;
                i64 r = (i64)((tv + N - t0) % N); if ((u64)r > N / 2) r -= (i64)N;
                if (r) cj = 1;
                if (fabs((double)r) / U > maxr) maxr = fabs((double)r) / U;
                if (r < rmin) rmin = r; if (r > rmax) rmax = r;
            }
            ncarry += cj;
        }
        /* m = number of distinct key rows */
        u64 m = 0;
        for (u64 i = 0; i < R->nx; i++) { int seen = 0; for (u64 k = 0; k < i && !seen; k++) if (!memcmp(key + i * R->ny, key + k * R->ny, R->ny * 8)) seen = 1; if (!seen) m++; }
        free(key);
        printf(" #%d %llu = %llu x %llu  r/b^(s+e/3)=%.4f r/b^((s+e)/2)=%.3f  carry cols %d  m=%llu  gcd(X-x0)=%llu gcd(Y-y0)=%llu  lift r in [%lld, %lld] max|r|/U=%.4f\n",
               t + 1, (unsigned long long)R->prod, (unsigned long long)R->nx, (unsigned long long)R->ny, R->prod / r1, R->prod / r2, ncarry,
               (unsigned long long)m, (unsigned long long)g, (unsigned long long)gy, (long long)rmin, (long long)rmax, maxr);
        printf("    X:"); for (u64 i = 0; i < R->nx && i < 30; i++) printf(" %llu", (unsigned long long)R->X[i]); if (R->nx > 30) printf(" ..."); printf("\n");
        printf("    Y:"); for (u64 j = 0; j < R->ny && j < 30; j++) printf(" %llu", (unsigned long long)R->Y[j]); if (R->ny > 30) printf(" ..."); printf("\n");
    }
    return 0;
}
