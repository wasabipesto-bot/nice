/* reading B: pass-2 grid (Proposition 2 rule) over every (g, Q, u) individually.
   usage: grid2 M alpha gmin gmax Qmax umax N   -> prints every case with 2Q+u > floor(1/alpha) where (L2) does NOT fail,
   and the worst ratio rhs/pi- per g. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static double PI = 3.14159265358979323846;
static int N;
static void trap(double a, double b, double *A0, double *Sh) {
    double s0 = 0, sh = 0, c = 1.0 / (PI * PI * b);
    double xa = PI * a, xb = PI * b, ca = 2 * cos(xa), cb = 2 * cos(xb);
    double sa0 = 0, sa1 = sin(xa), sb0 = 0, sb1 = sin(xb);
    for (int n = 1; n <= N; n++) {
        if (n % 4096 == 0) { sa1 = sin(xa * n); sa0 = sin(xa * (n - 1)); sb1 = sin(xb * n); sb0 = sin(xb * (n - 1)); }
        double v = fabs(sa1 * sb1) * c / ((double)n * n);
        s0 += v; sh += v * sqrt((double)n);
        double t = ca * sa1 - sa0; sa0 = sa1; sa1 = t; t = cb * sb1 - sb0; sb0 = sb1; sb1 = t;
    }
    *A0 = (a + 2 * s0 + 2 * c / N) * (1 + 1e-9); *Sh = (2 * sh + 4 * c / sqrt((double)N)) * (1 + 1e-9);
}
static int rad(int g) { int r = 1; for (int p = 2; p <= g; p++) if (g % p == 0) { int q = 1; for (int k = 2; k < p; k++) if (p % k == 0) q = 0; if (q) r *= p; } return r; }
static int dmax[] = {0, 1, 2, 3, 8, 5, 6, 7, 8, 27, 10, 11, 24, 13};
int main(int argc, char **argv) {
    double m = atof(argv[1]), alpha = atof(argv[2]); int gmin = atoi(argv[3]), gmax = atoi(argv[4]), Qmax = atoi(argv[5]), umax = atoi(argv[6]); N = atoi(argv[7]);
    int bar = (int)floor(1 / alpha + 1e-12);
    double rho = 0.0005;
    for (int g = gmin; g <= gmax; g++) {
        int step = g == 1 ? 1 : rad(g); if (g == 8) step = 8;
        double d = dmax[g], worst = 0; int wQ = 0, wu = 0, ncase = 0, nhold = 0;
        for (int Q = 1; Q <= Qmax; Q++) for (int u = step; u <= umax; u += step) {
            if (2 * Q + u <= bar) continue;
            ncase++;
            double iota = alpha - 5 / m, a1 = alpha - 2 * rho - 9 / m;
            double f = 1 - a1 * u; if (f < 0) f = 0;
            double S = iota - f / (2 * Q) - u / (2 * m);
            if (S <= 0) { printf("g=%d Q=%d u=%d S<=0\n", g, Q, u); nhold++; continue; }
            double be = 0.26 * S, ga = 0.26 * S, nu = 0.03 * S;
            double tb = f / (2 * Q) + u / (2 * m) + nu;
            double T2 = floor(m * fmin(nu / u, rho / Q));
            if (!(g * tb < 1 && (tb + 2 * ga) * g + 2 * g / m < 1)) { printf("g=%d Q=%d u=%d inadmissible\n", g, Q, u); nhold++; continue; }
            double pim = g * (iota - be - tb - ga - 2 / m);
            double U0, Uh, P0, Ph;
            trap((iota - be) * g, be * g, &U0, &Uh);
            double aP = (tb + ga) * g + 2 * g / m;
            trap(aP, ga * g, &P0, &Ph);
            double omp = P0 - aP + 1 - aP;
            double B0 = U0 * omp - (iota - be) * g * (1 - aP), B1 = Uh * omp + U0 * Ph;
            double rhs = sqrt((double)Q) * pow(d / m, 0.25) * B1 + sqrt(m) / T2 * B0;
            double r = rhs / pim;
            if (r >= 1) { nhold++; printf("g=%d Q=%d u=%d (L2) HOLDS (not excluded): pi- %.4e rhs %.4e\n", g, Q, u, pim, rhs); }
            if (r > worst) { worst = r; wQ = Q; wu = u; }
        }
        printf("g=%d cases %d not-excluded %d worst rhs/pi- %.4f at Q=%d u=%d\n", g, ncase, nhold, worst, wQ, wu);
        fflush(stdout);
    }
    return 0;
}
