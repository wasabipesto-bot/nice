/* thr17.c (C4-M17 §5): thresholds of Theorem M'' (K = 1000) at bases b with at most two distinct prime factors, in logs.
   Per b: gamma* = (sqrt2 if 2 | b) prod_{p | b}(1 + p^(-1/2)); theta = 3 if 3 | b else 1; g = 2 if b even else 1;
   C_b'' = 24.36 sqrt(g) b/(b - 1); m0'' = 2 (C_b'' sqrt(bB) + 6.169 b); c'' = theta (6.17 gamma* (b - 1)/b)^2;
   T0'' = max(m0'', (4 c''^2 b^3 B^3/3)^(1/4)); M_SX = the seven caps of Theorem SX (C4-M15) with b;
   lo'' = max(m0'', 12, 3.205e9 c''^3 b^(4/3)/K^5, 9.885e6 c''^2 b^2/K^3, (7.074e17 c''^6 b^(17/3) B^2/K^7)^(1/5), 1111.6 c'' b^(7/6)/K);
   hi'' = min(T0'', K b^(1/3) B/393, K b^(1/3) B/(4(8b/3 + 2))).
   Exact conditions: B >= 171 b, K^3 >= 10376 c'', (M_SX >= T0'' or (M_SX >= lo'' and hi'' >= T0'')), and the L''-range condition
   40.72 b^(1/6) + 104.2 b^(-1/3) + 27.1 <= 1000 (b <= 10^8 suffices).
   Proved sufficient condition: B >= A b^(19/3) with ln A = LNA (C4-M17 §5).
   Prints: per base (composite with <= 2 prime factors, or prime power, b <= 200): proved s0, exact covered s-intervals up to
   ln(bB) = 5000; then the pinned bases b <= 3000 with e = 1 (L = floor((b + 3)/5) odd, s = floor(L/2) >= 2), all composite ones,
   with the number of prime factors, pinned s, proved s0 (if <= 2 factors), proved and exact coverage. */
#include <stdio.h>
#include <math.h>
static const double K = 1000.0, LNA = 50.535;
static int nprimes(int b, int *pr) { int n = 0, t = b; for (int d = 2; d <= t; d++) if (t % d == 0) { pr[n++] = d; while (t % d == 0) t /= d; } return n; }
static int covered(int b, int s) {
    int pr[16], np = nprimes(b, pr); if (np > 2) return 0;
    double lb = log((double)b), lB = s * lb, lK = log(K);
    double gam = 1; for (int i = 0; i < np; i++) gam *= 1 + 1 / sqrt((double)pr[i]); if (b % 2 == 0) gam *= sqrt(2.0);
    double th = (b % 3 == 0) ? 3 : 1, g = (b % 2 == 0) ? 2 : 1;
    double c = th * pow(6.17 * gam * (b - 1.0) / b, 2), lc = log(c), Cb = 24.36 * sqrt(g) * b / (b - 1.0);
    double a1 = log(Cb) + 0.5 * (lb + lB), a2 = log(6.169 * b);
    double lm0 = log(2.0) + fmax(a1, a2) + log1p(exp(-fabs(a1 - a2)));
    double lT0 = fmax(lm0, 0.25 * (log(4 * c * c / 3) + 3 * lb + 3 * lB));
    double cap[7] = { 1.5 * lK + 0.5 * (lb + lB) - log(36.0), lK + lb / 3 + 0.6 * lB - log(52.55), lK + lb / 3 + lB - log(369.0),
                      lK + 2 * lB / 3 - log(214.7), lK + lb / 21 + 4 * lB / 7 - log(354.6), lK + lb / 3 + lB - log(4 * (8.0 * b / 3 + 2)),
                      lK + lB - lb / 6 - log(1111.6) };
    double lM = cap[0]; for (int i = 1; i < 7; i++) if (cap[i] < lM) lM = cap[i];
    double lo = fmax(lm0, log(12.0));
    lo = fmax(lo, log(3.205e9) + 3 * lc + 4 * lb / 3 - 5 * lK);
    lo = fmax(lo, log(9.885e6) + 2 * lc + 2 * lb - 3 * lK);
    lo = fmax(lo, (log(7.074e17) + 6 * lc + 17 * lb / 3 + 2 * lB - 7 * lK) / 5);
    lo = fmax(lo, log(1111.6) + lc + 7 * lb / 6 - lK);
    double hiu = fmin(lK + lb / 3 + lB - log(393.0), lK + lb / 3 + lB - log(4 * (8.0 * b / 3 + 2)));
    if (!(lB >= log(171.0) + lb)) return 0;
    if (!(3 * lK >= log(10376.0) + lc)) return 0;
    if (!(40.72 * pow(b, 1.0 / 6) + 104.2 * pow(b, -1.0 / 3) + 27.1 <= 1000)) return 0;
    return (lM >= lT0) || (lM >= lo && hiu >= lT0);
}
static int proved_s0(int b) { double lb = log((double)b); for (int s = 2; ; s++) if (s * lb >= LNA + (19.0 / 3) * lb) return s; }
int main(void) {
    printf("THR17 K=%.0f ln A=%.3f\nb (prime factors) | proved s0 | exact covered s-intervals | s_max\n", K, LNA);
    for (int b = 4; b <= 200; b++) { int pr[16], np = nprimes(b, pr); if (np > 2 || (np == 1 && pr[0] == b)) continue;
        int smax = (int)floor(5000.0 / log((double)b)) - 1, prev = 0, st = 0;
        printf("%d (%d) | %d |", b, np, proved_s0(b));
        for (int s = 2; s <= smax + 1; s++) { int ok = (s <= smax) ? covered(b, s) : 0; if (ok && !prev) st = s; if (!ok && prev) printf(" [%d, %d]", st, s - 1); prev = ok; }
        printf(" | %d\n", smax);
    }
    printf("pinned composite bases b <= 3000 with e = 1, s >= 2: b, prime factors, s, proved s0, proved, exact\n");
    int tot = 0, two = 0, pc = 0, ec = 0, three = 0;
    for (int b = 4; b <= 3000; b++) { int pr[16], np = nprimes(b, pr); if (np == 1 && pr[0] == b) continue;
        int L = (b + 3) / 5; if (L % 2 == 0) continue; int s = L / 2; if (s < 2) continue; tot++;
        if (np > 2) { three++; printf("  b=%d np=%d s=%d: not covered (three or more prime factors)\n", b, np, s); continue; }
        two++; int s0 = proved_s0(b), p = (s >= s0), e = covered(b, s); pc += p; ec += e;
        if (b <= 300 || !p || !e) printf("  b=%d np=%d s=%d s0=%d proved=%d exact=%d\n", b, np, s, s0, p, e);
    }
    printf("pinned composite e=1 bases b<=3000: %d; with <= 2 prime factors %d (proved %d, exact %d); with >= 3: %d\n", tot, two, pc, ec, three);
    return 0;
}
