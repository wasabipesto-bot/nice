/* XII-8: the resonance table (PROOF.md, Computation T).
 *
 *   cc -O2 -o restab restab.c -lm ;   ./restab G thnum thden Mlo Mhi [verbose]
 *
 * For every prime M in [Mlo, Mhi) with m = G*M, b = m + 1, L = ceil(b/5), theta = thnum/thden:
 *   - the class digits x of PROOF.md section 5 (G in {3, 4, 8, 9}) are built from the cube roots modulo M and the
 *     Chinese remainder theorem, and each one is verified against the definition
 *     gcd(x^2, m) = g and q x^3 = tau (mod g m);
 *   - for every ordered pair a != c of class digits with a + c != m and every designated cube
 *     X in {X1, X3, X5, X7} (reduced modulo G m):
 *        d_j = |j X mod G m| (centred),  B(X) = sum_{j=1}^{2G-1} 2 F(jM/b) min(1, (cG / d_j)^2),
 *        cG = G m / (theta m - 5);  B(X) = infinity if M divides X;
 *     B(pair) = max( min(B(X1), B(X5), B(X7)),  min(B(X1), B(X3), B(X7)) )   (orientations u >= v and u < v);
 *   - E(theta, m) = 8 sqrt(M) b / ((theta m - 4)(L - theta m - 4)),  eps = 3 pi^2 / (4 b^3);
 *   - Phi(M) = max over pairs of B(pair) + E + eps.
 * With 'all': one line  P M digits pairs maxB Phi  for every prime (used by check.py part K).
 * Output: one line 'F' for every prime with Phi(M) >= 1/2 (when verbose) and for every prime with max B > 0.05
 * (always, with the worst pair); a summary line 'S' per block of primes; a final line 'T' with the number of
 * primes, of pairs, the largest prime with Phi >= 1/2, the largest max B, and the smallest value over all pairs of
 * max over the two orientations of (the best segment's min_j d_j).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 mulmod(u64 a, u64 b, u64 n) { return (u64)((u128)a * b % n); }
static u64 powmod(u64 a, u64 e, u64 n) { u64 r = 1 % n; a %= n; while (e) { if (e & 1) r = mulmod(r, a, n); a = mulmod(a, a, n); e >>= 1; } return r; }
static u64 gcd64(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u64 invmod(u64 a, u64 p) { return powmod(a, p - 2, p); }   /* p prime */

/* all cube roots of r modulo the prime p > 3 (r != 0); returns the count (0, 1 or 3) */
static int cube_roots(u64 r, u64 p, u64 *out) {
    r %= p;
    if (p % 3 == 2) { out[0] = powmod(r, (2 * p - 1) / 3, p); return 1; }
    if (powmod(r, (p - 1) / 3, p) != 1) return 0;
    int s = 0; u64 d = p - 1;
    while (d % 3 == 0) { d /= 3; s++; }
    u64 z = 2;
    while (powmod(z, (p - 1) / 3, p) == 1) z++;
    u64 gam = powmod(z, d, p);
    u64 zeta = gam; for (int i = 0; i < s - 1; i++) zeta = powmod(zeta, 3, p);
    u64 u = 0;
    if (d > 1) { /* inverse of 3 modulo d: d = 1 or 2 mod 3 */ u = (d % 3 == 1) ? (2 * d + 1) / 3 : (d + 1) / 3; }
    u64 x = powmod(r, u, p);
    u64 e = mulmod(powmod(x, 3, p), invmod(r, p), p);
    u64 g3 = powmod(gam, 3, p), g3inv = invmod(g3, p);
    u64 i = 0, pw3 = 1;           /* i = discrete log of e in base g3, digit by digit */
    u64 cur = e;                  /* cur = e * g3^(-i) */
    for (int k = 0; k < s - 1; k++) {
        u64 t = cur; for (int q = 0; q < s - 2 - k; q++) t = powmod(t, 3, p);
        int dig = (t == 1) ? 0 : (t == zeta ? 1 : 2);
        if (dig == 2 && t != mulmod(zeta, zeta, p)) { fprintf(stderr, "cube_roots: log failure p=%llu\n", (unsigned long long)p); exit(2); }
        for (int q = 0; q < dig; q++) cur = mulmod(cur, powmod(g3inv, pw3, p), p);
        i += dig * pw3; pw3 *= 3;
    }
    u64 x0 = mulmod(x, powmod(invmod(gam, p), i, p), p);
    out[0] = x0; out[1] = mulmod(x0, zeta, p); out[2] = mulmod(out[1], zeta, p);
    for (int k = 0; k < 3; k++) if (powmod(out[k], 3, p) != r) { fprintf(stderr, "cube_roots: bad root p=%llu\n", (unsigned long long)p); exit(2); }
    return 3;
}

static double Fhat(double t) { t = fabs(t); return t <= 2 ? (2 - t + sin(M_PI * t) / M_PI) / 4 : 0.0; }

typedef struct { u64 x; int tau; } dig_t;

