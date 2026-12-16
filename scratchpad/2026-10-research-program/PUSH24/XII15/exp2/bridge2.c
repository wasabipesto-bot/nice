/* bridge2.c (XII-15 exp2 copy of XII6/bridge.c sha 20209ec8): changes: (1) bases b == 1 mod 5 are NOT skipped;
 * (2) E lines are printed for every end >= E0 = ceil(3m/40) (not h); (3) mode "list" reads bases from stdin.
 * Otherwise identical.
 * bridge.c -- exact bridging computation for conjecture 12 (two-run roots), XII-6.  See SKETCH.md / NOTES.md.
 *
 * Base b, m = b-1, L = ceil(b/5), h = ceil(L/2); bases b == 1 (mod 5) have no nice number and are skipped.
 * J(x), K(x): the C12 ends (DAN12/C12/halfblock.c): J = largest v <= L-1 with the low v digits of x^2/m^2 and
 * -x^3/m^3 (b-adic) 2v distinct values; K = largest u <= L-1 with the forced high digits (square digits z2+1..u-3 of
 * (x/m)^2, cube digits z3+1..u-4 of (x/m)^3) distinct, K = 7 if they repeat at u = 8, K(m) = 2.
 *
 * PASS 1: probe sieve at cut C1 (default h) on both ends; survivors get exact ends (definitional recurrences).
 * PASS 2: needK = L - maxJ (or L - C1 + 1 if no J >= C1); if needK < C1 re-sieve the high end at needK.  Same for J.
 * Pairs: a != c, K(a) + J(c) >= L.  Words: 1 <= u <= K(a), 1 <= v = L-u <= J(c), digit-sum congruence, exact
 * full-digit niceness check.
 *
 * The sieve discards a digit only on an exhibited collision inside the window (a proof that the end is < cut).
 * Digit closed forms (derived in SKETCH.md):
 *   low square  y'_k = A + [A m + beta b >= m^2],  A = (alpha0 + (k+1) s) mod m,  m^2 - x^2 = alpha0 m + beta,
 *               s = x^2 mod m; digits of x^2/m^2: 0 below k0, y'_{k0}+1 at k0 (k0 = first k with y'_k < m), y' above.
 *   low cube    digit k = floor(b R/m^3), R = X (1 - (k+1) m + C(k+2,2) m^2) mod m^3, X = x^3.
 *   high square digit j>=1: A = (q + (j-1) s) mod m, x^2 = q m + s, digit A + [A m + s b >= m^2].
 *   high cube   digit j>=1: R = X (1 + (j-1) m + C(j-1,2) m^2) mod m^3.
 *   R = al m^2 + be (al < m, be < m^2): digit = al + [al m^2 + b be >= m^3].
 * Limits: run/brute refuse b > 1.6e7.  Largest intermediates there: word check |W| <= (3m)^3 C(3L+2,2) + carry
 * < 2^122; J_exact x^3 C(L+1,2) < 2^115; phases (m^3 < 2^72) in 64-bit pairs; diff*inv, acc*x, beta*b < 2^48
 * (fast division by m exact below 2^62); the extended Euclid needs m < 2^32.
 *
 * Modes:
 *   bridge run LO HI [C1num C1den]     production; C1 = max(8, ceil(num*m/den)) clamped to h (default h)
 *   bridge brute LO HI                 same output from exact ends of every digit (no sieve)
 *   bridge enum LO HI                  E lines at E0 = ceil(3m/40) (format of XII5/enum.py; B lines without counts)
 *   bridge sievetest LO HI num den     every digit: sieve at ceil(num*m/den) vs exact end; prints errors and counts
 *   bridge digtest b nx npos seed      closed-form digits vs definitional digits, nx random digits (0 = all)
 *   bridge word b a c u v              full digits of n^2, n^3: prints nice/not and the self-check
 *   bridge time b [C1num C1den]        one base, user time split by phase (stderr)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

/* ---------------- per-base context ---------------- */
typedef struct {
    u64 b, m, m2, L, h;
    u128 m3;
    /* fast division by m (exact for x < 2^62), see halfblock.c fd_make */
    u64 Mm; int Sm;
    unsigned char *seen;   /* scratch bitmap, size b */
    int *used;
    /* x^3 w mod m^3 as cubic progressions in x (finite differences): w = m^2-m+1, 2m^2-m, 1, m */
    struct prog { u64 x; u64 Fa, Fb, Ga, Gb, Ha, Hb, Sa, Sb; u128 w; } P[4];
    int incr;              /* 1: use the progressions (default), 0: direct u128 (v1 behaviour) */
    int fastinv;           /* 1: one 32-bit extended Euclid (default), 0: gcd64 + inv64 */
    uint32_t *Gt, *It;     /* table mode: g = gcd(x^2 mod m, m) and (s/g)^{-1} mod m/g for every x (NULL: per digit) */
} base_t;

static inline u64 divm(const base_t *B, u64 x) { return (u64)(((u128)x * B->Mm) >> B->Sm); }
static inline u64 modm(const base_t *B, u64 x) { return x - divm(B, x) * B->m; }

static void base_init(base_t *B, u64 b) {
    B->b = b; B->m = b - 1; B->m2 = B->m * B->m; B->m3 = (u128)B->m2 * B->m;
    B->L = (b + 4) / 5; B->h = (B->L + 1) / 2;
    int lg = 63 - __builtin_clzll(B->m);
    B->Sm = 63 + lg; B->Mm = (u64)((((u128)1) << B->Sm) / B->m + 1);
    B->seen = calloc(b + 1, 1); B->used = malloc(sizeof(int) * (6 * b + 64));
    u128 m = B->m;
    B->P[0].w = B->m2 - m + 1; B->P[1].w = 2 * (u128)B->m2 - m; B->P[2].w = 1; B->P[3].w = m;
    for (int i = 0; i < 4; i++) B->P[i].x = 0;
    B->incr = 1; B->fastinv = 1; B->Gt = B->It = NULL;
}
static void base_free(base_t *B) { free(B->seen); free(B->used); free(B->Gt); free(B->It); }

