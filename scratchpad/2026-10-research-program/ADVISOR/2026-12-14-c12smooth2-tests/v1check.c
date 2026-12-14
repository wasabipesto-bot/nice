/* v1check.c -- turn-3 prediction (b) at b = 9,000,008, m = 277*32491: the unit digits with curvature numerator v = 1 at
 * a = 277 (|X*32491 mod 277| = 1) must each have some k <= kmax with ||k X/m|| < R_k, R_k = (m/b) min(1/(4a), H_k v/(2 a r)),
 * v = 1, H_k = floor((S-1)^2/4), S = floor((N - a k)/M) >= 3 (odd parity, alpha = X/m, gcd(k, M) = 1).
 * Also the v >= 2 branch: rectangle with u = 2 (the cover check's inequality) at J = 1137.  Exact integers. */
#include <stdio.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcd(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(void) {
    u64 b = 9000008, m = b - 1, L = (b + 4) / 5, h = (L + 1) / 2, N = h - 6, a = 277, M = 32491, r = 277;
    u64 kmax = (N - 3 * M) / a;
    /* R_k = m Hv / (b max(4 a H v, 2 a r))  as num/den */
    static u64 Hk[4000];
    for (u64 k = 1; k <= kmax; k++) { u64 S = (N - a * k) / M; Hk[k] = (k % M) ? (S - 1) * (S - 1) / 4 : 0; }
    /* v >= 2 rectangle: for all j <= J: (J+1) m H u > b max(4aHu, 2ar) with u = 2 */
    u64 J = 1137; int okrect = 1;
    for (u64 j = 1; j <= J; j++) { u64 Hu = Hk[j] * 2; u128 den = (u128)4 * a * Hu > (u128)2 * a * r ? (u128)4 * a * Hu : (u128)2 * a * r; if (!((u128)(J + 1) * m * Hu > (u128)b * den)) okrect = 0; }
    printf("v>=2 branch: rectangle at J=%llu with u=2: %s\n", (unsigned long long)J, okrect ? "PASS" : "fail");
    u64 nd = 0, bad = 0, kmu = 0, nunit = 0;
    for (u64 x = 1; x < m; x++) {
        if (x % 277 == 0 || x % 32491 == 0) continue;
        nunit++;
        u64 x3 = (u64)((u128)x * x % 277 * x % 277); u64 z = x3 * 32491 % 277; u64 v = z < 277 - z ? z : 277 - z;
        if (v != 1) continue;
        nd++;
        u64 Xm = (u64)((u128)x * x % m * x % m);
        int ok = 0; u64 k;
        for (k = 1; k <= kmax; k++) {
            if (!Hk[k]) continue;
            u64 t = (u64)((u128)k * Xm % m), dist = t < m - t ? t : m - t;
            u64 Hv = Hk[k]; u128 den = (u128)4 * a * Hv > (u128)2 * a * r ? (u128)4 * a * Hv : (u128)2 * a * r;
            /* dist/m < m Hv/(b den)  <=>  dist b den < m^2 Hv */
            if ((u128)dist * b * den < (u128)m * m * Hv) { ok = 1; break; }
        }
        if (!ok) { bad++; if (bad <= 5) printf("  uncovered v=1 digit x=%llu X mod m=%llu\n", (unsigned long long)x, (unsigned long long)Xm); }
        else if (k > kmu) kmu = k;
    }
    printf("unit digits %llu, v=1 digits %llu, without a covering k <= %llu: %llu; largest k used %llu\n", (unsigned long long)nunit, (unsigned long long)nd, (unsigned long long)kmax, (unsigned long long)bad, (unsigned long long)kmu);
    return 0;
}
