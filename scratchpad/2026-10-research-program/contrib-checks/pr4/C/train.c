/* Referee C, PR4: the train of modes h = m/3 - j of the top cube block of a slow word at large b.  Own code.
 * m = 3p, a^3 = 9 (mod 3m).  The block: digits s0 .. s0+N-1 after the point of (a/m)^3, i.e. the cube digits
 * forced by the top run of any word [a]^u [c]^v with u >= s0+N+4 (formula (1) with the single exponent 3L).
 *   x_s = ( m^2 X C(s,2) + m X s + X ) mod m^3,  d_s = floor(b x_s / m^3),  X = a^3.
 * For each j in [-Jt, Jt]: Chat(h) = b^-1 sum_s e(h d_s / b) at h = m/3 - j, by direct summation, against
 * the single-bin term |c_j| |S_j| of section 3 (bin j: z = 1/3 + j = p/3, p = 1+3j, S_j a geometric sum with
 * ratio e(3p/m)), the drift bound and estimate (3) with K = 9.
 * usage: train m a N s0 Jt
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
#define PI 3.14159265358979323846264338327950288L
int main(int argc, char **argv) {
    u64 m = strtoull(argv[1], 0, 10), a = strtoull(argv[2], 0, 10), N = strtoull(argv[3], 0, 10), s0 = strtoull(argv[4], 0, 10);
    int Jt = atoi(argv[5]);
    u64 b = m + 1; u128 m2 = (u128)m * m, m3 = m2 * m, X = (u128)a * a * a;
    u64 Xm = (u64)(X % m); u128 Xm2 = X % m2;
    if (m % 3 || (u64)(X % (3 * (u128)m)) != 9) { fprintf(stderr, "not in the class a^3 = 9 mod 3m\n"); return 2; }
    uint32_t *d = malloc(N * sizeof(uint32_t)); if (!d) return 3;
    unsigned char *seen = calloc(b, 1); u64 rep = 0;
    for (u64 i = 0; i < N; i++) {
        u64 s = s0 + i; u64 c2 = (s % 2 == 0) ? ((s / 2) % m) * ((s - 1) % m) % m : (s % m) * (((s - 1) / 2) % m) % m;
        u128 x = (m2 * (((u128)Xm * c2) % m) + (u128)m * ((Xm2 * s) % m2) + X) % m3;
        if (x == 0) { fprintf(stderr, "zero phase at s=%llu\n", s); return 4; }
        d[i] = (uint32_t)(((u128)b * x) / m3);
        if (seen[d[i]]) rep++; seen[d[i]] = 1;
    }
    printf("m=%llu b=%llu a=%llu N=%llu gamma=%.5f repeated labels=%llu  K=9 (q=1,tau=9)\n", m, b, a, N, (double)N / b, rep);
    printf("%4s %12s %9s %12s %12s %8s %10s %12s %10s\n", "j", "h", "z", "|Chat|", "|c_j||S_j|", "ratio", "z^2|Chat|", "2|c|r/|e0|", "z2C/4K");
    double maxz2 = 0, minratio = 1e9, maxratio = 0; int viol = 0;
    for (int j = -Jt; j <= Jt; j++) {
        long long h = (long long)(m / 3) - j; long long hm = ((h % (long long)b) + b) % b;
        double sr = 0, si = 0;
        for (u64 i = 0; i < N; i++) { u64 t = (u64)(((u128)hm * d[i]) % b); double ang = (double)(2 * PI * (long double)t / (long double)b); sr += cos(ang); si += sin(ang); }
        double C = hypot(sr, si) / b;
        long double th = (long double)j + (long double)h / (long double)b;
        double cj = (double)fabsl(sinl(PI * th) / (PI * th));
        long long p = 1 + 3LL * j; long double ph = 3.0L * (long double)p / (long double)m;   /* step of the geometric sum */
        double Sj = (double)fabsl(sinl(PI * ph * (long double)N) / sinl(PI * ph)) / b;
        double z = 1.0 / 3 + j; long long e0 = 18 * p;                                       /* 2 p X mod m, no wrap here */
        double single = 2 * cj * 3.0 / (double)llabs(e0), pred = cj * Sj;
        if (C > single + 1e-12) viol++;
        if (z * z * C > maxz2) maxz2 = z * z * C;
        if (pred > 0) { double r = C / pred; if (abs(j) <= Jt) { if (r < minratio) minratio = r; if (r > maxratio) maxratio = r; } }
        printf("%4d %12lld %9.4f %12.4e %12.4e %8.4f %10.6f %12.4e %10.6f\n", j, h, z, C, pred, pred > 0 ? C / pred : 0, z * z * C, single, z * z * C / 36.0);
    }
    printf("max z^2|Chat| = %.6f (4K = 36); |Chat| > 2|c|r/|e0| in %d of %d modes; noise scale sqrt(N)/b = %.3e\n", maxz2, viol, 2 * Jt + 1, sqrt((double)N) / b);
    return 0;
}
