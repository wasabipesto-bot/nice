/* myfac.c -- check2: own enumeration of the primes M >= 1,777,778 that divide some D = q0^2 nu^3 - r^3 tau^2,
 * (q0, tau) one of the 16 classes of Theorem B, 1 <= r <= 12, 0 < |nu| < N_r.  Full factorisation by trial
 * division by every odd number up to sqrt (no sieve shared with exc.c).  Prints "F q0 tau r nu P" for every prime
 * factor P >= 1777778 (all of them, not only one), and "N count" at the end. */
#include <stdio.h>
#include <stdint.h>
typedef int64_t i64; typedef uint64_t u64;
#include <stdlib.h>
int main(int argc, char **argv) { i64 W = atoll(argv[1]);
    static const int N[12] = {1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46};
    static const int CL[16][2] = {{2,7},{2,11},{2,25},{2,29},{2,43},{2,47},{2,61},{2,65},
                                  {4,5},{4,13},{4,23},{4,31},{4,41},{4,49},{4,59},{4,67}};
    u64 count = 0, nf = 0, maxabs = 0;
    for (int c = 0; c < 16; c++) for (int r = 1; r <= 12; r++) for (i64 nu = -(N[r-1]+W-1); nu <= N[r-1]+W-1; nu++) { if (llabs(nu) < N[r-1]) continue;
        if (!nu) continue;
        i64 q = CL[c][0], t = CL[c][1];
        __int128 D = (__int128)q*q*nu*nu*nu - (__int128)r*r*r*t*t;
        if (D == 0) { printf("ZERO %lld %lld %d %lld\n", (long long)q, (long long)t, r, (long long)nu); continue; }
        if (D < 0) D = -D;
        u64 n = (u64)D; count++; if (n > maxabs) maxabs = n;
        while (n % 2 == 0) n /= 2;
        for (u64 p = 3; p * p <= n; p += 2) while (n % p == 0) { if (p >= 1777778) { printf("F %lld %lld %d %lld %llu\n", (long long)q, (long long)t, r, (long long)nu, (unsigned long long)p); nf++; } n /= p; }
        if (n > 1 && n >= 1777778) { printf("F %lld %lld %d %lld %llu\n", (long long)q, (long long)t, r, (long long)nu, (unsigned long long)n); nf++; }
    }
    printf("N %llu %llu max|D| %llu\n", (unsigned long long)count, (unsigned long long)nf, (unsigned long long)maxabs);
    return 0;
}
