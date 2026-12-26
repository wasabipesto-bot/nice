/* thr16.c (C4-M16 §4): the thresholds of Theorem M' (K = 1000), in logarithms.
   Constants of Theorem S2' (rho = 1/4): C_a = 3.085, C_b(p) = 24.36 sqrt(g_p) p/(p - 1) (g_2 = 2, else 1), C_c = 6.169;
   m0' = 2 (C_b sqrt(pB) + C_c p); c'_p = (6.17 gamma_p (p - 1)/p)^2 (p != 3), c'_3 = (12.34 gamma_3)^2/3;
   T0' = max(m0', (4 c'^2 p^3 B^3/3)^(1/4)); M_SX = the seven printed caps of Theorem SX (C4-M15);
   lo' = max(m0', 12, 3.205e9 c'^3 p^(4/3)/K^5, 9.885e6 c'^2 p^2/K^3, (7.074e17 c'^6 p^(17/3) B^2/K^7)^(1/5), 1111.6 c' p^(7/6)/K);
   hi' = min(T0', K p^(1/3) B/393, K p^(1/3) B/(4(8p/3 + 2))).
   Covered (exact conditions, no tolerance): B >= 171 p, K^3 >= 10376 c', and (M_SX >= T0' or (M_SX >= lo' and hi' >= T0')).
   Proved sufficient condition (C4-M16 §4): B >= 1.48e24 p^(19/3).
   Prints per prime p <= 101: the least s with the proved condition, the covered s-intervals of the exact scan within
   [2, s_max] (s_max: ln(pB) <= 5000), and then every pinned prime base b <= 3000 with e = 1 (L = floor((b + 3)/5) odd,
   s = floor(L/2) >= 2): pinned s, proved s0, covered by the exact scan. */
#include <stdio.h>
#include <math.h>
static int isprime(int n) { if (n < 2) return 0; for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0; return 1; }
static const double K = 1000.0;
static int covered(int p, int s) {
    double lp = log((double)p), lB = s * lp, lK = log(K);
    double gam = (p == 2) ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p), g = (p == 2) ? 2 : 1;
    double c = (p == 3) ? pow(12.34 * gam, 2) / 3 : pow(6.17 * gam * (p - 1.0) / p, 2), lc = log(c);
    double Cb = 24.36 * sqrt(g) * p / (p - 1.0);
    double a1 = log(Cb) + 0.5 * (lp + lB), a2 = log(6.169 * p);
    double lm0 = log(2.0) + fmax(a1, a2) + log1p(exp(-fabs(a1 - a2)));
    double lT0 = fmax(lm0, 0.25 * (log(4 * c * c / 3) + 3 * lp + 3 * lB));
    double cap[7] = { 1.5 * lK + 0.5 * (lp + lB) - log(36.0), lK + lp / 3 + 0.6 * lB - log(52.55), lK + lp / 3 + lB - log(369.0),
                      lK + 2 * lB / 3 - log(214.7), lK + lp / 21 + 4 * lB / 7 - log(354.6), lK + lp / 3 + lB - log(4 * (8.0 * p / 3 + 2)),
                      lK + lB - lp / 6 - log(1111.6) };
    double lM = cap[0]; for (int i = 1; i < 7; i++) if (cap[i] < lM) lM = cap[i];
    double lo = fmax(lm0, log(12.0));
    lo = fmax(lo, log(3.205e9) + 3 * lc + 4 * lp / 3 - 5 * lK);
    lo = fmax(lo, log(9.885e6) + 2 * lc + 2 * lp - 3 * lK);
    lo = fmax(lo, (log(7.074e17) + 6 * lc + 17 * lp / 3 + 2 * lB - 7 * lK) / 5);
    lo = fmax(lo, log(1111.6) + lc + 7 * lp / 6 - lK);
    double hiu = fmin(lK + lp / 3 + lB - log(393.0), lK + lp / 3 + lB - log(4 * (8.0 * p / 3 + 2)));
    if (!(lB >= log(171.0) + lp)) return 0;
    if (!(3 * lK >= log(10376.0) + lc)) return 0;
    return (lM >= lT0) || (lM >= lo && hiu >= lT0);
}
static int proved_s0(int p) { double lp = log((double)p); for (int s = 2; ; s++) if (s * lp >= log(1.48e24) + (19.0 / 3) * lp) return s; }
int main(void) {
    printf("THR16 K=%.0f\np | proved s0 | exact scan: covered s-intervals in [2, s_max] | s_max\n", K);
    for (int p = 2; p <= 101; p++) { if (!isprime(p)) continue;
        int smax = (int)floor(5000.0 / log((double)p)) - 1, prev = 0, st = 0;
        printf("%d | %d |", p, proved_s0(p));
        for (int s = 2; s <= smax + 1; s++) { int ok = (s <= smax) ? covered(p, s) : 0; if (ok && !prev) st = s; if (!ok && prev) printf(" [%d, %d]", st, s - 1); prev = ok; }
        printf(" | %d\n", smax);
    }
    printf("pinned prime bases with e = 1, b <= 3000, s >= 2: b, pinned s, proved s0, exact-covered\n");
    int n = 0, np = 0, ne = 0, firstp = -1;
    for (int b = 2; b <= 3000; b++) { if (!isprime(b)) continue; int L = (b + 3) / 5; if (L % 2 == 0) continue; int s = L / 2; if (s < 2) continue;
        int s0 = proved_s0(b), pc = (s >= s0), ec = covered(b, s); n++; np += pc; ne += ec; if (pc && firstp < 0) firstp = b;
        if (b <= 300 || !pc || !ec) printf("  b=%d s=%d s0=%d proved=%d exact=%d\n", b, s, s0, pc, ec); }
    printf("total %d, covered by the proved condition %d (first %d), by the exact scan %d\n", n, np, firstp, ne);
    return 0;
}
