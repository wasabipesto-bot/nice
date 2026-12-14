/* lem9.c -- check2: test of Lemma 8(a) (closed form) and Lemma 9 ("Lemma V") of XII-10 with exact quantities.
 *   lem9 M ndig seed       for the prime M (m = 9M): T = floor((E-5)/2), E = ceil(177 m/2000); windows a ([theta, m),
 *   l = (m-1)/2) and b ([0, theta), l = (m+1)/2), theta = (m+1)/2.  Digits: every digit of the 16 classes of Theorem B
 *   found by a full scan (up to ndig/2 of them) plus random units x (3 !| x, M !| x).  For each digit and each of three
 *   progressions (low-end a_i, high-end a_i, b_j = j s) and each j in {0..17} \ {9}: the exact |sum - main| against
 *   (T l/(2m)) err_j with N_r := |nu_M(r)| (exact), R0 = 12, and the exact tail sum over 12 < |r| <= (m-1)/2.
 *   For j = 0 also the phi^2 sum against err^(2).  Prints the largest ratio and the number of comparisons. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
#include <complex.h>
typedef int64_t i64; typedef uint64_t u64;
static double m, l, delta;
static double cform(double zeta) {          /* Lemma 8(a), c(zeta) = |phi~(zeta)|/(l/2) */
    double z = zeta / m;
    double sz = sin(M_PI * z), sd = sin(M_PI * delta);
    double den = l * fabs(sz) * fabs(sz * sz - sd * sd);
    if (den < 1e-300 || fabs(sz) < 1e-15 || fabs(fabs(z) - delta) < 1e-12) return -1;
    return fabs(sin(M_PI * l * z)) * sd * sd * fabs(cos(M_PI * z)) / den;
}
static double c2form(double zeta) {         /* |sum phi^2 e(-a zeta/m)| / (3l/8) via the 4th difference of cot */
    double z = zeta / m, d = delta;
    double f[5]; for (int k = -2; k <= 2; k++) { double u = z + k * d; double s = sin(M_PI * u); if (fabs(s) < 1e-15) return -1; f[k + 2] = cos(M_PI * u) / s; }
    double D4 = f[0] - 4 * f[1] + 6 * f[2] - 4 * f[3] + f[4];
    return fabs(sin(M_PI * l * z)) * fabs(D4) / 16 / (3 * l / 8);
}
static double complex direct(i64 th0, i64 L, double zeta, int sq) {
    double complex s = 0;
    for (i64 a = th0; a < th0 + L; a++) { double ph = 0.5 * (1 - cos(2 * M_PI * (a - th0) / (double)L)); if (sq) ph *= ph; s += ph * cexp(-2 * M_PI * I * a * zeta / m); }
    return s;
}
static u64 urand(u64 *st) { *st ^= *st << 13; *st ^= *st >> 7; *st ^= *st << 17; return *st; }
int main(int argc, char **argv) {
    i64 M = atoll(argv[1]); int ndig = atoi(argv[2]); u64 st = 88172645463325252ULL ^ (u64)atoll(argv[3]);
    i64 mm = 9 * M; m = (double)mm; i64 bb = mm + 1;
    i64 E = (177 * mm + 1999) / 2000, T = (E - 5) / 2; i64 th = (mm + 1) / 2;
    i64 W0[2] = {th, 0}, WL[2] = {(mm - 1) / 2, (mm + 1) / 2};
    static const int NV[12] = {1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46};
    (void)NV;
    double cv[2][18][25], tail[2][18], c2v[2][25], tail2[2];
    double maxdev8 = 0;
    for (int w = 0; w < 2; w++) {
        l = (double)WL[w]; delta = 1.0 / l;
        for (int j = 0; j < 18; j++) {
            if (j == 9) continue;
            double jp = (double)j * M / (double)bb;
            for (int r = -12; r <= 12; r++) {
                double c = cform(r - jp);
                if (c < 0 || (M < 3000 && abs(r) <= 3)) {   /* singular point, or a direct check of the closed form */
                    double complex d = direct(W0[w], WL[w], r - jp, 0); double cd = cabs(d) / (l / 2);
                    if (c >= 0 && fabs(cd - c) > maxdev8) maxdev8 = fabs(cd - c);
                    c = cd;
                }
                cv[w][j][r + 12] = c;
            }
            double t = 0;
            for (i64 r = 13; r <= (mm - 1) / 2; r++) { double a = cform(r - jp), b2 = cform(-r - jp); if (a < 0 || b2 < 0) { fprintf(stderr, "sing\n"); return 1; } t += a + b2; }
            tail[w][j] = t;
        }
        for (int r = -12; r <= 12; r++) { double c = c2form(r); if (c < 0 || (M < 3000 && abs(r) <= 3)) { double complex d = direct(W0[w], WL[w], r, 1); double cd = cabs(d) / (3 * l / 8); if (c >= 0 && fabs(cd - c) > maxdev8) maxdev8 = fabs(cd - c); c = cd; } c2v[w][r + 12] = c; }
        double t = 0; for (i64 r = 13; r <= (mm - 1) / 2; r++) t += 2 * c2form(r);
        tail2[w] = t;
    }
    if (getenv("LEM8")) {          /* Lemma 8(b)-(d) against h, h2, tau_j(12), tau2(12) */
        double mx = -1, mx2 = -1, tr = 0, tr2 = 0;
        for (int w = 0; w < 2; w++) for (int j = 0; j < 18; j++) { if (j == 9) continue;
            for (int r = -12; r <= 12; r++) { double u = (r - j / 9.0) / 2, hv;
                if (fabs(fabs(u) - 1) < 1e-9) hv = 0.5; else hv = fabs((u == 0 ? 1 : sin(M_PI * u) / (M_PI * u)) / (1 - u * u));
                if (cv[w][j][r + 12] - hv > mx) mx = cv[w][j][r + 12] - hv; }
            double tj = 1e-8; for (long r = 13; r < 2000000; r++) { double a = r - j / 9.0, b2 = r + j / 9.0 - 1e-6; tj += 8.005 / (M_PI * a * (a * a - 4.000001)) + 8.005 / (M_PI * b2 * (b2 * b2 - 4.000001)); }
            if (tail[w][j] / tj > tr) tr = tail[w][j] / tj; }
        for (int w = 0; w < 2; w++) { for (int r = -12; r <= 12; r++) { if (!r) continue; double u = r / 2.0, hv;
                if (fabs(fabs(u) - 1) < 1e-9) hv = 2.0 / 3; else if (fabs(fabs(u) - 2) < 1e-9) hv = 1.0 / 6;
                else hv = fabs(sin(M_PI * u) / (M_PI * u) / ((1 - u * u) * (1 - u * u / 4)));
                if (c2v[w][r + 12] - hv > mx2) mx2 = c2v[w][r + 12] - hv; }
            double t2 = 1e-8; for (long r = 13; r < 2000000; r++) t2 += 2 * 128.01 / (M_PI * pow(r - 4.000001, 5));
            if (tail2[w] / t2 > tr2) tr2 = tail2[w] / t2; }
        printf("LEM8 M %lld: max(c - h) %.3e (bound 2e-5), max(c2 - h2) %.3e, max tail/tau_j %.4f, max tail2/tau2 %.4f\n", (long long)M, mx, mx2, tr, tr2);
    }
    /* digits */
    i64 *xs = malloc(sizeof(i64) * (ndig + 10)); int nx = 0;
    static const int CLq[16] = {2,2,2,2,2,2,2,2,4,4,4,4,4,4,4,4}, CLt[16] = {7,11,25,29,43,47,61,65,5,13,23,31,41,49,59,67};
    for (i64 x = 1; x < mm && nx < ndig / 2; x++) {
        if (x % 3 == 0 || x % M == 0) continue;
        i64 X0 = (i64)((__int128)x * x % mm * x % mm);
        for (int c = 0; c < 16 && 1; c++) for (int sg = -1; sg <= 1; sg += 2) {
            i64 t = sg * CLt[c]; i64 num = CLq[c] * X0 - t;
            if (num % mm == 0 && ((num / mm) & 1)) { xs[nx++] = x; goto nextx; }
        }
        nextx:;
    }
    if (getenv("DIGITS")) { nx = 0; char *p = getenv("DIGITS"); while (*p && nx < ndig) { xs[nx++] = strtoll(p, &p, 10); while (*p == ',') p++; } }
    int ncls = nx;
    while (nx < ndig) { i64 x = 1 + (i64)(urand(&st) % (u64)(mm - 1)); if (x % 3 && x % M) xs[nx++] = x; }
    double worst = 0, worst2 = 0; long ncmp = 0; i64 wx = 0; int wj = -1;
    double complex *ee = malloc(sizeof(double complex) * 1);
    (void)ee;
    for (int di = 0; di < nx; di++) {
        i64 x = xs[di]; i64 s = (i64)((__int128)x * x % mm), q2 = (i64)((__int128)x * x / mm);
        double N[13];
        for (int r = 1; r <= 12; r++) { i64 v = (i64)((__int128)r * s % M); if (v > M / 2) v -= M; N[r] = (double)llabs(v); }
        i64 a0s[3] = { ((T + 1) % mm * s - q2 - 1) % mm, (q2 + T % mm * s) % mm, 0 };
        for (int k = 0; k < 2; k++) { a0s[k] %= mm; if (a0s[k] < 0) a0s[k] += mm; }
        for (int pg = 0; pg < 3; pg++) {
            int w = pg < 2 ? 0 : 1; i64 th0 = W0[w], L = WL[w]; l = (double)L;
            /* collect phi(a_i), a_i */
            double complex S[18] = {0}; double S2 = 0;
            i64 a = a0s[pg];
            for (i64 i = 0; i < T; i++) {
                if (a >= th0 && a < th0 + L) {
                    double ph = 0.5 * (1 - cos(2 * M_PI * (a - th0) / (double)L));
                    S2 += ph * ph;
                    for (int j = 0; j < 18; j++) { if (j == 9) continue; double ang = -2 * M_PI * fmod((double)j * M * (double)a, (double)bb) / (double)bb; S[j] += ph * cexp(I * ang); }
                }
                a += s; if (a >= mm) a -= mm;
            }
            double main0 = T * l / (2 * m);
            for (int j = 0; j < 18; j++) {
                if (j == 9) continue;
                double jp = (double)j * M / (double)bb;
                double err = 0;
                if (j) err += cform(-jp) / (T * sin(M_PI / 9));
                for (int r = -12; r <= 12; r++) { if (!r) continue; double nn = N[abs(r)]; err += cv[w][j][r + 12] * fmin(1.0, m / (2.0 * T * nn)); }
                err += tail[w][j];
                double dev = cabs(S[j] - (j == 0 ? main0 : 0));
                double ratio = dev / (main0 * err);
                ncmp++;
                if (ratio > worst) { worst = ratio; wx = x; wj = j; }
            }
            double err2 = 0;
            for (int r = -12; r <= 12; r++) { if (!r) continue; err2 += c2v[w][r + 12] * fmin(1.0, m / (2.0 * T * N[abs(r)])); }
            err2 += tail2[w];
            double main2 = 3 * T * l / (8 * m);
            double r2 = fabs(S2 - main2) / (main2 * err2); ncmp++;
            if (r2 > worst2) worst2 = r2;
        }
    }
    printf("M %lld m %lld T %lld digits %d (class %d) comparisons %ld worst_ratio %.4f (x=%lld j=%d) worst_ratio_phi2 %.4f closedform_maxdev %.2e\n",
           (long long)M, (long long)mm, (long long)T, nx, ncls, ncmp, worst, (long long)wx, wj, worst2, maxdev8);
    return 0;
}
