/* exc.c -- XII-10, Computation X (PROOF section 7): the exceptional primes of Lemma V.
 *   exc MLOW  < lines "q0 tau r Nr"      (one line per class and r: all nu with 1 <= |nu| <= Nr - 1 are examined)
 * For each (q0, tau, r, nu) the integer  D = q0^2 nu^3 - r^3 tau^2  (never 0 for q0 in {2, 4}, tau odd) is stripped of
 * its prime factors below 2^17.5 (181020); what is left is 1 or a prime P (two primes above 181019 would exceed
 * |D| < 3.2e10).  If P >= MLOW the line  "X q0 tau r nu P"  is printed.  At the end: "T <lines> <numbers> <found>".
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef int64_t i64; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 mlow = strtoull(argv[1], 0, 10);
    const u64 LIM = 181020;
    char *sv = calloc(LIM + 1, 1); u64 *pr = malloc(8 * 20000); int np = 0;
    for (u64 i = 2; i <= LIM; i++) if (!sv[i]) { pr[np++] = i; for (u64 j = i * i; j <= LIM; j += i) sv[j] = 1; }
    long long q0, tau, r, Nr; u64 lines = 0, nums = 0, found = 0;
    while (scanf("%lld %lld %lld %lld", &q0, &tau, &r, &Nr) == 4) {
        lines++;
        for (i64 nu = -(Nr - 1); nu <= Nr - 1; nu++) {
            if (!nu) continue;
            __int128 D = (__int128)q0 * q0 * nu * nu * nu - (__int128)r * r * r * tau * tau;
            if (D == 0) { fprintf(stderr, "exc: D = 0 at %lld %lld %lld %lld\n", q0, tau, r, (long long)nu); return 3; }
            if (D < 0) D = -D;
            if (D >= ((__int128)LIM * LIM)) { fprintf(stderr, "exc: D too large\n"); return 3; }
            u64 n = (u64)D; nums++;
            for (int i = 0; i < np && pr[i] * pr[i] <= n; i++) while (n % pr[i] == 0) n /= pr[i];
            /* n is now 1, or a prime, or (if it still has a factor below LIM) has had all factors <= sqrt removed:
               after the loop n has no prime factor p with p^2 <= n, so n is 1 or prime */
            if (n >= mlow) { printf("X %lld %lld %lld %lld %llu\n", q0, tau, r, (long long)nu, (unsigned long long)n); found++; }
        }
    }
    printf("T %llu %llu %llu\n", (unsigned long long)lines, (unsigned long long)nums, (unsigned long long)found);
    return 0;
}
