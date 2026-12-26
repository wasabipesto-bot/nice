/* Audit of Theorem S2' (W3/C4-M16.md section 1), written from the statement as verified by the auditor.
   Part B: every column pair y < y' of a prime set (p, s): the largest joint window class against
           S2' (rounded constants) and against the unrounded Step-4 form; mutant N/(2 sqrt q).
   Part A: pairs (y0, y0 + delta), y0 in {0, 1}, every delta < B, every 1 <= h < K:
           T_h directly (exact phase reduction), T_h by the Gauss-sum identity, |G| <= sqrt(gcd(2,q')q'),
           the per-h bound, and the Step-2 inequality |class| <= (pi^2/(4K))(W + 2 sum (1-h/K)|T_h|).
   Part G: Lemma G, sum_{h<=H} c_h <= gamma_p H for q = p^t.
   Usage: s2aud B p s   |   s2aud A p s   |   s2aud G
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>

typedef __int128 i128;
static const double PI = 3.14159265358979323846;

static long long ipow(long long p, int s) { long long r = 1; while (s--) r *= p; return r; }
static long long gcdll(long long a, long long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long long t = a % b; a = b; b = t; } return a; }
static int vp(long long d, long long p) { int v = 0; while (d % p == 0) { d /= p; v++; } return v; }

/* e(num/den), with num reduced exactly modulo den first */
static void ephase(i128 num, long long den, double *re, double *im) {
    i128 r = num % den; if (r < 0) r += den;
    double t = 2.0 * PI * (double)(long long)r / (double)den;
    *re = cos(t); *im = sin(t);
}

static long long P, S, B, N, P2, K;
static uint32_t *Wt; /* Wt[y*N + (x-B)] */

static void windows(void) {
    Wt = malloc(sizeof(uint32_t) * B * N);
    for (long long y = 0; y < B; y++)
        for (long long x = B; x < P * B; x++) {
            i128 n = (i128)x * B + y;
            i128 c = n * n * n;
            Wt[y * N + (x - B)] = (uint32_t)((long long)((c / P2) % B));
        }
}

static uint32_t *cnt, *stamp; static uint32_t stampc = 0;
static long long joint(long long y, long long y2) {
    stampc++;
    long long best = 0;
    for (long long i = 0; i < N; i++) {
        uint64_t key = (uint64_t)Wt[y * N + i] * B + Wt[y2 * N + i];
        if (stamp[key] != stampc) { stamp[key] = stampc; cnt[key] = 0; }
        cnt[key]++; if (cnt[key] > best) best = cnt[key];
    }
    return best;
}

static double gam(long long p) { return p == 2 ? 1.0 + sqrt(2.0) : 1.0 + 1.0 / sqrt((double)p); }
static double gp(long long p) { return p == 2 ? 2.0 : 1.0; }

static long long qof(long long d) { return P * B / gcdll(3 * d, P * B); }

static double s2p_bound(long long q) { /* rounded statement */
    double Cb = 24.36 * sqrt(gp(P)) * (double)P / (double)(P - 1);
    return 3.085 * gam(P) * (double)N / sqrt((double)q) + Cb * sqrt((double)(P * B)) + 6.169 * (double)P;
}
static double step4_bound(long long q) { /* unrounded: (pi^2/4)[W/K + gamma W/sqrt q + (pi^2/(4R)) sqrt g q^(3/2)], rho = 1/4 */
    long long R = (N + 3) / 4; long long W = N + R - 1;
    return (PI * PI / 4.0) * ((double)W / K + gam(P) * W / sqrt((double)q) + (PI * PI / (4.0 * R)) * sqrt(gp(P)) * pow((double)q, 1.5));
}

static void partB(void) {
    windows();
    cnt = calloc(B * B, sizeof(uint32_t)); stamp = calloc(B * B, sizeof(uint32_t));
    long long pairs = 0, fail = 0, fail4 = 0, mut = 0; double worst = 0, worst4 = 0; long long wy = 0, wy2 = 0, wc = 0;
    long long maxclass = 0;
    for (long long y = 0; y < B; y++)
        for (long long y2 = y + 1; y2 < B; y2++) {
            long long c = joint(y, y2); long long q = qof(y2 - y);
            double b1 = s2p_bound(q), b4 = step4_bound(q);
            pairs++;
            if (c > b1) fail++;
            if (c > b4) fail4++;
            if ((double)c > (double)N / (2.0 * sqrt((double)q))) mut++;
            if (c / b1 > worst) { worst = c / b1; wy = y; wy2 = y2; wc = c; }
            if (c / b4 > worst4) worst4 = c / b4;
            if (c > maxclass) maxclass = c;
        }
    printf("B p=%lld s=%lld B=%lld N=%lld pairs=%lld fail_S2'=%lld fail_step4=%lld worst_ratio=%.5f (y=%lld y'=%lld class=%lld q=%lld) worst_step4=%.5f maxclass=%lld mutant_N/(2sqrt q)_exceeded=%lld\n",
           P, S, B, N, pairs, fail, fail4, worst, wy, wy2, wc, qof(wy2 - wy), worst4, maxclass, mut);
}

