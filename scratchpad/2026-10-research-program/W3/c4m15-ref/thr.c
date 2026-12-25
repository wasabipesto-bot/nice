/* thr.c (referee of W3/C4-M15.md; my own program, none of the author's code): the thresholds of Theorem M, in logarithms.
 * For every prime p <= 101 and every s >= 2 with ln(pB) <= 1400 (B = p^s): Theorem M covers s iff
 *   B >= 171 p, K^3 >= 10376 c_p, M_SX >= lo, hi >= T0        (K = 1000),
 * with the caps and entries as verified in the referee report, in two versions:
 *   (A) the author's constants exactly as printed: caps /36, /52.55, /369, /214.7, /354.6, (4(8b/3+2)), /1111.6;
 *       lo entries 3.205e9, 9.885e6, 7.074e17, 1111.6; hi /393, /(4(8p/3+2));
 *   (C) the constants rounded in the safe direction from Corollary PC's printed (2.29, 262, 123):
 *       first cap /sqrt(4 * 27 * 2.29^3) = /36.013, fifth cap /(3 * 786^3)^(1/7) = /354.78, the rest as derived
 *       (52.546, 369, 214.612, 1111.57; lo 3.20512e9 * (6.87/6.87)..., see the report).
 * T0 = max{(pi^2/2) A0, (4 c_p^2 p^3 B^3/3)^(1/4)}, A0 = N_x/floor(B/2) + 2 sqrt(N_x (9 + 6 ln pB)), N_x = (p - 1) B.
 * Output per p: the covered s as intervals (both versions); then the pinned prime bases b <= 3000 with e = 1
 * (L = floor((b + 3)/5) odd, s = floor(L/2), from W3/C4-Q.md section 1) and whether each is covered (both versions).
 * Also, for the small sets with B >= 171 b: M_SX at K = 11, 100, 1000 against K b^(1/3) (where SX is weaker than trivial). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static double cp(double p) { double g = p == 2 ? 1 + sqrt(2.0) : 1 + 1 / sqrt(p); return p == 3 ? 8.0 / 3 * pow(M_PI, 4) * g * g : 2 * pow(M_PI, 4) * g * g * pow((p - 1) / p, 2); }
static double lse(double a, double b) { return a > b ? a + log1p(exp(b - a)) : b + log1p(exp(a - b)); }
static int isprime(int n) { if (n < 2) return 0; for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0; return 1; }
/* ln M_SX for base b (any), lnB, K; version v */
static double lnMSX(double b, double lnB, double K, int v) {
    double lb = log(b), lK = log(K), c[7];
    double k1 = v ? sqrt(4 * 27 * pow(2.29, 3)) : 36, k2 = v ? pow(2 * 617796.0 * 27 * pow(2.29, 3), 0.2) : 52.55, k4 = v ? cbrt(16 * 617796.0) : 214.7, k5 = v ? pow(3 * pow(617796.0, 3), 1.0 / 7) : 354.6, k7 = v ? sqrt(2 * 617796.0) : 1111.6;
    c[0] = 1.5 * lK + 0.5 * (lb + lnB) - log(k1);
    c[1] = lK + lb / 3 + 0.6 * lnB - log(k2);
    c[2] = lK + lb / 3 + lnB - log(369.0);
    c[3] = lK + 2 * lnB / 3 - log(k4);
    c[4] = lK + lb / 21 + 4 * lnB / 7 - log(k5);
    c[5] = lK + lb / 3 + lnB - log(4 * (8 * b / 3 + 2));
    c[6] = lK + lnB - lb / 6 - log(k7);
    double m = c[0]; for (int i = 1; i < 7; i++) if (c[i] < m) m = c[i]; return m;
}
static double lnA0(double p, double lnB) { double lnNx = log(p - 1) + lnB; double lnK = (p == 2) ? lnB - log(2.0) : lnB - log(2.0) + log1p(-exp(-lnB)); /* floor(B/2) */
    double t1 = lnNx - lnK, t2 = log(2.0) + 0.5 * (lnNx + log(9 + 6 * (log(p) + lnB))); return lse(t1, t2); }
