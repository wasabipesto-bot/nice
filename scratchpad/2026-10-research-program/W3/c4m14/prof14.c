/* prof14.c (C4-M14, ask 2): the exact profile of (W*) rectangles at e = 1, from the pinned definition
   (B = b^s, N = bB^2, prefixes x in [B, bB), columns y in [0, B), n = xB + y, window w(x, y) = floor(n^3/N) mod B,
   fibre kappa(x) = x^3 mod b).
   For every c >= 2: best2[c] = the largest |X| over (W*) rectangles X x Y with |Y| = c exactly, Y the full set of common
   columns of X (closed), and X meeting >= 2 fibres; best1[c] the same with no fibre condition. Then
   m(r) = max_{c >= r} best2[c], m1(r) = max_{c >= r} best1[c]. This is exact: the largest X for |Y| >= r is a joint class,
   and enlarging Y to the closure of X keeps X.
   Enumeration: every closed pair (X, Y) with |X| >= 2 and |Y| >= 1 exactly once (prefix-preserving closure extension:
   a child at column y is kept only if its closure adds no column below y).
   Checks (tested statements): (S2) at prime b, s >= 2: every closed rectangle with |Y| >= 2 has |X| <= 30 b^s;
   mutant |X| <= ceil(b^(1/3)) (must fail somewhere for the test to bite).
   Usage: prof14 b s */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
#include <time.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, B, NX; static int NW, s; static uint32_t *W; static uint32_t *kap;
static long *best1, *best2; static u64 **wx1, **wx2, **wy1, **wy2; static long nodes = 0, s2fail = 0, s2mut = 0; static int prime;
static double cbrtb;
#define GET(m, y) (((m)[(y) >> 6] >> ((y) & 63)) & 1)
#define SET(m, y) ((m)[(y) >> 6] |= (1ULL << ((y) & 63)))
static int cmpu(const void *a, const void *bb) { u64 x = *(const u64 *)a, z = *(const u64 *)bb; return x < z ? -1 : x > z; }
static int popc(const u64 *m) { int c = 0; for (int i = 0; i < NW; i++) c += __builtin_popcountll(m[i]); return c; }
static void store(u64 **wx, u64 **wy, long *best, int c, const u64 *X, long n, const u64 *Y) {
    best[c] = n; wx[c] = realloc(wx[c], 8 * n); memcpy(wx[c], X, 8 * n); wy[c] = realloc(wy[c], 8 * NW); memcpy(wy[c], Y, 8 * NW); }
