/* tbox.c -- Q6 (route 3, the twisted box) exact computations.
 *
 * Mode "check": brute-force check of the exact identities of the report (section 1):
 *   (I1) with s' = s*b^mu and u_e = floor((n+e1*r+e2*s')^3 / b^mu):
 *        u11 - u10 - u01 + u00 = 6nrs + 3r^2 s + 3 r s^2 b^mu   (exactly, as integers)
 *   (I2) u01 = u00 + 3n^2 s  (mod b^mu),  u11 = u10 + 3(n+r)^2 s (mod b^mu)
 *   (I3) floor-and-remainder: (n+s')^3 = n^3 (mod b^mu).
 *   usage: tbox check b L mu trials seed
 *
 * Mode "box" / "ctrl": the twisted-box average
 *   Lambda(F1,F2,F3,F4) = E_{n0} E_{r,r'<R} E_{s,s'<S} F1(n0+r+s b^mu) conj F2(n0+r'+s b^mu)
 *                                               conj F3(n0+r+s' b^mu) F4(n0+r'+s' b^mu)
 * where F_i(m) = prod over window positions k of fac_i[k][digit_k]; digits are the cube digits of m^3 at
 * positions [mu, 2L+2) and the square digits of m^2 at positions [mu, L+2) ("box"), or independent uniform
 * random digits per (m, position) ("ctrl", the noise control). Flat positions (cube positions given on the
 * command line) carry e(d^2/b) in all four words and are never changed; all other positions are free and
 * are maximised by alternating maximisation (each update is exact: Lambda is linear in each factor).
 * By the box Cauchy-Schwarz + Hoelder, |Lambda(F1..F4)| <= max_i Lambda(F_i,F_i,F_i,F_i), and the program
 * prints the symmetric values Lambda(g_i) of the four words found.
 *   usage: tbox box|ctrl b L R S stride sweeps restarts seed flatpos...
 * R = S = b is the default choice; r, s run over 0..R-1, 0..S-1 (diagonals included: floor 1/R+1/S-1/(RS)).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <complex.h>
#include <stdint.h>

typedef double complex cplx;
typedef unsigned __int128 u128;

static uint64_t rng_s;
static uint64_t rnd(void) { rng_s ^= rng_s << 13; rng_s ^= rng_s >> 7; rng_s ^= rng_s << 17; return rng_s; }
static double rndu(void) { return (rnd() >> 11) * (1.0 / 9007199254740992.0); }

static u128 upow(u128 b, int e) { u128 r = 1; while (e--) r *= b; return r; }

static int do_check(int b, int L, int mu, long trials) {
    u128 B = b, bmu = upow(B, mu), lo = upow(B, L - 1), hi = upow(B, L);
    long bad1 = 0, bad2 = 0, bad3 = 0;
    for (long t = 0; t < trials; t++) {
        u128 n = lo + (u128)(rndu() * (double)(hi - lo));
        u128 r = rnd() % (uint64_t)b, s = rnd() % (uint64_t)b;
        u128 sp = s * bmu;
        u128 c00 = n * n * n, c10 = (n + r) * (n + r) * (n + r), c01 = (n + sp) * (n + sp) * (n + sp),
             c11 = (n + r + sp) * (n + r + sp) * (n + r + sp);
        u128 u00 = c00 / bmu, u10 = c10 / bmu, u01 = c01 / bmu, u11 = c11 / bmu;
        u128 lhs = u11 + u00 - u10 - u01; /* nonnegative: the cube is convex */
        u128 rhs = 6 * n * r * s + 3 * r * r * s + 3 * r * s * s * bmu;
        if (lhs != rhs) bad1++;
        if ((u01 % bmu) != ((u00 + 3 * n * n * s) % bmu)) bad2++;
        if ((u11 % bmu) != ((u10 + 3 * (n + r) * (n + r) * s) % bmu)) bad2++;
        if ((c01 % bmu) != (c00 % bmu) || (c11 % bmu) != (c10 % bmu)) bad3++;
    }
    printf("check b=%d L=%d mu=%d trials=%ld: I1 failures %ld, I2 failures %ld, I3 failures %ld\n", b, L, mu,
           trials, bad1, bad2, bad3);
    return 0;
}

