/* probe3.c -- XII-13: exact prober for listed digits of the bases b = 3M + 1 (any base b works; the predicted
 * start is used only for digits x = 3x' of a base with 3 | m).  Adapted from PUSH24/XII10/probe.c: the cut is a
 * parameter, and the predicted intervals are those of the cosets of 3Z (PROOF section 5).   cc -O2 -o probe3 probe3.c
 *
 *   probe3 run NUM DEN [w]  < lines "b n x1 ... xn"
 *
 * For every listed digit x (1 <= x <= m-1, m = b-1 < 2^40) and both ends it looks for a cube digit equal to a
 * square digit INSIDE the window of the end of length C = ceil(NUM m/DEN):
 *   low end : cube positions k in [-C, -1]  (digit j = -k-1 of the b-adic -x^3/m^3, j = 0..C-1),
 *             square positions p in [2, C-1] (digit p of the b-adic x^2/m^2);
 *   high end: cube positions k in [2, C-5]  (digit k+1 after the point of (x/m)^3),
 *             square positions j in [2, C-3] (digit j after the point of (x/m)^2).
 * An exhibited equality proves J(x) <= C-1, resp. K(x) <= C-1 (PROOF section 1, "windows of an end").  Nothing
 * else is ever claimed: a digit-end without an exhibited collision is printed as undecided.
 *
 * Digit forms (128-bit integers; tested against the definitions by probe_check3.py):
 *   cube   D(k) = iota + [W b + iota m^2 >= m^3],  X = x^3 = X2 m^2 + X1 m + X0,  G = X1 m + X0 (k m + 1),
 *          q = floor(G/m^2), W = G - q m^2,  iota = (X0 C(k,2) + X2 + X1 k + q) mod m          ([N] of XII-2)
 *   square low  p >= 2: N = ((p+1) s - q2 - 1) mod m, digit N + [N >= s]                         ([X5.1])
 *          high j >= 1: N = (q2 + (j-1) s) mod m,     digit N + [N + s >= m]                     ([X5.1])
 * Order of the probes: for x = 3x' with q0 y = t (mod M), y = 3x'^3 mod M, q0 <= 5, |t| <= 8, the positions where
 * the cube and the square digits can share a residue modulo 3 are computed (|d_n| < M, PROOF section 5) and probed
 * first, from the smallest |d_n| outwards; then, and for every other digit, the window is scanned in order.
 *
 * Output:  with "w":  W b x L|H k p d      one witness per decided digit-end (cube position, square position, digit)
 *          U b x L|H                       undecided digit-end (always printed)
 *          S b C=<C> n=<digits> und=<undecided digit-ends> probes=<cube digits computed> chk=<FNV-1a of "x " list>
 *                wchk=<FNV-1a of the witness lines>
 *          PROBE-END
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 fnv(u64 h, const char *s) { for (; *s; s++) { h ^= (unsigned char)*s; h *= 1099511628211ULL; } return h; }

typedef struct {
    u64 b, m, C, x;
    u128 m2, m3;
    u64 X0, X1, X2;       /* x^3 in base m */
    u64 s, q2, g, Mg, inv; /* s = x^2 mod m, g = gcd(s, m), Mg = m/g, inv = (s/g)^{-1} mod Mg */
} dig_t;

