/* Referee C (pr88): certified upper bounds for J(x), K(x) by the first square-cube collision.
   Cube digits by exact long division in 128-bit arithmetic (high: r <- b r mod m^3; low: b-adic
   recursion); for each cube digit the position of an equal square digit is solved from the closed
   form of the square digits (an arithmetic progression mod m), validated against Python streaming
   by mode 'v'.  Usage: sqcube v m x n   (print n digits)   |   sqcube m x limit
   Output: Kbound Jbound  (an end <= bound; -1 if no collision found up to limit). Requires m < 3.6e9 (signed 128-bit low recursion). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;

static u64 m, b, x, s, q2, g, Mg, sinv;

static u64 gcd64(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static i128 egcd_inv(i128 a, i128 mod) {  /* inverse of a mod mod */
    i128 t = 0, nt = 1, r = mod, nr = a % mod;
    while (nr) { i128 q = r / nr, tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; }
    if (r != 1) { fprintf(stderr, "no inverse\n"); exit(2); }
    if (t < 0) t += mod;
    return t;
}
/* smallest p >= 1 with high square digit p == c, or 0 */
static u64 high_sq_pos(u64 c) {
    u64 N;
    if (c + s < m) N = c; else if (c > m - s) N = c - 1; else return 0;
    u64 D = (N + m - q2 % m) % m;
    if (D % g) return 0;
    u64 k = (u64)(((u128)(D / g) * sinv) % Mg);
    return k + 1;
}
/* smallest k >= 2 with low square digit k == c (closed form), or 0 */
static u64 low_sq_pos(u64 c) {
    u64 N;
    if (c < s) N = c; else if (c > s) N = c - 1; else return 0;
    u64 D = (u64)(((u128)N + q2 + 1) % m);
    if (D % g) return 0;
    u64 k1 = (u64)(((u128)(D / g) * sinv) % Mg);   /* k+1 mod Mg */
    u64 k = (k1 + Mg - 1) % Mg;
    while (k < 2) k += Mg;
    return k;
}
int main(int argc, char **argv) {
    int verify = (argv[1][0] == 'v');
    int o = verify ? 2 : 1;
    m = strtoull(argv[o], 0, 10); x = strtoull(argv[o + 1], 0, 10); u64 lim = strtoull(argv[o + 2], 0, 10);
    b = m + 1;
    u128 x2 = (u128)x * x;
    s = (u64)(x2 % m); q2 = (u64)(x2 / m);
    g = gcd64(s, m); Mg = m / g;
    sinv = (Mg == 1) ? 0 : (u64)egcd_inv((i128)(s / g), (i128)Mg);
    u128 m2 = (u128)m * m, m3 = m2 * m;
    u128 X = (u128)x * x * x;
    if (verify) {
        /* high: square by long division, cube by long division */
        u128 r2 = x2, r3 = X;
        for (u64 p = 1; p <= lim; p++) {
            u64 d2 = (u64)((r2 * b) / m2); r2 = (r2 * b) % m2;
            u64 d3 = (u64)((r3 * b) / m3); r3 = (r3 * b) % m3;
            u64 N = (u64)(((u128)q2 + (u128)(p - 1) * s) % m);
            u64 y = N + ((N + s >= m) ? 1 : 0);
            printf("H %llu %llu %llu %llu\n", (unsigned long long)p, (unsigned long long)d2, (unsigned long long)y, (unsigned long long)d3);
        }
        i128 l2 = (i128)x2, l3 = -(i128)X;
        for (u64 k = 0; k < lim; k++) {
            i128 d2 = l2 % (i128)b; if (d2 < 0) d2 += b; l2 = (l2 - d2 * (i128)m2) / (i128)b;
            i128 d3 = (-l3) % (i128)b; if (d3 < 0) d3 += b; l3 = (l3 - d3 * (i128)m3) / (i128)b;
            u64 N = (u64)((((u128)(k + 1) * s) + m * 2 - (q2 % m) - 1) % m);
            u64 y = N + ((N >= s) ? 1 : 0);
            printf("L %llu %llu %llu %llu\n", (unsigned long long)k, (unsigned long long)d2, (unsigned long long)y, (unsigned long long)d3);
        }
        return 0;
    }
    /* high end: z2 = leading zeros of square, z3 of cube */
    u64 hs1, z2, z3 = 0;
    { u128 r2 = x2; hs1 = (u64)((r2 * b) / m2); z2 = (hs1 == 0); }
    u128 r3 = X;
    u64 cd[3];
    { u128 t = X; for (int i = 0; i < 3; i++) { cd[i] = (u64)((t * b) / m3); t = (t * b) % m3; } }
    while (z3 < 3 && cd[z3] == 0) z3++;
    long long Kb = -1;
    u64 best = UINT64_MAX;
    for (u64 pc = 1; pc <= lim; pc++) {
        u64 c = (u64)((r3 * b) / m3); r3 = (r3 * b) % m3;
        if (pc < z3 + 1) continue;
        if (pc + 3 >= best) break;
        u64 ps = high_sq_pos(c);
        if (!ps) continue;
        if (ps < z2 + 1) ps += Mg;
        u64 cand = (ps + 2 > pc + 3) ? ps + 2 : pc + 3;     /* K <= max(ps+2, pc+3) */
        if (cand < best) best = cand;
    }
    if (best != UINT64_MAX) Kb = (long long)best;
    /* low end */
    long long Jb = -1;
    u64 sq0, sq1;
    { i128 l2 = (i128)x2; i128 d2 = l2 % (i128)b; if (d2 < 0) d2 += b; sq0 = (u64)d2; l2 = (l2 - d2 * (i128)m2) / (i128)b;
      d2 = l2 % (i128)b; if (d2 < 0) d2 += b; sq1 = (u64)d2; }
    i128 l3 = -(i128)X;
    best = UINT64_MAX;
    for (u64 kc = 0; kc < lim; kc++) {
        i128 d3 = (-l3) % (i128)b; if (d3 < 0) d3 += b; l3 = (l3 - d3 * (i128)m3) / (i128)b;
        u64 c = (u64)d3;
        if (kc >= best) break;
        u64 ks = (c == sq0) ? 0 : (c == sq1) ? 1 : low_sq_pos(c);
        if (ks == 0 && c != sq0) continue;
        u64 cand = ks > kc ? ks : kc;                      /* J <= max(ks, kc) */
        if (cand < best) best = cand;
    }
    if (best != UINT64_MAX) Jb = (long long)best;
    printf("%lld %lld\n", Kb, Jb);
    return 0;
}
