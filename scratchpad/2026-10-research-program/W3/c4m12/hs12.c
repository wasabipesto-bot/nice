/* hs12.c (C4-M12 continuation, (b)): a TARGETED search (lower bounds only) for triples of valid prefixes meeting two
   fibres with many common columns near the rational columns kB/t, at a prime base p >= 5, e = 1.
   Usage: hs12 s R0mult tlist p1:D01 [p2:D02 ...]   (tlist e.g. 2,3,4,6; every k coprime to t, 1 <= k < t; all sets in one process;
   a self-test of the window formula against the direct cube is run first for every p <= 61)
   Pairs: for d = 1 .. D0 and |R| <= R0 = R0mult * t * ceil(sqrt(p)), solve 3d(2u + td) == R (mod t p B) with u = t x + k
   (this makes the step of the pair's window difference per column near 0 mod B at the columns y ~ kB/t); keep the pair
   (x, x + d) if it has >= 3 common columns among y0 - 3 .. y0 + 3, y0 = floor(kB/t) (exact windows).
   Triples: from kept pairs sharing a prefix (same t, k); each candidate triple is VERIFIED from the pinned definition:
   every y < B, w(x, y) = floor(n^3/N) mod B computed exactly (n^3 mod pB^3 from its four terms in 128-bit), and the
   triple must meet two fibres (x^3 mod p not all equal).  Reports the largest verified number of common columns, the
   triple, its columns near kB/t, and how many candidates were verified.  Needs p B^3 < 2^126. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 p, B; static u128 PB2, PB3;
static u64 win(u64 x, u64 y) {   /* floor((n^3 mod p B^3) / (p B^2)), n = xB + y */
    u128 t1 = (u128)B * B * B * (u128)(((u128)x * x % p) * x % p);                       /* x^3 B^3 mod pB^3 */
    u128 pB = (u128)p * B; u128 t2 = (u128)B * B * (((u128)3 * ((u128)x * x % pB) % pB) * y % pB);   /* 3x^2 y B^2 mod pB^3 */
    u128 pBB = (u128)p * B * B; u128 t3 = (u128)B * ((((u128)3 * x) % pBB) * ((u128)y * y % pBB) % pBB); /* 3x y^2 B mod pB^3 */
    u128 t4 = (u128)y * y * y;
    u128 z = (t1 + t2 % PB3 + t3 % PB3 + t4 % PB3) % PB3;
    return (u64)(z / PB2);
}
static i64 egcd(i64 a, i64 b, i64 *x, i64 *y) { if (!b) { *x = 1; *y = 0; return a; } i64 x1, y1; i64 g = egcd(b, a % b, &x1, &y1); *x = y1; *y = x1 - (a / b) * y1; return g; }
typedef struct { u64 a, b; int t, k; } Pair;
static int cmpP(const void *A, const void *C) { const Pair *x = A, *y = C; if (x->a != y->a) return x->a < y->a ? -1 : 1; return x->b < y->b ? -1 : x->b > y->b; }
static void run(u64 pp, int s, u64 D0, int R0m, int *ts, int nts);
int main(int argc, char **argv) {
    int s = atoi(argv[1]); int R0m = atoi(argv[2]); int ts[8], nts = 0; { char *q = argv[3]; while (*q && nts < 8) { ts[nts++] = atoi(q); while (*q && *q != ',') q++; if (*q) q++; } }
    for (int i = 4; i < argc; i++) { u64 pp = strtoull(argv[i], 0, 10); char *c = strchr(argv[i], ':'); u64 D0 = c ? strtoull(c + 1, 0, 10) : pp * pp; run(pp, s, D0, R0m, ts, nts); fflush(stdout); }
}
static void run(u64 pp, int s, u64 D0, int R0m, int *ts, int nts) {
    p = pp;
    B = 1; for (int i = 0; i < s; i++) B *= p; PB2 = (u128)p * B * B; PB3 = PB2 * B; u64 U = p * B;
    u64 cap = 1 << 22; Pair *P = malloc(sizeof(Pair) * cap); u64 np = 0;
    long cand = 0;
    if (p <= 61) { u64 PW = (u64)(PB3 > ((u128)1 << 63) ? 0 : (u64)PB3); long tf = 0, tc = 0; if (PW) for (u64 x = B; x < U; x += 7) for (u64 y = 0; y < B; y += 3) { u128 n = (u128)x * B + y; u64 w = (u64)((((n * n) % PW) * n % PW) / (u64)PB2); tc++; if (w != win(x, y)) tf++; }
        printf("  self-test p=%llu: window formula vs direct cube, cases %ld, failures %ld\n", (unsigned long long)p, tc, tf); }
    for (int ai = 0; ai < nts; ai++) { int t = ts[ai]; if (p % t == 0) continue;
        i64 R0 = R0m * t * (i64)ceil(sqrt((double)p)); i64 M = (i64)t * (i64)p * (i64)B;
        for (int k = 1; k < t; k++) { int g0 = k, tt = t; while (tt) { int r = g0 % tt; g0 = tt; tt = r; } if (g0 != 1) continue;
            u64 y0 = (u64)(((u128)k * B) / t);
            for (u64 d = 1; d <= D0; d++) for (i64 R = -R0; R <= R0; R++) {
                /* 6 d t x == R - 3 t d^2 - 6 d k (mod M) */
                i64 A = (i64)((6 * (u128)d * t) % M), C = (i64)((((i128)R - (i128)3 * t * d * d - (i128)6 * d * k) % M + M) % M);
                i64 xg, yg; i64 g = egcd(A, M, &xg, &yg); if (g < 0) g = -g; if (C % g) continue;
                i64 Mg = M / g; i64 inv = ((xg % Mg) + Mg) % Mg; i64 x0 = (i64)(((i128)(C / g) % Mg * inv) % Mg);
                for (i64 x = x0 + ((i64)B - x0 + Mg - 1) / Mg * Mg; x + (i64)d < (i64)U; x += Mg) { if (x < (i64)B) continue; cand++;
                    int c = 0; for (i64 dy = -3; dy <= 3; dy++) { i64 y = (i64)y0 + dy; if (y < 0 || y >= (i64)B) continue; if (win(x, y) == win(x + d, y)) c++; }
                    if (c >= 3 && np < cap) { P[np].a = x; P[np].b = x + d; P[np].t = t; P[np].k = k; np++; } } } } }
    /* triples: sort pairs by a; for each prefix collect partners (both directions) within the same (t, k) */
    Pair *Q = malloc(sizeof(Pair) * 2 * np); u64 nq = 0;
    for (u64 i = 0; i < np; i++) { Q[nq++] = P[i]; Pair r = P[i]; r.a = P[i].b; r.b = P[i].a; Q[nq++] = r; }
    qsort(Q, nq, sizeof(Pair), cmpP);
    u64 best = 0, bx[3] = {0}, verified = 0; int bt = 0, bk = 0; u64 near[64]; int nn = 0;
    for (u64 i = 0; i < nq; ) { u64 j = i; while (j < nq && Q[j].a == Q[i].a) j++;
        for (u64 a1 = i; a1 < j; a1++) for (u64 a2 = a1 + 1; a2 < j && a2 < a1 + 64; a2++) { if (Q[a1].t != Q[a2].t || Q[a1].k != Q[a2].k || Q[a1].b == Q[a2].b) continue;
            u64 x[3] = {Q[i].a, Q[a1].b, Q[a2].b}; for (int u = 0; u < 3; u++) for (int v = u + 1; v < 3; v++) if (x[v] < x[u]) { u64 tmp = x[u]; x[u] = x[v]; x[v] = tmp; }
            if (x[0] == x[1] || x[1] == x[2]) continue;
            u64 k0 = (u64)(((u128)x[0] * x[0] % p) * x[0] % p), k1 = (u64)(((u128)x[1] * x[1] % p) * x[1] % p), k2 = (u64)(((u128)x[2] * x[2] % p) * x[2] % p);
            if (k0 == k1 && k1 == k2) continue;
            verified++; u64 ny = 0; int nn2 = 0; u64 nr[64];
            for (u64 y = 0; y < B; y++) { u64 w = win(x[0], y); if (win(x[1], y) == w && win(x[2], y) == w) { if (nn2 < 64) nr[nn2++] = y; ny++; } }
            if (ny > best) { best = ny; memcpy(bx, x, sizeof bx); bt = Q[a1].t; bk = Q[a1].k; nn = nn2; memcpy(near, nr, sizeof(u64) * nn2); } }
        i = j; }
    printf("HS12 p=%llu s=%d D0=%llu R0mult=%d: candidates %ld, kept pairs %llu, verified two-fibre triples %llu; LARGEST verified common columns %llu (p^(1/3) = %.2f, p^(1/2) = %.2f) at x = %llu %llu %llu (t=%d k=%d, kB/t = %.1f), columns:",
           (unsigned long long)p, s, (unsigned long long)D0, R0m, cand, (unsigned long long)np, (unsigned long long)verified, (unsigned long long)best, cbrt((double)p), sqrt((double)p),
           (unsigned long long)bx[0], (unsigned long long)bx[1], (unsigned long long)bx[2], bt, bk, bt ? (double)bk * B / bt : 0.0);
    for (int i = 0; i < nn && i < 40; i++) printf(" %llu", (unsigned long long)near[i]); printf("\n");
}
