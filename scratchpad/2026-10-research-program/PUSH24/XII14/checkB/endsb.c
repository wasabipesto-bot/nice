/* referee B, XII14: exact ends J(x), K(x) for digits of base b = m + 1, m < 2^26.
   usage: endsb m step offset [list]   -- digits x = offset (or step), +step, ... < m
   Cube digit D(k) = floor(b*N(k)/m^3), N(k) = X*(C(k,2) m^2 + k m + 1) mod m^3 kept in base-m digits (n2,n1,n0):
   N(k+1) - N(k) = m^2*(X k mod m) + m*(X mod m^2). Square digits by XII5 Lemma 1. Validated against the big-integer
   definitions (wtest.py ends_def) on small bases. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64; typedef int64_t i64;
static u64 m, b, m2; static uint32_t *stamp; static uint32_t cur;

static inline u64 Dd(u64 n2, u64 n1, u64 n0) { u64 A = (n2 + n1) * m + (n1 + n0); return n2 + A / m2; }

static void ends(u64 x, long *Jo, long *Ko) {
    u64 L = (b + 4) / 5;
    u128 X = (u128)x * x * x;
    u64 Xm = (u64)(X % m); u64 Xm2 = (u64)(X % ((u128)m * m)); u64 x1 = Xm2 / m, x0 = Xm2 % m;
    u128 X3 = X % ((u128)m * m * m);
    u64 c0 = (u64)(X3 % m), c1 = (u64)((X3 / m) % m), c2 = (u64)(X3 / ((u128)m * m)); /* N(0) */
    u64 q2 = (u64)(((u128)x * x) / m), s = (u64)(((u128)x * x) % m);
    u64 xxb = (u64)(((u128)x * x) % b);
    /* ---- J ---- */
    if (++cur == 0) cur = 1;
    long J = (long)L - 1;
    /* N(-1) = N(0) - [m^2*(X*(-1) mod m) + m*Xm2] */
    u64 n2 = c2, n1 = c1, n0 = c0;
    u64 r = (m - Xm) % m; /* X*(k) mod m for k = -1 */
    { /* subtract m*x0 + m^2*(x1 + r) */
        u64 br = 0; if (n1 >= x0) n1 -= x0; else { n1 = n1 + m - x0; br = 1; }
        u64 sub = (x1 + r + br) % m; n2 = (n2 + m - sub) % m; }
    u64 Nk = ((2 * s) % m + 2 * m - q2 % m - 1) % m; /* for j = 1: [(j+1)s - q2 - 1]_m */
    for (u64 j = 0; j + 1 < L; j++) {
        u64 sq;
        if (j == 0) sq = xxb;
        else {
            sq = Nk + (Nk >= s ? 1 : 0);
            if (j == 1 && xxb == 0) sq = (sq + 1) % b;
            Nk += s; if (Nk >= m) Nk -= m;
        }
        u64 cu = Dd(n2, n1, n0);
        if (sq == cu || stamp[sq] == cur || stamp[cu] == cur) { J = (long)j; break; }
        stamp[sq] = cur; stamp[cu] = cur;
        /* k -> k-1: r_{k-1} = r_k - Xm; subtract m^2*r_{k-1} + m*Xm2 */
        r = (r + m - Xm) % m;
        u64 br = 0; if (n1 >= x0) n1 -= x0; else { n1 = n1 + m - x0; br = 1; }
        u64 sub = (x1 + r + br) % m; n2 = (n2 + m - sub) % m;
    }
    /* ---- K ---- */
    u64 z2 = 0, Ns = q2 % m;
    while (Ns + (Ns + s >= m ? 1 : 0) == 0) { z2++; Ns = (Ns + s) % m; }
    n2 = c2; n1 = c1; n0 = c0; r = 0; u64 kc = 0; /* r = X*kc mod m */
    while (Dd(n2, n1, n0) == 0) { /* advance */
        u64 t1 = n1 + x0, cy = 0; if (t1 >= m) { t1 -= m; cy = 1; } n1 = t1; n2 = (n2 + x1 + r + cy) % m; r = (r + Xm) % m; kc++; }
    if (++cur == 0) cur = 1;
    long K = (long)L - 1; u64 nexts = z2;
    for (u64 u = 8; u < L; u++) {
        int bad = 0;
        while (nexts + 4 <= u) {
            u64 y = Ns + (Ns + s >= m ? 1 : 0);
            if (stamp[y] == cur) { bad = 1; break; } stamp[y] = cur; nexts++; Ns += s; if (Ns >= m) Ns -= m;
        }
        while (!bad && kc + 5 <= u) {
            u64 c = Dd(n2, n1, n0);
            if (stamp[c] == cur) { bad = 1; break; } stamp[c] = cur;
            u64 t1 = n1 + x0, cy = 0; if (t1 >= m) { t1 -= m; cy = 1; } n1 = t1; n2 = (n2 + x1 + r + cy) % m; r = (r + Xm) % m; kc++;
        }
        if (bad) { K = (u == 8) ? 7 : (long)u - 1; break; }
    }
    *Jo = J; *Ko = K;
}

int main(int argc, char **argv) {
    m = strtoull(argv[1], 0, 10); b = m + 1; m2 = m * m; u64 step = strtoull(argv[2], 0, 10), off = strtoull(argv[3], 0, 10);
    int list = argc > 4;
    stamp = calloc(b + 1, sizeof(uint32_t)); cur = 0;
    long mJ = 0, mK = 0; u64 xJ = 0, xK = 0, n = 0, big = 0;
    u64 Q = argc > 6 ? strtoull(argv[5], 0, 10) : 0, T = argc > 6 ? strtoull(argv[6], 0, 10) : 0, Pp = argc > 7 ? strtoull(argv[7], 0, 10) : 0;
    if (Q) list = 0;
    u64 ncls = 0;
    for (u64 x = Q ? 1 : (off ? off : step); x < m; x += Q ? 1 : step) {
        if (Q) { /* class mode: some q <= Q with 0 < |centred qX mod m| <= T, or Pp | x, or x = off (mod step) */
            int take = (Pp && x % Pp == 0) || (x % step == off % step);
            if (!take) { u64 Xm = (u64)(((u128)x * x % m) * x % m); u64 t = 0;
                for (u64 q = 1; q <= Q; q++) { t += Xm; if (t >= m) t -= m; if (t != 0 && (t <= T || m - t <= T)) { take = 1; break; } } }
            if (!take) continue;
            ncls++;
        }
        long J, K; ends(x, &J, &K); n++;
        if (list) printf("%llu %ld %ld\n", (unsigned long long)x, J, K);
        if (J > mJ) { mJ = J; xJ = x; } if (K > mK) { mK = K; xK = x; }
        if (!list && (25 * J >= (long)m || 25 * K >= (long)m)) { big++; printf("long x=%llu J=%ld K=%ld J/m=%.5f K/m=%.5f\n", (unsigned long long)x, J, K, (double)J / m, (double)K / m); }
    }
    printf("m=%llu digits=%llu maxJ=%ld (x=%llu, %.5f m) maxK=%ld (x=%llu, %.5f m) ends>=m/25: %llu\n", (unsigned long long)m,
           (unsigned long long)n, mJ, (unsigned long long)xJ, (double)mJ / m, mK, (unsigned long long)xK, (double)mK / m, (unsigned long long)big);
    return 0;
}
