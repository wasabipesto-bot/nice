/* Referee checks for Theorem W (EX/Q-FOURFOLD.md), heavier steps, in C.
   stepsc sq      : T2  Step 1 square count over ALL intervals D of Z/b^mu
   stepsc phi     : T3  (F1),(F2),(F3) for phi = D * kappa^k
   stepsc weyl    : T4  Step 5 Weyl inequality, exhaustive over a != 0, beta, intervals
   stepsc diag B RHO SIG KAP MU M0 ITERS SEED : T5 the Step-6b chain with adversarial F (hill climb)
   Every line prints a worst ratio; <= 1 means the inequality held. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>

static long ipow(long b, int e) { long r = 1; while (e-- > 0) r *= b; return r; }
static double complex ee(double x) { return cexp(2.0 * M_PI * I * x); }

/* ---------------- T2 ---------------- */
static void t_sq(void) {
    int bs[3] = {3, 5, 7}, mumax[3] = {8, 5, 4};
    double worstA = -1e9, worstB = 0;
    for (int ib = 0; ib < 3; ib++) {
        long b = bs[ib];
        for (int mu = 1; mu <= mumax[ib]; mu++) {
            long M = ipow(b, mu);
            long *cnt = calloc(2 * M + 1, sizeof(long));
            for (long x = 0; x < M; x++) cnt[(x * x) % M]++;
            long *pre = calloc(2 * M + 1, sizeof(long));
            for (long v = 0; v < 2 * M; v++) pre[v + 1] = pre[v] + cnt[v % M];
            double second = (1 + mu * log((double)b)) * pow((double)b, mu / 2.0) / (1 - 1 / sqrt(3.0));
            double wA = -1e9, wB = 0;
            for (long l = 1; l <= M; l++) {
                long mx = 0;
                for (long st = 0; st < M; st++) { long c = pre[st + l] - pre[st]; if (c > mx) mx = c; }
                double a = (mx - l) / second, bb = mx / (l + second);
                if (a > wA) wA = a; if (bb > wB) wB = bb;
            }
            printf("T2 b=%ld mu=%d: max (count-|D|)/second = %.4f ; max count/(|D|+second) = %.4f\n", b, mu, wA, wB);
            if (wA > worstA) worstA = wA; if (wB > worstB) worstB = wB;
            free(cnt); free(pre);
        }
    }
    printf("T2 WORST: (count-|D|)/second = %.4f ; count/(|D|+second) = %.4f\n", worstA, worstB);
}

/* ---------------- T3 ---------------- */
static double complex Dfun(long H, long b, int mu, int lam) {
    long M = ipow(b, lam), P = ipow(b, mu);
    long h = ((H % M) + M) % M;
    if (h == 0) return 1.0;
    return (1 - ee(-(double)h * P / M)) / (1 - ee(-(double)h / M)) / (double)P;
}
static double complex Kfun(long H, long b, long C, int lam) {
    long M = ipow(b, lam);
    long h = ((H % M) + M) % M;
    if (h == 0) return 1.0;
    return (1 - ee((double)h * C / M)) / (1 - ee((double)h / M)) / (double)C;
}
static void t_phi(void) {
    struct { long b; int mu, w, dl; } cs[] = {{3,6,2,1},{3,6,2,2},{3,7,2,1},{3,6,3,1},{3,7,3,2},{5,4,2,1},{5,5,2,1},{5,5,2,2},{7,3,2,1},{7,4,2,1}};
    double wF1 = 0, wF2 = 0, wF3 = 0;
    for (unsigned c = 0; c < sizeof(cs) / sizeof(cs[0]); c++) {
        long b = cs[c].b; int mu = cs[c].mu, w = cs[c].w, dl = cs[c].dl; int lam = mu + w;
        long M = ipow(b, lam), Q = ipow(b, w), C = ipow(b, mu - dl), P = ipow(b, mu);
        long kmax = ipow(b, dl);
        for (long k = 1; k <= kmax; k = (k < 3 ? k + 1 : k * 2)) {
            double Lam = 3.5 + dl * log((double)b);
            double mF1 = 0, mF2 = 0;
            for (long h = 0; h < Q; h++) {
                double s1 = 0, s2 = 0;
                for (long t = 0; t < P; t++) {
                    long H = h + t * Q;
                    double complex D = Dfun(H, b, mu, lam), K = Kfun(H, b, C, lam);
                    s2 += cabs(D) * cabs(D);
                    s1 += cabs(D) * pow(cabs(K), (double)k);
                }
                if (fabs(s2 - 1) > mF1) mF1 = fabs(s2 - 1);
                if (s1 / Lam > mF2) mF2 = s1 / Lam;
            }
            /* F3: j with M0 = b^(w+dl+j) < M/2, i.e. need mu > dl + j */
            for (int j = 1; dl + j < mu; j++) {
                long M0 = ipow(b, w + dl + j);
                double mx = 0;
                for (long h = 0; h < Q; h++) {
                    double s = 0;
                    for (long t = 0; t < P; t++) {
                        long H = h + t * Q; long Hc = H % M; if (Hc > M / 2) Hc -= M;
                        if (labs(Hc) > M0) s += cabs(Dfun(H, b, mu, lam)) * pow(cabs(Kfun(H, b, C, lam)), (double)k);
                    }
                    if (s > mx) mx = s;
                }
                double bound = pow((double)b, -(double)j * k);
                if (mx / bound > wF3) wF3 = mx / bound;
            }
            if (mF1 > wF1) wF1 = mF1; if (mF2 > wF2) wF2 = mF2;
        }
        printf("T3 b=%ld mu=%d w=%d delta=%d done\n", b, mu, w, dl);
    }
    printf("T3 WORST: (F1) |sum|D|^2 - 1| = %.2e ; (F2) sum|phi|/Lambda_delta = %.4f ; (F3) tail/b^(-jk) = %.4f\n", wF1, wF2, wF3);
}

