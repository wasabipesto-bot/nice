/* tp.c (C4-M7): tests of the run-point count (Lemmas A-D, Theorem RP) on every shape and EVERY c.
   Usage: tp b s e Pmax Hmax [Hmin]       e = 0: g = gcd(3 h^2 al be P, B), shapes with h P < B - B/b;
                                    e = 1: class shapes, g = gcd(3 b h^2 al be P, B), shapes with b h P < bB - B.
   kub formula (both cases): Z(c) = {z in [0, g) : |nu(z)| < V}, nu = centred residue of 3h z(z + c g) mod g^2, V = g^2/(P B).
   Small consecutive triple: S = 3hQ' exactly; runs = maximal blocks of small consecutive triples; r = sqrt(2V/(3h)).
   Checks:  (A) every run gap gcd d_C satisfies d_C^2 < r^2;  (B) the run vertex z* = -lambda/(6h) (exact rational)
            lies in (-r^2/(2 d_C), g + r^2/(2 d_C)) and (lambda - 3hcg) d_C is in g^2 Z;
            (C) at most 3 distinct vertices per (shape, c);  (D) points covered by runs <= 18 r + 18;
            (K) kub(c) <= 23 + (12 h g)^(1/3) + 18 r;  (E0) at e = 0: kub(c) <= 52.7 D;  (P) prime power, e = 1:
            kub(c) <= 23 + 4.17 b^(1/3) D + 39.9 b^(3/4) B^(-1/4) D.
   Mutants: (C) with at most 1 vertex; (D) with run points <= r + 2.
   Reports max number of vertices, max runs, max run points / (r + 1), max kub/D. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static i128 gabs(i128 x) { return x < 0 ? -x : x; }
static i128 gcd128(i128 a, i128 b) { a = gabs(a); b = gabs(b); while (b) { i128 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]), e = atoi(argv[3]), Pmax = atoi(argv[4]); u64 Hmax = atoll(argv[5]); u64 Hmin = argc > 6 ? atoll(argv[6]) : 1;
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 X0 = B / b;
    int pp = 0; { u64 n = b; for (u64 d = 2; d <= n; d++) if (n % d == 0) { while (n % d == 0) n /= d; pp = (n == 1); break; } }
    long sets = 0, fA = 0, fB = 0, fC = 0, fD = 0, fK = 0, fE0 = 0, fP = 0, mC = 0, mD = 0; int maxV = 0, maxR = 0; double maxpts = 0, maxkD = 0;
    i64 *nu = malloc(sizeof(i64) * B); u64 *Z = malloc(sizeof(u64) * B); char *sm = malloc(B);
    i128 vn[64], vd[64];
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue; int M = al > be ? al : be;
        for (u64 h = Hmin; h <= Hmax; h++) {
            if (e == 0 ? !(h * P < B - X0) : !(b * h * P < b * B - B)) break;
            u64 g = gcdu((u64)(((u128)3 * (e ? b : 1) * h * h * al * be * P) % B), B);
            if (g < (u64)P) continue;
            i128 g2 = (i128)g * g; double V = (double)g * g / ((double)P * B), r = sqrt(2 * V / (3.0 * h)), D = (double)h * M;
            for (u64 c = 0; c < g; c++) {
                u64 k = 0;
                for (u64 z = 0; z < g; z++) { i128 a = ((i128)3 * h % g2) * (((i128)z * (z + (i128)c * g)) % g2) % g2; if (a > g2 / 2) a -= g2; if ((double)gabs(a) < V) { nu[k] = (i64)a; Z[k] = z; k++; } }
                sets++;
                double kb = 23 + cbrt(12.0 * h * g) + 18 * r;
                if ((double)k > kb + 1e-9) fK++;
                if (e == 0 && (double)k > 52.7 * D + 1e-9) fE0++;
                if (e == 1 && pp && (double)k > 23 + 4.17 * cbrt((double)b) * D + 39.9 * pow(b, 0.75) * pow(B, -0.25) * D + 1e-9) fP++;
                if (k / D > maxkD) maxkD = k / D;
                if (k < 3) continue;
                for (u64 i = 0; i < k; i++) sm[i] = 0;
                for (u64 i = 0; i + 2 < k; i++) {
                    u64 d1 = Z[i + 1] - Z[i], d2 = Z[i + 2] - Z[i + 1], hz = gcdu(d1, d2), az = d1 / hz, bz = d2 / hz, Pz = az + bz;
                    i128 Qz = (i128)hz * hz * az * bz * Pz, S = (i128)bz * nu[i] - (i128)Pz * nu[i + 1] + (i128)az * nu[i + 2];
                    if (S == 3 * (i128)h * Qz) sm[i] = 1;
                }
                int nv = 0, runs = 0; long pts = 0;
                for (u64 i = 0; i + 2 < k; ) {
                    if (!sm[i]) { i++; continue; }
                    u64 j = i; while (j + 1 + 2 < k && sm[j + 1]) j++;
                    /* run covers points i .. j+2 */
                    runs++; pts += (long)(j + 3 - i);
                    u64 dC = 0; for (u64 t = i; t < j + 2; t++) dC = gcdu(dC, Z[t + 1] - Z[t]);
                    if (!((double)dC * dC < r * r)) fA++;
                    /* lambda = (nu2 - nu1)/(z2 - z1) - 3h(z1 + z2); z* = -lambda/(6h) = (3h(z1+z2)dz - dnu)/(6h dz) */
                    i128 z1 = Z[i], z2 = Z[i + 1], dz = z2 - z1, dnu = (i128)nu[i + 1] - nu[i];
                    i128 num = 3 * (i128)h * (z1 + z2) * dz - dnu, den = 6 * (i128)h * dz; i128 gg = gcd128(num, den); num /= gg; den /= gg;
                    double zs = (double)num / (double)den;
                    if (!(zs > -r * r / (2.0 * dC) - 1e-9 && zs < g + r * r / (2.0 * dC) + 1e-9)) fB++;
                    /* (lambda - 3hcg) dC in g^2 Z: lambda = (dnu - 3h(z1+z2)dz)/dz */
                    i128 lnum = dnu - 3 * (i128)h * (z1 + z2) * dz - 3 * (i128)h * c * g * dz;   /* (lambda - 3hcg) * dz */
                    if (((lnum * (i128)dC) % (dz * g2)) != 0) fB++;
                    int found = 0; for (int t = 0; t < nv; t++) if (vn[t] * den == num * vd[t]) found = 1;
                    if (!found && nv < 64) { vn[nv] = num; vd[nv] = den; nv++; }
                    i = j + 1;
                }
                if (nv > 3) fC++; if (nv > 1) mC++;
                if ((double)pts > 18 * r + 18 + 1e-9) fD++; if ((double)pts > r + 2) mD++;
                if (nv > maxV) maxV = nv; if (runs > maxR) maxR = runs; if (pts / (r + 1) > maxpts) maxpts = pts / (r + 1);
            }
        }
    }
    printf("b=%llu s=%d e=%d Pmax=%d Hmax=%llu: (shape,c) %ld; failures A %ld B %ld C %ld D %ld K %ld E0 %ld P %ld; mutants C(<=1 vertex) %ld D(<=r+2) %ld; max vertices %d, max runs %d, max runpts/(r+1) %.3f, max kub/D %.3f\n",
           (unsigned long long)b, s, e, Pmax, (unsigned long long)Hmax, sets, fA, fB, fC, fD, fK, fE0, fP, mC, mD, maxV, maxR, maxpts, maxkD);
    return 0;
}