int main(int argc, char **argv) {
    if (argc < 6) { fprintf(stderr, "usage: restab G thnum thden Mlo Mhi [verbose]\n"); return 1; }
    int G = atoi(argv[1]); double theta = atof(argv[2]) / atof(argv[3]);
    u64 Mlo = strtoull(argv[4], 0, 10), Mhi = strtoull(argv[5], 0, 10); int verbose = argc > 6;
    int all = argc > 6 && !strcmp(argv[6], "all");
    int g, lam, q, ntau; int taus[8];
    if (G == 3) { g = 3; lam = 3; q = 1; ntau = 2; taus[0] = 9; taus[1] = -9; }
    else if (G == 4) { g = 4; lam = 2; q = 1; ntau = 8; int t[8] = { 8, -8, 16, -16, 24, -24, 32, -32 }; memcpy(taus, t, sizeof t); }
    else if (G == 8) { g = 4; lam = 2; q = 1; ntau = 4; int t[4] = { 8, -8, 24, -24 }; memcpy(taus, t, sizeof t); }
    else if (G == 9) { g = 9; lam = 3; q = 2; ntau = 2; taus[0] = 27; taus[1] = -27; }
    else { fprintf(stderr, "G must be 3, 4, 8 or 9\n"); return 1; }
    /* sieve of primes below Mhi */
    unsigned char *comp = calloc(Mhi + 1, 1);
    for (u64 i = 2; i * i <= Mhi; i++) if (!comp[i]) for (u64 j = i * i; j <= Mhi; j += i) comp[j] = 1;
    u64 nprimes = 0, npairs = 0, lastfail = 0, blockn = 0, blockstart = 0; double maxB_all = 0, blockmaxB = 0, blockmaxPhi = 0;
    u64 mind_all = (u64)-1;
    printf("# restab G=%d theta=%.6f M in [%llu, %llu)\n", G, theta, (unsigned long long)Mlo, (unsigned long long)Mhi);
    for (u64 M = Mlo < 60 ? 60 : Mlo; M < Mhi; M++) {
        if (comp[M]) continue;
        u64 m = (u64)G * M, b = m + 1, L = (b + 4) / 5, Gm = (u64)G * m, gm = (u64)g * m;
        dig_t D[64]; int nd = 0;
        for (int it = 0; it < ntau; it++) {
            int tau = taus[it]; u64 roots[3]; int nr; u64 N; i64 t; u64 rhs;
            if (G == 4 || G == 8) {
                t = tau / 8; if (G == 8 && (t % 2 == 0)) continue;
                N = (u64)G * M / 2;
                rhs = (u64)((t % (i64)M + (i64)M) % (i64)M);
                nr = cube_roots(rhs, M, roots);
                for (int k = 0; k < nr; k++) for (u64 xp = roots[k]; xp < N; xp += M) {
                    u64 c3 = mulmod(mulmod(xp, xp, N), xp, N); u64 tt = (u64)((t % (i64)N + (i64)N) % (i64)N);
                    if (c3 == tt) { D[nd].x = 2 * xp; D[nd].tau = tau; nd++; }
                }
            } else if (G == 3) {
                t = tau / 9; rhs = mulmod((u64)((t + (i64)M) % (i64)M), invmod(3, M), M);
                nr = cube_roots(rhs, M, roots);
                for (int k = 0; k < nr; k++) { D[nd].x = 3 * roots[k]; D[nd].tau = tau; nd++; }
            } else {
                t = tau / 27; rhs = mulmod((u64)((t + (i64)M) % (i64)M), invmod(2, M), M); N = 3 * M;
                nr = cube_roots(rhs, M, roots);
                for (int k = 0; k < nr; k++) for (u64 xp = roots[k]; xp < N; xp += M) {
                    u64 c3 = mulmod(2, mulmod(mulmod(xp, xp, N), xp, N), N); u64 tt = (u64)((t + (i64)N) % (i64)N);
                    if (c3 == tt) { D[nd].x = 3 * xp; D[nd].tau = tau; nd++; }
                }
            }
        }
        /* verify the definition of the class for every digit */
        for (int i = 0; i < nd; i++) {
            u64 x = D[i].x;
            if (!(x > 0 && x < m) || gcd64(mulmod(x, x, m), m) != (u64)g) { fprintf(stderr, "class check failed (gcd) M=%llu x=%llu\n", (unsigned long long)M, (unsigned long long)x); return 2; }
            u64 x3 = mulmod(mulmod(x, x, gm), x, gm); u64 lhs = mulmod((u64)q, x3, gm);
            u64 tt = (u64)(((i64)D[i].tau % (i64)gm + (i64)gm) % (i64)gm);
            if (lhs != tt) { fprintf(stderr, "class check failed (tau) M=%llu x=%llu\n", (unsigned long long)M, (unsigned long long)x); return 2; }
        }
        double Fj[32]; for (int j = 1; j < 2 * G; j++) Fj[j] = Fhat((double)j * (double)M / (double)b);
        double cG = (double)G * (double)m / (theta * (double)m - 5.0);
        double E = 8.0 * sqrt((double)M) * (double)b / ((theta * (double)m - 4.0) * ((double)L - theta * (double)m - 4.0));
        double eps = 3.0 * M_PI * M_PI / (4.0 * (double)b * (double)b * (double)b);
        double maxB = 0; u64 wa = 0, wc = 0, np0 = npairs;
        for (int i = 0; i < nd; i++) for (int k = 0; k < nd; k++) {
            u64 a = D[i].x, c = D[k].x;
            if (a == c || a + c == m) continue;
            npairs++;
            u64 a2 = mulmod(a, a, Gm), c2 = mulmod(c, c, Gm);
            u64 a3 = mulmod(a2, a, Gm), a2c = mulmod(a2, c, Gm), ac2 = mulmod(a, c2, Gm), c3 = mulmod(c2, c, Gm);
            /* X1 = 3ac^2 - 2c^3, X7 = 3a^2c - 2a^3, X5 = a^3 + 3ac^2 - 6a^2c, X3 = c^3 - 6ac^2 + 3a^2c  (mod Gm) */
            u64 X[4];
            X[0] = (3 * (u128)ac2 + 2 * (u128)(Gm - c3)) % Gm;
            X[1] = (3 * (u128)a2c + 2 * (u128)(Gm - a3)) % Gm;
            X[2] = ((u128)a3 + 3 * (u128)ac2 + 6 * (u128)(Gm - a2c)) % Gm;
            X[3] = ((u128)c3 + 6 * (u128)(Gm - ac2) + 3 * (u128)a2c) % Gm;
            double B[4]; u64 dm[4];
            for (int s = 0; s < 4; s++) {
                if (X[s] % M == 0) { B[s] = 1e9; dm[s] = 0; continue; }
                double acc = 0; u64 dmin = (u64)-1;
                for (int j = 1; j < 2 * G; j++) {
                    u64 r = (u64)((u128)j * X[s] % Gm); u64 d = r <= Gm - r ? r : Gm - r;
                    if (d < dmin) dmin = d;
                    double t = d == 0 ? 1.0 : cG / (double)d; t = t * t; if (t > 1.0) t = 1.0;
                    acc += 2 * Fj[j] * t;
                }
                B[s] = acc; dm[s] = dmin;
            }
            double Bge = fmin(B[0], fmin(B[2], B[1])), Blt = fmin(B[0], fmin(B[3], B[1]));
            double Bp = fmax(Bge, Blt);
            u64 dge = dm[0] > dm[1] ? dm[0] : dm[1]; if (dm[2] > dge) dge = dm[2];
            u64 dlt = dm[0] > dm[1] ? dm[0] : dm[1]; if (dm[3] > dlt) dlt = dm[3];
            u64 dp = dge < dlt ? dge : dlt;
            if (dp < mind_all) mind_all = dp;
            if (Bp > maxB) { maxB = Bp; wa = a; wc = c; }
        }
        double Phi = maxB + E + eps;
        nprimes++;
        if (all) printf("P %llu %d %llu %.12e %.12e\n", (unsigned long long)M, nd, (unsigned long long)(npairs - np0), maxB, Phi);
        if (Phi >= 0.5) { lastfail = M; if (verbose) printf("F M=%llu m=%llu digits=%d maxB=%.6f E=%.6f Phi=%.6f\n", (unsigned long long)M, (unsigned long long)m, nd, maxB, E, Phi); }
        if (maxB > 0.05) printf("B M=%llu m=%llu maxB=%.6f a=%llu c=%llu E=%.6f Phi=%.6f\n", (unsigned long long)M, (unsigned long long)m, maxB, (unsigned long long)wa, (unsigned long long)wc, E, Phi);
        if (maxB > maxB_all) maxB_all = maxB;
        if (blockn == 0) { blockstart = M; blockmaxB = 0; blockmaxPhi = 0; }
        if (maxB > blockmaxB) blockmaxB = maxB;
        if (Phi > blockmaxPhi) blockmaxPhi = Phi;
        if (++blockn == 20000) { printf("S primes %llu..%llu (20000): max B %.6f max Phi %.6f\n", (unsigned long long)blockstart, (unsigned long long)M, blockmaxB, blockmaxPhi); blockn = 0; }
    }
    if (blockn) printf("S primes from %llu (%llu): max B %.6f max Phi %.6f\n", (unsigned long long)blockstart, (unsigned long long)blockn, blockmaxB, blockmaxPhi);
    printf("T G=%d theta=%.6f range [%llu, %llu): primes %llu, pairs %llu, largest prime with Phi >= 1/2: %llu, largest max B: %.6f, least best-segment distance: %llu\n",
           G, theta, (unsigned long long)Mlo, (unsigned long long)Mhi, (unsigned long long)nprimes, (unsigned long long)npairs,
           (unsigned long long)lastfail, maxB_all, (unsigned long long)mind_all);
    free(comp);
    return 0;
}