/* ---------------- T4 ---------------- */
static void t_weyl(void) {
    struct { long b; int lam; } cs[] = {{3,2},{3,3},{3,4},{5,2},{5,3},{7,2}};
    double worst = 0; long wa = 0, wbeta = 0, wN = 0; long wb = 0;
    for (unsigned c = 0; c < sizeof(cs) / sizeof(cs[0]); c++) {
        long b = cs[c].b; int lam = cs[c].lam; long M = ipow(b, lam);
        double complex *z = malloc(sizeof(double complex) * 4 * M);
        double complex *pre = malloc(sizeof(double complex) * (4 * M + 1));
        double cw = 0;
        for (long a = 1; a < M; a++) {
            long v = 0, t = a; while (t % b == 0) { t /= b; v++; }
            double q = (double)ipow(b, lam - v);
            for (long beta = 0; beta < M; beta++) {
                pre[0] = 0;
                for (long n = 0; n < 4 * M; n++) {
                    long ph = ((a * ((n * n) % M)) % M + (beta * n) % M) % M;
                    z[n] = ee((double)ph / M); pre[n + 1] = pre[n] + z[n];
                }
                for (long N = 1; N <= 3 * M; N++) {
                    double rhs = N + 2 * (N / q + 1) * (N + q * (1 + log(q)));
                    for (long st = 0; st < M; st++) {
                        double l = cabs(pre[st + N] - pre[st]); l = l * l;
                        if (l / rhs > cw) { cw = l / rhs; }
                        if (l / rhs > worst) { worst = l / rhs; wa = a; wbeta = beta; wN = N; wb = b; }
                    }
                }
            }
        }
        printf("T4 b=%ld lam=%d: worst |sum|^2 / (N + 2(N/q+1)(N+q(1+ln q))) = %.4f\n", b, lam, cw);
        free(z); free(pre);
    }
    printf("T4 WORST %.4f (b=%ld a=%ld beta=%ld N=%ld)\n", worst, wb, wa, wbeta, wN);
}

/* ---------------- T5 ---------------- */
static long B, Qm, Mm, M0, Rr, Ss, Np; static int RHO, SIG, KAP, MU, W, LAM, DL, KK;
static double *omg, *mass, *gabs; /* omega(d) for |d|<=2M0, mass(e), |ghat#(H)| for |H|<=M0 */
static double complex *Fv, *Fh;
static double *phiabs;

