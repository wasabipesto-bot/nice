/* esq.c -- kill test K6: the exact square-progression discrepancy of PROOF.md Lemma 6,
 *   E_sq(M, r) = sum_{j != 0 mod M} V(j) P_rel(r j),  V(j) = |sum_{(u,v) in B_a} e(jv/M)|^2 / B^2,
 *   P_rel(z) = (sin(pi N z/M) / (N sin(pi z/M)))^2,
 * with the theorem's parameters U = ceil(39M/100), a = floor((3U - M - 30)/36), N = floor((U-3)/2), for every root r
 * of r^3 = 3 (mod M) (r = 3x'^2 for the class digits).  Also the part |j| <= 500 and the maximum of V over |j| > 500.
 * Long double; the hexagon sum in closed form (validated against brute force in check.py, section F).
 * Usage: esq < list_of_M   ->  "Q M r a N E_sq E_small Vmax_large" */
#include <math.h>
#include "k3.h"
typedef long double LD;
static const LD PI = 3.141592653589793238462643383279502884L;
/* returns |S(j)|^2, S(j) = sum over the hexagon of e(j v / M), t = +1 (t = -1 has the same v-marginal) */
static LD hexS2(u64 j, u64 M, u64 a) {
    LD th = (LD)j / (LD)M;
    #define EX(x) (cosl(2*PI*(x)) ), (sinl(2*PI*(x)))
    LD c1 = cosl(2*PI*th*(3*a+1)), s1 = sinl(2*PI*th*(3*a+1));
    LD c2 = cosl(-2*PI*th*3*a),    s2 = sinl(-2*PI*th*3*a);
    /* G(phi, n) = (e(phi n) - 1)/(e(phi) - 1) */
    LD ph = 3*th, n = (LD)(a+1);
    LD denr = cosl(2*PI*ph) - 1, deni = sinl(2*PI*ph);
    LD numr = cosl(2*PI*ph*n) - 1, numi = sinl(2*PI*ph*n);
    LD dd = denr*denr + deni*deni;
    LD Gpr = (numr*denr + numi*deni)/dd, Gpi = (numi*denr - numr*deni)/dd;   /* G(3th, a+1) */
    /* G(-3th, a+1) = conj(G(3th, a+1)) */
    LD Gmr = Gpr, Gmi = -Gpi;
    /* T = e1 (Gm + a) - e2 ((a+1) + Gp - 1) = e1 (Gm + a) - e2 (a + Gp) */
    LD Ar = Gmr + a, Ai = Gmi, Br = a + Gpr, Bi = Gpi;
    LD Tr = c1*Ar - s1*Ai - (c2*Br - s2*Bi);
    LD Ti = c1*Ai + s1*Ar - (c2*Bi + s2*Br);
    LD er = cosl(2*PI*th) - 1, ei = sinl(2*PI*th);
    return (Tr*Tr + Ti*Ti) / (er*er + ei*ei);
}
int main(void) {
    unsigned long long Mi;
    while (scanf("%llu", &Mi) == 1) {
        u64 M = Mi, xp[6]; int tt[6];
        int nd = class_digits(M, xp, tt);
        u64 U = (39 * M + 99) / 100, a = (3 * U - M - 30) / 36, N = (U - 3) / 2;
        LD B = 9.0L * a * a + 5.0L * a + 1;
        u64 done[3]; int nr = 0;
        for (int i = 0; i < nd; i++) {
            u64 r = mulmod(3, mulmod(xp[i], xp[i], M), M);
            int seen = 0; for (int k = 0; k < nr; k++) if (done[k] == r) seen = 1;
            if (seen) continue; done[nr++] = r;
            if (mulmod(mulmod(r, r, M), r, M) != 3 % M) { fprintf(stderr, "r^3 != 3\n"); return 1; }
            LD E = 0, Es = 0, Vmax = 0;
            for (u64 j = 1; j < M; j++) {
                u64 jc = j <= M / 2 ? j : M - j;     /* |j| centered */
                LD V = hexS2(j, M, a) / (B * B);
                u64 z = mulmod(r, j, M);
                LD sz = sinl(PI * (LD)z / (LD)M);
                LD sn = sinl(PI * (LD)N * (LD)z / (LD)M);
                LD P = (sn * sn) / ((LD)N * N * sz * sz);
                E += V * P;
                if (jc <= 500) Es += V * P; else if (V > Vmax) Vmax = V;
            }
            printf("Q %llu %llu %llu %llu %.9Lf %.9Lf %.9Lf\n", (unsigned long long)M, (unsigned long long)r,
                   (unsigned long long)a, (unsigned long long)N, E, Es, Vmax);
            fflush(stdout);
        }
    }
    return 0;
}
