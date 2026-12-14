/* k3.h -- shared helpers for XII-12 (generator side only; the verifier wver.c does NOT include this file).
 * Primes M < 2^31, m = 3M, b = m + 1.  Class K3(m): x = 3x', 0 < x' < M, 3x'^3 = t (mod M), t = +-1. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static inline u64 mulmod(u64 a, u64 b, u64 M) { return (u64)((u128)a * b % M); }
static u64 powmod(u64 a, u64 e, u64 M) {
    u64 r = 1 % M; a %= M;
    while (e) { if (e & 1) r = mulmod(r, a, M); a = mulmod(a, a, M); e >>= 1; }
    return r;
}
static u64 invmod(u64 a, u64 M) { return powmod(a, M - 2, M); }   /* M prime */

/* one cube root of c (c a nonzero cube) mod prime M, M = 1 (mod 3): Adleman-Manders-Miller style.
 * M - 1 = 3^e q, 3 !| q.  r0 = c^u, u = 3^{-1} mod q; eps = c^{3u-1} lies in the 3-Sylow subgroup <g>, g = z^q (z non-cube).
 * Solve s^3 = eps^{-1} in <g> by a base-3 discrete log; r = r0 s.  Returns 0 on failure (checked by caller). */
static u64 cuberoot1(u64 c, u64 M) {
    u64 q = M - 1; int e = 0;
    while (q % 3 == 0) { q /= 3; e++; }
    u64 z = 2;
    while (powmod(z, (M - 1) / 3, M) == 1) z++;
    u64 g = powmod(z, q, M);                       /* order exactly 3^e */
    /* u = 3^{-1} mod q (q may be 1) */
    u64 u = 0;
    if (q == 1) u = 0; else { for (u64 k = 0; k < 3; k++) if ((k * q + 1) % 3 == 0) { u = (k * q + 1) / 3; break; } }
    u64 r0 = powmod(c, u, M);
    u64 eps = mulmod(mulmod(r0, r0, M), r0, M);     /* r0^3 = c * eps  ->  eps = r0^3 / c */
    eps = mulmod(eps, invmod(c, M), M);
    u64 target = invmod(eps, M);                   /* want s^3 = target, target in <g> */
    /* discrete log of target base g, order 3^e: target = g^L */
    u64 L = 0, p3 = 1;
    u64 gi = invmod(g, M);
    /* omega = g^{3^{e-1}} has order 3 */
    u64 pe1 = 1; for (int i = 0; i < e - 1; i++) pe1 *= 3;
    u64 omega = powmod(g, pe1, M);
    u64 cur = target;
    for (int i = 0; i < e; i++) {
        /* cur = g^{L_rest * 3^i}...: project: cur^{3^{e-1-i}} = omega^{digit} */
        u64 ex = 1; for (int k = 0; k < e - 1 - i; k++) ex *= 3;
        u64 pr = powmod(cur, ex, M);
        int dgt;
        if (pr == 1) dgt = 0; else if (pr == omega) dgt = 1; else if (pr == mulmod(omega, omega, M)) dgt = 2; else return 0;
        L += dgt * p3;
        /* remove: cur *= g^{-dgt*p3} */
        cur = mulmod(cur, powmod(gi, dgt * p3, M), M);
        p3 *= 3;
    }
    if (L % 3) return 0;
    u64 s = powmod(g, L / 3, M);
    u64 r = mulmod(r0, s, M);
    if (mulmod(mulmod(r, r, M), r, M) != c % M) return 0;
    return r;
}

/* class digits x' (with t) for prime M > 3; returns count (0, 2 or 6); aborts on internal failure */
static int class_digits(u64 M, u64 *xp, int *tt) {
    u64 c = (M % 3 == 2) ? (M + 1) / 3 : (2 * M + 1) / 3;   /* 3c = 1 mod M */
    int n = 0;
    if (M % 3 == 2) {
        u64 r = powmod(c, (2 * M - 1) / 3, M);
        xp[n] = r; tt[n++] = 1; xp[n] = M - r; tt[n++] = -1;
    } else {
        if (powmod(c, (M - 1) / 3, M) != 1) return 0;
        u64 r = cuberoot1(c, M);
        if (!r) { fprintf(stderr, "cuberoot failed M=%llu\n", (unsigned long long)M); exit(4); }
        u64 z = 2; while (powmod(z, (M - 1) / 3, M) == 1) z++;
        u64 om = powmod(z, (M - 1) / 3, M);
        u64 rr[3] = { r, mulmod(r, om, M), mulmod(mulmod(r, om, M), om, M) };
        for (int i = 0; i < 3; i++) { xp[n] = rr[i]; tt[n++] = 1; xp[n] = M - rr[i]; tt[n++] = -1; }
    }
    for (int i = 0; i < n; i++) {
        u64 v = mulmod(3, mulmod(mulmod(xp[i], xp[i], M), xp[i], M), M);
        if (!((tt[i] == 1 && v == 1) || (tt[i] == -1 && v == M - 1)) || xp[i] == 0) {
            fprintf(stderr, "class check failed M=%llu\n", (unsigned long long)M); exit(4);
        }
    }
    return n;
}

/* segmented sieve: fills isp[0..hi-lo) for [lo, hi), lo >= 2 */
static void seg_sieve(u64 lo, u64 hi, unsigned char *isp) {
    u64 n = hi - lo; memset(isp, 1, n);
    u64 r = 1; while (r * r < hi) r++;
    unsigned char *small = calloc(r + 1, 1);
    for (u64 p = 2; p <= r; p++) {
        if (small[p]) continue;
        for (u64 q = p * p; q <= r; q += p) small[q] = 1;
        u64 st = (lo + p - 1) / p * p; if (st < p * p) st = p * p;
        for (u64 q = st; q < hi; q += p) isp[q - lo] = 0;
    }
    free(small);
    for (u64 v = lo; v < hi && v < 2; v++) isp[v - lo] = 0;
}