static void partA(void) {
    windows();
    cnt = calloc(B * B, sizeof(uint32_t)); stamp = calloc(B * B, sizeof(uint32_t));
    long long R = (N + 3) / 4; long long M = N + R - 1; /* W = M */
    long long J0 = B - R + 1, J1 = P * B - 1;           /* J = [J0, J1], M integers */
    long long X0 = J0, X1 = J1 + R - 1;                 /* support of w */
    long long nx = X1 - X0 + 1;
    long long *wR = malloc(sizeof(long long) * nx);    /* R*w(x) */
    for (long long x = X0; x <= X1; x++) {
        long long c = 0; for (long long i = 0; i < R; i++) { long long t = x - i; if (t >= J0 && t <= J1) c++; }
        wR[x - X0] = c;
    }
    /* check w = 1 on I and sum w = M */
    long long sw = 0; int bad = 0;
    for (long long x = X0; x <= X1; x++) { sw += wR[x - X0]; if (x >= B && x < P * B && wR[x - X0] != R) bad = 1; }
    printf("A p=%lld s=%lld K=%lld R=%lld W=%lld sumw*R==W*R:%d w==1 on I:%d\n", P, S, K, R, M, sw == M * R, !bad);
    long long cases = 0, fid = 0, fper = 0, fG = 0, fstep2 = 0, nq1 = 0, nq2 = 0;
    double maxdiff = 0, maxrel = 0, maxper = 0, maxstep2 = 0, maxG = 0;
    for (int y0 = 0; y0 <= 1; y0++)
        for (long long d = 1; y0 + d < B; d++) {
            long long y = y0, y2 = y0 + d, sig = y + y2;
            long long q = qof(d);
            double sumabs = 0;
            for (long long h = 1; h < K; h++) {
                /* direct: h f(x) = h*3d(Bx^2 + sig x)/(pB^2) */
                double tr = 0, ti = 0;
                for (long long x = X0; x <= X1; x++) {
                    double re, im; i128 num = (i128)h * 3 * d * ((i128)B * x * x + (i128)sig * x);
                    ephase(num, P2, &re, &im); tr += wR[x - X0] * re; ti += wR[x - X0] * im;
                }
                tr /= R; ti /= R;
                /* Gauss form */
                long long g = gcdll(3 * d * h, P * B);
                long long a = (3 * d * h) / g, qp = (P * B) / g;
                if (qp != q / gcdll(h, q)) { printf("q' mismatch p=%lld s=%lld d=%lld h=%lld\n", P, S, d, h); }
                if (qp == 1) nq1++; if (qp == 2) nq2++;
                double gr = 0, gi = 0;
                long long den = P2 * qp;
                for (long long k = 0; k < qp; k++) {
                    /* xi_k = (3 d sig h qp + k P2) / (P2 qp) */
                    i128 xn = (i128)3 * d * sig * h * qp + (i128)k * P2;
                    double wr = 0, wi = 0;
                    for (long long x = X0; x <= X1; x++) { double re, im; ephase(xn * x, den, &re, &im); wr += wR[x - X0] * re; wi += wR[x - X0] * im; }
                    wr /= R; wi /= R;
                    double Gr = 0, Gi = 0;
                    for (long long r = 0; r < qp; r++) { double re, im; ephase((i128)a * r * r - (i128)k * r, qp, &re, &im); Gr += re; Gi += im; }
                    double Gabs = sqrt(Gr * Gr + Gi * Gi), Gb = sqrt((double)gcdll(2, qp) * qp);
                    if (Gabs > Gb * (1 + 1e-9)) fG++;
                    if (Gabs / Gb > maxG) maxG = Gabs / Gb;
                    gr += wr * Gr - wi * Gi; gi += wr * Gi + wi * Gr;
                }
                gr /= qp; gi /= qp;
                double diff = hypot(gr - tr, gi - ti); double Th = hypot(tr, ti);
                if (diff > maxdiff) maxdiff = diff;
                if (diff / M > maxrel) maxrel = diff / M;
                if (diff > 1e-7 * M) fid++;
                double per = sqrt((double)gcdll(2, qp) / qp) * ((double)M + PI * PI * (double)qp * qp / (4.0 * R));
                if (Th > per * (1 + 1e-12)) fper++;
                if (Th / per > maxper) maxper = Th / per;
                sumabs += (1.0 - (double)h / K) * Th;
                cases++;
            }
            long long c = joint(y, y2);
            double s2 = (PI * PI / (4.0 * K)) * ((double)M + 2 * sumabs);
            if (c > s2) fstep2++;
            if (c / s2 > maxstep2) maxstep2 = c / s2;
        }
    printf("A p=%lld s=%lld cases=%lld (q'=1: %lld, q'=2: %lld) identity_fail(>1e-7 W)=%lld maxdiff=%.3e maxdiff/W=%.3e G_fail=%lld max|G|/sqrt(g'q')=%.6f perh_fail=%lld max_ratio_perh=%.5f step2_fail=%lld max_class/step2=%.5f\n",
           P, S, cases, nq1, nq2, fid, maxdiff, maxrel, fG, maxG, fper, maxper, fstep2, maxstep2);
}

static void partG(void) {
    long long ps[] = {2, 3, 5, 7, 11, 13};
    for (int i = 0; i < 6; i++) {
        long long p = ps[i]; double worst = 0; long long fails = 0;
        for (int t = 1; ipow(p, t) <= 5000000; t++) {
            long long q = ipow(p, t); double sum = 0;
            for (long long H = 1; H <= 200000; H++) {
                double c;
                if (p == 2) { long long gh = gcdll(H, q); long long qp = q / gh; c = sqrt((double)((qp % 2 == 0) ? 2 : 1) * gh); }
                else c = sqrt((double)gcdll(H, q));
                sum += c;
                double r = sum / (gam(p) * H); if (r > worst) worst = r; if (r > 1 + 1e-12) fails++;
            }
        }
        printf("G p=%lld worst sum/(gamma H)=%.6f fails=%lld (q=p^t<=5e6, H<=2e5)\n", p, worst, fails);
    }
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    if (argv[1][0] == 'G') { partG(); return 0; }
    P = atoll(argv[2]); S = atoll(argv[3]); B = ipow(P, S); N = (P - 1) * B; P2 = P * B * B; K = B / 2;
    if (argv[1][0] == 'B') partB(); else partA();
    return 0;
}
