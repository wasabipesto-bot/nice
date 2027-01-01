/* t2_mass.c -- S2L-A2 test (ii): exact full-word l1 masses of the test's and the model's transforms.
 * One word of L digits in base b, D = b^L. Test word Phi(X) = prod_i f_i(dig_i X), transform by the product formula
 * (Lemma 1): hatPhi(k) = prod_i phi_(f_i)(b^i k / D), phi_f(x) = b^-1 sum_z f(z) e(-x z).
 * Model word Psi(X) = (guard masks, positions i < G and i >= G + W)(X) * (P_Theta M)(core X), W = L - 2G:
 * hatPsi(k) = prod_(guard i) phi_(f_i)(b^i k/D) * (P_Theta M)~(b^G k/D),
 * (P_Theta M)~(x) = sum_(theta in Theta) M~(theta) kap(theta - x), kap(y) = b^-W sum_(z<b^W) e(y z) (closed form),
 * M~(theta) = b^-W sum_(z<b^W) M(z) e(-theta z) (direct sum).
 * Claims tested: (c1) sum_k |hatPhi(k)| <= (4 + ln b)^(L - r) b^r, r = number of non-phased positions;
 * (c2) sum_k |hatPsi(k)| <= sum_theta |M~(theta)| * (4 + ln b)^(L - r_g) b^(r_g) <= |Theta| (same), r_g = non-phased
 * guard positions. Failure: any ratio above 1.
 * Usage: t2_mass b L G H seed
 */
