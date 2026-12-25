/* rc.c (C4-M6): runs of small z-triples in Z(c), e = 1 class shapes (the kub of Lemma Kc of W3/C4-M5.md).
   Usage: rc b s Pmax Hmax
   For every class shape (h <= Hmax, gcd(al, be) = 1, P = al + be <= Pmax) with g = gcd(3 b h^2 al be P, B) >= P and
   EVERY c in [0, g): Z(c) = {z in [0, g) : |nu(z)| < V}, nu = centred residue of 3 h z (z + c g) mod g^2, V = g^2/(P B).
   Consecutive triples of Z(c) (sorted): "small" if S = 3 h Q exactly (j = 0 in Lemma Z of W3/C4-M4.md), else "big".
   Runs = maximal blocks of consecutive small triples.  Checks (Proposition RN): #isolated <= #big + 2; every run has at
   most 2 sqrt(2V/(3h)) + 2 points; #big <= 3 + (12 h g)^(1/3); kub <= #isolated + sum of run sizes.  Mutant: run size
   <= sqrt(2V/(3h)) + 1.  Reports the largest number R of runs (with >= 1 small triple) over all shapes and c. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]), Pmax = atoi(argv[3]); u64 Hmax = atoll(argv[4]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, X0 = U / b;
    long sets = 0, fIso = 0, fRun = 0, fBig = 0, mRun = 0; int Rmax = 0; u64 Rh = 0; int Ral = 0, Rbe = 0; u64 Rc = 0;
    double maxrun = 0;
    i64 *nu = malloc(sizeof(i64) * B); u64 *Z = malloc(sizeof(u64) * B);
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue;
        for (u64 h = 1; h <= Hmax && X0 + b * h * P < U; h++) {
            u64 g = gcdu((u64)(((u128)3 * b * h * h * al * be * P) % B), B);
            if (g < (u64)P) continue;
            i128 g2 = (i128)g * g; double V = (double)g * g / ((double)P * B);
            double runcap = 2 * sqrt(2 * V / (3.0 * h)) + 2, runmut = sqrt(2 * V / (3.0 * h)) + 1, bigcap = 3 + cbrt(12.0 * h * g);
            for (u64 c = 0; c < g; c++) {
                u64 k = 0;
                for (u64 z = 0; z < g; z++) {
                    i128 a = ((i128)3 * h % g2) * (((i128)z * (z + (i128)c * g)) % g2) % g2; if (a > g2 / 2) a -= g2;
                    if ((double)(a < 0 ? -a : a) < V) { nu[k] = (i64)a; Z[k] = z; k++; }
                }
                sets++;
                if (k < 3) continue;
                int big = 0, runs = 0, iso = 0; long covered = 0, inrun = 0; int cur = -1; u64 runstart = 0;
                char *small = calloc(k, 1);
                for (u64 i = 0; i + 2 < k; i++) {
                    u64 d1 = Z[i + 1] - Z[i], d2 = Z[i + 2] - Z[i + 1], hz = gcdu(d1, d2), az = d1 / hz, bz = d2 / hz, Pz = az + bz;
                    i128 Qz = (i128)hz * hz * az * bz * Pz;
                    i128 S = (i128)bz * nu[i] - (i128)Pz * nu[i + 1] + (i128)az * nu[i + 2];
                    if (S == 3 * (i128)h * Qz) small[i] = 1; else big++;
                }
                /* runs: maximal blocks of consecutive small triples; size = (#triples) + 2 points */
                for (u64 i = 0; i + 2 < k; i++) {
                    if (small[i] && (i == 0 || !small[i - 1])) { runs++; runstart = i; }
                    if (small[i] && (i + 3 >= k || !small[i + 1])) { double sz = (double)(i - runstart + 3); if (sz > runcap) fRun++; if (sz > runmut) mRun++; if (sz > maxrun) maxrun = sz; inrun += (long)sz; }
                }
                for (u64 j = 0; j < k; j++) {   /* isolated: covered by no small triple */
                    int cov = 0; for (int t = 0; t < 3; t++) { i64 i = (i64)j - t; if (i >= 0 && i + 2 < (i64)k && small[i]) cov = 1; }
                    if (!cov) iso++;
                }
                if (iso > big + 2) fIso++;
                if (big > bigcap + 1e-9) fBig++;
                if ((long)k > iso + inrun) fIso++;
                if (runs > Rmax) { Rmax = runs; Rh = h; Ral = al; Rbe = be; Rc = c; }
                free(small); (void)covered; (void)cur;
            }
        }
    }
    printf("b=%llu s=%d e=1 Pmax=%d Hmax=%llu: (shape,c) pairs %ld; failures: isolated/cover %ld, run size %ld, big count %ld; mutant run size fails %ld; largest run %.0f; max number of runs R = %d (h=%llu al=%d be=%d c=%llu)\n",
           (unsigned long long)b, s, Pmax, (unsigned long long)Hmax, sets, fIso, fRun, fBig, mRun, maxrun, Rmax, (unsigned long long)Rh, Ral, Rbe, (unsigned long long)Rc);
    return 0;
}