static u64 gcd64(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u64 inv64(u64 a, u64 n) {       /* a^{-1} mod n, gcd(a, n) = 1, n > 1 */
    i128 t = 0, nt = 1; i128 r = n, nr = a % n;
    while (nr) { i128 q = r / nr; i128 tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; }
    if (t < 0) t += n;
    return (u64)t;
}
static inline i128 floordiv(i128 a, i128 b) { i128 q = a / b; if ((a % b != 0) && ((a < 0) != (b < 0))) q--; return q; }
static inline u64 smod(i128 a, u64 m) { i128 r = a % (i128)m; if (r < 0) r += m; return (u64)r; }

static u64 g_num = 7, g_den = 100;

static void dig_init(dig_t *d, u64 b, u64 x) {
    d->b = b; d->m = b - 1; d->x = x;
    d->C = (u64)(((u128)g_num * d->m + g_den - 1) / g_den);
    d->m2 = (u128)d->m * d->m; d->m3 = d->m2 * d->m;
    u128 X = (u128)x * x * x;
    d->X0 = (u64)(X % d->m); d->X1 = (u64)((X / d->m) % d->m); d->X2 = (u64)(X / d->m2);
    u128 x2 = (u128)x * x;
    d->s = (u64)(x2 % d->m); d->q2 = (u64)(x2 / d->m);
    d->g = d->s ? gcd64(d->s, d->m) : d->m; d->Mg = d->m / d->g;
    d->inv = d->Mg > 1 ? inv64((d->s / d->g) % d->Mg, d->Mg) : 0;
}

static u64 g_probes;

static inline u64 cube_digit(const dig_t *d, i64 k) {
    u64 m = d->m;
    g_probes++;
    i128 kk = (i128)k * (k - 1) / 2;                       /* C(k,2), exact (one factor is even) */
    u64 c2 = smod(kk, m);
    i128 G = (i128)d->X1 * m + (i128)d->X0 * ((i128)k * m + 1);
    i128 q = floordiv(G, (i128)d->m2);
    u128 W = (u128)(G - q * (i128)d->m2);
    u64 iota = (u64)(((u128)d->X0 * c2 + d->X2 + (u128)d->X1 * smod(k, m) + smod(q, m)) % m);
    return iota + ((W * d->b + (u128)iota * d->m2) >= d->m3);
}

/* square position with digit dval in the window, or 0 if none.  low: p in [2, C-1]; high: j in [2, C-3]. */
static inline u64 square_pos(const dig_t *d, int high, u64 dval) {
    u64 m = d->m, s = d->s, N, target;
    if (!high) {
        if (dval < s) N = dval; else if (dval > s) N = dval - 1; else return 0;
        if (N >= m) return 0;
        target = (u64)(((u128)N + d->q2 % m + 1) % m);         /* (p+1) s = target (mod m) */
    } else {
        u64 th = m - s;                                         /* digit = N + [N >= m - s] */
        if (dval < th) N = dval; else if (dval > th) N = dval - 1; else return 0;
        if (N >= m) return 0;
        target = (u64)(((u128)N + m - d->q2 % m) % m);          /* (j-1) s = target (mod m) */
    }
    if (s == 0) return 0;
    if (target % d->g) return 0;
    u64 r0 = (u64)(((u128)(target / d->g) * d->inv) % d->Mg);  /* p+1 or j-1 == r0 (mod Mg) */
    u64 lo, hi;
    if (!high) { lo = 3; hi = d->C; } else { lo = 1; hi = d->C - 4; }
    if (hi < lo) return 0;
    if (r0 < lo) r0 += ((lo - r0 + d->Mg - 1) / d->Mg) * d->Mg;
    if (r0 > hi) return 0;
    return high ? r0 + 1 : r0 - 1;
}

/* square digit from its form, for the final self-check of a witness */
static inline u64 square_digit(const dig_t *d, int high, u64 p) {
    u64 m = d->m, s = d->s;
    if (!high) { u64 N = (u64)((((u128)(p + 1) * s) % m + m - (d->q2 + 1) % m) % m); return N + (N >= s); }
    u64 N = (u64)((d->q2 % m + ((u128)(p - 1) * s) % m) % m); return N + ((u128)N + s >= m);
}

typedef struct { i64 kf; i64 q0; i64 na, nb, nstar; } iv_t;

/* predicted intervals for x = 3x' (3 | m): returns the number of intervals (<= 15) */
static int predict(const dig_t *d, int high, i64 klo, i64 khi, iv_t *iv) {
    u64 m = d->m;
    if (m % 3 || d->x % 3) return 0;
    u64 M = m / 3, xp = d->x / 3;
    if (xp % M == 0) return 0;
    u128 xp3 = (u128)3 * xp * xp * xp;                 /* 3 x'^3 = M c + y */
    u64 y = (u64)(xp3 % M); u128 cc = xp3 / M;
    i64 q0 = 0, t = 0;
    for (i64 q = 1; q <= 5 && !q0; q++) {
        i128 r = (i128)(((u128)q * y) % M);
        if (2 * r > (i128)M) r -= M;
        if (r >= -8 && r <= 8 && r != 0) { q0 = q; t = (i64)r; }
    }
    if (!q0) return 0;
    u128 xp2 = (u128)3 * xp * xp;                      /* 3 x'^2 = M q2 + s' */
    u64 q2 = (u64)(xp2 / M), sp = (u64)(xp2 % M);
    i64 rhoS, sig;
    if (!high) { i128 v = -(i128)q2 - 1; rhoS = (i64)(((v % 3) + 3) % 3); sig = (i64)sp; }
    else { rhoS = (i64)(q2 % 3); sig = (i64)(M - sp); }
    u64 c3 = (u64)(cc % (3 * M));
    int n = 0;
    for (i64 c = 0; c < q0; c++) {
        i64 kf = klo + ((((c - klo) % q0) + q0) % q0);
        if (kf > khi) continue;
        i64 N = (khi - kf) / q0 + 1;
        i128 G = (i128)3 * y * kf + c3 - (i128)M * (rhoS + 1) + sig;
        i128 d0 = G % (i128)(3 * M); if (d0 < 0) d0 += 3 * M;
        if (2 * d0 > (i128)(3 * M)) d0 -= 3 * M;
        for (int L = -1; L <= 1; L++) {
            i128 dA = d0 - (i128)3 * M * L;
            i128 st = 3 * (i128)t;
            /* |dA + st*n| < M */
            i128 a, bnd;
            if (st > 0) { a = floordiv(-(i128)M - dA, st) + 1; bnd = -floordiv(-((i128)M - dA), st) - 1; }
            else { i128 s2 = -st; a = floordiv(dA - (i128)M, s2) + 1; bnd = -floordiv(-(dA + (i128)M), s2) - 1; }
            if (a < 0) a = 0;
            if (bnd > N - 1) bnd = N - 1;
            if (a > bnd) continue;
            i128 ns = floordiv(2 * (-dA) + st, 2 * st);           /* round(-dA/st) */
            if (ns < a) ns = a;
            if (ns > bnd) ns = bnd;
            iv[n].kf = kf; iv[n].q0 = q0; iv[n].na = (i64)a; iv[n].nb = (i64)bnd; iv[n].nstar = (i64)ns; n++;
        }
    }
    return n;
}

/* returns 1 and the witness if a collision is exhibited inside the window */
static int find(const dig_t *d, int high, i64 *wk, u64 *wp, u64 *wd) {
    u64 C = d->C;
    i64 klo, khi;
    if (!high) { klo = -(i64)C; khi = -1; if (C < 4) return 0; }
    else { klo = 2; khi = (i64)C - 5; if (C < 9) return 0; }
    iv_t iv[32];
    int niv = predict(d, high, klo, khi, iv);
    if (niv) {
        int alive = niv;
        for (i64 step = 0; alive; step++) {
            alive = 0;
            for (int i = 0; i < niv; i++) {
                for (int sgn = 0; sgn < 2; sgn++) {
                    if (sgn == 1 && step == 0) continue;
                    i64 n = sgn ? iv[i].nstar - step : iv[i].nstar + step;
                    if (n < iv[i].na || n > iv[i].nb) continue;
                    alive = 1;
                    i64 k = iv[i].kf + iv[i].q0 * n;
                    u64 dv = cube_digit(d, k);
                    u64 p = square_pos(d, high, dv);
                    if (p && square_digit(d, high, p) == dv) { *wk = k; *wp = p; *wd = dv; return 1; }
                }
            }
        }
    }
    /* plain scan of the window, from the start of the end */
    if (!high) {
        for (i64 k = khi; k >= klo; k--) {
            u64 dv = cube_digit(d, k); u64 p = square_pos(d, high, dv);
            if (p && square_digit(d, high, p) == dv) { *wk = k; *wp = p; *wd = dv; return 1; }
        }
    } else {
        for (i64 k = klo; k <= khi; k++) {
            u64 dv = cube_digit(d, k); u64 p = square_pos(d, high, dv);
            if (p && square_digit(d, high, p) == dv) { *wk = k; *wp = p; *wd = dv; return 1; }
        }
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc >= 4 && !strcmp(argv[1], "digit")) {       /* probe3 digit b x k1 k2 ... : cube digits (testing) */
        dig_t d; dig_init(&d, strtoull(argv[2], 0, 10), strtoull(argv[3], 0, 10));
        for (int i = 4; i < argc; i++) printf("%lld %llu\n", atoll(argv[i]), (unsigned long long)cube_digit(&d, atoll(argv[i])));
        return 0;
    }
    if (argc < 4 || strcmp(argv[1], "run")) { fprintf(stderr, "usage: probe3 run NUM DEN [w] < lines\n"); return 2; }
    g_num = strtoull(argv[2], 0, 10); g_den = strtoull(argv[3], 0, 10);
    if (!g_num || !g_den || g_num >= g_den) { fprintf(stderr, "probe3: bad cut\n"); return 2; }
    int wit = argc > 4 && argv[4][0] == 'w';
    static char *line; size_t cap = 0; ssize_t len;
    while ((len = getline(&line, &cap, stdin)) > 0) {
        char *q = line; u64 b = strtoull(q, &q, 10), n = strtoull(q, &q, 10);
        if (b < 101 || b - 1 >= (1ULL << 40)) { fprintf(stderr, "probe3: bad base\n"); return 2; }
        u64 und = 0, hs = 1469598103934665603ULL, ws = 1469598103934665603ULL, C = 0;
        u64 p0 = g_probes;
        for (u64 i = 0; i < n; i++) {
            u64 x = strtoull(q, &q, 10);
            if (x < 1 || x >= b - 1) { fprintf(stderr, "probe3: bad digit b=%llu\n", (unsigned long long)b); return 2; }
            char t[96]; snprintf(t, sizeof t, "%llu ", (unsigned long long)x); hs = fnv(hs, t);
            dig_t d; dig_init(&d, b, x); C = d.C;
            for (int high = 0; high < 2; high++) {
                i64 wk; u64 wp, wd;
                if (find(&d, high, &wk, &wp, &wd)) {
                    snprintf(t, sizeof t, "W %llu %llu %c %lld %llu %llu\n", (unsigned long long)b, (unsigned long long)x,
                             high ? 'H' : 'L', (long long)wk, (unsigned long long)wp, (unsigned long long)wd);
                    ws = fnv(ws, t);
                    if (wit) fputs(t, stdout);
                } else {
                    und++;
                    printf("U %llu %llu %c\n", (unsigned long long)b, (unsigned long long)x, high ? 'H' : 'L');
                }
            }
        }
        if (!n) { dig_t d; dig_init(&d, b, 1); C = d.C; }
        printf("S %llu C=%llu n=%llu und=%llu probes=%llu chk=%016llx wchk=%016llx\n", (unsigned long long)b,
               (unsigned long long)C, (unsigned long long)n, (unsigned long long)und,
               (unsigned long long)(g_probes - p0), (unsigned long long)hs, (unsigned long long)ws);
    }
    printf("PROBE-END\n");
    return 0;
}
