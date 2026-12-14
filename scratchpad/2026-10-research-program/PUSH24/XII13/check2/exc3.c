/* exc3.c -- XII-13, Computation X (PROOF section 9): the exceptional primes of the profile P*.
 *   exc3 MLOW  < lines "q0 tau r Nr"      (one line per class and r: all nu with 1 <= |nu| <= Nr - 1 are examined)
 * For each (q0, tau, r, nu) let D = q0^2 nu^3 - r^3 tau^2.
 *   D = 0:  the line "Z q0 tau r nu" is printed (expected only for q0 = 1, tau = c^3, nu = r c^2).
 *   D != 0: n = |D| is stripped of every prime factor p <= floor(|D|/MLOW).  If D has a prime factor P >= MLOW, then
 *           D = P c with c <= |D|/MLOW < MLOW (checked: |D| < MLOW^2), so every prime factor of c has been removed
 *           and what is left is exactly P.  So: if what is left is >= MLOW and passes Miller-Rabin (bases 2..37,
 *           deterministic below 3.3e24; a prime always passes), the line "X q0 tau r nu P" is printed.
 *           No prime factor >= MLOW of any D is missed, whatever Miller-Rabin does on composites.
 * At the end: "T <lines> <numbers> <zeros> <found> <max |D|>" on stderr.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef int64_t i64; typedef uint64_t u64; typedef unsigned __int128 u128;
static u64 mulmod(u64 a, u64 b, u64 n) { return (u64)(((u128)a * b) % n); }
static u64 powmod(u64 a, u64 e, u64 n) { u64 r = 1; a %= n; while (e) { if (e & 1) r = mulmod(r, a, n); a = mulmod(a, a, n); e >>= 1; } return r; }
static int isprime(u64 n) {
    static const u64 bs[12] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};
    if (n < 2) return 0;
    for (int i = 0; i < 12; i++) { if (n % bs[i] == 0) return n == bs[i]; }
    u64 d = n - 1; int s = 0; while (!(d & 1)) { d >>= 1; s++; }
    for (int i = 0; i < 12; i++) {
        u64 x = powmod(bs[i], d, n);
        if (x == 1 || x == n - 1) continue;
        int comp = 1;
        for (int j = 1; j < s; j++) { x = mulmod(x, x, n); if (x == n - 1) { comp = 0; break; } }
        if (comp) return 0;
    }
    return 1;
}
int main(int argc, char **argv) {
    if (argc < 2) return 2;
    u64 mlow = strtoull(argv[1], 0, 10);
    const u64 LIM = 2000000;
    char *sv = calloc(LIM + 1, 1); u64 *pr = malloc(8 * 160000); int np = 0;
    for (u64 i = 2; i <= LIM; i++) if (!sv[i]) { pr[np++] = i; for (u64 j = i * i; j <= LIM; j += i) sv[j] = 1; }
    long long q0, tau, r, Nr; u64 lines = 0, nums = 0, found = 0, zeros = 0, maxD = 0;
    while (scanf("%lld %lld %lld %lld", &q0, &tau, &r, &Nr) == 4) {
        lines++;
        for (i64 nu = -(Nr - 1); nu <= Nr - 1; nu++) {
            if (!nu) continue;
            __int128 D = (__int128)q0 * q0 * nu * nu * nu - (__int128)r * r * r * tau * tau;
            nums++;
            if (D == 0) { printf("Z %lld %lld %lld %lld\n", q0, tau, r, (long long)nu); zeros++; continue; }
            if (D < 0) D = -D;
            if (D >= ((__int128)mlow * mlow) || D >= ((__int128)1 << 62)) { fprintf(stderr, "exc3: D too large\n"); return 3; }
            u64 n = (u64)D; if (n > maxD) maxD = n;
            u64 cof = n / mlow;
            if (cof > LIM) { fprintf(stderr, "exc3: cofactor bound too large\n"); return 3; }
            for (int i = 0; i < np && pr[i] <= cof; i++) while (n % pr[i] == 0) n /= pr[i];
            if (n >= mlow && isprime(n)) { printf("X %lld %lld %lld %lld %llu\n", q0, tau, r, (long long)nu, (unsigned long long)n); found++; }
        }
    }
    fprintf(stderr, "T %llu %llu %llu %llu %llu\n", (unsigned long long)lines, (unsigned long long)nums, (unsigned long long)zeros,
            (unsigned long long)found, (unsigned long long)maxD);
    return 0;
}
