/* t1_partition.c -- S2L-A2 test (i) and part of (ii): the partition identity at toy sizes.
 *
 * A toy "band": n runs over [n0, n0+len) restricted to n^2 + n^3 = 0 mod (b-1) (the class condition of A_b at
 * b = 2l, since b(b-1)/2 = l(b-1)).  The words are X2 = n^2 mod D2, X3 = n^3 mod D3, D_j = b^(L_j).
 * Test F: masks f[p][z] on the L2 + L3 word positions (first the L2 digits of X2, then the L3 digits of X3).
 * Phi_j(X) = prod_i f_(j,i)(dig_i X); Psi_j(X) = (guard masks)(X) * (P_Theta M_j)(core X),
 * core X = floor(X/b^G) mod b^(W_j), W_j = L_j - 2G, M_j = product of the core masks,
 * P_Theta M(y) = sum_(theta in Theta) M~(theta) e(theta y), M~(x) = b^(-W) sum_(z<b^W) M(z) e(-x z),
 * Theta = {u/q : 0 <= u < q <= H, gcd(u,q) = 1, gcd(q,b) = 1}.
 * Direct side: Ddir = sum_n [Phi2(X2)Phi3(X3) - Psi2(X2)Psi3(X3)].
 * Frequency side: hat Phi_j, hat Psi_j by brute-force DFT on Z/D_j (independent of Lemma 1's product formula, which
 * is checked against the DFT of Phi_j), N(k) = sum_n e(k2 X2/D2 + k3 X3/D3), C(k) = hatPhi2 hatPhi3 - hatPsi2 hatPsi3.
 * Every k in Z/D2 x Z/D3 is classified by the boxes of Lemma 2 (parameters theta (lcd q <= B, coprime to b),
 * l mod b^w, 0 <= d <= log2 B, a mod 2^d jointly primitive (0 if d = 0), |k_j - D_j r_j| <= B):
 * cleared (q <= H, d <= G - w), Case A (q > H), Case B (q <= H, d > G - w), minor (in no box).
 * Output per test: Ddir, the four parts, their sum minus Ddir; the multiplicity of the box cover (must be <= 1);
 * sup over minor k of |N(k)|; the l1 masses sum|hatPhi2 hatPhi3| and sum|hatPsi2 hatPsi3| and their bounds;
 * the check |minor| <= sum_(k minor)|C(k)||N(k)| <= sup_minor|N| * (mass_Phi + mass_Psi).
 * Usage: t1_partition b L2 L3 G w B H n0 len seed
 */
#include <stdio.h>
#include <stdlib.h>
#include <complex.h>
#include <math.h>
#include <string.h>

typedef double complex cplx;
static const double TWOPI = 6.283185307179586476925286766559;
static cplx ee(double x) { return cexp(I * TWOPI * x); }
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
static unsigned long long rng = 88172645463325252ULL;
static double urand(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return (rng >> 11) * (1.0 / 9007199254740992.0); }

#define NT 6
int b, L[4], G, w, B, H, W[4];
long D[4];
cplx *mask[NT];           /* mask[t][p*b + z], p < L2 + L3 */

static int pos(int j, int i) { return j == 2 ? i : L[2] + i; }

static cplx Phi(int t, int j, long X) {
    cplx v = 1; for (int i = 0; i < L[j]; i++) { v *= mask[t][pos(j, i) * b + X % b]; X /= b; } return v;
}
/* Theta */
int nth; double *th;
static void build_theta(void) {
    th = malloc(sizeof(double) * (H * H + 2)); nth = 0;
    for (int q = 1; q <= H; q++) { if (gcdl(q, b) != 1) continue;
        for (int u = 0; u < q; u++) if (gcdl(u, q) == 1) th[nth++] = (double)u / q; }
}
cplx *PM[NT][4];           /* P_Theta M_j on y < b^W_j */
static void build_PM(int t, int j) {
    long V = 1; for (int i = 0; i < W[j]; i++) V *= b;
    cplx *M = malloc(sizeof(cplx) * V);
    for (long y = 0; y < V; y++) { cplx v = 1; long z = y;
        for (int i = 0; i < W[j]; i++) { v *= mask[t][pos(j, G + i) * b + z % b]; z /= b; } M[y] = v; }
    PM[t][j] = malloc(sizeof(cplx) * V);
    for (long y = 0; y < V; y++) PM[t][j][y] = 0;
    for (int a = 0; a < nth; a++) { cplx Mt = 0;
        for (long z = 0; z < V; z++) Mt += M[z] * ee(-th[a] * z);
        Mt /= V;
        for (long y = 0; y < V; y++) PM[t][j][y] += Mt * ee(th[a] * y); }
    free(M);
}
static cplx Psi(int t, int j, long X) {
    cplx v = 1; long Y = X; long core = 0, pw = 1;
    for (int i = 0; i < L[j]; i++) { int z = Y % b; Y /= b;
        if (i < G || i >= G + W[j]) v *= mask[t][pos(j, i) * b + z];
        else { core += z * pw; pw *= b; } }
    return v * PM[t][j][core];
}

