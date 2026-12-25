/* s2.c (referee of W3/C4-M11.md; my own program from the pinned definitions, e = 1, b = p prime: B = p^s, U = pB, N = pB^2,
 * valid x in [B, pB), w(x, y) = floor(n^3/N) mod B, n = xB + y, H(x, y) = (n^3 mod NB - y^3)/B).
 * Usage: s2 p s
 * For EVERY pair of columns y < y' (delta = y' - y, sigma = y + y', v = v_p(delta), q = pB/gcd(3 delta, pB)):
 *  Step 1 from the definitions: on every joint window class (w(., y), w(., y') constant), D(x) = H(x, y') - H(x, y) satisfies
 *    D = g(x) = 3 delta x (Bx + sigma) (mod N) and max D - min D <= 2U - 2 (integers in an open interval of length 2U whose
 *    ends are U apart from integer points; Lemma 0's intervals are [L, L + U - 1]); mutant: max - min <= U - 1.
 *  S2 = the largest number of valid x with g(x) mod N in 2U - 1 cyclically consecutive residues (it bounds |X| for every
 *    rectangle with these two columns, by Step 1), against Theorem S2's first form
 *    (pi^2/(4K)) (N_x + 2(K - 1)(sqrt2 gamma N_x/sqrt q + sqrt(N_x (9 + 6 ln pB)))), K = floor(B/2), and against 30 B.
 *    Mutants: S2 <= N_x/sqrt(q) (main term, constant 1); S2 <= (pi^2/4)(N_x/K + 2 sqrt2 gamma N_x/sqrt q) (no error term).
 *  The true largest |X| of a rectangle with these two columns = the largest joint class.
 * Reported by v: largest S2 / B, largest S2/bound, largest class / B.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 *ka; static int cmpk(const void *a, const void *c) { u64 p = ka[*(const u64 *)a], q = ka[*(const u64 *)c]; return p < q ? -1 : p > q; }
static int cmpu(const void *a, const void *c) { u64 p = *(const u64 *)a, q = *(const u64 *)c; return p < q ? -1 : p > q; }
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 p = atol(argv[1]), s = atol(argv[2]); u64 B = 1; for (u64 i = 0; i < s; i++) B *= p; u64 U = p * B, N = U * B, NB = N * B, nx = U - B;
    u64 *W = malloc(sizeof(u64) * nx * B); i128 *H = malloc(sizeof(i128) * nx * B);
    for (u64 i = 0; i < nx; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; u128 c = n * n % NB * n % NB; W[i * B + y] = (u64)(n * n * n / N % B); H[i * B + y] = ((i128)c - (i128)y * y * y) / (i128)B; }
    double gam = p == 2 ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p); u64 K = B / 2; double Nx = (double)nx; double err = sqrt(Nx * (9 + 6 * log((double)p * B)));
    double maxS[64] = {0}, maxR[64] = {0}, maxC[64] = {0}; long cnt[64] = {0}; long fail = 0, fail30 = 0, m1 = 0, m2 = 0, st1 = 0, st1m = 0, pairs = 0;
    double bestS = 0, bestR = 0; long bestC = 0; u64 bY = 0, bY2 = 0, cY = 0, cY2 = 0;
    u64 *r = malloc(sizeof(u64) * nx * 2), *ord = malloc(sizeof(u64) * nx); ka = malloc(sizeof(u64) * nx);
    for (u64 y = 0; y < B; y++) for (u64 y2 = y + 1; y2 < B; y2++) {
        u64 dl = y2 - y, sg = y + y2; u64 v = 0; { u64 t = dl; while (t % p == 0) { t /= p; v++; } }
        u64 q = U / gcdu((3 * dl) % U == 0 ? U : (3 * dl) % U, U); pairs++;
        for (u64 i = 0; i < nx; i++) { u64 x = B + i; r[i] = (u64)((u128)3 * dl % N * x % N * ((u128)B * x + sg) % N); }
        /* Step 1 on every joint class */
        for (u64 i = 0; i < nx; i++) { ka[i] = W[i * B + y] * B + W[i * B + y2]; ord[i] = i; }
        qsort(ord, nx, sizeof(u64), cmpk); long big = 0;
        for (u64 a = 0; a < nx;) { u64 e = a; while (e < nx && ka[ord[e]] == ka[ord[a]]) e++;
            if ((long)(e - a) > big) big = e - a;
            if (e - a >= 2) { i128 mn = 0, mx = 0; for (u64 k = a; k < e; k++) { u64 i = ord[k]; i128 D = H[i * B + y2] - H[i * B + y];
                    i128 dd = (D - (i128)r[i]) % (i128)N; if (dd) st1++; if (k == a || D < mn) mn = D; if (k == a || D > mx) mx = D; }
                if (mx - mn > (i128)(2 * U - 2)) st1++; if (mx - mn > (i128)(U - 1)) st1m++; }
            a = e; }
        /* S2 */
        qsort(r, nx, sizeof(u64), cmpu); for (u64 i = 0; i < nx; i++) r[nx + i] = r[i] + N;
        long S = 0; u64 qq = 0; for (u64 i = 0; i < nx; i++) { if (qq < i) qq = i; while (qq < 2 * nx && r[qq] <= r[i] + 2 * U - 2) qq++; if ((long)(qq - i) > S) S = qq - i; }
        double bound = M_PI * M_PI / (4.0 * K) * (Nx + 2.0 * (K - 1) * (sqrt(2.0) * gam * Nx / sqrt((double)q) + err));
        double mainonly = M_PI * M_PI / 4.0 * (Nx / K + 2 * sqrt(2.0) * gam * Nx / sqrt((double)q));
        if (S > bound) fail++; if (S > 30.0 * B) fail30++; if (S > Nx / sqrt((double)q)) m1++; if (S > mainonly) m2++;
        cnt[v]++; if (S / (double)B > maxS[v]) maxS[v] = S / (double)B; if (S / bound > maxR[v]) maxR[v] = S / bound; if (big / (double)B > maxC[v]) maxC[v] = big / (double)B;
        if (S > bestS) { bestS = S; bY = y; bY2 = y2; } if (S / bound > bestR) bestR = S / bound; if (big > bestC) { bestC = big; cY = y; cY2 = y2; }
    }
    printf("S2 p=%lu s=%lu: pairs %ld; Theorem S2 failures %ld, S2 > 30 b^s: %ld; Step 1 (D = g mod N, spread <= 2U-2 on every joint class) failures %ld, mutant spread <= U-1 fails %ld; mutant S2 <= N_x/sqrt q fails %ld; mutant without error term fails %ld\n",
           (unsigned long)p, (unsigned long)s, pairs, fail, fail30, st1, st1m, m1, m2);
    printf("  largest S2 = %.0f = %.4f b^s (y = %lu, %lu); largest S2/bound %.4f; true largest two-column class %ld = %.4f b^s (y = %lu, %lu)\n", bestS, bestS / B, (unsigned long)bY, (unsigned long)bY2, bestR, bestC, bestC / (double)B, (unsigned long)cY, (unsigned long)cY2);
    printf("  by v:"); for (int v = 0; v < 64; v++) if (cnt[v]) printf(" v=%d: S2 %.4f b^s, S2/bound %.4f, class %.4f b^s;", v, maxS[v], maxR[v], maxC[v]); printf("\n");
    return 0;
}