static u64 gcd64(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
/* inverse of a mod n, gcd(a, n) = 1, n >= 1 */
static u64 inv64(u64 a, u64 n) {
    if (n == 1) return 0;
    i64 t = 0, nt = 1; i64 r = (i64)n, nr = (i64)(a % n);
    while (nr) { i64 q = r / nr, x; x = t - q * nt; t = nt; nt = x; x = r - q * nr; r = nr; nr = x; }
    if (t < 0) t += (i64)n;
    return (u64)t;
}

/* one extended Euclid in 32 bits (m < 2^32): returns g = gcd(s, m) and *inv = (s/g)^{-1} mod (m/g) */
static inline uint32_t xgcd32(uint32_t s, uint32_t m, uint32_t *inv) {
    int64_t t = 0, nt = 1; uint32_t r = m, nr = s;
    while (nr) { uint32_t q = r / nr, x = r - q * nr; int64_t y = t - (int64_t)q * nt; r = nr; nr = x; t = nt; nt = y; }
    /* r = g, t s == g (mod m) */
    uint32_t M = m / r;
    int64_t tt = t % (int64_t)M; if (tt < 0) tt += M;
    *inv = M == 1 ? 0 : (uint32_t)tt;
    return r;
}

/* ---------------- definitional exact ends ---------------- */
/* J: carry sequences x^2 (j+1) and x^3 C(j+2,2) (1/m^2 = sum (j+1) b^j, -1/m^3 = sum C(j+2,2) b^j) */
static u64 J_exact(base_t *B, u64 x) {
    u64 b = B->b, L = B->L;
    u128 x2 = (u128)x * x, x3 = x2 * x, k2 = 0, k3 = 0;
    u64 v = 0; int nu = 0;
    for (u64 j = 0; j + 1 <= L - 1; j++) {
        u128 t = x2 * (j + 1) + k2; u64 s = (u64)(t % b); k2 = t / b;
        t = x3 * ((u128)(j + 1) * (j + 2) / 2) + k3; u64 q = (u64)(t % b); k3 = t / b;
        if (s == q || B->seen[s] || B->seen[q]) break;
        B->seen[s] = B->seen[q] = 1; B->used[nu++] = (int)s; B->used[nu++] = (int)q;
        v = j + 1;
    }
    for (int i = 0; i < nu; i++) B->seen[B->used[i]] = 0;
    return v;
}
/* K: long division of x^2/m^2 and x^3/m^3 */
static u64 K_exact(base_t *B, u64 x) {
    u64 b = B->b, m = B->m, L = B->L;
    if (x == m) return L - 1 < 2 ? L - 1 : 2;
    if (L - 1 < 8) return L - 1;
    u128 r2 = (u128)x * x, r3 = r2 * x, m2 = B->m2, m3 = B->m3;
    /* digits 1.. of each, generated lazily */
    u64 S[8], C[8];
    for (int i = 0; i < 8; i++) { r2 *= b; S[i] = (u64)(r2 / m2); r2 %= m2; }
    for (int i = 0; i < 8; i++) { r3 *= b; C[i] = (u64)(r3 / m3); r3 %= m3; }
    int z2 = 0, z3 = 0;
    while (z2 < 8 && S[z2] == 0) z2++;
    while (z3 < 8 && C[z3] == 0) z3++;
    if (z2 > 1 || z3 > 2) { fprintf(stderr, "leading zeros b=%llu x=%llu\n", (unsigned long long)b, (unsigned long long)x); exit(3); }
    int nu = 0, dup = 0; u64 K;
#define ADD(val) do { u64 _v = (val); if (B->seen[_v]) dup = 1; else { B->seen[_v] = 1; B->used[nu++] = (int)_v; } } while (0)
    /* u = 8: square digits z2+1..5, cube z3+1..4 (1-indexed; S[i] is digit i+1) */
    for (int i = z2; i < 5 && !dup; i++) ADD(S[i]);
    for (int i = z3; i < 4 && !dup; i++) ADD(C[i]);
    if (dup) K = 7;
    else {
        K = 8;
        int is = 5, ic = 4;   /* next digit index (0-based) */
        for (u64 u = 9; u <= L - 1; u++) {
            u64 ds, dc;
            if (is < 8) ds = S[is]; else { r2 *= b; ds = (u64)(r2 / m2); r2 %= m2; }
            is++;
            if (ic < 8) dc = C[ic]; else { r3 *= b; dc = (u64)(r3 / m3); r3 %= m3; }
            ic++;
            ADD(ds); if (!dup) ADD(dc);
            if (dup) break;
            K = u;
        }
    }
#undef ADD
    for (int i = 0; i < nu; i++) B->seen[B->used[i]] = 0;
    return K;
}

/* ---------------- closed-form digit generators ---------------- */
typedef struct { u64 al, be; } ph_t;   /* R = al m^2 + be */
static inline ph_t ph_from(const base_t *B, u128 R) { ph_t p; p.al = (u64)(R / B->m2); p.be = (u64)(R % B->m2); return p; }
static inline void ph_add(const base_t *B, ph_t *p, ph_t d) {
    p->be += d.be; u64 c = 0;
    if (p->be >= B->m2) { p->be -= B->m2; c = 1; }
    p->al += d.al + c; if (p->al >= B->m) p->al -= B->m;
}
static inline u64 ph_digit(const base_t *B, ph_t p) {
    u128 lhs = (u128)p.al * B->m2 + (u128)B->b * p.be;
    return p.al + (lhs >= B->m3);
}

static void prog_set(base_t *B, struct prog *p, u64 x) {
    u128 X = (u128)x * x * x, m3 = B->m3, w = p->w, x1 = x + 1;
    u128 F = X * w % m3, G = ((3 * (u128)x * x + 3 * x + 1) % m3) * w % m3, H = ((6 * x1) % m3) * w % m3, S = (6 * w) % m3;
    p->Fa = (u64)(F / B->m2); p->Fb = (u64)(F % B->m2); p->Ga = (u64)(G / B->m2); p->Gb = (u64)(G % B->m2);
    p->Ha = (u64)(H / B->m2); p->Hb = (u64)(H % B->m2); p->Sa = (u64)(S / B->m2); p->Sb = (u64)(S % B->m2);
    p->x = x;
}
#define PADD(a1, b1, a2, b2) do { b1 += b2; u64 _c = 0; if (b1 >= B->m2) { b1 -= B->m2; _c = 1; } a1 += a2 + _c; if (a1 >= B->m) a1 -= B->m; } while (0)
/* phase x^3 w mod m^3 for digit x; sequential x costs three additions */
static inline ph_t prog_get(base_t *B, int i, u64 x) {
    struct prog *p = &B->P[i];
    if (x == p->x + 1 && p->x) { PADD(p->Fa, p->Fb, p->Ga, p->Gb); PADD(p->Ga, p->Gb, p->Ha, p->Hb); PADD(p->Ha, p->Hb, p->Sa, p->Sb); p->x = x; }
    else if (x != p->x) prog_set(B, p, x);
    ph_t r; r.al = p->Fa; r.be = p->Fb; return r;
}

/* smallest A >= 0 with A m + beta b >= m^2 (so the square digit of A is A + [A >= T]); beta < m */
static inline u64 sq_threshold(const base_t *B, u64 beta) {
    u64 bb = beta * B->b;
    if (bb >= B->m2) return 0;
    return divm(B, B->m2 - bb + B->m - 1);
}

/* low square: per-digit data */
typedef struct { u64 s, alpha0, beta, k0, y0[4]; int nexp; } lsq_t;
static inline u64 lsq_yprime_A(const base_t *B, u64 A, u64 beta) { return A + ((u128)A * B->m + (u128)beta * B->b >= B->m2); }
static void lsq_init(const base_t *B, u64 x, lsq_t *Q) {
    u64 m = B->m, x2 = x * x;
    Q->s = modm(B, x2);
    u64 N0 = B->m2 - x2;          /* 0 < N0 < m^2 for 1 <= x < m */
    Q->alpha0 = N0 / m; Q->beta = N0 % m;
    /* k0 */
    u64 k = 0;
    for (;;) {
        u64 A = modm(B, Q->alpha0 + modm(B, (k + 1) * Q->s));
        u64 y = lsq_yprime_A(B, A, Q->beta);
        if (y < m) { Q->y0[k < 3 ? k : 3] = y + 1; break; }
        k++;
        if (k > 2) break;    /* k0 >= 3: two zeros already (positions 0,1) */
    }
    Q->k0 = k;
}
static inline u64 lsq_digit(const base_t *B, const lsq_t *Q, u64 k) {   /* for checks only */
    if (k < Q->k0) return 0;
    u64 A = (Q->alpha0 + (u128)(k + 1) * Q->s % B->m) % B->m;
    u64 y = lsq_yprime_A(B, A, Q->beta);
    return k == Q->k0 ? y + 1 : y;
}
/* low cube phase at k = 0 and the first difference */
static void lcu_init(base_t *B, u64 x, ph_t *R, ph_t *D, u64 *Dstep) {
    if (B->incr) { *R = prog_get(B, 0, x); *D = prog_get(B, 1, x); *Dstep = modm(B, modm(B, x * x) * x); return; }
    u128 X = (u128)x * x * x, m = B->m, m2 = B->m2, m3 = B->m3;
    u128 R0 = (X * (m2 - m + 1)) % m3;               /* 1 - m + C(2,2) m^2 */
    u128 D0 = (X * (2 * m2 - m)) % m3;               /* R_1 - R_0 = X(-m + 2 m^2) */
    *R = ph_from(B, R0); *D = ph_from(B, D0);
    *Dstep = (u64)(X % m);                           /* second difference X m^2 = m^2 (X mod m) */
}
static void hcu_init(base_t *B, u64 x, ph_t *R, ph_t *D, u64 *Dstep) {
    if (B->incr) { *R = prog_get(B, 2, x); *D = prog_get(B, 3, x); *Dstep = modm(B, modm(B, x * x) * x); return; }
    u128 X = (u128)x * x * x, m = B->m, m3 = B->m3;
    *R = ph_from(B, X % m3);                         /* j = 1 */
    *D = ph_from(B, (X * m) % m3);                   /* R_2 - R_1 = X m */
    *Dstep = (u64)(X % m);
}
static inline u64 hsq_digit(const base_t *B, u64 q, u64 s, u64 j) {
    u64 A = modm(B, q + modm(B, (j - 1) * s));     /* j small, s < m: no overflow */
    return A + ((u128)A * B->m + (u128)s * B->b >= B->m2);
}

/* Tables for x = 1..m: units (gcd(x, m) = 1, found by sieving with the prime factors of m) get
 * inv(x^2) = inv(x)^2 by Montgomery batch inversion (one Euclid per base); the rest get one extended Euclid. */
static void build_tables(base_t *B) {
    u64 m = B->m;
    B->Gt = malloc(sizeof(uint32_t) * (m + 1)); B->It = malloc(sizeof(uint32_t) * (m + 1));
    unsigned char *nu = calloc(m + 1, 1);
    u64 r = m;
    for (u64 p = 2; p * p <= r; p++) if (r % p == 0) { while (r % p == 0) r /= p; for (u64 k = p; k <= m; k += p) nu[k] = 1; }
    if (r > 1) for (u64 k = r; k <= m; k += r) nu[k] = 1;
    nu[m] = 1;
    /* prefix products over units into It */
    u64 acc = 1;
    for (u64 x = 1; x < m; x++) if (!nu[x]) { B->It[x] = (uint32_t)acc; acc = modm(B, acc * x); }
    uint32_t ia; xgcd32((uint32_t)acc, (uint32_t)m, &ia);   /* acc is a unit: g = 1 */
    u64 run = ia;                                            /* inverse of the product of units < current */
    for (u64 x = m - 1; x >= 1; x--) {
        if (!nu[x]) {
            u64 ix = modm(B, run * B->It[x]);                /* inv(x) */
            run = modm(B, run * x);
            B->Gt[x] = 1; B->It[x] = (uint32_t)modm(B, ix * ix);
        } else {
            uint32_t iv; u64 sx = modm(B, x * x);
            B->Gt[x] = xgcd32((uint32_t)sx, (uint32_t)m, &iv); B->It[x] = iv;
        }
    }
    B->Gt[m] = (uint32_t)m; B->It[m] = 0; B->Gt[0] = (uint32_t)m; B->It[0] = 0;
    free(nu);
}

/* ---------------- the probe sieve ---------------- */
/* returns 1 if undecided (end may be >= E0), 0 if a collision proves end < E0; *probes counts cube steps */
static u64 g_probes;
static int g_tables = 1;

static int sieve_low(base_t *B, u64 x, u64 E0) {
    u64 m = B->m;
    if (x == 0 || x == m) return 1;       /* decided exactly by the caller */
    if (E0 < 2) return 1;
    lsq_t Q; lsq_init(B, x, &Q);
    if (Q.k0 >= 2) return 0;              /* square digits 0 and 1 are both 0 */
    u64 k0 = Q.k0;
    uint32_t inv32; u64 g;
    if (B->It) { g = B->Gt[x]; inv32 = B->It[x]; } else g = B->fastinv ? xgcd32((uint32_t)Q.s, (uint32_t)m, &inv32) : gcd64(Q.s, m);
    u64 M = m / g;  /* s = 0: g = m, M = 1 */
    /* AP positions k in [k0+1, E0-1]: A_k periodic with period M */
    if (E0 - 1 > k0 && E0 - 1 - k0 > M) return 0;
    u64 inv = B->fastinv ? inv32 : inv64((Q.s / g) % M, M);
    u64 yk0 = Q.y0[k0];                   /* square digit at k0; below k0: 0 (k0 <= 1) */
    ph_t R, D; u64 Ds; lcu_init(B, x, &R, &D, &Ds);
    u64 lo = k0 + 2, hi = E0;             /* range of k+1 for AP positions */
    u64 T = sq_threshold(B, Q.beta);
    for (u64 j = 0; j < E0; j++) {
        g_probes++;
        u64 d = ph_digit(B, R);
        if (d == yk0 || (k0 == 1 && d == 0)) return 0;
        /* the unique A with y'(A) = d: y'(A) = A + [A >= T], so A = d (d < T), d - 1 (d > T), none (d == T) */
        if (d != T) {
            u64 A = d < T ? d : d - 1;
            u64 diff = A >= Q.alpha0 ? A - Q.alpha0 : A + m - Q.alpha0;
            u64 r0; int ok = 1;
            if (g == 1) r0 = modm(B, diff * inv);            /* diff, inv < m < 2^25: product < 2^50 */
            else if (diff % g) { ok = 0; r0 = 0; } else r0 = (diff / g) * inv % M;   /* k+1 == r0 (mod M) */
            if (ok) {
                if (r0 < lo) r0 += ((lo - r0 + M - 1) / M) * M;
                if (r0 <= hi) return 0;
            }
        }
        ph_add(B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m;
    }
    return 1;
}

static int sieve_high(base_t *B, u64 x, u64 E0) {
    u64 m = B->m, b = B->b;
    if (x == 0 || x == m) return 1;
    if (E0 < 9) return 1;
    u64 x2 = x * x, q = divm(B, x2), s = x2 - q * m;
    /* leading zeros: z2 from square digit 1, z3 from cube digits 1..2 */
    ph_t R, D; u64 Ds; hcu_init(B, x, &R, &D, &Ds);
    u64 z2 = hsq_digit(B, q, s, 1) == 0 ? 1 : 0;
    if (z2 && hsq_digit(B, q, s, 2) == 0) return 1;     /* not expected; leave to exact */
    u64 z3 = 0;
    {
        ph_t R1 = R, D1 = D;
        while (z3 < 3 && ph_digit(B, R1) == 0) { ph_add(B, &R1, D1); D1.al += Ds; if (D1.al >= m) D1.al -= m; z3++; }
        if (z3 > 2) return 1;
    }
    u64 jlo2 = z2 + 1, jhi2 = E0 - 3, jlo3 = z3 + 1, jhi3 = E0 - 4;
    uint32_t inv32; u64 g;
    if (B->It) { g = B->Gt[x]; inv32 = B->It[x]; } else g = B->fastinv ? xgcd32((uint32_t)s, (uint32_t)m, &inv32) : gcd64(s, m);
    u64 M = m / g;
    if (jhi2 + 1 - jlo2 > M) return 0;    /* square digits repeat inside the window */
    u64 inv = B->fastinv ? inv32 : inv64((s / g) % M, M);
    u64 T = sq_threshold(B, s);
    for (u64 j = 1; j < jlo3; j++) { ph_add(B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m; }
    for (u64 j = jlo3; j <= jhi3; j++) {
        g_probes++;
        u64 d = ph_digit(B, R);
        if (d != T) {
            u64 A = d < T ? d : d - 1;
            u64 diff = A >= q ? A - q : A + m - q;
            u64 r0; int ok = 1;
            if (g == 1) r0 = modm(B, diff * inv) + 1;
            else if (diff % g) { ok = 0; r0 = 0; } else r0 = (diff / g) * inv % M + 1;   /* j' = r0 (mod M), j' in [1, M] */
            if (ok) {
                if (r0 < jlo2) r0 += ((jlo2 - r0 + M - 1) / M) * M;
                if (r0 <= jhi2) return 0;
            }
        }
        ph_add(B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m;
    }
    return 1;
}

/* ---------------- exact word check ---------------- */
typedef struct { i64 e; i128 c; } term_t;
static int add_term(term_t *T, int n, i64 e, i128 c) {
    for (int i = 0; i < n; i++) if (T[i].e == e) { T[i].c += c; return n; }
    T[n].e = e; T[n].c = c; return n + 1;
}
static i128 floordiv(i128 a, i128 b) { i128 q = a / b; if ((a % b != 0) && ((a < 0) != (b < 0))) q--; return q; }

/* digits of n^2 (deg 2) or n^3 (deg 3) into out[0..len-1], len = 2L or 3L; returns 0 on self-check failure */
static int power_digits(u64 b, u64 L, u64 a, u64 c, u64 v, int deg, u64 *out) {
    term_t P[3] = { { (i64)L, (i128)a }, { (i64)v, -((i128)a - (i128)c) }, { 0, -(i128)c } };
    term_t T[16]; int n = 0;
    if (deg == 2) {
        for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) n = add_term(T, n, P[i].e + P[j].e, P[i].c * P[j].c);
    } else {
        for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) for (int k = 0; k < 3; k++)
            n = add_term(T, n, P[i].e + P[j].e + P[k].e, -(P[i].c * P[j].c * P[k].c));
    }
    u64 len = deg * L, extra = 4;
    i128 W = 0, Dd = 0, S0 = 0, carry = 0, bb = (i128)b;
    for (u64 t = 0; t < len + extra; t++) {
        if (t > 0) { if (deg == 2) W += S0; else { W += Dd; Dd += S0; } }
        for (int i = 0; i < n; i++) if ((u64)T[i].e == t) { W += T[i].c; if (deg == 3) Dd += 2 * T[i].c; S0 += T[i].c; }
        i128 tot = W + carry, qq = floordiv(tot, bb);
        u64 d = (u64)(tot - qq * bb); carry = qq;
        if (t < len) out[t] = d;
        else if (d != 0) return 0;
    }
    /* fixed point: remaining digits all zero iff carry * m == W (and S0 == 0, Dd == 0) */
    if (S0 != 0) return 0;
    if (deg == 3 && Dd != 0) return 0;
    if (carry * (bb - 1) != W) return 0;
    return 1;
}

static u64 *g_d2, *g_d3; static unsigned char *g_seenw; static u64 g_wcap, g_bcap;
/* 1 nice, 0 not, -1 self-check failure */
static int word_nice(u64 b, u64 L, u64 a, u64 c, u64 u, u64 v) {
    (void)u;
    if (g_wcap < 3 * L + 8) { g_wcap = 3 * L + 8; g_d2 = realloc(g_d2, sizeof(u64) * g_wcap); g_d3 = realloc(g_d3, sizeof(u64) * g_wcap); }
    if (g_bcap < b + 1) { g_bcap = b + 1; free(g_seenw); g_seenw = calloc(g_bcap, 1); }
    if (!power_digits(b, L, a, c, v, 2, g_d2) || !power_digits(b, L, a, c, v, 3, g_d3)) return -1;
    u64 l2 = 2 * L, l3 = 3 * L;
    while (l2 > 0 && g_d2[l2 - 1] == 0) l2--;
    while (l3 > 0 && g_d3[l3 - 1] == 0) l3--;
    if (l2 + l3 != b) return 0;
    int ok = 1;
    for (u64 i = 0; i < l2 && ok; i++) { if (g_seenw[g_d2[i]]) ok = 0; else g_seenw[g_d2[i]] = 1; }
    for (u64 i = 0; i < l3 && ok; i++) { if (g_seenw[g_d3[i]]) ok = 0; else g_seenw[g_d3[i]] = 1; }
    memset(g_seenw, 0, b + 1);
    return ok;
}

/* ---------------- one base ---------------- */
typedef struct { u64 x, e; } de_t;
static u64 fnv(u64 h, const char *s) { for (; *s; s++) { h ^= (unsigned char)*s; h *= 1099511628211ULL; } return h; }

static double cpu_now(void) { struct timespec t; clock_gettime(CLOCK_PROCESS_CPUTIME_ID, &t); return t.tv_sec + 1e-9 * t.tv_nsec; }
static double T_sieve, T_exact, T_tables, T_pass1, T_pass2, T_words;

/* collect digits with end >= cut on one side: sieve (mode 0) or exact for all (mode 1) */
static size_t collect(base_t *B, int high, u64 cut, int brute, de_t **out, size_t *cap, u64 *nsurv) {
    size_t n = 0; *nsurv = 0;
    for (u64 x = 1; x <= B->m; x++) {
        int und;
        double t0 = cpu_now();
        if (brute) und = 1;
        else und = high ? sieve_high(B, x, cut) : sieve_low(B, x, cut);
        double t1 = cpu_now(); T_sieve += t1 - t0;
        if (!und) continue;
        (*nsurv)++;
        u64 e = high ? K_exact(B, x) : J_exact(B, x);
        T_exact += cpu_now() - t1;
        if (e >= cut) {
            if (n == *cap) { *cap = *cap ? 2 * *cap : 64; *out = realloc(*out, sizeof(de_t) * *cap); }
            (*out)[n].x = x; (*out)[n].e = e; n++;
        }
    }
    return n;
}
/* timing per digit is too fine for clock_gettime overhead in production: use a coarse variant */
static int g_fine_timing = 0;
static size_t collect_fast(base_t *B, int high, u64 cut, int brute, de_t **out, size_t *cap, u64 *nsurv) {
    if (g_fine_timing) return collect(B, high, cut, brute, out, cap, nsurv);
    size_t n = 0; *nsurv = 0;
    for (u64 x = 1; x <= B->m; x++) {
        int und = brute ? 1 : (high ? sieve_high(B, x, cut) : sieve_low(B, x, cut));
        if (!und) continue;
        (*nsurv)++;
        double te = cpu_now();
        u64 e = high ? K_exact(B, x) : J_exact(B, x);
        T_exact += cpu_now() - te;
        if (e >= cut) {
            if (n == *cap) { *cap = *cap ? 2 * *cap : 64; *out = realloc(*out, sizeof(de_t) * *cap); }
            (*out)[n].x = x; (*out)[n].e = e; n++;
        }
    }
    return n;
}

static int cmp_x(const void *p, const void *q) { const de_t *a = p, *b = q; return a->x < b->x ? -1 : a->x > b->x; }

static void do_base(u64 b, int brute, u64 cnum, u64 cden, FILE *fo) {
    base_t B; base_init(&B, b);
    u64 m = B.m, L = B.L, h = B.h;
    u64 C1 = h;
    if (cden) { C1 = (cnum * m + cden - 1) / cden; if (C1 < 9) C1 = 9; if (C1 > h) C1 = h; }
    if (brute) C1 = 1;
    double tp0 = cpu_now();
    if (!brute && g_tables) build_tables(&B);
    double tp1 = cpu_now(); T_tables += tp1 - tp0;
    static de_t *SJ, *SK; static size_t capJ, capK;
    u64 s1J, s1K, s2J = 0, s2K = 0;
    size_t nJ = collect_fast(&B, 0, C1, brute, &SJ, &capJ, &s1J);
    size_t nK = collect_fast(&B, 1, C1, brute, &SK, &capK, &s1K);
    double tp2 = cpu_now(); T_pass1 += tp2 - tp1;
    u64 MJ = 0, MK = 0;
    for (size_t i = 0; i < nJ; i++) if (SJ[i].e > MJ) MJ = SJ[i].e;
    for (size_t i = 0; i < nK; i++) if (SK[i].e > MK) MK = SK[i].e;
    u64 needK = nJ ? L - MJ : L - C1 + 1, needJ = nK ? L - MK : L - C1 + 1;
    if (needK < 1) needK = 1; if (needJ < 1) needJ = 1;
    u64 cutK2 = 0, cutJ2 = 0;
    if (needK < C1) { cutK2 = needK; nK = collect_fast(&B, 1, needK, 0, &SK, &capK, &s2K); }
    if (needJ < C1) { cutJ2 = needJ; nJ = collect_fast(&B, 0, needJ, 0, &SJ, &capJ, &s2J); }
    double tp3 = cpu_now(); T_pass2 += tp3 - tp2;
    qsort(SJ, nJ, sizeof(de_t), cmp_x); qsort(SK, nK, sizeof(de_t), cmp_x);
    /* canonical output */
    char line[256]; u64 hs = 1469598103934665603ULL;
    char *obuf = NULL; size_t olen = 0; FILE *ob = open_memstream(&obuf, &olen);
    /* E lines: ends >= E0L = ceil(3m/40), merged by x, J before K */
    { u64 E0L = (3 * m + 39) / 40;
        size_t i = 0, k = 0;
        while (i < nJ || k < nK) {
            u64 xi = i < nJ ? SJ[i].x : UINT64_MAX, xk = k < nK ? SK[k].x : UINT64_MAX;
            if (xi <= xk) { if (SJ[i].e >= E0L) { snprintf(line, sizeof line, "E %llu %llu J %llu\n", (unsigned long long)b, (unsigned long long)xi, (unsigned long long)SJ[i].e); fputs(line, ob); hs = fnv(hs, line); } i++; }
            else { if (SK[k].e >= E0L) { snprintf(line, sizeof line, "E %llu %llu K %llu\n", (unsigned long long)b, (unsigned long long)xk, (unsigned long long)SK[k].e); fputs(line, ob); hs = fnv(hs, line); } k++; }
        }
    }
    u64 npairs = 0, nwords = 0, ncong = 0, nnice = 0; int bad = 0;
    u64 target = modm(&B, (b * (b - 1) / 2));
    for (size_t ia = 0; ia < nK; ia++) for (size_t ic = 0; ic < nJ; ic++) {
        u64 a = SK[ia].x, c = SJ[ic].x, Ka = SK[ia].e, Jc = SJ[ic].e;
        if (a == c || Ka + Jc < L) continue;
        npairs++;
        snprintf(line, sizeof line, "P %llu %llu %llu %llu %llu\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)Ka, (unsigned long long)Jc);
        fputs(line, ob); hs = fnv(hs, line);
        u64 ulo = L - Jc > 1 ? L - Jc : 1, uhi = Ka < L - 1 ? Ka : L - 1;
        for (u64 u = ulo; u <= uhi; u++) {
            u64 v = L - u; nwords++;
            u64 r = (u64)(((u128)u * a + (u128)v * c) % m);
            u64 lhs = (u64)((u128)((u128)r * r % m) * ((r + 1) % m) % m);
            if (lhs != target) continue;
            ncong++;
            int nice = word_nice(b, L, a, c, u, v);
            if (nice < 0) bad = 1;
            if (nice > 0) nnice++;
            snprintf(line, sizeof line, "W %llu %llu %llu %llu %llu %s\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)u, (unsigned long long)v, nice > 0 ? "NICE" : nice < 0 ? "SELFCHECK-FAIL" : "not");
            fputs(line, ob); hs = fnv(hs, line);
        }
    }
    T_words += cpu_now() - tp3;
    snprintf(line, sizeof line, "%llu %llu %llu %llu %llu %llu\n", (unsigned long long)b, (unsigned long long)npairs, (unsigned long long)nwords, (unsigned long long)ncong, (unsigned long long)nnice, (unsigned long long)bad);
    hs = fnv(hs, line);
    fclose(ob);
    fwrite(obuf, 1, olen, fo); free(obuf);
    fprintf(fo, "S %llu L=%llu C1=%llu surv1=%llu,%llu cut2=%llu,%llu surv2=%llu,%llu maxJ=%llu maxK=%llu pairs=%llu words=%llu cong=%llu nice=%llu bad=%d chk=%016llx\n",
            (unsigned long long)b, (unsigned long long)L, (unsigned long long)C1, (unsigned long long)s1J, (unsigned long long)s1K,
            (unsigned long long)cutJ2, (unsigned long long)cutK2, (unsigned long long)s2J, (unsigned long long)s2K,
            (unsigned long long)MJ, (unsigned long long)MK, (unsigned long long)npairs, (unsigned long long)nwords,
            (unsigned long long)ncong, (unsigned long long)nnice, bad, (unsigned long long)hs);
    base_free(&B);
}

/* ---------------- test modes ---------------- */
static void do_enum(u64 b) {
    base_t B; base_init(&B, b);
    u64 m = B.m, E0 = (3 * m + 39) / 40;
    if (g_tables) build_tables(&B);
    for (u64 x = 1; x < b; x++) {
        if (sieve_low(&B, x, E0)) { u64 J = J_exact(&B, x); if (J >= E0) printf("E %llu %llu J %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)J); }
        if (sieve_high(&B, x, E0)) { u64 K = K_exact(&B, x); if (K >= E0) printf("E %llu %llu K %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)K); }
    }
    printf("B %llu\n", (unsigned long long)b);
    base_free(&B);
}

static void do_sievetest(u64 lo, u64 hi, u64 num, u64 den) {
    u64 nerr = 0, ndig = 0, nkeepJ = 0, nkeepK = 0, ntrueJ = 0, ntrueK = 0;
    for (u64 b = lo; b < hi; b++) {
        base_t B; base_init(&B, b);
        u64 E0 = (num * B.m + den - 1) / den; if (E0 > B.L - 1) E0 = B.L - 1;
        if (g_tables) build_tables(&B);
        for (u64 x = 1; x <= B.m; x++) {
            u64 J = J_exact(&B, x), K = K_exact(&B, x);
            int sl = sieve_low(&B, x, E0), sh = sieve_high(&B, x, E0);
            ndig++;
            nkeepJ += sl; nkeepK += sh; ntrueJ += J >= E0; ntrueK += K >= E0;
            if (!sl && J >= E0) { nerr++; printf("ERR low b=%llu x=%llu J=%llu E0=%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)J, (unsigned long long)E0); }
            if (!sh && K >= E0 && E0 >= 9) { nerr++; printf("ERR high b=%llu x=%llu K=%llu E0=%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)K, (unsigned long long)E0); }
        }
        base_free(&B);
    }
    printf("sievetest %llu..%llu cut %llu/%llu: digits %llu, errors %llu, kept low %llu (true %llu), kept high %llu (true %llu)\n",
           (unsigned long long)lo, (unsigned long long)hi, (unsigned long long)num, (unsigned long long)den, (unsigned long long)ndig,
           (unsigned long long)nerr, (unsigned long long)nkeepJ, (unsigned long long)ntrueJ, (unsigned long long)nkeepK, (unsigned long long)ntrueK);
}

/* closed forms vs definitional digits */
static u64 rng = 88172645463325252ULL;
static u64 xr(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return rng; }
static void do_digtest(u64 b, u64 nx, u64 npos, u64 seed) {
    base_t B; base_init(&B, b); u64 m = B.m; rng ^= seed * 0x9E3779B97F4A7C15ULL; u64 bad = 0, nd = 0;
    u64 cnt = nx ? nx : m - 1;
    for (u64 i = 0; i < cnt; i++) {
        u64 x = nx ? 1 + xr() % (m - 1) : 1 + i;     /* 1 <= x <= m-1 */
        /* low: definitional */
        u128 x2 = (u128)x * x, x3 = x2 * x, k2 = 0, k3 = 0;
        lsq_t Q; lsq_init(&B, x, &Q);
        ph_t R, D; u64 Ds; lcu_init(&B, x, &R, &D, &Ds);
        for (u64 j = 0; j < npos; j++) {
            u128 t = x2 * (j + 1) + k2; u64 s = (u64)(t % b); k2 = t / b;
            t = x3 * ((u128)(j + 1) * (j + 2) / 2) + k3; u64 q = (u64)(t % b); k3 = t / b;
            u64 cs = Q.k0 <= 2 ? lsq_digit(&B, &Q, j) : s, cc = ph_digit(&B, R);
            nd += 2;
            if (cs != s || cc != q) { if (bad < 10) printf("LOW b=%llu x=%llu j=%llu sq %llu/%llu cu %llu/%llu k0=%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)j, (unsigned long long)cs, (unsigned long long)s, (unsigned long long)cc, (unsigned long long)q, (unsigned long long)Q.k0); bad++; }
            ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m;
        }
        /* high */
        u128 r2 = x2, r3 = x3; u64 q2 = (u64)(x2 / m), s2 = (u64)(x2 % m);
        hcu_init(&B, x, &R, &D, &Ds);
        for (u64 j = 1; j <= npos; j++) {
            r2 *= b; u64 ds = (u64)(r2 / B.m2); r2 %= B.m2;
            r3 *= b; u64 dc = (u64)(r3 / B.m3); r3 %= B.m3;
            u64 cs = hsq_digit(&B, q2, s2, j), cc = ph_digit(&B, R);
            nd += 2;
            if (cs != ds || cc != dc) { if (bad < 10) printf("HIGH b=%llu x=%llu j=%llu sq %llu/%llu cu %llu/%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)j, (unsigned long long)cs, (unsigned long long)ds, (unsigned long long)cc, (unsigned long long)dc); bad++; }
            ph_add(&B, &R, D); D.al += Ds; if (D.al >= m) D.al -= m;
        }
    }
    printf("digtest b=%llu digits %llu positions %llu: %llu digit values compared, %llu mismatches\n", (unsigned long long)b, (unsigned long long)cnt, (unsigned long long)npos, (unsigned long long)nd, (unsigned long long)bad);
    base_free(&B);
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: see header\n"); return 2; }
    const char *md = argv[1];
    if (getenv("BRIDGE_NOTABLES")) g_tables = 0;
#define A(i) strtoull(argv[i], 0, 10)
    if (!strcmp(md, "run") || !strcmp(md, "brute")) {
        if (argc < 4) return 2;
        u64 lo = A(2), hi = A(3), cn = argc > 5 ? A(4) : 0, cd = argc > 5 ? A(5) : 0;
        if (lo < 101 || hi > 16000001ULL) { fprintf(stderr, "range: 101 <= LO, HI <= 16000001\n"); return 2; }
        for (u64 b = lo; b < hi; b++) { do_base(b, !strcmp(md, "brute"), cn, cd, stdout); fflush(stdout); }
        printf("DONE %llu %llu\n", (unsigned long long)lo, (unsigned long long)hi);
        return 0;
    }
    if (!strcmp(md, "endslist")) { /* stdin "b x": prints "X b x J K" (exact ends, no sieve) */
        unsigned long long bb, xx; u64 curb = 0; base_t B;
        while (scanf("%llu %llu", &bb, &xx) == 2) {
            if (bb < 101 || bb > 16000001ULL || xx < 1 || xx >= bb) { printf("RANGE %llu %llu\n", bb, xx); continue; }
            if (bb != curb) { if (curb) base_free(&B); base_init(&B, bb); curb = bb; }
            printf("X %llu %llu %llu %llu\n", bb, xx, (unsigned long long)J_exact(&B, xx), (unsigned long long)K_exact(&B, xx)); }
        if (curb) base_free(&B); printf("DONE endslist\n"); return 0; }
    if (!strcmp(md, "list")) { u64 cn = argc > 3 ? A(2) : 0, cd = argc > 3 ? A(3) : 0; unsigned long long bb;
        while (scanf("%llu", &bb) == 1) { if (bb < 101 || bb > 16000001ULL) { printf("RANGE %llu\n", bb); continue; } do_base(bb, 0, cn, cd, stdout); fflush(stdout); }
        printf("DONE list\n"); return 0; }
    if (!strcmp(md, "enum") && argc >= 4) { for (u64 b = A(2); b < A(3); b++) do_enum(b); return 0; }
    if (!strcmp(md, "sievetest") && argc >= 6) { do_sievetest(A(2), A(3), A(4), A(5)); return 0; }
    if (!strcmp(md, "digtest") && argc >= 6) { do_digtest(A(2), A(3), A(4), A(5)); return 0; }
    if (!strcmp(md, "word") && argc >= 7) {
        u64 b = A(2), a = A(3), c = A(4), u = A(5), v = A(6);
        int r = word_nice(b, u + v, a, c, u, v);
        printf("%s\n", r > 0 ? "NICE" : r < 0 ? "SELFCHECK-FAIL" : "not");
        if (argc >= 8) { /* dump digits for cross-check */
            u64 L = u + v;
            for (u64 i = 0; i < 2 * L; i++) printf("%llu ", (unsigned long long)g_d2[i]); printf("\n");
            for (u64 i = 0; i < 3 * L; i++) printf("%llu ", (unsigned long long)g_d3[i]); printf("\n");
        }
        return 0;
    }
    if (!strcmp(md, "time") && argc >= 3) {
        u64 b = A(2), cn = argc > 4 ? A(3) : 0, cd = argc > 4 ? A(4) : 0;
        double t0 = cpu_now(); g_probes = 0;
        do_base(b, 0, cn, cd, stdout);
        double tt = cpu_now() - t0;
        { FILE *f = fopen("/proc/self/status", "r"); char ln[256]; if (f) { while (fgets(ln, sizeof ln, f)) if (!strncmp(ln, "VmHWM", 5)) fprintf(stderr, "%s", ln); fclose(f); } }
        fprintf(stderr, "TIME b=%llu cpu=%.4f s probes=%llu (%.2f per digit-end) ns/digit-end=%.1f tables=%.4f pass1=%.4f pass2=%.4f exact(in passes)=%.4f words=%.4f\n", (unsigned long long)b, tt,
                (unsigned long long)g_probes, (double)g_probes / (2.0 * (b - 1)), tt / (2.0 * (b - 1)) * 1e9, T_tables, T_pass1, T_pass2, T_exact, T_words);
        return 0;
    }
    fprintf(stderr, "usage: see header\n");
    return 2;
}
