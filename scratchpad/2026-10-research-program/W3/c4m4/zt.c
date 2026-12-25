/* zt.c (C4-M4): tests of Lemma Z and Theorem Z1, e = 0, any base.  Usage: zt b s Pmax
   For every shape with g >= P (P <= Pmax, every h) and EVERY c in [0, g): Z(c) = {z in [0, g) : |nu(z)| < V},
   nu(z) = centred residue of 3 h z (z + c g) mod g^2, V = g^2/(P B).
   Lemma Z: for consecutive z1 < z2 < z3 in Z(c) (reduced gaps h_z al_z, h_z be_z, P_z, Q_z = h_z^2 al_z be_z P_z),
     S = be_z nu1 - P_z nu2 + al_z nu3 satisfies S == 3 h Q_z (mod g^2) and |S| < 2 P_z V.   Mutant: S == h Q_z.
   Theorem Z1: if 2V <= 3h then no consecutive triple has S = 3 h Q_z exactly ("small"), and |Z(c)| < 5 + (12 h g)^(1/3).
     Mutants: |Z(c)| <= 2 in the regime; no small triple when 2V <= 12h (outside the regime). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]), Pmax = atoi(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 X0 = B / b;
    long shapes = 0, reg = 0, sets = 0, triples = 0, failLZ = 0, mutLZ = 0, failSmall = 0, failZ1 = 0, mutZ1 = 0, mutSmall = 0; double worst = 0;
    i64 *nu = malloc(sizeof(i64) * B); u64 *Z = malloc(sizeof(u64) * B);
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue;
        for (u64 h = 1; h * P < B - X0; h++) {
            u64 g = gcdu((u64)(((u128)3 * h * h * al * be * P) % B), B);
            if (g < (u64)P) continue;
            shapes++;
            i128 g2 = (i128)g * g; double V = (double)g * (double)g / ((double)P * (double)B);
            int inreg = 2 * V <= 3.0 * h; reg += inreg;
            for (u64 c = 0; c < g; c++) {
                u64 k = 0;
                for (u64 z = 0; z < g; z++) {
                    i128 a = ((i128)3 * h % g2) * (((i128)z * (z + (i128)c * g)) % g2) % g2;
                    if (a > g2 / 2) a -= g2;
                    if ((double)(a < 0 ? -a : a) < V) { nu[k] = (i64)a; Z[k] = z; k++; }
                }
                sets++;
                for (u64 i = 0; i + 2 < k; i++) {
                    u64 d1 = Z[i + 1] - Z[i], d2 = Z[i + 2] - Z[i + 1], hz = gcdu(d1, d2), az = d1 / hz, bz = d2 / hz, Pz = az + bz;
                    i128 Qz = (i128)hz * hz * az * bz * Pz;
                    i128 S = (i128)bz * nu[i] - (i128)Pz * nu[i + 1] + (i128)az * nu[i + 2];
                    triples++;
                    i128 r = ((S - 3 * (i128)h * Qz) % g2 + g2) % g2;
                    if (r != 0 || !((double)(S < 0 ? -S : S) < 2.0 * Pz * V)) failLZ++;
                    if (((S - (i128)h * Qz) % g2 + g2) % g2 != 0) mutLZ++;
                    if (inreg && S == 3 * (i128)h * Qz) failSmall++;
                    if (!inreg && 2 * V <= 12.0 * h && S == 3 * (i128)h * Qz) mutSmall++;
                }
                if (inreg) {
                    double bnd = 5 + cbrt(12.0 * h * g);
                    if (!((double)k < bnd)) failZ1++;
                    if (k > 2) mutZ1++;
                    if (k / bnd > worst) worst = k / bnd;
                }
            }
        }
    }
    printf("b=%llu s=%d Pmax=%d: shapes(g>=P) %ld (in regime 2V<=3h: %ld), (shape,c) pairs %ld, consecutive z-triples %ld; Lemma Z failures %ld (mutant 'h Q' fails %ld); Z1: small triples in regime %ld (mutant regime 2V<=12h: %ld), |Z| bound failures %ld, mutant |Z|<=2 fails %ld, max |Z|/bound %.4f\n",
           (unsigned long long)b, s, Pmax, shapes, reg, sets, triples, failLZ, mutLZ, failSmall, mutSmall, failZ1, mutZ1, worst);
    return 0;
}