static void dft(void) {
    for (long h = 0; h < Qm; h++) {
        double complex s = 0;
        for (long y = 0; y < Qm; y++) s += Fv[y] * ee(-(double)((h * y) % Qm) / Qm);
        Fh[h] = s / Qm;
    }
    for (long H = -M0; H <= M0; H++) gabs[H + M0] = cabs(Fh[((H % Qm) + Qm) % Qm]) * phiabs[H + M0];
}
static double X6b(void) {
    double tot = 0;
    for (long e = -2 * M0; e <= 2 * M0; e++) {
        double me = mass[e + 2 * M0]; if (me == 0) continue;
        for (long d = -2 * M0; d <= 2 * M0; d++) {
            double od = omg[d + 2 * M0];
            double s = 0;
            long lo = -M0, hi = M0;
            if (lo < -M0 - d) lo = -M0 - d; if (hi > M0 - d) hi = M0 - d;
            if (lo < -M0 - e) lo = -M0 - e; if (hi > M0 - e) hi = M0 - e;
            if (lo < -M0 - d - e) lo = -M0 - d - e; if (hi > M0 - d - e) hi = M0 - d - e;
            for (long h = lo; h <= hi; h++)
                s += gabs[h + M0] * gabs[h + e + M0] * gabs[h + d + M0] * gabs[h + d + e + M0];
            tot += od * me * s;
        }
    }
    return tot;
}
static double Xi(void) {
    double best = 0;
    for (long h0 = 0; h0 < Qm; h0++) {
        double s = 0;
        for (long d = -2 * M0; d <= 2 * M0; d++) { double a = cabs(Fh[(((h0 + d) % Qm) + Qm) % Qm]); s += omg[d + 2 * M0] * a * a; }
        if (s > best) best = s;
    }
    return best;
}
static double Ek(void) {
    long T = ipow(B, KAP); double best = 0;
    for (long h0 = 0; h0 < Qm; h0++) { double s = 0; for (long d = 0; d < T; d++) { double a = cabs(Fh[(h0 + d) % Qm]); s += a * a; } if (s > best) best = s; }
    return best;
}
static void t_diag(int argc, char **argv) {
    B = atol(argv[2]); RHO = atoi(argv[3]); SIG = atoi(argv[4]); KAP = atoi(argv[5]); MU = atoi(argv[6]); M0 = atol(argv[7]);
    int iters = atoi(argv[8]); srand(atoi(argv[9]));
    W = RHO + SIG + 1 + KAP; LAM = MU + W; Qm = ipow(B, W); Mm = ipow(B, LAM); Rr = ipow(B, RHO); Ss = ipow(B, SIG);
    int L = MU + SIG; Np = ipow(B, L) - ipow(B, L - 1);
    DL = 1; KK = (int)B; if (MU - DL < 0) DL = 0; long C = ipow(B, MU - DL);
    if (4 * M0 >= Mm) { printf("need 4M0 < b^lam\n"); return; }
    omg = calloc(4 * M0 + 1, sizeof(double)); mass = calloc(4 * M0 + 1, sizeof(double));
    gabs = calloc(2 * M0 + 1, sizeof(double)); phiabs = calloc(2 * M0 + 1, sizeof(double));
    Fv = malloc(sizeof(double complex) * Qm); Fh = malloc(sizeof(double complex) * Qm);
    double Tstar = (double)Mm * (1 + RHO * log((double)B)) / (2.0 * (Rr - 1) * Np);
    double wom = 0;
    for (long d = -2 * M0; d <= 2 * M0; d++) {
        double s = 0;
        if (d == 0) s = 1; else {
            for (long r = 1; r < Rr; r++) { double v = (double)Mm / (4.0 * Np * labs(d) * r); s += (1 - (double)r / Rr) * (v < 1 ? v : 1); }
            s *= 2.0 / (Rr - 1);
            double bnd = Tstar / labs(d); if (bnd > 1) bnd = 1;
            if (s / bnd > wom) wom = s / bnd;
        }
        omg[d + 2 * M0] = s;
    }
    double wmass = 0;
    for (long e = -2 * M0; e <= 2 * M0; e++) {
        double s = 0;
        for (long t = 1; t < Ss; t++) if ((((e * t) % Qm) + Qm) % Qm == 0) s += 2 * (1 - (double)t / Ss);
        s /= (Ss - 1); mass[e + 2 * M0] = s;
        double bnd = 0; for (int tau = 0; tau < SIG; tau++) if (e % ipow(B, W - tau) == 0) bnd += pow((double)B, -tau);
        if (s > 0 && s / bnd > wmass) wmass = s / bnd;
    }
    for (long H = -M0; H <= M0; H++) phiabs[H + M0] = cabs(Dfun(H, B, MU, LAM)) * pow(cabs(Kfun(H, B, C, LAM)), (double)KK);
    long T1 = (long)ceil(Tstar);
    double mainfac = SIG * (3 + 2 * log2(4.0 * M0)) * ceil((double)T1 / ipow(B, KAP));
    printf("T5 b=%ld rho=%d sig=%d kap=%d mu=%d w=%d M0=%ld Q=%ld T*=%.2f: omega/min(1,T*/|d|) worst %.4f ; s-mass/sum_tau worst %.4f\n",
           B, RHO, SIG, KAP, MU, W, M0, Qm, Tstar, wom, wmass);
    const char *names[] = {"random", "flat digit product", "indicator b^sig|y", "e(y^2/Q)", "character e(y/Q)", "coset-concentrated", "random digit product"};
    double gw1 = 0, gw2 = 0;
    for (int fam = 0; fam < 7; fam++) {
        for (long y = 0; y < Qm; y++) {
            switch (fam) {
                case 0: Fv[y] = ee((double)rand() / RAND_MAX); break;
                case 1: { double complex p = 1; long t = y; for (int i = 0; i < W; i++) { long d = t % B; t /= B; p *= ee((double)(d * d) / B); } Fv[y] = p; } break;
                case 2: Fv[y] = (y % ipow(B, SIG) == 0) ? 1 : 0; break;
                case 3: Fv[y] = ee((double)((y * y) % Qm) / Qm); break;
                case 4: Fv[y] = ee((double)y / Qm); break;
                case 5: Fv[y] = (y % ipow(B, W - 1) == 0) ? ee((double)y / Qm) : 0; break;
                case 6: Fv[y] = 1; break;
            }
        }
        if (fam == 6) { double complex g[16][16]; for (int i = 0; i < W; i++) for (int d = 0; d < B; d++) g[i][d] = ee((double)rand() / RAND_MAX);
            for (long y = 0; y < Qm; y++) { double complex p = 1; long t = y; for (int i = 0; i < W; i++) { p *= g[i][t % B]; t /= B; } Fv[y] = p; } }
        dft();
        double x = X6b(), xi = Xi(), E = Ek();
        double r1 = x / (SIG * xi), r2 = x / (mainfac * E), r3 = SIG * xi / (mainfac * E);
        double best = r1;
        /* hill climb on F (|F| <= 1): maximise X6b / (sig Xi) */
        for (int it = 0; it < iters; it++) {
            long y = rand() % Qm; double complex old = Fv[y];
            double rr = (double)rand() / RAND_MAX;
            if (rr < 0.2) Fv[y] = 0; else Fv[y] = ee((double)rand() / RAND_MAX) * (rr < 0.4 ? (double)rand() / RAND_MAX : 1.0);
            dft();
            double x2 = X6b(), xi2 = Xi();
            double v = x2 / (SIG * xi2);
            if (v > best) best = v; else Fv[y] = old;
        }
        dft(); x = X6b(); xi = Xi(); E = Ek();
        double r1f = x / (SIG * xi), r2f = x / (mainfac * E), r3f = SIG * xi / (mainfac * E);
        printf("T5   F=%-22s start: X6b/(sig Xi)=%.4f X6b/main=%.4f sigXi/main=%.4f | after %d climbs: %.4f %.4f %.4f (X6b=%.3e)\n",
               names[fam], r1, r2, r3, iters, r1f, r2f, r3f, x);
        double m1 = r1 > r1f ? r1 : r1f, m2 = r2 > r2f ? r2 : r2f;
        if (m1 > gw1) gw1 = m1; if (m2 > gw2) gw2 = m2;
    }
    printf("T5 WORST X6b/(sig Xi) = %.4f ; X6b/main = %.4f\n", gw1, gw2);
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    if (!strcmp(argv[1], "sq")) t_sq();
    else if (!strcmp(argv[1], "phi")) t_phi();
    else if (!strcmp(argv[1], "weyl")) t_weyl();
    else if (!strcmp(argv[1], "diag")) t_diag(argc, argv);
    return 0;
}