static void dfs(const u64 *Y, const u64 *X, long n, long e) {
    nodes++;
    int c = popc(Y);
    if (c >= 1) {
        int nf = 0; uint32_t k0 = kap[X[0]]; for (long i = 1; i < n; i++) if (kap[X[i]] != k0) { nf = 1; break; }
        if (n > best1[c]) store(wx1, wy1, best1, c, X, n, Y);
        if (nf && n > best2[c]) store(wx2, wy2, best2, c, X, n, Y);
        if (prime && s >= 2 && c >= 2) { if ((double)n > 30.0 * B) s2fail++; if (n > (long)ceil(cbrtb - 1e-9)) s2mut++; }
    }
    if (n < 3 && c >= 1) return; /* a class of 2 prefixes: any new column splits it (Y is closed) */
    u64 *keys = malloc(8 * n), *Xc = malloc(8 * n), *Y2 = malloc(8 * NW);
    for (long y = e + 1; y < (long)B; y++) {
        if (GET(Y, y)) continue;
        for (long i = 0; i < n; i++) keys[i] = ((u64)W[X[i] * B + y] << 32) | X[i];
        /* sort keys (insertion sort for small n, qsort otherwise) */
        if (n < 32) { for (long i = 1; i < n; i++) { u64 v = keys[i]; long j = i; while (j > 0 && keys[j - 1] > v) { keys[j] = keys[j - 1]; j--; } keys[j] = v; } }
        else qsort(keys, n, 8, cmpu);
        for (long i = 0; i < n; ) {
            long j = i; while (j < n && (keys[j] >> 32) == (keys[i] >> 32)) j++;
            long m = j - i;
            if (m >= 2) {
                for (long t = 0; t < m; t++) Xc[t] = keys[i + t] & 0xffffffffULL;
                int ok = 1;
                for (long z = 0; z < y && ok; z++) { if (GET(Y, z)) continue; uint32_t w0 = W[Xc[0] * B + z]; long t; for (t = 1; t < m; t++) if (W[Xc[t] * B + z] != w0) break; if (t == m) ok = 0; }
                if (ok) {
                    memcpy(Y2, Y, 8 * NW); SET(Y2, y);
                    for (long z = y + 1; z < (long)B; z++) { if (GET(Y, z)) continue; uint32_t w0 = W[Xc[0] * B + z]; long t; for (t = 1; t < m; t++) if (W[Xc[t] * B + z] != w0) break; if (t == m) SET(Y2, z); }
                    u64 *Xn = malloc(8 * m); memcpy(Xn, Xc, 8 * m); dfs(Y2, Xn, m, y); free(Xn);
                }
            }
            i = j;
        }
    }
    free(keys); free(Xc); free(Y2);
}
static int vp(u64 v, u64 p) { if (!v) return 99; int k = 0; while (v % p == 0) { v /= p; k++; } return k; }
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static void show(const char *tag, int r, long m, int c, const u64 *X, const u64 *Y) {
    printf("%s r=%d m=%ld (attained at |Y|=%d) m*r/(B b^(1/3))=%.4f\n", tag, r, m, c, (double)m * r / ((double)B * cbrtb));
    if (!m) return;
    u64 g = 0; for (long i = 1; i < m; i++) g = gcdu(g, X[i] - X[0]);
    int fib[4096] = {0}; int nf = 0; for (long i = 0; i < m; i++) { if (!fib[kap[X[i]]]) nf++; fib[kap[X[i]]] = 1; }
    printf("   X (%ld): ", m); for (long i = 0; i < m && i < 24; i++) printf("%llu ", (unsigned long long)(B + X[i])); if (m > 24) printf("...");
    printf("\n   gcd of prefix differences %llu (v_b %d); fibres met %d: ", (unsigned long long)g, vp(g, b), nf); for (int k = 0; k < (int)b && k < 4096; k++) if (fib[k]) printf("%d ", k);
    printf("; residues of x mod b: "); { int seen[4096] = {0}; for (long i = 0; i < m; i++) seen[(B + X[i]) % b] = 1; for (int k = 0; k < (int)b && k < 4096; k++) if (seen[k]) printf("%d ", k); }
    printf("\n   Y (%d): ", c); u64 prev = 0, gy = 0; int first = 1, shown = 0;
    for (u64 y = 0; y < B; y++) if (GET(Y, y)) { if (shown < 24) printf("%llu ", (unsigned long long)y); shown++; if (!first) gy = gcdu(gy, y - prev); prev = y; first = 0; }
    if (shown > 24) printf("...");
    printf("\n   column differences (consecutive, v_b): "); prev = 0; first = 1; shown = 0;
    for (u64 y = 0; y < B; y++) if (GET(Y, y)) { if (!first && shown < 24) { printf("%llu(%d) ", (unsigned long long)(y - prev), vp(y - prev, b)); shown++; } prev = y; first = 0; }
    printf("; gcd %llu (v_b %d)\n", (unsigned long long)gy, vp(gy, b));
}
int main(int argc, char **argv) {
    b = atoll(argv[1]); s = atoi(argv[2]); B = 1; for (int i = 0; i < s; i++) B *= b; u64 N = b * B * B, PW = N * B; NX = b * B - B;
    prime = 1; for (u64 d = 2; d * d <= b; d++) if (b % d == 0) prime = 0;
    cbrtb = cbrt((double)b); NW = (int)((B + 63) / 64);
    W = malloc(4 * NX * B); kap = malloc(4 * NX);
    for (u64 i = 0; i < NX; i++) { u64 x = B + i; kap[i] = (uint32_t)((((u128)x * x % b) * x) % b);
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); } }
    best1 = calloc(B + 2, sizeof(long)); best2 = calloc(B + 2, sizeof(long));
    wx1 = calloc(B + 2, 8); wx2 = calloc(B + 2, 8); wy1 = calloc(B + 2, 8); wy2 = calloc(B + 2, 8);
    clock_t t0 = clock();
    u64 *Y0 = calloc(NW, 8); u64 *X0 = malloc(8 * NX); for (u64 i = 0; i < NX; i++) X0[i] = i;
    dfs(Y0, X0, (long)NX, -1);
    printf("PROF14 b=%llu s=%d B=%llu prime=%d: closed nodes %ld, time %.1f s; S2 check (|Y|>=2: |X|<=30B) failures %ld, mutant (|X|<=ceil(b^(1/3))) failures %ld\n",
           (unsigned long long)b, s, (unsigned long long)B, prime, nodes, (double)(clock() - t0) / CLOCKS_PER_SEC, s2fail, s2mut);
    int cmax = 0; for (int c = 0; c <= (int)B; c++) if (best1[c]) cmax = c;
    printf("table r: m(r) m(r)*r/(B b^(1/3)) | m1(r) m1(r)*r/(B b^(1/3))\n");
    for (int r = 2; r <= cmax; r++) {
        long m2 = 0, m1 = 0; for (int c = r; c <= cmax; c++) { if (best2[c] > m2) m2 = best2[c]; if (best1[c] > m1) m1 = best1[c]; }
        printf("  r=%d: %ld %.4f | %ld %.4f%s\n", r, m2, (double)m2 * r / (B * cbrtb), m1, (double)m1 * r / (B * cbrtb), (prime && (double)m2 * r > 30.0 * B * cbrtb) ? "  ABOVE 30 B b^(1/3)" : "");
    }
    int rs[] = {2, 3, 4, 5, 6, 8, 10, 12, 16, 20, 24, 32, 48, 64};
    for (unsigned q = 0; q < sizeof rs / sizeof rs[0]; q++) { int r = rs[q]; if (r > cmax) break;
        long m2 = 0; int c2 = 0; long m1 = 0; int c1 = 0;
        for (int c = r; c <= cmax; c++) { if (best2[c] > m2) { m2 = best2[c]; c2 = c; } if (best1[c] > m1) { m1 = best1[c]; c1 = c; } }
        show("TWO-FIBRE", r, m2, c2, m2 ? wx2[c2] : NULL, m2 ? wy2[c2] : NULL);
        show("ANY", r, m1, c1, wx1[c1], wy1[c1]); }
    return 0;
}
