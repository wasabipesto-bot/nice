/* Exhaustive test of Lemma L of C4-QC and of the arithmetic of Corollary L'.
 * N(kappa) = #{(sig,tau) in [0,l)^2 : 3 sig - 2 tau = kappa (mod b)}, b odd.
 * Claim: min_kappa N >= (2/3)(min(l, 3 floor(l/2) - 2 - (b - l)) - 6).
 * Mode "L Bmax": every odd b <= Bmax, every l in [1, b], every kappa (incremental in l).
 *   Prints failures of the claim, of the mutants with -4 (the author's stronger check) and -0,
 *   and the smallest value of 1.5*Nmin - min(...) (the true additive constant is its negative).
 * Mode "Lp Bmax": every b in [5, Bmax] prime to 6: l = ceil(0.7 b), s = floor(floor((b+3)/5)/2);
 *   exact Nmin; needed for the greedy of Corollary L' at all s levels: Nmin - 4(s-1) - 1 >= 1;
 *   claimed: Nmin > 4s + 1. Prints the smallest b from which both hold for all larger b tested.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static long cnt[20000];

static double bound(long b, long l, double c) {
    long m = 3 * (l / 2) - 2 - (b - l);
    if (l < m) m = l;
    return (2.0 / 3.0) * ((double)m - c);
}

int main(int argc, char **argv) {
    long Bmax = atol(argv[2]);
    if (strcmp(argv[1], "L") == 0) {
        long cases = 0, fail6 = 0, fail4 = 0, fail0 = 0;
        double worst = 1e18; long wb = 0, wl = 0;
        for (long b = 1; b <= Bmax; b += 2) {
            memset(cnt, 0, sizeof(long) * b);
            for (long l = 1; l <= b; l++) {
                long n = l - 1; /* new value */
                for (long t = 0; t <= n; t++) cnt[((3 * n - 2 * t) % b + 2 * b) % b]++;
                for (long g = 0; g < n; g++) cnt[((3 * g - 2 * n) % b + 2 * b) % b]++;
                long mn = cnt[0];
                for (long k = 1; k < b; k++) if (cnt[k] < mn) mn = cnt[k];
                cases++;
                if (mn < bound(b, l, 6) - 1e-9) { fail6++; printf("FAIL -6 b=%ld l=%ld N=%ld\n", b, l, mn); }
                if (mn < bound(b, l, 4) - 1e-9) { fail4++; if (fail4 <= 5) printf("fail -4 b=%ld l=%ld N=%ld bound=%.3f\n", b, l, mn, bound(b, l, 4)); }
                if (mn < bound(b, l, 0) - 1e-9) { fail0++; if (fail0 <= 5) printf("mutant -0 fails b=%ld l=%ld N=%ld bound=%.3f\n", b, l, mn, bound(b, l, 0)); }
                long m = 3 * (l / 2) - 2 - (b - l); if (l < m) m = l;
                double v = 1.5 * mn - m;
                if (v < worst) { worst = v; wb = b; wl = l; }
            }
        }
        printf("cases=%ld fail(-6)=%ld fail(-4)=%ld mutant(-0) fails=%ld min(1.5N - min(..))=%.2f at b=%ld l=%ld\n",
               cases, fail6, fail4, fail0, worst, wb, wl);
    } else {
        long last_bad_need = 0, last_bad_claim = 0, tested = 0, closed_bad = 0;
        for (long b = 5; b <= Bmax; b++) {
            if (b % 2 == 0 || b % 3 == 0) continue;
            long l = (7 * b + 9) / 10; /* ceil(0.7 b) */
            long L = (b + 3) / 5, s = L / 2;
            long mn = -1;
            for (long k = 0; k < b; k++) {
                long c = 0;
                for (long g = 0; g < l; g++) {
                    /* tau = (3g - k) * inv2 mod b */
                    long r = ((3 * g - k) % b + b) % b;
                    long tau = (r % 2 == 0) ? r / 2 : (r + b) / 2;
                    if (tau < l) c++;
                }
                if (mn < 0 || c < mn) mn = c;
            }
            tested++;
            if (mn - 4 * (s - 1) - 1 < 1) last_bad_need = b;
            if (!(mn > 4 * s + 1)) last_bad_claim = b;
            if (b >= 94 && !((2.0 / 3.0) * (l - 6) > 4 * s + 1)) closed_bad++;
            if (b >= 94 && mn < (2.0 / 3.0) * (l - 6)) printf("exact below closed form b=%ld\n", b);
        }
        printf("tested=%ld (b prime to 6, 5..%ld); last b failing the need N>=4s-2: %ld; last b failing the claim N>4s+1: %ld; closed-form failures for b>=94: %ld\n",
               tested, Bmax, last_bad_need, last_bad_claim, closed_bad);
    }
    return 0;
}
