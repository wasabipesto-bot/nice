/* ktB.c -- XII-10 kill test KT-B: the sums P(jM), Q(jM) of the certificate for digits with 3 !| x, with the Hann
 * weights of PROOF section 6 and with the median split of XII-5 (for comparison).  cc -O2 -o ktB ktB.c -lm
 *
 * stdin: lines "M x".  m = 9M, b = m + 1, E = ceil(177 m/2000), T = (E - 5)/2, s = x^2 mod m, x^2 = q2 m + s.
 *   low end : a_i = [(T + 1 + i) s - q2 - 1]_m,  high end: a_i = [q2 + (z2 + T + i) s]_m,  b_j = [j s]_m  (0 <= i, j < T).
 * Hann weights: theta = (m + 1)/2;  phi_a(a) = (1 - cos(2 pi (a - theta)/(m - theta)))/2 on a >= theta,
 *               phi_b(a) = (1 - cos(2 pi a/theta))/2 on a < theta.
 * stdout, per digit, three lines  "H M x seq Zrel Nrel |P_1| ... |P_17|"  (seq = aL, aH, bQ):
 *     Zrel = (sum phi) / (T * l/(2m)),  Nrel = (sum phi^2/(sum phi)^2) / (3m/(2 l T)),  |P_j| = |sum phi e(-jM a/b)|/sum phi,
 * and one line  "V M x end |V_1| ... |V_17|"  per end with the median split (|V| = |P||Q|).
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <complex.h>

typedef uint64_t u64;
typedef unsigned __int128 u128;

static u64 *A, *Bq, *W;

/* the sequence is a_i = (a0 + i s) mod m; phases are advanced by multiplication and re-synchronised with exact
 * trigonometry every 2048 steps (drift below 1e-12) */
static void hann(u64 a0, u64 s, u64 T, u64 m, u64 M, int upper, double *Zrel, double *Nrel, double *P) {
    u64 b = m + 1, theta = (m + 1) / 2;
    u64 l = upper ? m - theta : theta;
    double Z = 0, Z2 = 0; double complex S[18];
    for (int j = 0; j < 18; j++) S[j] = 0;
    double as = -2.0 * M_PI * (double)(u64)(((u128)M * s) % b) / (double)b;
    double aw = -2.0 * M_PI * (double)(u64)(((u128)M * (b - m % b)) % b) / (double)b;   /* a -> a - m: phase e(+M m/b) = e(-M (b-m)/b) */
    double complex zs = cos(as) + I * sin(as), zw = cos(aw) + I * sin(aw);
    double hs = 2.0 * M_PI * (double)s / (double)l, hw = -2.0 * M_PI * (double)m / (double)l;
    double complex hstep = cos(hs) + I * sin(hs), hwrap = cos(hw) + I * sin(hw);
    u64 v = a0; double complex z = 0, h = 0;
    for (u64 i = 0; i < T; i++) {
        if ((i & 2047) == 0) {
            u64 r = (u64)(((u128)M * v) % b);
            double ang = -2.0 * M_PI * (double)r / (double)b;
            z = cos(ang) + I * sin(ang);
            double ha = 2.0 * M_PI * ((double)v - (double)(upper ? theta : 0)) / (double)l;
            h = cos(ha) + I * sin(ha);
        }
        int in = upper ? (v >= theta) : (v < theta);
        if (in) {
            double ph = 0.5 * (1.0 - creal(h));
            Z += ph; Z2 += ph * ph;
            double complex w = z;
            for (int j = 1; j <= 17; j++) { S[j] += ph * w; w *= z; }
        }
        v += s; z *= zs; h *= hstep;
        if (v >= m) { v -= m; z *= zw; h *= hwrap; }
    }
    *Zrel = Z / ((double)T * (double)l / (2.0 * (double)m));
    *Nrel = (Z2 / (Z * Z)) / (3.0 * (double)m / (2.0 * (double)l * (double)T));
    for (int j = 1; j <= 17; j++) P[j] = cabs(S[j]) / Z;
}

static int cmp_u64(const void *p, const void *q) { u64 a = *(const u64 *)p, b = *(const u64 *)q; return a < b ? -1 : a > b; }

