/* Lemma Z, Theorem Z1 of W3/C4-M4.md (my own program).  Usage: zt2 b s Pmax gmax   (e = 0, B = b^s, any base)
 * For every shape (h, al, be), gcd(al, be) = 1, P = al + be <= Pmax, h P < B - B/b, g = gcd(3h^2 al be P, B), P <= g <= gmax,
 * and EVERY c in [0, g): Z(c) = {z in [0, g) : |nu(z)| < V}, nu = centred residue of 3 h z (z + c g) mod g^2, V = g^2/(P B).
 * Lemma Z on EVERY triple z1 < z2 < z3 of Z(c): S = be' nu1 - P' nu2 + al' nu3 = 3 h Q' (mod g^2), |S| < 2 P' V,
 *   j = (3hQ' - S)/g^2 >= 0.  Theorem Z1 (2V <= 3h): every CONSECUTIVE triple has j >= 1, and |Z(c)| < 5 + (12 h g)^(1/3),
 *   and 5 + (12hg)^(1/3) <= 9.17 D.  Mutants: S = h Q' (mod g^2); j >= 1 also in the range 2V <= 12h;
 *   |Z(c)| < 3 + (12hg)^(1/3)/2 in the range. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); int Pmax = atoi(argv[3]); u64 gmax = atoll(argv[4]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    long shapes = 0, inZ1 = 0, trip = 0, fZc = 0, fZb = 0, fZj = 0, mZ = 0, fj1 = 0, mj12 = 0, fsize = 0, fD = 0, msize = 0, skipped = 0;
    double worst = 0;
    i128 *nu = malloc(sizeof(i128) * (gmax + 1)); long *Zs = malloc(sizeof(long) * (gmax + 1));
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue;
        for (u64 h = 1; h * P < B - B / b; h++) {
            u64 g = gcdu((u64)(((u128)3 * h * h % B) * ((u64)al * be * P % B) % B), B); if (g == 0) g = B;
            if (g < (u64)P) continue;
            if (g > gmax) { skipped++; continue; }
            shapes++;
            i128 g2 = (i128)g * g; double V = (double)g2 / ((double)P * B);
            int z1 = (2 * V <= 3.0 * h), z12 = (2 * V <= 12.0 * h);
            if (z1) inZ1++;
            double bound = 5 + cbrt(12.0 * h * g); u64 D = h * (al > be ? al : be);
            if (z1 && bound > 9.17 * D + 1e-9) fD++;
            for (u64 c = 0; c < g; c++) {
                long k = 0;
                for (u64 z = 0; z < g; z++) {
                    i128 v = ((i128)3 * h % g2) * (((i128)z * ((i128)z + (i128)c * g)) % g2) % g2;
                    if (v > g2 / 2) v -= g2;
                    i128 av = v < 0 ? -v : v;
                    if ((double)av < V) { nu[k] = v; Zs[k] = z; k++; }
                }
                if (z1) { if (!(k < bound)) fsize++; if (!(k < 3 + cbrt(12.0 * h * g) / 2)) msize++; double r = k / bound; if (r > worst) worst = r; }
                for (long a = 0; a < k; a++) for (long bb = a + 1; bb < k; bb++) for (long cc = bb + 1; cc < k; cc++) {
                    long d1 = Zs[bb] - Zs[a], d2 = Zs[cc] - Zs[bb]; long hp = (long)gcdu(d1, d2); long ap = d1 / hp, bp = d2 / hp, Pp = ap + bp;
                    i128 Qp = (i128)hp * hp * ap * bp * Pp;
                    i128 S = (i128)bp * nu[a] - (i128)Pp * nu[bb] + (i128)ap * nu[cc];
                    trip++;
                    i128 r = (S - 3 * (i128)h * Qp) % g2; if (r) fZc++;
                    if ((((S - (i128)h * Qp) % g2) != 0)) mZ++;
                    i128 aS = S < 0 ? -S : S; if (!((double)aS < 2.0 * Pp * V)) fZb++;
                    i128 j = (3 * (i128)h * Qp - S) / g2; if (j < 0) fZj++;
                    if (cc == bb + 1 && bb == a + 1) { if (z1 && j < 1) fj1++; if (!z1 && z12 && j < 1) mj12++; }
                }
            }
        }
    }
    printf("b=%llu s=%d B=%llu Pmax=%d: shapes g>=P %ld (skipped g>%llu: %ld), in Z1's range %ld; triples of Z(c) %ld\n",
           (unsigned long long)b, s, (unsigned long long)B, Pmax, shapes, (unsigned long long)gmax, skipped, inZ1, trip);
    printf("  Lemma Z: congruence failures %ld, bound failures %ld, j<0 %ld | mutant S = hQ' fails %ld\n", fZc, fZb, fZj, mZ);
    printf("  Z1: consecutive triples with j=0 in range %ld, |Z(c)| >= 5+(12hg)^(1/3) %ld, bound > 9.17 D %ld, largest |Z|/bound %.3f | mutants: j=0 triples in 2V<=12h (outside Z1) %ld; |Z| < 3+(12hg)^(1/3)/2 fails %ld\n",
           fj1, fsize, fD, worst, mj12, msize);
    return 0;
}
