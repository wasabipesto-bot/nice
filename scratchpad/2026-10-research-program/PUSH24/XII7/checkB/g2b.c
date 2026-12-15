/* Reading B (XII7): independent re-run of Computation G2 on a sample.
   For prime m, every x in [2, m-2] with x^3 = tau (mod m), 1 <= |tau| <= 12 (found by brute force over all x),
   exhibit a repeat among the low E0 digits of x^2/m^2 and -x^3/m^3 (b-adic, generic division), and among the
   forced high digits for u = E0 (long division; square digits z2+1..E0-3, cube digits z3+1..E0-4),
   E0 = ceil(m/10). Any repeat (square-square, cube-cube or square-cube) suffices by the definitions of J and K.
   usage: g2b LO HI STRIDE OFFSET   (primes p in [LO,HI); a prime is processed if its index % STRIDE == OFFSET)
   output: per block of 20000 (aligned as the gap file: start LO + 20000k) nprimes(all), processed primes,
   digits, max steps low/high, failures. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef __int128 i128;
typedef unsigned __int128 u128;
static uint32_t *stamp; static uint32_t cur = 0;

static long long modinv(long long a, long long mod) { /* a^-1 mod mod */
    long long g = mod, x = 0, x1 = 1, aa = ((a % mod) + mod) % mod;
    while (aa) { long long q = g / aa, t = g - q * aa; g = aa; aa = t; t = x - q * x1; x = x1; x1 = t; }
    if (g != 1) { fprintf(stderr, "no inverse\n"); exit(2); }
    return ((x % mod) + mod) % mod;
}
/* returns step count (>0) at which the first repeat happened, or -1 if none within limit */
static long low_probe(long long x, long long m, long long E0) {
    long long b = m + 1;
    i128 Q2 = (i128)m * m, Q3 = (i128)m * m * m;
    i128 R2 = (i128)x * x, R3 = -((i128)x * x * x);
    long long i2 = modinv((long long)(Q2 % b), b), i3 = modinv((long long)(Q3 % b), b);
    cur++;
    for (long long n = 0; n < E0; n++) {
        long long r2 = (long long)(((R2 % b) + b) % b), r3 = (long long)(((R3 % b) + b) % b);
        long long d2 = (long long)(((i128)r2 * i2) % b), d3 = (long long)(((i128)r3 * i3) % b);
        R2 = (R2 - (i128)d2 * Q2) / b; R3 = (R3 - (i128)d3 * Q3) / b;
        if (stamp[d2] == cur) return n + 1;
        stamp[d2] = cur;
        if (stamp[d3] == cur) return n + 1;
        stamp[d3] = cur;
    }
    return -1;
}
static long high_probe(long long x, long long m, long long E0) {
    long long b = m + 1;
    u128 Q2 = (u128)m * m, Q3 = (u128)m * m * m;
    u128 r2 = (u128)x * x, r3 = (u128)x * x * x;
    /* skip leading zeros */
    long long d2, d3; long long z2 = 0, z3 = 0;
    for (;;) { r2 *= b; d2 = (long long)(r2 / Q2); r2 %= Q2; if (d2) break; z2++; }
    for (;;) { r3 *= b; d3 = (long long)(r3 / Q3); r3 %= Q3; if (d3) break; z3++; }
    if (z2 > 1 || z3 > 2) { fprintf(stderr, "zeros %lld %lld\n", z2, z3); exit(3); }
    /* d2 is square digit z2+1, d3 is cube digit z3+1 */
    cur++;
    for (long long n = 1;; n++) {
        int any = 0;
        if (z2 + n <= E0 - 3) {
            any = 1; if (stamp[d2] == cur) return n; stamp[d2] = cur;
            r2 *= b; d2 = (long long)(r2 / Q2); r2 %= Q2;
        }
        if (z3 + n <= E0 - 4) {
            any = 1; if (stamp[d3] == cur) return n; stamp[d3] = cur;
            r3 *= b; d3 = (long long)(r3 / Q3); r3 %= Q3;
        }
        if (!any) return -1;
    }
}
int main(int argc, char **argv) {
    long long LO = atoll(argv[1]), HI = atoll(argv[2]), STRIDE = atoll(argv[3]), OFF = atoll(argv[4]);
    char *comp = calloc(HI + 1, 1);
    for (long long i = 2; i * i <= HI; i++) if (!comp[i]) for (long long j = i * i; j <= HI; j += i) comp[j] = 1;
    stamp = calloc(HI + 2, sizeof(uint32_t));
    long long idx = 0, tot_pr = 0, tot_proc = 0, tot_dig = 0, fails = 0, maxl = 0, maxh = 0;
    long long bstart = LO, bpr = 0, bproc = 0, bdig = 0, bmaxl = 0, bmaxh = 0, bf = 0;
    long long worst_m = 0, worst_x = 0, worst_tau = 0, worst_end = 0;
    for (long long m = LO; m < HI; m++) {
        if (m >= bstart + 20000) {
            printf("B %lld %lld primes %lld processed %lld digits %lld maxlow %lld maxhigh %lld fail %lld\n",
                   bstart, bstart + 19999, bpr, bproc, bdig, bmaxl, bmaxh, bf);
            fflush(stdout);
            bstart += 20000; bpr = bproc = bdig = bmaxl = bmaxh = bf = 0;
        }
        if (comp[m]) continue;
        bpr++; tot_pr++;
        if (idx++ % STRIDE != OFF) continue;
        bproc++; tot_proc++;
        long long E0 = (m + 9) / 10;
        long long cnt[25] = {0};
        for (long long x = 2; x <= m - 2; x++) {
            long long c = (long long)((((x * x) % m) * x) % m);
            long long tau = c <= m / 2 ? c : c - m;
            if (tau < -12 || tau > 12 || tau == 0) continue;
            cnt[tau + 12]++;
            bdig++; tot_dig++;
            long sl = low_probe(x, m, E0), sh = high_probe(x, m, E0);
            if (sl < 0 || sh < 0) { bf++; fails++; printf("FAIL m=%lld x=%lld tau=%lld low=%ld high=%ld\n", m, x, tau, sl, sh); }
            if (sl > bmaxl) bmaxl = sl;
            if (sh > bmaxh) bmaxh = sh;
            if (sl > maxl) { maxl = sl; }
            if (sh > maxh) { maxh = sh; }
            if (sl > worst_end || sh > worst_end) { worst_end = sl > sh ? sl : sh; worst_m = m; worst_x = x; worst_tau = tau; }
        }
        /* root counts: tau = +-1 have the excluded roots 1, m-1 */
        for (long long t = -12; t <= 12; t++) {
            if (!t) continue;
            long long k = cnt[t + 12] + ((t == 1 || t == -1) ? 1 : 0);
            if (m % 3 == 2 && k != 1) { printf("ROOTS m=%lld tau=%lld k=%lld\n", m, t, k); fails++; }
            if (m % 3 == 1 && k != 0 && k != 3) { printf("ROOTS m=%lld tau=%lld k=%lld\n", m, t, k); fails++; }
        }
    }
    printf("B %lld %lld primes %lld processed %lld digits %lld maxlow %lld maxhigh %lld fail %lld (partial block)\n",
           bstart, HI - 1, bpr, bproc, bdig, bmaxl, bmaxh, bf);
    printf("TOTAL range [%lld,%lld) primes %lld processed %lld digits %lld maxlow %lld maxhigh %lld fails %lld worst m=%lld x=%lld (m-x=%lld) tau=%lld steps=%lld\n",
           LO, HI, tot_pr, tot_proc, tot_dig, maxl, maxh, fails, worst_m, worst_x, worst_m - worst_x, worst_tau, worst_end);
    return 0;
}
