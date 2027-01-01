/* t3_weyl.c -- S2L-A2 test (iii): the shape of the Weyl step (large cubic sums lie near rational pairs of small
 * denominator).  S(a2, a3) = sum_(m<M) e(a3 m^3 + a2 m^2 + a1 m) on the full grid a2 = j2/R2, a3 = j3/R3,
 * R2 = M^2, R3 = M^3 (a3 in [0, 1/2] by the symmetry S(-a) = conj S(a); a1 fixed).  For a point with |S| >= dmin*M the
 * box scale beta(a) = min over 1 <= q <= QMAX of max(q, M^2 |a2 - u2/q|, M^3 |a3 - u3/q|), u_j = round(q a_j), is computed
 * exactly from the integers (j2, j3) (beta = QMAX + 1 if no q <= QMAX gives less).  This is the m-scale form of the box of
 * Lemma 2 (denominator <= B and offsets <= B in the k-scale, k_j = D_j t_j, with a_j = (b-1)^j t_j up to the shift of the
 * class, as in S2L-A2 Part 1(b)).
 * Output: (a) for thresholds delta: the largest beta among points with |S| >= delta M (the Weyl step says: at most
 * C delta^(-E) for constants C, E; proved here with E = 182 and C = 2^919 b^4 in the k-scale), and log(max beta)/log(1/delta);
 * (b) for box sizes B: the largest |S|/M among points with beta > B (the largest sum off the boxes).
 * Failure: a point with |S| >= delta M, delta well above the generic level 1/sqrt(M), and beta = QMAX + 1 (no rational pair
 * at all), or (b) not falling to the generic level once B passes a small power of 1/delta.
 * Usage: t3_weyl M a1num a1den dmin_times_sqrtM
 */
#include <stdio.h>
#include <stdlib.h>
#include <complex.h>
#include <math.h>
typedef double complex cplx;
static const double TWOPI = 6.283185307179586476925286766559;
#define QMAX 2048
int main(int argc, char **argv) {
    long M = atol(argv[1]); long a1n = atol(argv[2]), a1d = atol(argv[3]); double cm = atof(argv[4]);
    long R2 = M * M, R3 = M * M * M;
    double dmin = cm / sqrt((double)M);
    printf("# t3_weyl M=%ld R2=%ld R3=%ld a1=%ld/%ld dmin=%.4f (= %.2f/sqrt M) QMAX=%d\n", M, R2, R3, a1n, a1d, dmin, cm, QMAX);
    cplx *t2 = malloc(sizeof(cplx) * R2), *t3 = malloc(sizeof(cplx) * R3);
    for (long x = 0; x < R2; x++) t2[x] = cexp(I * TWOPI * (double)x / R2);
    for (long x = 0; x < R3; x++) t3[x] = cexp(I * TWOPI * (double)x / R3);
    long *m2 = malloc(sizeof(long) * M), *m3 = malloc(sizeof(long) * M); cplx *lin = malloc(sizeof(cplx) * M);
    for (long m = 0; m < M; m++) { m2[m] = (m * m) % R2; m3[m] = (m * m * m) % R3; lin[m] = cexp(I * TWOPI * (double)a1n * m / a1d); }
    const int ND = 8; double dl[8] = {0.9, 0.75, 0.6, 0.5, 0.4, 0.3, 0.25, 0.2};
    double maxbeta[8]; long cntd[8]; for (int i = 0; i < ND; i++) { maxbeta[i] = 0; cntd[i] = 0; }
    const int NB = 12; double Bs[12] = {1, 2, 3, 4, 6, 8, 12, 16, 32, 64, 256, 2048};
    double maxoff[12]; for (int i = 0; i < NB; i++) maxoff[i] = 0;
    long nbig = 0; double worstpt[3] = {0, 0, 0};
    cplx *row = malloc(sizeof(cplx) * M);
    for (long j3 = 0; j3 <= R3 / 2; j3++) {
        for (long m = 0; m < M; m++) row[m] = t3[(j3 * m3[m]) % R3] * lin[m];
        for (long j2 = 0; j2 < R2; j2++) {
            cplx s = 0; for (long m = 0; m < M; m++) s += row[m] * t2[(j2 * m2[m]) % R2];
            double v = cabs(s) / M;
            if (v < dmin) continue;
            nbig++;
            /* beta: exact rational arithmetic; a2 = j2/R2, a3 = j3/R3 */
            double beta = QMAX + 1;
            for (long q = 1; q <= QMAX && q < beta; q++) {
                long u2 = (long)floor((double)q * j2 / R2 + 0.5), u3 = (long)floor((double)q * j3 / R3 + 0.5);
                double o2 = (double)M * M * fabs((double)(q * j2 - u2 * R2)) / ((double)q * R2);
                double o3 = (double)M * M * M * fabs((double)(q * j3 - u3 * R3)) / ((double)q * R3);
                double bt = q; if (o2 > bt) bt = o2; if (o3 > bt) bt = o3;
                if (bt < beta) beta = bt;
            }
            for (int i = 0; i < ND; i++) if (v >= dl[i]) { cntd[i]++; if (beta > maxbeta[i]) maxbeta[i] = beta; }
            for (int i = 0; i < NB; i++) if (beta > Bs[i] && v > maxoff[i]) maxoff[i] = v;
            if (beta > worstpt[2] && v >= 0.4) { worstpt[0] = (double)j2 / R2; worstpt[1] = (double)j3 / R3; worstpt[2] = beta; }
        }
    }
    printf("# points with |S|/M >= dmin: %ld\n", nbig);
    printf("(a) delta  count  max_beta  log(max_beta)/log(1/delta)\n");
    for (int i = 0; i < ND; i++) {
        if (cntd[i]) printf("  %.2f  %8ld  %9.2f  %.3f\n", dl[i], cntd[i], maxbeta[i], log(maxbeta[i] > 1 ? maxbeta[i] : 1) / log(1 / dl[i]));
        else printf("  %.2f  %8ld  -\n", dl[i], cntd[i]);
    }
    printf("(b) B  max|S|/M off the boxes (beta > B), floor dmin = %.4f\n", dmin);
    for (int i = 0; i < NB; i++) printf("  %7.0f  %.4f%s\n", Bs[i], maxoff[i], maxoff[i] == 0 ? "  (< dmin)" : "");
    printf("# worst point with |S|/M >= 0.4: a2=%.6f a3=%.8f beta=%.2f\n", worstpt[0], worstpt[1], worstpt[2]);
    return 0;
}