static double lnT0(double p, double lnB) { double c = cp(p); double a = log(M_PI * M_PI / 2) + lnA0(p, lnB), bq = 0.25 * (log(4 * c * c / 3) + 3 * log(p) + 3 * lnB); return a > bq ? a : bq; }
static int covered(double p, int s, int v) {
    double K = 1000, lK = log(K), lnB = s * log(p), lp = log(p), c = cp(p);
    if (lnB < log(171 * p)) return 0; if (3 * lK < log(10376 * c)) return 0;
    double k3 = v ? 2 * 617796.0 * 27 * pow(4.58, 3) / 1 : 3.205e9; /* lo third: 2 * 617796 * 2594 (author) ; v: 2*617796*27*4.58^3 */
    if (v) k3 = 2 * 617796.0 * 27 * pow(4.58, 3);
    double k4 = v ? 16 * 617796.0 : 9.885e6, k5 = v ? 3 * pow(617796.0, 3) : 7.074e17, k6 = v ? sqrt(2 * 617796.0) : 1111.6;
    double lo = log(M_PI * M_PI / 2) + lnA0(p, lnB); double e[5];
    e[0] = log(12.0); e[1] = log(k3) + 3 * log(c) + 4 * lp / 3 - 5 * lK; e[2] = log(k4) + 2 * log(c) + 2 * lp - 3 * lK;
    e[3] = (log(k5) + 6 * log(c) + 17 * lp / 3 + 2 * lnB - 7 * lK) / 5; e[4] = log(k6) + log(c) + 7 * lp / 6 - lK;
    for (int i = 0; i < 5; i++) if (e[i] > lo) lo = e[i];
    double hi = lnT0(p, lnB); double h2 = lK + lp / 3 + lnB - log(393.0), h3 = lK + lp / 3 + lnB - log(4 * (8 * p / 3 + 2)); if (h2 < hi) hi = h2; if (h3 < hi) hi = h3;
    double msx = lnMSX(p, lnB, K, v);
    return msx >= lo && hi >= lnT0(p, lnB);
}
int main(void) {
    for (int v = 0; v <= 1; v++) { printf("Version %s:\n", v ? "C (safe rounding)" : "A (author's printed constants)");
        for (int p = 2; p <= 101; p++) { if (!isprime(p)) continue; int smax = (int)floor(1400 / log(p)) - 1; printf("  p=%d:", p); int in = 0, st = 0, nint = 0;
            for (int s = 2; s <= smax + 1; s++) { int c = s <= smax ? covered(p, s, v) : 0; if (c && !in) { in = 1; st = s; } if (!c && in) { in = 0; nint++; if (s - 1 == smax) printf(" %d..>=%d(end of scan)", st, s - 1); else printf(" %d..%d", st, s - 1); } }
            printf("%s\n", nint == 1 ? "" : (nint == 0 ? " none" : "  [NOT ONE INTERVAL]")); } }
    printf("Pinned prime bases with e = 1 (b <= 3000): b (s): A C\n"); int tot = 0, ca = 0, cc = 0, lo = 0, hi = 0;
    for (int b = 2; b <= 3000; b++) { if (!isprime(b)) continue; int L = (b + 3) / 5; int s = L / 2; if (L % 2 == 0 || s < 2) continue; tot++;
        int a = covered(b, s, 0), c = covered(b, s, 1); ca += a; cc += c; if (a && !lo) lo = b; if (a) hi = b; printf("  %d(%d):%d%d", b, s, a, c); }
    printf("\n  total %d, covered A %d, C %d; A covered from %d to %d\n", tot, ca, cc, lo, hi);
    { int prev = 0; printf("  A covered set contiguous in the list? "); int bad = 0, state = 0; for (int b = 2; b <= 3000; b++) { if (!isprime(b)) continue; int L = (b + 3) / 5, s = L / 2; if (L % 2 == 0 || s < 2) continue; int a = covered(b, s, 0); if (a && state == 2) bad = 1; if (a && state == 0) state = 1; if (!a && state == 1) state = 2; (void)prev; } printf("%s\n", bad ? "NO" : "yes"); }
    printf("SX at small sets (B >= 171 b): (b, s): M_SX(K = 11, 100, 1000) against K b^(1/3)\n");
    int sets[][2] = {{2, 9}, {2, 10}, {3, 6}, {3, 7}, {5, 5}, {7, 4}, {11, 4}};
    for (int i = 0; i < 7; i++) { double b = sets[i][0]; double lnB = sets[i][1] * log(b); printf("  (%d, %d), B >= 171b: %s;", sets[i][0], sets[i][1], lnB >= log(171 * b) ? "yes" : "no");
        for (int k = 0; k < 3; k++) { double K = k == 0 ? 11 : (k == 1 ? 100 : 1000); printf(" K=%g: M_SX = %.1f vs K b^(1/3) = %.1f;", K, exp(lnMSX(b, lnB, K, 1)), K * cbrt(b)); } printf("\n"); }
    return 0;
}