/* ---- box mode ---- */
static int b, L, mu, R, S, K, nflat;
static long M0, NM;                 /* m runs over [M0, M0+NM) */
static unsigned char *dig;          /* dig[(m-M0)*K + k] */
static int isflat[64];
static cplx fac[4][64][64];         /* fac[word][position][digit] */
static long *boxes; static long nbox;
static long bmu_l;
static cplx *Fv[4];

static void compute_F(int w) {
    for (long i = 0; i < NM; i++) {
        cplx v = 1; unsigned char *d = dig + i * K;
        for (int k = 0; k < K; k++) v *= fac[w][k][d[k]];
        Fv[w][i] = v;
    }
}

/* one pass: returns Lambda; if (uw >= 0) accumulates coefficient C[d] for word uw, position uk */
static cplx pass(int uw, int uk, cplx *C) {
    cplx tot = 0;
    cplx F[4][32][32], P[32][32], M[32][32];
    if (C) for (int d = 0; d < b; d++) C[d] = 0;
    for (long bi = 0; bi < nbox; bi++) {
        long n0 = boxes[bi] - M0;
        for (int w = 0; w < 4; w++)
            for (int r = 0; r < R; r++)
                for (int s = 0; s < S; s++) F[w][r][s] = Fv[w][n0 + r + s * bmu_l];
        /* P(r,r') = sum_{s'} conj F3(r,s') F4(r',s');  T(r,r') = sum_s F1(r,s) conj F2(r',s) */
        int which = (uw < 0) ? 0 : uw;
        if (which == 0 || which == 1) {
            for (int r = 0; r < R; r++) for (int q = 0; q < R; q++) {
                cplx a = 0; for (int s = 0; s < S; s++) a += conj(F[2][r][s]) * F[3][q][s]; P[r][q] = a; }
            if (which == 0) {  /* M1(r,s) = sum_{r'} conj F2(r',s) P(r,r') */
                for (int r = 0; r < R; r++) for (int s = 0; s < S; s++) {
                    cplx a = 0; for (int q = 0; q < R; q++) a += conj(F[1][q][s]) * P[r][q]; M[r][s] = a; }
                for (int r = 0; r < R; r++) for (int s = 0; s < S; s++) tot += F[0][r][s] * M[r][s];
                if (C) for (int r = 0; r < R; r++) for (int s = 0; s < S; s++) {
                    unsigned char dd = dig[(n0 + r + s * bmu_l) * K + uk];
                    C[dd] += M[r][s] * F[0][r][s] * conj(fac[0][uk][dd]); }
            } else {           /* M2(r',s) = sum_r F1(r,s) P(r,r') ; Lambda = sum conj F2 * M2 */
                for (int q = 0; q < R; q++) for (int s = 0; s < S; s++) {
                    cplx a = 0; for (int r = 0; r < R; r++) a += F[0][r][s] * P[r][q]; M[q][s] = a; }
                for (int q = 0; q < R; q++) for (int s = 0; s < S; s++) tot += conj(F[1][q][s]) * M[q][s];
                if (C) for (int q = 0; q < R; q++) for (int s = 0; s < S; s++) {
                    unsigned char dd = dig[(n0 + q + s * bmu_l) * K + uk];
                    C[dd] += M[q][s] * conj(F[1][q][s]) * fac[1][uk][dd]; }
            }
        } else {
            for (int r = 0; r < R; r++) for (int q = 0; q < R; q++) {
                cplx a = 0; for (int s = 0; s < S; s++) a += F[0][r][s] * conj(F[1][q][s]); P[r][q] = a; }
            if (which == 2) {  /* M3(r,s') = sum_{r'} F4(r',s') T(r,r'); Lambda = sum conj F3 * M3 */
                for (int r = 0; r < R; r++) for (int s = 0; s < S; s++) {
                    cplx a = 0; for (int q = 0; q < R; q++) a += F[3][q][s] * P[r][q]; M[r][s] = a; }
                for (int r = 0; r < R; r++) for (int s = 0; s < S; s++) tot += conj(F[2][r][s]) * M[r][s];
                if (C) for (int r = 0; r < R; r++) for (int s = 0; s < S; s++) {
                    unsigned char dd = dig[(n0 + r + s * bmu_l) * K + uk];
                    C[dd] += M[r][s] * conj(F[2][r][s]) * fac[2][uk][dd]; }
            } else {           /* M4(r',s') = sum_r conj F3(r,s') T(r,r') */
                for (int q = 0; q < R; q++) for (int s = 0; s < S; s++) {
                    cplx a = 0; for (int r = 0; r < R; r++) a += conj(F[2][r][s]) * P[r][q]; M[q][s] = a; }
                for (int q = 0; q < R; q++) for (int s = 0; s < S; s++) tot += F[3][q][s] * M[q][s];
                if (C) for (int q = 0; q < R; q++) for (int s = 0; s < S; s++) {
                    unsigned char dd = dig[(n0 + q + s * bmu_l) * K + uk];
                    C[dd] += M[q][s] * F[3][q][s] * conj(fac[3][uk][dd]); }
            }
        }
    }
    double norm = (double)nbox * R * R * S * S;
    if (C) for (int d = 0; d < b; d++) C[d] /= norm;
    return tot / norm;
}

