/* thr15.c (C4-M15 §5): the thresholds in s of the assembled theorem, for K = 1000, computed in logarithms.
   For each prime p <= 101 and s = 2 ... s_max (s_max: the last s with ln(pB) <= 1400), with B = p^s:
   - c_p = 2 pi^4 gamma_p^2 ((p-1)/p)^2 (p != 3), c_3 = (8/3) pi^4 gamma_3^2; gamma_p = 1 + p^(-1/2) (p odd), 1 + sqrt 2 (p = 2);
   - m0 = (pi^2/2) A0, A0 = Nx/floor(B/2) + 2 sqrt(Nx (9 + 6 ln(pB))), Nx = (p - 1) B;
   - T0 = max(m0, (4 c^2 p^3 B^3 / 3)^(1/4))  (Theorem L of C4-M14);
   - M_SX = min of the caps (i)-(vii) of Theorem SX (C4-M15 §3), valid only if B >= 171 p;
   - MR interval [lo, hi]: lo = max(m0, 12, (b), (d), (e), (g)), hi = min(T0, (c), (f)) (C4-M15 §4).
   Covered for all m iff M_SX >= T0, or (M_SX >= lo and hi >= T0); also K^3 >= 10376 c_p.
   Prints per p: the first s covered, the least s0 with every s in [s0, s_max] covered, s_max, and the last s with
   ln(pB) <= 1318.7 (cap (i) against m0, the log condition). Then the pinned prime bases b <= 3000 with e = 1
   (L = floor((b + 3)/5) odd, s = floor(L/2)) and whether that (b, s) is covered.
   No argument. */
#include <stdio.h>
#include <math.h>
static int isprime(int n) { if (n < 2) return 0; for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0; return 1; }
static double K = 1000.0;
/* returns 1 if (p, s) covered; writes diagnostics */
static int covered(int p, int s, double *lM, double *llo, double *lhi, double *lT0, double *lm0) {
    double lp = log((double)p), lB = s * lp;
    double g = (p == 2) ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p);
    double c = (p == 3) ? (8.0 / 3) * pow(M_PI, 4) * g * g : 2 * pow(M_PI, 4) * g * g * pow((p - 1.0) / p, 2);
    double lNx = log(p - 1.0) + lB, lnpB = lp + lB;
    /* A0 = Nx/floor(B/2) + 2 sqrt(Nx (9 + 6 ln pB)); Nx/floor(B/2) ~ 2(p-1) B/(B-1) <= 2(p-1)*B/(B-1) */
    double t1 = (lB < 40) ? (p - 1.0) * exp(lB) / floor(exp(lB) / 2) : 2.0 * (p - 1);
    double lt2 = log(2.0) + 0.5 * (lNx + log(9 + 6 * lnpB));
    double lt1 = log(t1), hmax = fmax(lt1, lt2), lA0 = hmax + log1p(exp(-fabs(lt1 - lt2)));
    double lm0_ = log(M_PI * M_PI / 2) + lA0;
    double lT0b = 0.25 * (log(4 * c * c / 3) + 3 * lp + 3 * lB);
    double lT0_ = fmax(lm0_, lT0b);
    double lK = log(K);
    /* SX caps */
    double lMSX;
    if (lB < log(171.0) + lp) lMSX = log(11.0);
    else {
        double cap[7];
        cap[0] = 1.5 * lK + 0.5 * (lp + lB) - log(36.0);
        cap[1] = lK + lp / 3 + 0.6 * lB - log(52.55);
        cap[2] = lK + lp / 3 + lB - log(369.0);
        cap[3] = lK + 2 * lB / 3 - log(214.7);
        cap[4] = lK + lp / 21 + 4 * lB / 7 - log(354.6);
        cap[5] = lK + lp / 3 + lB - log(4 * (8.0 * p / 3 + 2));
        cap[6] = lK + lB - lp / 6 - log(1111.6);
        lMSX = cap[0]; for (int i = 1; i < 7; i++) if (cap[i] < lMSX) lMSX = cap[i];
    }
    /* MR */
    double lc = log(c);
    double lo = fmax(lm0_, log(12.0));
    lo = fmax(lo, log(3.205e9) + 3 * lc + 4 * lp / 3 - 5 * lK);              /* (b) 2L <= U */
    lo = fmax(lo, log(9.885e6) + 2 * lc + 2 * lp - 3 * lK);                  /* (d) */
    lo = fmax(lo, (log(7.074e17) + 6 * lc + 17 * lp / 3 + 2 * lB - 7 * lK) / 5); /* (e) */
    lo = fmax(lo, log(1111.6) + lc + 7 * lp / 6 - lK);                       /* (g) */
    double hi = lT0_;
    hi = fmin(hi, lK + lp / 3 + lB - log(393.0));                             /* (c) */
    hi = fmin(hi, lK + lp / 3 + lB - log(4 * (8.0 * p / 3 + 2)));             /* (f) */
    int ok = (3 * lK >= log(10376.0) + lc) && (lB >= log(171.0) + lp) && ((lMSX >= lT0_) || (lMSX >= lo && hi >= lT0_ - 1e-12));
    *lM = lMSX; *llo = lo; *lhi = hi; *lT0 = lT0_; *lm0 = lm0_;
    return ok;
}
int main(void) {
    printf("THR15 K=%.0f\n", K);
    printf("p | covered s-intervals within [2, s_max] | s_max (ln pB <= 1400) | last s with ln(pB) <= 1318.7\n");
    for (int p = 2; p <= 101; p++) { if (!isprime(p)) continue;
        int smax = (int)floor(1400.0 / log((double)p)) - 1, slog = (int)floor(1318.7 / log((double)p)) - 1;
        double a, b2, c2, d2, e2; int prev = 0, st = 0;
        printf("%d | covered s-intervals:", p);
        for (int s = 2; s <= smax + 1; s++) { int ok = (s <= smax) ? covered(p, s, &a, &b2, &c2, &d2, &e2) : 0;
            if (ok && !prev) st = s; if (!ok && prev) printf(" [%d, %d]", st, s - 1); prev = ok; }
        printf(" | s_max %d | log line %d\n", smax, slog);
    }
    printf("pinned prime bases with e = 1 (b <= 3000): b, s, covered\n");
    int cnt = 0, cov = 0, firstcov = -1;
    for (int b = 2; b <= 3000; b++) { if (!isprime(b)) continue; int L = (b + 3) / 5; if (L % 2 == 0) continue; int s = L / 2; if (s < 2) continue;
        double a, b2, c2, d2, e2; int ok = covered(b, s, &a, &b2, &c2, &d2, &e2); cnt++; cov += ok; if (ok && firstcov < 0) firstcov = b;
        if (b <= 400 || ok != 1) printf("  b=%d s=%d covered=%d (ln M_SX %.2f, ln lo %.2f, ln hi %.2f, ln T0 %.2f, ln m0 %.2f)\n", b, s, ok, a, b2, c2, d2, e2); }
    printf("pinned e=1 prime bases b<=3000 with s>=2: %d, covered %d, first covered %d\n", cnt, cov, firstcov);
    return 0;
}