int main(int argc, char **argv) {
    if (argc < 11) { fprintf(stderr, "usage\n"); return 1; }
    b = atoi(argv[1]); L[2] = atoi(argv[2]); L[3] = atoi(argv[3]); G = atoi(argv[4]); w = atoi(argv[5]);
    B = atoi(argv[6]); H = atoi(argv[7]); long n0 = atol(argv[8]); long len = atol(argv[9]); rng += atol(argv[10]);
    for (int j = 2; j <= 3; j++) { D[j] = 1; for (int i = 0; i < L[j]; i++) D[j] *= b; W[j] = L[j] - 2 * G; }
    int nw = L[2] + L[3];
    double lnb = log((double)b);
    printf("# t1_partition b=%d L2=%d L3=%d G=%d w=%d B=%d H=%d n0=%ld len=%ld D2=%ld D3=%ld W2=%d W3=%d\n",
           b, L[2], L[3], G, w, B, H, n0, len, D[2], D[3], W[2], W[3]);
    build_theta();
    printf("# |Theta| = %d\n", nth);
    /* tests: 0: phased chi, T empty; 1: phased chi, T = 2 random positions, random unimodular masks;
       2: chi = e(z/2b) (worst cell), T = 3 positions, chirp masks e(z^2/2b); 3: chi = 1, T = all core positions
       random bounded (|f| <= 1, not unimodular); 4: per-position phased (class C*), T = 1 position mask (1+i(-1)^z)/sqrt2;
       5: chi random, T = all guard positions random unimodular (|T| large: mass maximal at these sizes). */
    int Tsz[NT];
    for (int t = 0; t < NT; t++) {
        mask[t] = malloc(sizeof(cplx) * nw * b);
        double beta = urand(), xi = urand();
        if (t == 2) beta = 0.5 / b;
        if (t == 3) beta = 0, xi = 0;
        int isT[64]; memset(isT, 0, sizeof isT);
        if (t == 1) { isT[(int)(urand() * nw)] = 1; isT[(int)(urand() * nw)] = 1; }
        if (t == 2) { for (int c = 0; c < 3; c++) isT[(int)(urand() * nw)] = 1; }
        if (t == 3) { for (int j = 2; j <= 3; j++) for (int i = G; i < G + W[j]; i++) isT[pos(j, i)] = 1; }
        if (t == 4) { isT[(int)(urand() * nw)] = 1; }
        if (t == 5) { for (int j = 2; j <= 3; j++) for (int i = 0; i < L[j]; i++) if (i < G || i >= G + W[j]) isT[pos(j, i)] = 1; }
        Tsz[t] = 0;
        for (int p = 0; p < nw; p++) {
            double bp = (t == 4) ? urand() : beta, xp = (t == 4) ? urand() : xi;
            if (isT[p]) Tsz[t]++;
            for (int z = 0; z < b; z++) {
                cplx v;
                if (!isT[p]) v = ee(xp + bp * z);
                else if (t == 1 || t == 5) v = ee(urand());
                else if (t == 2) v = ee((double)z * z / (2.0 * b));
                else if (t == 3) v = sqrt(urand()) * ee(urand());
                else v = (1 + I * ((z & 1) ? -1 : 1)) / sqrt(2.0);
                mask[t][p * b + z] = v;
            }
        }
        for (int j = 2; j <= 3; j++) build_PM(t, j);
    }
    /* the n-set */
    long nA = 0; long *X2 = malloc(sizeof(long) * len), *X3 = malloc(sizeof(long) * len);
    for (long n = n0; n < n0 + len; n++) {
        long m = b - 1; long r = n % m; if ((r * r % m) * ((r + 1) % m) % m != 0) continue;
        X2[nA] = (n % D[2]) * (n % D[2]) % D[2]; X3[nA] = ((n % D[3]) * (n % D[3]) % D[3]) * (n % D[3]) % D[3]; nA++;
    }
    printf("# |A| = %ld\n", nA);
    /* direct side */
    cplx Ddir[NT];
    for (int t = 0; t < NT; t++) { Ddir[t] = 0;
        for (long i = 0; i < nA; i++) Ddir[t] += Phi(t, 2, X2[i]) * Phi(t, 3, X3[i]) - Psi(t, 2, X2[i]) * Psi(t, 3, X3[i]); }
    /* transforms: brute-force DFT */
    cplx *hP[NT][4], *hS[NT][4]; double lemma1 = 0; double massP[NT], massS[NT];
    for (int j = 2; j <= 3; j++) {
        long Dj = D[j]; cplx *tab = malloc(sizeof(cplx) * Dj);
        for (long x = 0; x < Dj; x++) tab[x] = ee(-(double)x / Dj);
        for (int t = 0; t < NT; t++) {
            cplx *fP = malloc(sizeof(cplx) * Dj), *fS = malloc(sizeof(cplx) * Dj);
            for (long X = 0; X < Dj; X++) { fP[X] = Phi(t, j, X); fS[X] = Psi(t, j, X); }
            hP[t][j] = malloc(sizeof(cplx) * Dj); hS[t][j] = malloc(sizeof(cplx) * Dj);
            for (long k = 0; k < Dj; k++) { cplx sP = 0, sS = 0; long idx = 0;
                for (long X = 0; X < Dj; X++) { sP += fP[X] * tab[idx]; sS += fS[X] * tab[idx]; idx += k; if (idx >= Dj) idx -= Dj; }
                hP[t][j][k] = sP / Dj; hS[t][j][k] = sS / Dj;
                /* Lemma 1: product formula for hat Phi */
                cplx pf = 1; for (int i = 0; i < L[j]; i++) { cplx a = 0; double x = fmod((double)k * pow(b, i) / Dj, 1.0);
                    for (int z = 0; z < b; z++) a += mask[t][pos(j, i) * b + z] * ee(-x * z); pf *= a / b; }
                double df = cabs(pf - hP[t][j][k]); if (df > lemma1) lemma1 = df; }
            free(fP); free(fS);
        }
        free(tab);
    }
    printf("# Lemma 1 product formula vs DFT of Phi_j: max |diff| = %.3e\n", lemma1);
    for (int t = 0; t < NT; t++) {
        double a2 = 0, a3 = 0, s2 = 0, s3 = 0;
        for (long k = 0; k < D[2]; k++) { a2 += cabs(hP[t][2][k]); s2 += cabs(hS[t][2][k]); }
        for (long k = 0; k < D[3]; k++) { a3 += cabs(hP[t][3][k]); s3 += cabs(hS[t][3][k]); }
        massP[t] = a2 * a3; massS[t] = s2 * s3;
        double bndP = pow(4 + lnb, nw - Tsz[t]) * pow(b, Tsz[t]);
        double bndS = (double)nth * nth * pow(4 + lnb, nw - Tsz[t]) * pow(b, Tsz[t]);
        printf("mass t=%d |T|=%d  sum|hatPhi2 hatPhi3| = %.4e  bound (4+ln b)^(b'-|T|) b^|T| = %.4e  ratio %.3e | "
               "sum|hatPsi2 hatPsi3| = %.4e  bound |Theta|^2 (same) = %.4e  ratio %.3e\n",
               t, Tsz[t], massP[t], bndP, massP[t] / bndP, massS[t], bndS, massS[t] / bndS);
    }
    /* boxes */
    long K = D[2] * D[3];
    unsigned char *part = calloc(K, 1), *mult = calloc(K, 1);
    int dmax = 0; while ((1 << (dmax + 1)) <= B) dmax++;
    long bw = 1; for (int i = 0; i < w; i++) bw *= b;
    long ncent = 0;
    for (int q = 1; q <= B; q++) { if (gcdl(q, b) != 1) continue;
      for (int u2 = 0; u2 < q; u2++) for (int u3 = 0; u3 < q; u3++) { if (gcdl(gcdl(u2, u3), q) != 1) continue;
        for (int d = 0; d <= dmax; d++) { long P2 = 1L << d;
          for (long a2 = 0; a2 < P2; a2++) for (long a3 = 0; a3 < P2; a3++) {
            if (d > 0 && (a2 % 2 == 0) && (a3 % 2 == 0)) continue;
            if (d == 0 && (a2 || a3)) continue;
            for (long l2 = 0; l2 < bw; l2++) for (long l3 = 0; l3 < bw; l3++) {
              ncent++;
              long den = (long)q * P2 * bw;
              long num[4]; num[2] = (long)u2 * P2 * bw + (l2 * P2 + a2) * q; num[3] = (long)u3 * P2 * bw + (l3 * P2 + a3) * q;
              long lo[4], hi[4];
              for (int j = 2; j <= 3; j++) { long c = D[j] * num[j]; /* k in [ (c - B den)/den , (c + B den)/den ] */
                long A = c - (long)B * den, Bb = c + (long)B * den;
                lo[j] = (A >= 0) ? (A + den - 1) / den : -((-A) / den);
                hi[j] = (Bb >= 0) ? Bb / den : -((-Bb + den - 1) / den); }
              int code = (q > H) ? 2 : ((d <= G - w) ? 1 : 3);
              for (long k2 = lo[2]; k2 <= hi[2]; k2++) for (long k3 = lo[3]; k3 <= hi[3]; k3++) {
                long kk2 = ((k2 % D[2]) + D[2]) % D[2], kk3 = ((k3 % D[3]) + D[3]) % D[3];
                long id = kk2 * D[3] + kk3; part[id] = code; if (mult[id] < 255) mult[id]++; }
            } } } } }
    long cnt[4] = {0, 0, 0, 0}; int maxmult = 0;
    for (long id = 0; id < K; id++) { cnt[part[id]]++; if (mult[id] > maxmult) maxmult = mult[id]; }
    printf("# centres %ld; frequencies: minor %ld cleared %ld caseA %ld caseB %ld; max box multiplicity %d (must be 1)\n",
           ncent, cnt[0], cnt[1], cnt[2], cnt[3], maxmult);
    /* frequency side */
    cplx *e2 = malloc(sizeof(cplx) * D[2]), *e3 = malloc(sizeof(cplx) * D[3]);
    for (long x = 0; x < D[2]; x++) e2[x] = ee((double)x / D[2]);
    for (long x = 0; x < D[3]; x++) e3[x] = ee((double)x / D[3]);
    cplx S[NT][4]; double absminor[NT]; double supminor = 0;
    memset(S, 0, sizeof S); for (int t = 0; t < NT; t++) absminor[t] = 0;
    cplx *a = malloc(sizeof(cplx) * nA);
    for (long k2 = 0; k2 < D[2]; k2++) {
        for (long i = 0; i < nA; i++) a[i] = e2[(k2 * X2[i]) % D[2]];
        for (long k3 = 0; k3 < D[3]; k3++) {
            cplx N = 0; for (long i = 0; i < nA; i++) N += a[i] * e3[(k3 * X3[i]) % D[3]];
            int c = part[k2 * D[3] + k3];
            if (c == 0 && cabs(N) > supminor) supminor = cabs(N);
            for (int t = 0; t < NT; t++) { cplx C = hP[t][2][k2] * hP[t][3][k3] - hS[t][2][k2] * hS[t][3][k3];
                S[t][c] += C * N; if (c == 0) absminor[t] += cabs(C) * cabs(N); }
        }
    }
    printf("# sup over minor k of |N(k)| = %.4f  (|A| = %ld)\n", supminor, nA);
    for (int t = 0; t < NT; t++) {
        cplx tot = S[t][0] + S[t][1] + S[t][2] + S[t][3];
        printf("t=%d Ddir=% .6e%+.6ei | cleared=% .3e%+.3ei caseA=% .3e%+.3ei caseB=% .3e%+.3ei minor=% .3e%+.3ei | "
               "|sum-Ddir|=%.2e | |minor|=%.3e <= sum|C||N|=%.3e <= sup*mass=%.3e %s\n",
               t, creal(Ddir[t]), cimag(Ddir[t]), creal(S[t][1]), cimag(S[t][1]), creal(S[t][2]), cimag(S[t][2]),
               creal(S[t][3]), cimag(S[t][3]), creal(S[t][0]), cimag(S[t][0]), cabs(tot - Ddir[t]),
               cabs(S[t][0]), absminor[t], supminor * (massP[t] + massS[t]),
               (cabs(S[t][0]) <= absminor[t] + 1e-9 && absminor[t] <= supminor * (massP[t] + massS[t]) + 1e-9) ? "ok" : "VIOLATED");
    }
    return 0;
}