static double sym_lambda(int w) {
    cplx save[64][64];
    memcpy(save, fac[0], sizeof save);
    for (int x = 0; x < 4; x++) if (x != w) { memcpy(fac[x], fac[w], sizeof save); compute_F(x); }
    compute_F(w);
    double v = creal(pass(-1, 0, NULL));
    return v;
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: see source\n"); return 1; }
    if (!strcmp(argv[1], "check")) {
        rng_s = strtoull(argv[6], 0, 10) | 1;
        return do_check(atoi(argv[2]), atoi(argv[3]), atoi(argv[4]), atol(argv[5]));
    }
    int ctrl = !strcmp(argv[1], "ctrl");
    b = atoi(argv[2]); L = atoi(argv[3]); R = atoi(argv[4]); S = atoi(argv[5]);
    long stride = atol(argv[6]); int sweeps = atoi(argv[7]), restarts = atoi(argv[8]);
    rng_s = strtoull(argv[9], 0, 10) | 1;
    mu = L - 2;
    int cubelo = mu, cubehi = 2 * L + 2, sqlo = mu, sqhi = L + 2;
    K = (cubehi - cubelo) + (sqhi - sqlo);
    memset(isflat, 0, sizeof isflat); nflat = 0;
    for (int a = 10; a < argc; a++) { int p = atoi(argv[a]); isflat[p - cubelo] = 1; nflat++; }
    M0 = 1; for (int i = 0; i < L - 1; i++) M0 *= b;
    long top = M0 * b; NM = top - M0;
    bmu_l = 1; for (int i = 0; i < mu; i++) bmu_l *= b;
    dig = malloc(NM * K);
    for (long i = 0; i < NM; i++) {
        u128 m = M0 + i, c = m * m * m, q = m * m;
        for (int k = 0; k < K; k++) {
            int d;
            if (ctrl) d = rnd() % b;
            else if (k < cubehi - cubelo) d = (int)((c / upow(b, cubelo + k)) % b);
            else d = (int)((q / upow(b, sqlo + k - (cubehi - cubelo))) % b);
            dig[i * K + k] = (unsigned char)d;
        }
    }
    long last = top - R - (long)S * bmu_l;
    nbox = 0; boxes = malloc(sizeof(long) * ((last - M0) / stride + 2));
    for (long n0 = M0; n0 < last; n0 += stride) boxes[nbox++] = n0;
    for (int w = 0; w < 4; w++) Fv[w] = malloc(sizeof(cplx) * NM);
    double floor_ = 1.0 / R + 1.0 / S - 1.0 / ((double)R * S);
    printf("%s b=%d L=%d mu=%d R=%d S=%d boxes=%ld K=%d (cube %d..%d, square %d..%d) flat=%d [", ctrl ? "CTRL" : "CUBE",
           b, L, mu, R, S, nbox, K, cubelo, cubehi - 1, sqlo, sqhi - 1, nflat);
    for (int a = 10; a < argc; a++) printf(" %s", argv[a]);
    printf(" ]  diagonal floor %.5f\n", floor_);
    /* baseline 1: flat factors, free factors = 1 */
    for (int w = 0; w < 4; w++) for (int k = 0; k < K; k++) for (int d = 0; d < b; d++)
        fac[w][k][d] = isflat[k] ? cexp(2 * M_PI * I * (double)(d * d % b) / b) : 1;
    printf("  flat-only word (free = 1): Lambda = %.5f\n", sym_lambda(0));
    {   /* validation: the four contraction orders and a naive 4-fold sum must agree */
        cplx t1 = pass(1, 0, NULL), t2 = pass(2, 0, NULL), t3 = pass(3, 0, NULL), nv = 0;
        for (long bi = 0; bi < nbox; bi++) {
            long n0 = boxes[bi] - M0;
            for (int r = 0; r < R; r++) for (int q = 0; q < R; q++) for (int s = 0; s < S; s++) for (int t = 0; t < S; t++)
                nv += Fv[0][n0 + r + s * bmu_l] * conj(Fv[0][n0 + q + s * bmu_l]) * conj(Fv[0][n0 + r + t * bmu_l]) *
                      Fv[0][n0 + q + t * bmu_l];
        }
        nv /= (double)nbox * R * R * S * S;
        printf("  validation: orders 2,3,4 give %.6f %.6f %.6f; naive sum %.6f%+.2ei\n", creal(t1), creal(t2), creal(t3),
               creal(nv), cimag(nv));
    }
    double best = 0;
    for (int rs = 0; rs < restarts; rs++) {
        /* restart 0: free factors = 1; later restarts: one random word copied to all four slots */
        for (int k = 0; k < K; k++) for (int d = 0; d < b; d++) {
            cplx v = isflat[k] ? cexp(2 * M_PI * I * (double)(d * d % b) / b)
                               : (rs == 0 ? 1 : cexp(2 * M_PI * I * rndu()));
            for (int w = 0; w < 4; w++) fac[w][k][d] = v;
        }
        for (int w = 0; w < 4; w++) compute_F(w);
        double l0 = creal(pass(-1, 0, NULL)), l = l0;
        for (int sw = 0; sw < sweeps; sw++) {
            for (int w = 0; w < 4; w++) for (int k = 0; k < K; k++) {
                if (isflat[k]) continue;
                cplx C[64]; pass(w, k, C);
                for (int d = 0; d < b; d++) {
                    double a = cabs(C[d]); if (a < 1e-300) continue;
                    fac[w][k][d] = (w == 0 || w == 3) ? conj(C[d]) / a : C[d] / a;
                }
                compute_F(w);
            }
            l = creal(pass(-1, 0, NULL));
        }
        double sym[4], mx = 0;
        cplx keep[4][64][64]; memcpy(keep, fac, sizeof keep);
        for (int w = 0; w < 4; w++) { memcpy(fac, keep, sizeof keep); sym[w] = sym_lambda(w); if (sym[w] > mx) mx = sym[w]; }
        memcpy(fac, keep, sizeof keep);
        printf("  restart %d: random start %.5f -> 4-linear %.5f; symmetric Lambda(g_i) = %.5f %.5f %.5f %.5f\n", rs, l0, l,
               sym[0], sym[1], sym[2], sym[3]);
        if (mx > best) best = mx;
    }
    printf("  BEST symmetric Lambda = %.5f  (ratio to floor %.3f)\n", best, best / floor_);
    return 0;
}