/* median split of [X5.4]: returns |P(jM)| |Q(jM)| for j = 1..17 */
static void median(const u64 *a, const u64 *bq, u64 T, u64 m, u64 M, double *V) {
    u64 b = m + 1, n2 = (T + 1) / 2;
    for (u64 i = 0; i < T; i++) W[i] = a[i];
    qsort(W, T, sizeof(u64), cmp_u64);
    u64 a_hi = W[T - n2], a_lo = W[n2 - 1];           /* a_(T-n2+1), a_(n2)  (1-based order statistics) */
    for (u64 i = 0; i < T; i++) W[i] = bq[i];
    qsort(W, T, sizeof(u64), cmp_u64);
    u64 b_lo = W[n2 - 1], b_hi = W[T - n2];
    int top = a_hi >= b_lo;                           /* I = n2 largest a, J = n2 smallest b; else the reverse */
    double complex SP[18], SQ[18];
    for (int j = 0; j < 18; j++) SP[j] = SQ[j] = 0;
    for (u64 i = 0; i < T; i++) {
        int ina = top ? (a[i] >= a_hi) : (a[i] <= a_lo);
        int inb = top ? (bq[i] <= b_lo) : (bq[i] >= b_hi);
        if (ina) {
            u64 r = (u64)(((u128)M * a[i]) % b); double ang = -2.0 * M_PI * (double)r / (double)b;
            double complex z = cos(ang) + I * sin(ang), w = z;
            for (int j = 1; j <= 17; j++) { SP[j] += w; w *= z; }
        }
        if (inb) {
            u64 r = (u64)(((u128)M * bq[i]) % b); double ang = -2.0 * M_PI * (double)r / (double)b;
            double complex z = cos(ang) + I * sin(ang), w = z;
            for (int j = 1; j <= 17; j++) { SQ[j] += w; w *= z; }
        }
    }
    for (int j = 1; j <= 17; j++) V[j] = cabs(SP[j]) * cabs(SQ[j]) / ((double)n2 * (double)n2);
}

int main(int argc, char **argv) {
    int domed = argc > 1 ? atoi(argv[1]) : 1;
    unsigned long long Mi, xi;
    size_t cap = 0;
    while (scanf("%llu %llu", &Mi, &xi) == 2) {
        u64 M = Mi, x = xi, m = 9 * M, b = m + 1;
        u64 E = (177 * m + 1999) / 2000, T = (E - 5) / 2;
        if (T > cap) { cap = T; A = realloc(A, 8 * cap); Bq = realloc(Bq, 8 * cap); W = realloc(W, 8 * cap); }
        u128 x2 = (u128)x * x; u64 q2 = (u64)(x2 / m), s = (u64)(x2 % m);
        u64 q2m = q2 % m;
        double Zr, Nr, P[18], V[18];
        /* b_j */
        { u64 v = 0; for (u64 j = 0; j < T; j++) { Bq[j] = v; v += s; if (v >= m) v -= m; } }
        hann(0, s, T, m, M, 0, &Zr, &Nr, P);
        printf("H %llu %llu bQ %.6f %.6f", Mi, xi, Zr, Nr); for (int j = 1; j <= 17; j++) printf(" %.5f", P[j]); printf("\n");
        for (int end = 0; end < 2; end++) {
            u64 v;
            if (end == 0) v = (u64)((((u128)(T + 1) * s) % m + m - (q2m + 1) % m) % m);
            else { u64 z2 = (x2 < m) ? 1 : 0; v = (u64)((q2m + ((u128)(z2 + T) * s) % m) % m); }
            for (u64 i = 0; i < T; i++) { A[i] = v; v += s; if (v >= m) v -= m; }
            hann(A[0], s, T, m, M, 1, &Zr, &Nr, P);
            printf("H %llu %llu %s %.6f %.6f", Mi, xi, end ? "aH" : "aL", Zr, Nr); for (int j = 1; j <= 17; j++) printf(" %.5f", P[j]); printf("\n");
            if (domed) {
                median(A, Bq, T, m, M, V);
                printf("V %llu %llu %s", Mi, xi, end ? "high" : "low"); for (int j = 1; j <= 17; j++) printf(" %.5f", V[j]); printf("\n");
            }
        }
        fflush(stdout);
    }
    printf("KTB-END\n");
    return 0;
}
