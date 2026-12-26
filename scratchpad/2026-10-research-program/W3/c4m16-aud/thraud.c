/* Audit scan of the exact conditions of Theorems SX (printed caps), MR' and L' (W3/C4-M16.md sections 3-5),
   in logarithms, no tolerance, per-p constants; and the proved threshold B >= 53.27^14 p^(19/3).
   Output: for each prime p <= 101 the covered s (as intervals, s ln p <= 5000) and s0 by the proved condition;
   then every pinned prime base b <= 3000 with e = 1, s >= 2. */
#include <stdio.h>
#include <math.h>

static double lae(double a, double b) { double m = a > b ? a : b; return m + log(exp(a - m) + exp(b - m)); }
static double mx(double a, double b) { return a > b ? a : b; }
static double mn(double a, double b) { return a < b ? a : b; }
static int isprime(int n) { if (n < 2) return 0; for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0; return 1; }

static double LK;
static int covered(int p, int s) {
    double lp = log((double)p), lB = s * lp;
    if (s < 2) return 0;
    double gam = p == 2 ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p);
    double g = p == 2 ? 2 : 1;
    double Cb = 24.36 * sqrt(g) * p / (p - 1.0);
    double cp = p == 3 ? pow(12.34 * gam, 2) / 3 : pow(6.17 * gam * (p - 1.0) / p, 2);
    double lc = log(cp);
    if (lB < log(171.0 * p)) return 0;
    if (3 * LK < log(10376.0 * cp)) return 0;
    double lm0 = log(2.0) + lae(log(Cb) + 0.5 * (lp + lB), log(6.169 * p));
    double caps[7] = {1.5 * LK + 0.5 * (lp + lB) - log(36.0), LK + lp / 3 + 0.6 * lB - log(52.55), LK + lp / 3 + lB - log(369.0),
                      LK + 2.0 / 3 * lB - log(214.7), LK + lp / 21 + 4.0 / 7 * lB - log(354.6),
                      LK + lp / 3 + lB - log(4 * (8.0 * p / 3 + 2)), LK + lB - lp / 6 - log(1111.6)};
    double MSX = caps[0]; for (int i = 1; i < 7; i++) MSX = mn(MSX, caps[i]);
    double lo = mx(lm0, log(12.0));
    lo = mx(lo, log(3.205e9) + 3 * lc + 4.0 / 3 * lp - 5 * LK);
    lo = mx(lo, log(9.885e6) + 2 * lc + 2 * lp - 3 * LK);
    lo = mx(lo, (log(7.074e17) + 6 * lc + 17.0 / 3 * lp + 2 * lB - 7 * LK) / 5);
    lo = mx(lo, log(1111.6) + lc + 7.0 / 6 * lp - LK);
    double T0 = mx(lm0, 0.25 * (log(4.0) + 2 * lc + 3 * lp + 3 * lB - log(3.0)));
    double hiO = mn(LK + lp / 3 + lB - log(393.0), LK + lp / 3 + lB - log(4 * (8.0 * p / 3 + 2)));
    if (!(MSX >= lo)) return 0;
    if (!(hiO >= T0)) return 0;
    if (!(60 + 10.1 * cbrt((double)p) <= exp(LK) * cbrt((double)p))) return 0;
    return 1;
}
static int proved(int p, int s) { double lp = log((double)p); return s * lp >= 14 * log(53.27) + 19.0 / 3 * lp; }

int main(void) {
    LK = log(1000.0);
    printf("ln(53.27^14) = %.6f, 53.27^14 = %.6e\n", 14 * log(53.27), exp(14 * log(53.27)));
    for (int p = 2; p <= 101; p++) {
        if (!isprime(p)) continue;
        int smax = (int)(5000 / log((double)p));
        int s0 = 2; while (!proved(p, s0)) s0++;
        printf("p=%d s0_proved=%d covered:", p, s0);
        int in = 0, start = 0, nint = 0, viol = 0;
        for (int s = 2; s <= smax; s++) {
            int c = covered(p, s);
            if (proved(p, s) && !c) viol++;
            if (c && !in) { in = 1; start = s; }
            if (!c && in) { in = 0; printf(" %d..%d", start, s - 1); nint++; }
        }
        if (in) { printf(" %d..>=%d", start, smax); nint++; }
        printf("  intervals=%d proved-but-not-covered=%d\n", nint, viol);
    }
    int np = 0, npr = 0, ncov = 0;
    printf("pinned prime bases, e = 1, s >= 2:\n");
    for (int b = 2; b <= 3000; b++) {
        if (!isprime(b)) continue;
        int L = (b + 3) / 5, s = L / 2, e = L - 2 * s;
        if (e != 1 || s < 2) continue;
        np++; int pr = proved(b, s), cv = covered(b, s); npr += pr; ncov += cv;
        if (b < 300 || pr != (b >= 193) || cv != pr)
            printf("  b=%d L=%d s=%d proved=%d covered=%d margin s-(19/3+ln(53.27^14)/ln b)=%.3f\n", b, L, s, pr, cv,
                   s - (19.0 / 3 + 14 * log(53.27) / log((double)b)));
    }
    printf("pinned total=%d proved=%d covered=%d\n", np, npr, ncov);
    return 0;
}
