/* cov.c -- coverage of the reflection-progression certificate (advisor's Lemma 1 in the form (38)/(39)).
 * For base b, m = b-1, run length N = ceil(num*m/den) - 6, every digit 1 <= x <= m-1: search a divisor D | m
 * (M = m/D) and j >= 1 with t = D j, S = floor((N - t)/M) >= 3, h = floor((S-1)/2), gcd(x, M) = 1, gcd(j, M) = 1,
 * j*x*(t-1) even, R = |j X mod m| (centred), gamma = ||X M / D|| * D = min(z, D - z) with z = X M mod D, z != 0, and
 *     4 b D R < m^2   and   2 b D^2 R < h^2 m^2 gamma.
 * A certified digit has a cube-cube collision in every N consecutive cube positions, hence J, K < ceil(num*m/den).
 * Usage: cov LISTFILE num den [maxprint]   (LISTFILE: one base per line)
 * Output per base: "B b m=... N=... uncert=U" then up to maxprint lines "U b x g=gcd(x^2,m) tau=x^3 mod m (centred)".
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static u64 gcd(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }

int main(int argc, char **argv) {
    if (argc < 4) { fprintf(stderr, "usage\n"); return 2; }
    FILE *f = fopen(argv[1], "r"); u64 num = strtoull(argv[2], 0, 10), den = strtoull(argv[3], 0, 10);
    int maxprint = argc > 4 ? atoi(argv[4]) : 20;
    if (argc > 5 && argv[5][0] == 'p') {   /* pairs mode: lines "b x e"; N = e - 6; report any certified digit (would refute) */
        unsigned long long bb, xx, ee; u64 tested = 0, bad = 0; static u64 dv[100000];
        while (fscanf(f, "%llu %llu %llu", &bb, &xx, &ee) == 3) {
            u64 m = bb - 1, N = ee - 6, x = xx; int nd = 0; tested++;
            for (u64 d = 2; d * d <= m; d++) if (m % d == 0) { dv[nd++] = d; if (d * d != m) dv[nd++] = m / d; }
            int ok = 0;
            for (int di = 0; di < nd && !ok; di++) {
                u64 D = dv[di], M = m / D, b = bb;
                if (M == 1 || N < 3 * M + D || gcd(x, M) != 1) continue;
                u64 XD = (u64)((u128)x * x % D * x % D), z = (u64)((u128)XD * (M % D) % D);
                if (z == 0) continue;
                u64 gam = z < D - z ? z : D - z, jmax = (N - 3 * M) / D, res = 0, Xm = (u64)((u128)x * x % m * x % m);
                for (u64 j = 1; j <= jmax; j++) {
                    res += Xm; if (res >= m) res -= m;
                    u64 t = D * j;
                    if ((x & 1) && (j & 1) && ((t - 1) & 1)) continue;
                    u64 R = res < m - res ? res : m - res;
                    if ((u128)4 * b * D * R >= (u128)m * m) continue;
                    if (gcd(j, M) != 1) continue;
                    u64 S = (N - t) / M; if (S < 3) break;
                    u64 h = (S - 1) / 2;
                    if ((u128)2 * b * D * D * R < (u128)h * h * m * m * gam) { ok = 1; printf("REFUTE %llu %llu e=%llu D=%llu j=%llu h=%llu\n", bb, xx, ee, (unsigned long long)D, (unsigned long long)j, (unsigned long long)h); break; }
                }
            }
            bad += ok;
        }
        printf("PAIRS tested %llu certified(would refute) %llu\n", (unsigned long long)tested, (unsigned long long)bad);
        return 0;
    }
    u64 b;
    static u64 divs[100000];
    while (fscanf(f, "%llu", (unsigned long long *)&b) == 1) {
        u64 m = b - 1, N0 = (num * m + den - 1) / den, N = N0 - 6;
        int nd = 0;
        for (u64 d = 2; d * d <= m; d++) if (m % d == 0) { divs[nd++] = d; if (d * d != m) divs[nd++] = m / d; }
        /* sort ascending */
        for (int i = 1; i < nd; i++) { u64 v = divs[i]; int k = i - 1; while (k >= 0 && divs[k] > v) { divs[k + 1] = divs[k]; k--; } divs[k + 1] = v; }
        u64 unc = 0, unc9 = 0; int printed = 0;
        for (u64 x = 1; x < m; x++) {
            u64 Xm = (u64)((u128)x * x % m * x % m);     /* X mod m */
            int ok = 0;
            for (int di = 0; di < nd && !ok; di++) {
                u64 D = divs[di], M = m / D;
                if (N < 3 * M + D) continue;             /* need S >= 3 with j = 1 */
                if (gcd(x, M) != 1) continue;
                if (M == 1) continue;
                u64 XD = (u64)((u128)x * x % D * x % D), z = (u64)((u128)XD * (M % D) % D);
                if (z == 0) continue;
                u64 gam = z < D - z ? z : D - z;
                u64 jmax = (N - 3 * M) / D;
                u64 res = 0;
                for (u64 j = 1; j <= jmax; j++) {
                    res += Xm; if (res >= m) res -= m;       /* j X mod m */
                    u64 t = D * j;
                    if ((x & 1) && (j & 1) && ((t - 1) & 1)) continue;   /* j x (t-1) odd */
                    u64 R = res < m - res ? res : m - res;
                    if ((u128)4 * b * D * R >= (u128)m * m) continue;
                    if (gcd(j, M) != 1) continue;
                    u64 S = (N - t) / M; if (S < 3) break;
                    u64 h = (S - 1) / 2;
                    if ((u128)2 * b * D * D * R < (u128)h * h * m * m * gam) { ok = 1; break; }
                }
            }
            if (!ok) {
                unc++;
                if (gcd((u64)((u128)x * x % m), m) <= 9) unc9++; else continue;
                if (printed < maxprint) {
                    long long tau = (long long)Xm; if (Xm > m / 2) tau -= (long long)m;
                    printf("U %llu %llu g=%llu tau=%lld\n", (unsigned long long)b, (unsigned long long)x,
                           (unsigned long long)gcd((u64)((u128)x * x % m), m), tau);
                    printed++;
                }
            }
        }
        printf("B %llu m=%llu N=%llu divisors=%d uncert=%llu uncert_g<=9=%llu\n", (unsigned long long)b, (unsigned long long)m,
               (unsigned long long)N, nd, (unsigned long long)unc, (unsigned long long)unc9);
        fflush(stdout);
    }
    return 0;
}
