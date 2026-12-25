/* s2f.c (referee of W3/C4-M14.md; my own program from the pinned definition, e = 1, b = p prime unless noted).
 * Usage: s2f p s G
 *  (S2) for every pair of columns y < y' (delta, v = v_p(delta), q = pB/gcd(3 delta, pB)): the largest joint window class
 *       (any fibres) and the largest one meeting two fibres, against Theorem S2's second form
 *       (pi^2/4)(A0 + 2 sqrt2 gamma_p N_x/sqrt q), A0 = N_x/K + 2 sqrt(N_x (9 + 6 ln pB)), K = floor(B/2).
 *       Largest ratio by v.  Mutant: |X| <= N_x/(2 sqrt q) (main term with constant 1/2, no error terms).
 *       Also the hypothesis of Proposition I, |X| >= (pi^2/2) A0: how many classes meet it.
 *  (A1) every x and every h with b/4 <= h^2 <= 4b: common columns of x, x+h, x+2h against the piecewise bound
 *       (floor(6t + (4 - 6t)/B) + 1) ceil(4/(3t)), t = h^2/b, and 24.  Mutant: |Y'| <= 0.
 *  (A2) every triple with gaps g1, g2 <= G: |Y'| against 4P + 3 Pi P/b + (1 + 2P/B)(1 + 4b/(3 Pi)) (P = (g1+g2)/h, Pi = g1 g2).
 *       Mutant: the lattice term 3 Pi P/b and the 4P term dropped, (1 + 2P/B)(1 + 4b/(3 Pi)).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef uint32_t u32;
static u64 p, s, B, N, nx; static u32 *W, *kap;
static long gcdl(long a, long c) { while (c) { long t = a % c; a = c; c = t; } return a; }
static int cmpu(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c; return x < y ? -1 : x > y; }
int main(int argc, char **argv) {
    p = atol(argv[1]); s = atol(argv[2]); long G = atol(argv[3]); B = 1; for (u64 i = 0; i < s; i++) B *= p; N = p * B * B; nx = p * B - B;
    W = malloc(sizeof(u32) * nx * B); kap = malloc(sizeof(u32) * nx);
    for (u64 i = 0; i < nx; i++) { u64 x = B + i; kap[i] = (u32)((u128)x * x % p * x % p); for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[i * B + y] = (u32)(n * n * n / N % B); } }
    double Nx = nx, K = B / 2, gam = p == 2 ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p), A0 = Nx / K + 2 * sqrt(Nx * (9 + 6 * log((double)p * B)));
    double rv[64] = {0}, rv2[64] = {0}; long cv[64] = {0}, big[64] = {0}; long fail = 0, mut = 0, hypI = 0, pairs = 0;
    u64 *key = malloc(sizeof(u64) * nx);
    for (u64 y = 0; y < B; y++) for (u64 y2 = y + 1; y2 < B; y2++) { u64 dl = y2 - y; int v = 0; { u64 t = dl; while (t % p == 0) { t /= p; v++; } }
        u64 g = gcdl((long)((3 * dl) % (p * B)), (long)(p * B)); if ((3 * dl) % (p * B) == 0) g = p * B; double q = (double)(p * B / g);
        for (u64 i = 0; i < nx; i++) key[i] = ((u64)W[i * B + y] * B + W[i * B + y2]) * nx + i;
        qsort(key, nx, sizeof(u64), cmpu); long best = 0, best2 = 0;
        for (u64 a = 0; a < nx;) { u64 e = a; while (e < nx && key[e] / nx == key[a] / nx) e++; long n = e - a; if (n > best) best = n;
            if (n > best2) { u32 k0 = kap[key[a] % nx]; for (u64 r = a + 1; r < e; r++) if (kap[key[r] % nx] != k0) { best2 = n; break; } }
            a = e; }
        double bd = M_PI * M_PI / 4 * (A0 + 2 * sqrt(2.0) * gam * Nx / sqrt(q)); pairs++;
        if (best > bd) fail++; if (best > Nx / (2 * sqrt(q))) mut++; if (best >= M_PI * M_PI / 2 * A0) hypI++;
        cv[v]++; if (best / bd > rv[v]) { rv[v] = best / bd; big[v] = best; } if (best2 / bd > rv2[v]) rv2[v] = best2 / bd; }
    printf("S2F p=%lu s=%lu: column pairs %ld; second form failures %ld; mutant N_x/(2 sqrt q) fails %ld; classes meeting Proposition I's hypothesis |X| >= (pi^2/2)A0 = %.1f: %ld; by v:", (unsigned long)p, (unsigned long)s, pairs, fail, mut, M_PI * M_PI / 2 * A0, hypI);
    for (int v = 0; v < 64; v++) if (cv[v]) printf(" v=%d: largest class/bound %.4f (class %ld), two-fibre %.4f;", v, rv[v], big[v], rv2[v]); printf("\n");
    /* A1 */
    long a1c = 0, a1f = 0, a1f24 = 0, a1m = 0, a1max = 0; double cb = (double)p;
    for (long h = 1; 2 * h < (long)nx; h++) { double t = (double)h * h / cb; if (t < 0.25 || t > 4) continue;
        double bnd = (floor(6 * t + (4 - 6 * t) / B) + 1) * ceil(4 / (3 * t) - 1e-12);
        for (u64 i = 0; i + 2 * h < nx; i++) { long ny = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[(i + h) * B + y] && W[(i + h) * B + y] == W[(i + 2 * h) * B + y]) ny++;
            a1c++; if (ny > bnd + 1e-9) a1f++; if (ny > 24) a1f24++; if (ny > 0) a1m++; if (ny > a1max) a1max = ny; } }
    /* A2 */
    long a2c = 0, a2f = 0, a2m = 0; double a2r = 0;
    for (u64 i = 0; i < nx; i++) for (long g1 = 1; g1 <= G; g1++) for (long g2 = 1; g2 <= G; g2++) { if (i + g1 + g2 >= nx) continue;
        long ny = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[(i + g1) * B + y] && W[(i + g1) * B + y] == W[(i + g1 + g2) * B + y]) ny++;
        long h = gcdl(g1, g2); double P = (double)(g1 + g2) / h, Pi = (double)g1 * g2; double bnd = 4 * P + 3 * Pi * P / p + (1 + 2 * P / B) * (1 + 4.0 * p / (3 * Pi));
        double mb = (1 + 2 * P / B) * (1 + 4.0 * p / (3 * Pi)); a2c++; if (ny > bnd + 1e-9) a2f++; if (ny > mb + 1e-9) a2m++; if (ny / bnd > a2r) a2r = ny / bnd; }
    printf("  A1: progressions %ld, failures of the piecewise bound %ld, above 24 %ld, largest |Y'| %ld, mutant |Y'| <= 0 fails %ld | A2 (gaps <= %ld): triples %ld, failures %ld, largest ratio %.4f, mutant (lattice and 4P terms dropped) fails %ld\n",
           a1c, a1f, a1f24, a1max, a1m, G, a2c, a2f, a2r, a2m);
    return 0;
}
