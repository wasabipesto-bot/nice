/* cov2.c -- coverage of the advisor's turn-2 normalised test (Lemma 1A with t = a j, a | n = m/d, D = d a, M = m/D,
 * gcd(j, M) = 1, target alpha = Y/m + Y(a-1)/2, Y = X/d; condition 2 rho < min(1 - gamma, H_S gamma),
 * rho = b D ||j alpha|| / m, gamma = ||Y M / a||, S = floor((N - a j)/M) >= 3, H_S = floor((S-1)^2/4)).
 * Zero-curvature fallback (Lemma 1B) NOT used.  Digits with g = gcd(x^2, m) <= 9 only; N = ceil(num m/den) - 6.
 * Usage: cov2 LISTFILE num den maxprint */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcd(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    FILE *f = fopen(argv[1], "r"); u64 num = strtoull(argv[2], 0, 10), den = strtoull(argv[3], 0, 10);
    int maxprint = atoi(argv[4]); unsigned long long bb; static u64 dv[100000];
    while (fscanf(f, "%llu", &bb) == 1) {
        u64 b = bb, m = b - 1, N = (num * m + den - 1) / den - 6; int nd = 0;
        for (u64 d = 1; d * d <= m; d++) if (m % d == 0) { dv[nd++] = d; if (d * d != m) dv[nd++] = m / d; }
        for (int i = 1; i < nd; i++) { u64 v = dv[i]; int k = i - 1; while (k >= 0 && dv[k] > v) { dv[k + 1] = dv[k]; k--; } dv[k + 1] = v; }
        u64 rel = 0, unc = 0, zc = 0; int pr = 0;
        for (u64 x = 1; x < m; x++) {
            u64 g = gcd((u64)((u128)x * x % m), m); if (g > 9) continue;
            rel++;
            u64 d = gcd((u64)((u128)x * x % m * x % m), m), n = m / d;
            u64 Xm = (u64)((u128)x * x % (2 * d * m) * x % (2 * d * m));
            u64 Y2 = Xm / d, Ym = Y2 % m, Yp = Y2 & 1;
            int ok = 0, sawzero = 0;
            for (int ai = 0; ai < nd && !ok; ai++) {
                u64 a = dv[ai]; if (a < 2 || n % a) continue;
                u64 D = d * a, M = m / D; if (M < 1 || N < a + 3 * M) continue;
                u64 z = (u64)((u128)(Ym % a) * (M % a) % a), zz = z < a - z ? z : a - z;
                if (zz == 0) { sawzero = 1; continue; }
                u64 jmax = (N - 3 * M) / a, r = 0;
                for (u64 j = 1; j <= jmax; j++) {
                    r += Ym; if (r >= m) r -= m;                       /* j Y mod m */
                    u64 nm = 2 * r + (((j & 1) && Yp && ((a - 1) & 1)) ? m : 0);
                    if (nm >= 2 * m) nm -= 2 * m;
                    u64 R = nm < 2 * m - nm ? nm : 2 * m - nm;        /* ||j alpha|| = R/(2m) */
                    if ((u128)4 * b * D * R >= (u128)2 * m * m) continue;   /* 4 rho < 1 (necessary for (4) when gamma <= 1/2) */
                    if (gcd(j, M) != 1) continue;
                    u64 S = (N - a * j) / M; if (S < 3) break;
                    u64 H = (S - 1) * (S - 1) / 4, mn = a - zz < H * zz ? a - zz : H * zz;
                    if ((u128)b * D * R * a < (u128)m * m * mn) { ok = 1; break; }
                }
            }
            if (!ok) { unc++; zc += sawzero;
                if (pr < maxprint) { long long tau = (long long)((u128)x * x % m * x % m); if ((u64)tau > m / 2) tau -= (long long)m;
                    printf("U %llu %llu g=%llu d=%llu tau=%lld\n", bb, (unsigned long long)x, (unsigned long long)g, (unsigned long long)d, tau); pr++; } }
        }
        printf("B %llu m=%llu N=%llu g<=9 digits=%llu uncertified=%llu (of which some divisor had zero curvature: %llu)\n",
               bb, (unsigned long long)m, (unsigned long long)N, (unsigned long long)rel, (unsigned long long)unc, (unsigned long long)zc);
        fflush(stdout);
    }
    return 0;
}
