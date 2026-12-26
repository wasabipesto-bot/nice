/* t17.c (C4-M17): tests at composite (and prime-power) bases, e = 1, from the pinned definition
   (B = b^s, N = bB^2, prefixes x in [B, bB), Nx = (b-1)B, columns y in [0, B), window floor((xB + y)^3/N) mod B).
   Part S (every pair of columns y < y', delta = y' - y): the largest joint window class against Theorem S2'' (rho = 1/4):
     3.085 gamma*_b Nx/sqrt(q) + 24.36 sqrt(g_b) b/(b-1) sqrt(bB) + 6.169 b,  q = bB/gcd(3 delta, bB),
     gamma*_b = (sqrt2 if 2 | b) prod_{p | b} (1 + p^(-1/2)), g_b = 2 if b even else 1.
     Mutants: (M1) the main term alone; (M2) Nx/(2 sqrt q).
   Part G (every closed (W*) rectangle X x Y, |X| >= 2, |Y| >= 2, enumerated as in prof14 of C4-M14): with
     gcd_b(n) := prod_{p | b} p^(v_p(n)), Gmin := min over pairs of gcd_b(delta), Gall := gcd_b(gcd of all differences).
     Claim (C4-M17 §3, the graph lemma) for b with at most two distinct prime factors: Gmin = Gall. Reports the count of
     rectangles with Gmin > Gall, the largest Gmin/Gall and a witness (columns, |X|), and the largest |X| among them.
     Mutant: the same claim with the minimum over CONSECUTIVE pairs only in place of all pairs (must differ somewhere).
   Usage: t17 b s [G]   (G = 0: Part S only; 1: both; 2: Part G only) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 b, B, NX; static int NW; static uint32_t *W; static int np; static u64 pr[8];
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static u64 gb(u64 n) { u64 r = 1; for (int i = 0; i < np; i++) while (n % pr[i] == 0) { n /= pr[i]; r *= pr[i]; } return r; }
static u64 *keyg; static int cmpk(const void *a, const void *c) { u64 x = keyg[*(const u64 *)a], y = keyg[*(const u64 *)c]; return x < y ? -1 : x > y; }
static int cmpu(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c; return x < y ? -1 : x > y; }
#define GET(m, y) (((m)[(y) >> 6] >> ((y) & 63)) & 1)
#define SET(m, y) ((m)[(y) >> 6] |= (1ULL << ((y) & 63)))
static long nodes = 0, viol = 0, mutd = 0, rects = 0; static double vr = 0; static u64 vx = 0, vbig = 0, vy[16]; static int vny = 0;
static u64 *ys;
static void check(const u64 *Y, long n) {
    int c = 0; for (u64 y = 0; y < B; y++) if (GET(Y, y)) ys[c++] = y;
    if (c < 2) return; rects++;
    u64 gall = 0; for (int i = 1; i < c; i++) gall = gcdu(gall, ys[i] - ys[0]); gall = gb(gall);
    u64 gmin = ~0ULL, gcons = ~0ULL;
    for (int i = 0; i < c; i++) for (int j = i + 1; j < c; j++) { u64 g = gb(ys[j] - ys[i]); if (g < gmin) gmin = g; if (j == i + 1 && g < gcons) gcons = g; }
    if (gcons != gall) mutd++;
    if (gmin > gall) { viol++; if ((u64)n > vbig) vbig = n; double r = (double)gmin / gall; if (r > vr || (r == vr && (u64)n > vx)) { vr = r; vx = n; vny = c < 16 ? c : 16; for (int i = 0; i < vny; i++) vy[i] = ys[i]; } }
}
static void dfs(const u64 *Y, const u64 *X, long n, long e) {
    nodes++;
    if (e >= 0) check(Y, n);
    if (n < 3 && e >= 0) return;
    u64 *keys = malloc(8 * n), *Xc = malloc(8 * n), *Y2 = malloc(8 * NW);
    for (long y = e + 1; y < (long)B; y++) {
        if (GET(Y, y)) continue;
        for (long i = 0; i < n; i++) keys[i] = ((u64)W[X[i] * B + y] << 32) | X[i];
        qsort(keys, n, 8, cmpu);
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
int main(int argc, char **argv) {
    b = atoll(argv[1]); int s = atoi(argv[2]); int mode = argc > 3 ? atoi(argv[3]) : 1;
    B = 1; for (int i = 0; i < s; i++) B *= b; u64 N = b * B * B, PW = N * B; NX = b * B - B; NW = (int)((B + 63) / 64);
    { u64 t = b; for (u64 d = 2; d <= t; d++) if (t % d == 0) { pr[np++] = d; while (t % d == 0) t /= d; } }
    double gam = 1; for (int i = 0; i < np; i++) gam *= 1 + 1 / sqrt((double)pr[i]); if (b % 2 == 0) gam *= sqrt(2.0);
    double g = (b % 2 == 0) ? 2 : 1;
    W = malloc(4 * NX * B);
    for (u64 i = 0; i < NX; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); }
    printf("T17 b=%llu s=%d B=%llu primes=%d gamma*=%.4f\n", (unsigned long long)b, s, (unsigned long long)B, np, gam);
    if (mode <= 1) {
        u64 *ord = malloc(8 * NX); keyg = malloc(8 * NX);
        long pairs = 0, f = 0, m1 = 0, m2 = 0; double r = 0; u64 ry = 0, rd = 0, rc = 0;
        for (u64 y = 0; y < B; y++) for (u64 y2 = y + 1; y2 < B; y2++) {
            for (u64 i = 0; i < NX; i++) { keyg[i] = (u64)W[i * B + y] * B + W[i * B + y2]; ord[i] = i; }
            qsort(ord, NX, 8, cmpk); u64 mx = 0;
            for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && keyg[ord[j]] == keyg[ord[i]]) j++; if (j - i > mx) mx = j - i; i = j; }
            u64 d = y2 - y, q = b * B / gcdu(3 * d, b * B);
            double main1 = 3.085 * gam * NX / sqrt((double)q), bound = main1 + 24.36 * sqrt(g) * b / (b - 1.0) * sqrt((double)b * B) + 6.169 * b;
            pairs++; if (mx > bound) f++; if (mx > main1) m1++; if (mx > NX / (2 * sqrt((double)q))) m2++;
            if (mx / bound > r) { r = mx / bound; ry = y; rd = d; rc = mx; }
        }
        printf("  S2'': column pairs %ld, failures %ld, largest class/bound %.4f (y=%llu delta=%llu class %llu); mutant M1 (main term alone) failures %ld, M2 (Nx/(2 sqrt q)) failures %ld\n",
               pairs, f, r, (unsigned long long)ry, (unsigned long long)rd, (unsigned long long)rc, m1, m2);
        free(ord); free(keyg);
    }
    if (mode >= 1) {
        ys = malloc(8 * B);
        u64 *Y0 = calloc(NW, 8), *X0 = malloc(8 * NX); for (u64 i = 0; i < NX; i++) X0[i] = i;
        dfs(Y0, X0, (long)NX, -1);
        printf("  graph lemma: closed rectangles with |Y|>=2: %ld (nodes %ld); Gmin > Gall in %ld (largest ratio %.0f, at |X| = %llu, columns:",
               rects, nodes, viol, vr, (unsigned long long)vx);
        for (int i = 0; i < vny; i++) printf(" %llu", (unsigned long long)vy[i]);
        printf("); largest |X| with Gmin > Gall: %llu; mutant (consecutive pairs only) differs in %ld\n", (unsigned long long)vbig, mutd);
    }
    return 0;
}