#include <stdio.h>
#include <stdlib.h>
#include <complex.h>
#include <math.h>
#include <string.h>
typedef double complex cplx;
static const double TWOPI = 6.283185307179586476925286766559;
static cplx ee(double x) { return cexp(I * TWOPI * x); }
static long gcdl(long a, long b) { while (b) { long t = a % b; a = b; b = t; } return a; }
static unsigned long long rng = 88172645463325252ULL;
static double urand(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return (rng >> 11) * (1.0 / 9007199254740992.0); }
int b, L, G, H, W;
static cplx phi(cplx *f, double x) { cplx a = 0; for (int z = 0; z < b; z++) a += f[z] * ee(-x * z); return a / b; }
/* atom tables: atom[i][m] = phi_(f_i)(m / b^(L-i)), m < b^(L-i) */
int main(int argc, char **argv) {
    b = atoi(argv[1]); L = atoi(argv[2]); G = atoi(argv[3]); H = atoi(argv[4]); rng += atol(argv[5]);
    W = L - 2 * G; long D = 1; for (int i = 0; i < L; i++) D *= b;
    double lnb = log((double)b);
    double th[4096]; int nth = 0;
    for (int q = 1; q <= H; q++) { if (gcdl(q, b) != 1) continue; for (int u = 0; u < q; u++) if (gcdl(u, q) == 1) th[nth++] = (double)u / q; }
    printf("# t2_mass b=%d L=%d G=%d W=%d H=%d |Theta|=%d D=%ld; 4+ln b = %.4f\n", b, L, G, W, H, nth, D, 4 + lnb);
    /* families of words: 0 chi = 1 (beta 0); 1 beta = 1/(2b); 2 beta random; 3 beta worst found by scanning sigma;
       4 per-position random phased; 5 beta=1/(2b) with 2 chirp positions e(z^2/2b) in the guard; 6 two positions
       (1+i(-1)^z)/sqrt2 in the core; 7 all guard positions random unimodular; 8 all positions chirp (non-phased, r = L) */
    /* scan sigma(beta) on a grid to find the worst beta */
    double bworst = 0, sworst = 0;
    for (int s = 0; s < 400; s++) { double beta = s / (400.0 * b); cplx f[64]; for (int z = 0; z < b; z++) f[z] = ee(beta * z);
        double sig = 0; for (int c = 0; c < b; c++) { double m = 0; for (int u = 0; u <= 40; u++) { double v = cabs(phi(f, (c + u / 40.0) / b)); if (v > m) m = v; } sig += m; }
        if (sig > sworst) { sworst = sig; bworst = beta; } }
    printf("# sigma scan: worst beta = %.5f/b, sigma ~ %.4f (grid sup, <= 4 + ln b = %.4f)\n", bworst * b, sworst, 4 + lnb);
    for (int fam = 0; fam <= 8; fam++) {
        cplx *f = malloc(sizeof(cplx) * L * b); int np[64]; memset(np, 0, sizeof np);
        double beta = (fam == 0) ? 0 : (fam == 1 || fam == 5) ? 0.5 / b : (fam == 3) ? bworst : urand();
        for (int i = 0; i < L; i++) { double bi = (fam == 4) ? urand() : beta, xi = urand();
            for (int z = 0; z < b; z++) f[i * b + z] = ee(xi + bi * z); }
        if (fam == 5) { for (int c = 0; c < 2; c++) { int i = (c == 0) ? 0 : L - 1; np[i] = 1; for (int z = 0; z < b; z++) f[i * b + z] = ee((double)z * z / (2.0 * b)); } }
        if (fam == 6) { for (int c = 0; c < 2 && G + c < G + W; c++) { int i = G + c; np[i] = 1; for (int z = 0; z < b; z++) f[i * b + z] = (1 + I * ((z & 1) ? -1 : 1)) / sqrt(2.0); } }
        if (fam == 7) { for (int i = 0; i < L; i++) if (i < G || i >= G + W) { np[i] = 1; for (int z = 0; z < b; z++) f[i * b + z] = ee(urand()); } }
        if (fam == 8) { for (int i = 0; i < L; i++) { np[i] = 1; for (int z = 0; z < b; z++) f[i * b + z] = ee((double)z * z / (2.0 * b)); } }
        int r = 0, rg = 0; for (int i = 0; i < L; i++) if (np[i]) { r++; if (i < G || i >= G + W) rg++; }
        /* atom tables */
        cplx **atom = malloc(sizeof(cplx *) * L); long *sz = malloc(sizeof(long) * L);
        for (int i = 0; i < L; i++) { long s = 1; for (int u = 0; u < L - i; u++) s *= b; sz[i] = s; atom[i] = malloc(sizeof(cplx) * s);
            for (long m = 0; m < s; m++) atom[i][m] = phi(f + i * b, (double)m / s); }
        double mass = 0; for (long k = 0; k < D; k++) { double v = 1; for (int i = 0; i < L; i++) v *= cabs(atom[i][k % sz[i]]); mass += v; }
        double bnd = pow(4 + lnb, L - r) * pow(b, r);
        /* model */
        long V = 1; for (int i = 0; i < W; i++) V *= b;
        cplx *Mt = malloc(sizeof(cplx) * nth); double sumM = 0;
        for (int a = 0; a < nth; a++) { cplx s = 0; for (long y = 0; y < V; y++) { cplx v = 1; long z = y; for (int i = 0; i < W; i++) { v *= f[(G + i) * b + z % b]; z /= b; } s += v * ee(-th[a] * y); } Mt[a] = s / V; sumM += cabs(Mt[a]); }
        long Sg = sz[G]; /* grid of b^G k / D = (k mod b^(L-G)) / b^(L-G) */
        double *PMt = malloc(sizeof(double) * Sg);
        for (long m = 0; m < Sg; m++) { double x = (double)m / Sg; cplx s = 0;
            for (int a = 0; a < nth; a++) { double y = th[a] - x; y -= floor(y); cplx kap;
                if (y < 1e-15 || 1 - y < 1e-15) kap = 1; else kap = (1 - ee(V * y)) / (V * (1 - ee(y)));
                s += Mt[a] * kap; }
            PMt[m] = cabs(s); }
        double massS = 0; for (long k = 0; k < D; k++) { double v = PMt[k % Sg]; for (int i = 0; i < L; i++) if (i < G || i >= G + W) v *= cabs(atom[i][k % sz[i]]); massS += v; }
        double bndS1 = sumM * pow(4 + lnb, L - rg) * pow(b, rg), bndS2 = nth * pow(4 + lnb, L - rg) * pow(b, rg);
        printf("fam=%d r=%d r_g=%d | sum|hatPhi| = %.5e bound %.5e ratio %.4f | sum|hatPsi| = %.5e  bound(sum|M~|) %.5e ratio %.4f  bound(|Theta|) %.5e ratio %.4f  [sum|M~| = %.4f]\n",
               fam, r, rg, mass, bnd, mass / bnd, massS, bndS1, massS / bndS1, bndS2, massS / bndS2, sumM);
        for (int i = 0; i < L; i++) free(atom[i]);
        free(atom); free(sz); free(Mt); free(PMt); free(f);
    }
    return 0;
}
