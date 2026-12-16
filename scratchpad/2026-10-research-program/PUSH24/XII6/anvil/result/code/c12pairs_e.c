/* c12pairs_e.c = c12pairs.c (XII15/exp1) + E lines in brute mode (cluster-run sample, 2026-12-16).
 * c12pairs.c -- XII-15 experiment 1: end-passing pairs for conjecture 12, how each is excluded,
 * and the cross-end gap test (Lemma 7 of the 2026-12-16 consultation).  Own code; cc -O2 -o c12pairs c12pairs.c
 *
 * Setting ([C12], XII2 PROOF.md section 0): b >= 3, m = b - 1, L = ceil(b/5).  n = [a]^u [c]^v, u + v = L.
 *   J(x) = largest v <= L-1 with the low v digits of x^2/m^2 and of -x^3/m^3 (b-adic) 2v distinct values.
 *   K(x) = largest u <= L-1 with the forced high digits distinct: square digits z2+1 .. u-3 of (x/m)^2 and cube
 *          digits z3+1 .. u-4 of (x/m)^3 (1-indexed after the point; z2, z3 = leading zeros); K = 7 if they
 *          repeat at u = 8; K(m) = 2.
 *   End-passing pair: a != c, 1 <= a, c <= m, K(a) + J(c) >= L.  Admissible splits: max(1, L-J(c)) <= u <= min(K(a), L-1).
 *
 * Digit generators (all by phases, no big integers):
 *   high square digit j >= 1 of (x/m)^2: A = (q + (j-1)s) mod m, x^2 = q m + s; digit = A + [A m + s b >= m^2].
 *   high cube digit j >= 1 of (x/m)^3: phase X(1 + (j-1)m + C(j-1,2)m^2) mod m^3 = al m^2 + be; digit = al + [al m^2 + b be >= m^3].
 *   low cube digit k >= 0 of -x^3/m^3: phase X(1 - (k+1)m + C(k+2,2)m^2) mod m^3, same digit rule.
 *   low square digit k >= 0 of x^2/m^2: y_k = A + [A m + beta b >= m^2], A = (alpha0 + (k+1)s) mod m,
 *      m^2 - x^2 = alpha0 m + beta (digits of -(m^2-x^2)/m^2); then add 1: digits y = m below k0 become 0, y_{k0}+1 at k0.
 *   Validated against Python big integers (val_digits.py) before use.
 *
 * Modes:
 *   c12pairs brute LO HI          every base LO <= b < HI, b % 5 != 1: J, K of every digit, print "P b a c K J"
 *   c12pairs ends b x             print J(x) K(x)
 *   c12pairs digits b x N         first N high sq, high cube, low sq, low cube digits (for validation)
 *   c12pairs word b a c u         all digits of n^2 and n^3 (for validation)
 *   c12pairs analyse [CAP]        stdin lines "b a c": full analysis per pair (one R line per pair, X lines per split class)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>

typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;
typedef uint32_t u32;

typedef struct { u64 b, m, L, m2; u128 m3; } base_t;
static void binit(base_t *B, u64 b) { B->b = b; B->m = b - 1; B->L = (b + 4) / 5; B->m2 = B->m * B->m; B->m3 = (u128)B->m2 * B->m; }

/* ---------- digit streams ---------- */
typedef struct { u64 al, be; } ph_t;           /* phase = al m^2 + be, al < m, be < m^2 */
static inline void ph_add(const base_t *B, ph_t *p, ph_t d) {
    p->be += d.be; if (p->be >= B->m2) { p->be -= B->m2; p->al++; }
    p->al += d.al; if (p->al >= B->m) p->al -= B->m;
}
static inline u64 ph_digit(const base_t *B, ph_t p) {
    return p.al + ((u128)p.al * B->m2 + (u128)B->b * p.be >= B->m3);
}
static ph_t ph_of(const base_t *B, u128 R) { R %= B->m3; ph_t p; p.al = (u64)(R / B->m2); p.be = (u64)(R % B->m2); return p; }

/* high square */
typedef struct { u64 A, s; } hs_t;
static void hs_init(const base_t *B, u64 x, hs_t *h) { u128 x2 = (u128)x * x; h->A = (u64)(x2 / B->m) % B->m; h->s = (u64)(x2 % B->m); }
static inline u64 hs_next(const base_t *B, hs_t *h) {   /* returns digit j, advances to j+1 */
    u64 d = h->A + ((u128)h->A * B->m + (u128)h->s * B->b >= B->m2);
    h->A += h->s; if (h->A >= B->m) h->A -= B->m;
    return d;
}
/* cube streams: phase R_j and first difference D_j, second difference (X mod m) m^2 */
typedef struct { ph_t R, D; u64 s2; } cs_t;
static void hc_init(const base_t *B, u64 x, cs_t *c) {
    u128 X = (u128)x * x * x;                       /* x < m <= 2^31 */
    u64 Xm = (u64)(X % B->m); u128 Xm2 = X % B->m2;
    c->R = ph_of(B, X);                             /* j = 1: X */
    /* D_1 = phase_2 - phase_1 = X m  (C(1,2) = 0, C(0,2) = 0) */
    c->D = ph_of(B, Xm2 * B->m);
    c->s2 = Xm;                                     /* Delta^2 = X m^2 */
}
static void lc_init(const base_t *B, u64 x, cs_t *c) {
    u128 X = (u128)x * x * x;
    u64 Xm = (u64)(X % B->m); u128 Xm2 = X % B->m2;
    /* phase_k = X(1 - (k+1)m + C(k+2,2) m^2); k = 0: X(1 - m + m^2) */
    u128 m3 = B->m3;
    u128 R0 = (X + (m3 - (Xm2 * B->m) % m3) + (u128)Xm * B->m2) % m3;
    c->R = ph_of(B, R0);
    /* D_0 = phase_1 - phase_0 = X(-m + 2m^2) */
    u128 D0 = ((m3 - (Xm2 * B->m) % m3) + (u128)((2 * (u128)Xm) % B->m) * B->m2) % m3;
    c->D = ph_of(B, D0);
    c->s2 = Xm;
}
static inline u64 cs_next(const base_t *B, cs_t *c) {
    u64 d = ph_digit(B, c->R);
    ph_add(B, &c->R, c->D);
    c->D.al += c->s2; if (c->D.al >= B->m) c->D.al -= B->m;
    return d;
}
/* low square: digits of x^2/m^2 b-adic */
typedef struct { u64 A, s, beta; int carry; } ls_t;
static void ls_init(const base_t *B, u64 x, ls_t *l) {
    u128 x2 = (u128)x * x; u128 R = (u128)B->m2 - x2;          /* x < m */
    u64 alpha0 = (u64)(R / B->m), beta = (u64)(R % B->m);
    l->s = (u64)(x2 % B->m); l->beta = beta;
    l->A = (alpha0 + l->s) % B->m;                             /* k = 0 */
    l->carry = 1;
}
static inline u64 ls_next(const base_t *B, ls_t *l) {
    u64 y = l->A + ((u128)l->A * B->m + (u128)l->beta * B->b >= B->m2);
    l->A += l->s; if (l->A >= B->m) l->A -= B->m;
    if (l->carry) { if (y == B->m) return 0; l->carry = 0; return y + 1; }
    return y;
}

/* ---------- seen set: bitset over [0, b) with undo list ---------- */
typedef struct { u64 *bits; u64 nb; u64 *used; u64 nu, cap; int overflow; } seen_t;
static void seen_init(seen_t *S, u64 b, u64 cap) { S->nb = (b + 64) / 64; S->bits = calloc(S->nb, 8); S->cap = cap; S->used = malloc(8 * cap); S->nu = 0; S->overflow = 0; if (!S->bits || !S->used) { fprintf(stderr, "oom\n"); exit(3); } }
static inline int seen_add(seen_t *S, u64 v) {     /* 1 if already present */
    u64 w = v >> 6, msk = 1ULL << (v & 63);
    if (S->bits[w] & msk) return 1;
    S->bits[w] |= msk;
    if (S->nu < S->cap) S->used[S->nu++] = v; else S->overflow = 1;
    return 0;
}
static void seen_clear(seen_t *S) {
    if (S->overflow) memset(S->bits, 0, 8 * S->nb);
    else for (u64 i = 0; i < S->nu; i++) S->bits[S->used[i] >> 6] = 0;
    S->nu = 0; S->overflow = 0;
}
static seen_t SEEN;

static int zeros_sq(const base_t *B, u64 x) { hs_t h; hs_init(B, x, &h); int z = 0; while (z < 8 && hs_next(B, &h) == 0) z++; return z; }
static int zeros_cu(const base_t *B, u64 x) { cs_t c; hc_init(B, x, &c); int z = 0; while (z < 8 && cs_next(B, &c) == 0) z++; return z; }

static u64 J_of(const base_t *B, u64 x) {
    if (x == 0) return 0;
    if (x == B->m) {        /* x^2/m^2 = 1: digits 1,0,0..; -x^3/m^3 = -1: digits m,m,..: v = 1 distinct iff 1 != m */
        return (B->L - 1 >= 1 && B->m != 1) ? 1 : 0;
    }
    ls_t l; cs_t c; ls_init(B, x, &l); lc_init(B, x, &c);
    u64 v = 0;
    for (u64 k = 0; k + 1 <= B->L - 1; k++) {
        u64 s = ls_next(B, &l), q = cs_next(B, &c);
        if (s == q || seen_add(&SEEN, s) || seen_add(&SEEN, q)) break;
        v = k + 1;
    }
    seen_clear(&SEEN);
    return v;
}
static u64 K_of(const base_t *B, u64 x, int *pz2, int *pz3) {
    u64 L = B->L;
    if (x == B->m) return L - 1 < 2 ? L - 1 : 2;
    if (L - 1 < 8) return L - 1;
    int z2 = zeros_sq(B, x), z3 = zeros_cu(B, x);
    if (pz2) *pz2 = z2; if (pz3) *pz3 = z3;
    if (z2 > 1 || z3 > 2) { fprintf(stderr, "zeros b=%llu x=%llu\n", (unsigned long long)B->b, (unsigned long long)x); exit(3); }
    hs_t h; cs_t c; hs_init(B, x, &h); hc_init(B, x, &c);
    /* digit index j (1-based): consume */
    u64 sq[8], cu[8];
    for (int i = 0; i < 8; i++) { sq[i] = hs_next(B, &h); cu[i] = cs_next(B, &c); }
    int dup = 0;
    for (int i = z2; i < 5 && !dup; i++) dup |= seen_add(&SEEN, sq[i]);
    for (int i = z3; i < 4 && !dup; i++) dup |= seen_add(&SEEN, cu[i]);
    u64 K;
    if (dup) K = 7;
    else {
        K = 8; int is = 5, ic = 4;
        for (u64 u = 9; u <= L - 1; u++) {
            u64 ds = is < 8 ? sq[is] : hs_next(B, &h); is++;
            u64 dc = ic < 8 ? cu[ic] : cs_next(B, &c); ic++;
            if (seen_add(&SEEN, ds) || seen_add(&SEEN, dc)) break;
            K = u;
        }
    }
    seen_clear(&SEEN);
    return K;
}

/* ---------- brute mode ---------- */
static void do_brute(u64 lo, u64 hi) {
    u64 *J = NULL, *K = NULL; u64 cap = 0;
    for (u64 b = lo; b < hi; b++) {
        if (b % 5 == 1) continue;
        base_t B; binit(&B, b);
        if (cap < b + 1) { cap = b + 1; J = realloc(J, 8 * cap); K = realloc(K, 8 * cap); }
        u64 maxJ = 0, maxK = 0;
        for (u64 x = 1; x <= B.m; x++) { J[x] = J_of(&B, x); K[x] = K_of(&B, x, 0, 0); if (J[x] > maxJ) maxJ = J[x]; if (K[x] > maxK) maxK = K[x]; }
        u64 np = 0;
        { u64 h = (B.L + 1) / 2;   /* added for the cluster-run sample: E lines as the bridge prints them (end >= h = ceil(L/2)) */
          for (u64 x = 1; x <= B.m; x++) {
            if (J[x] >= h) printf("E %llu %llu J %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)J[x]);
            if (K[x] >= h) printf("E %llu %llu K %llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)K[x]); } }
        if (maxJ + maxK >= B.L) {
            /* candidates: K(a) >= L - maxJ, J(c) >= L - maxK */
            for (u64 a = 1; a <= B.m; a++) { if (K[a] + maxJ < B.L) continue;
                for (u64 c = 1; c <= B.m; c++) if (c != a && K[a] + J[c] >= B.L) {
                    printf("P %llu %llu %llu %llu %llu\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)K[a], (unsigned long long)J[c]); np++; } }
        }
        printf("S %llu L=%llu maxJ=%llu maxK=%llu pairs=%llu\n", (unsigned long long)b, (unsigned long long)B.L, (unsigned long long)maxJ, (unsigned long long)maxK, (unsigned long long)np);
        fflush(stdout);
    }
    printf("DONE %llu %llu\n", (unsigned long long)lo, (unsigned long long)hi);
}

/* ---------- full digits of n^2, n^3 (own convolution method) ---------- */
/* n = sum n_i b^i, n_i = c (i < v), a (v <= i < L).  e_k = sum_{i+j=k} n_i n_j; f_k = sum_l n_l e_{k-l}. */
static inline i64 cnt(i64 k, i64 l1, i64 h1, i64 l2, i64 h2) { /* #{i in [l1,h1): k-i in [l2,h2)} */
    i64 lo = l1 > k - h2 + 1 ? l1 : k - h2 + 1, hi = h1 < k - l2 + 1 ? h1 : k - l2 + 1;
    return hi > lo ? hi - lo : 0;
}
static u64 *W2, *W3; static u128 *Ecoef, *Epre; static u64 Wcap;
/* fills W2[0..2L+5], W3[0..3L+5]; returns lengths */
static void word_digits(const base_t *B, u64 a, u64 c, u64 u, u64 *len2, u64 *len3) {
    u64 L = B->L, v = L - u, N2 = 2 * L + 8, N3 = 3 * L + 8;
    if (Wcap < N3 + 8) { Wcap = N3 + 8; W2 = realloc(W2, 8 * Wcap); W3 = realloc(W3, 8 * Wcap); Ecoef = realloc(Ecoef, 16 * Wcap); Epre = realloc(Epre, 16 * Wcap); }
    i64 V = (i64)v, LL = (i64)L;
    for (u64 k = 0; k < N3; k++) {
        i64 kk = (i64)k;
        u128 e = 0;
        if (kk <= 2 * LL) {
            e = (u128)c * c * (u128)cnt(kk, 0, V, 0, V) + (u128)2 * a * c * (u128)cnt(kk, 0, V, V, LL) + (u128)a * a * (u128)cnt(kk, V, LL, V, LL);
        }
        Ecoef[k] = e; Epre[k] = e + (k ? Epre[k - 1] : 0);
    }
    /* digits of n^2 */
    u128 carry = 0;
    for (u64 k = 0; k < N2; k++) { u128 t = Ecoef[k] + carry; W2[k] = (u64)(t % B->b); carry = t / B->b; }
    if (carry) { fprintf(stderr, "n^2 overflow\n"); exit(4); }
    u64 l2 = N2; while (l2 > 0 && W2[l2 - 1] == 0) l2--;
    /* f_k = c * sum_{l=0}^{v-1} e_{k-l} + a * sum_{l=v}^{L-1} e_{k-l} */
    carry = 0;
    for (u64 k = 0; k < N3; k++) {
        i64 kk = (i64)k;
        #define PRE(t) ((t) < 0 ? (u128)0 : Epre[(t)])
        u128 s1 = PRE(kk) - PRE(kk - V);              /* l in [0, v): e_{k-l}, indices k-v+1 .. k */
        u128 s2 = PRE(kk - V) - PRE(kk - LL);          /* l in [v, L) */
        #undef PRE
        u128 t = (u128)c * s1 + (u128)a * s2 + carry;
        W3[k] = (u64)(t % B->b); carry = t / B->b;
    }
    if (carry) { fprintf(stderr, "n^3 overflow\n"); exit(4); }
    u64 l3 = N3; while (l3 > 0 && W3[l3 - 1] == 0) l3--;
    *len2 = l2; *len3 = l3;
}

/* ---------- arithmetic helpers ---------- */
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static u128 gcd128(u128 a, u128 b) { while (b) { u128 t = a % b; a = b; b = t; } return a; }
static int is_cube_abs(u128 a) { if (a == 0) return 1; double r = cbrt((double)a); u128 c0 = (u128)llround(r);
    for (u128 d = c0 > 2 ? c0 - 2 : 0; d <= c0 + 2; d++) if (d * d * d == a) return 1; return 0; }
static int is_rat_cube(i128 num, i128 den) { /* den > 0 */
    u128 an = num < 0 ? (u128)(-num) : (u128)num; u128 g = gcd128(an, (u128)den);
    return is_cube_abs(an / g) && is_cube_abs((u128)den / g);
}
/* class of digit x: g = gcd(x^2, m), d = gcd(x^3, m); primitive Q X = g m A + tau, Q <= 30, gcd(Q, A) = 1, tau != 0, minimal Q|tau| */
typedef struct { u64 g, d; int Q; i128 tau, A; int cube; } cls_t;
static void classify(const base_t *B, u64 x, cls_t *C) {
    u64 m = B->m; C->g = gcdu((u64)((u128)x * x % m), m); C->d = gcdu((u64)((u128)x * x % m * x % m), m);
    i128 X = (i128)x * x * x, M = (i128)C->g * m;
    int bestQ = 0; i128 bt = 0, bA = 0;
    for (int Q = 1; Q <= 30; Q++) {
        i128 t = ((i128)Q * X) % M; if (2 * t > M) t -= M;
        i128 A = ((i128)Q * X - t) / M;
        if (t == 0) continue;
        if (gcd128((u128)Q, A < 0 ? (u128)(-A) : (u128)A) != 1) continue;
        i128 tq = t < 0 ? -t : t;
        if (!bestQ || (i128)Q * tq < (i128)bestQ * (bt < 0 ? -bt : bt)) { bestQ = Q; bt = t; bA = A; }
    }
    C->Q = bestQ; C->tau = bt; C->A = bA;
    C->cube = bestQ ? is_rat_cube(bt, bestQ) : 0;
}
/* largest circular gap of R = { Q a^3 C(j,2) + g A j  mod hQ : 0 <= j < 2hQ } (scaled by Q); returns gap / Q */
static double gapG(u64 x, const cls_t *Cs, u64 h) {
    u64 Q = (u64)Cs->Q, N = h * Q;
    if (N == 1) return 1.0;
    u128 X = (u128)x * x * x;
    u64 Xn = (u64)(X % N);
    i128 gA = ((i128)Cs->g * Cs->A) % (i128)N; if (gA < 0) gA += N;
    char *mark = calloc(N, 1);
    for (u64 j = 0; j < 2 * N; j++) {
        u64 cj = j ? (u64)(((u128)j * (j - 1) / 2) % N) : 0;   /* C(j,2) mod N */
        u64 val = (u64)(((u128)Q * Xn % N * cj + (u128)gA * j) % N);
        mark[val] = 1;
    }
    u64 first = N, prev = N, maxg = 0;
    for (u64 i = 0; i < N; i++) if (mark[i]) { if (first == N) first = i; else if (i - prev > maxg) maxg = i - prev; prev = i; }
    u64 wrap = first + N - prev; if (wrap > maxg) maxg = wrap;
    free(mark);
    return (double)maxg / (double)Q;
}

/* ---------- hash map value -> code (for low digits of c) ---------- */
typedef struct { u64 *key; u32 *val; u64 mask; } hmap_t;
static void hm_init(hmap_t *H, u64 n) { u64 s = 16; while (s < 2 * n) s <<= 1; H->mask = s - 1; H->key = malloc(8 * s); H->val = malloc(4 * s); memset(H->key, 0xff, 8 * s); }
static void hm_free(hmap_t *H) { free(H->key); free(H->val); }
static inline void hm_put(hmap_t *H, u64 k, u32 v) { u64 i = (k * 0x9E3779B97F4A7C15ULL) & H->mask; while (H->key[i] != ~0ULL) { if (H->key[i] == k) return; i = (i + 1) & H->mask; } H->key[i] = k; H->val[i] = v; }
static inline int hm_get(const hmap_t *H, u64 k, u32 *v) { u64 i = (k * 0x9E3779B97F4A7C15ULL) & H->mask; while (H->key[i] != ~0ULL) { if (H->key[i] == k) { *v = H->val[i]; return 1; } i = (i + 1) & H->mask; } return 0; }

/* ---------- analyse one pair ---------- */
typedef struct { u64 i; int ht; u64 k; int lt; u64 ulo, uhi; } match_t;   /* ht/lt: 0 square, 1 cube */
static const char *TN[2] = { "sq", "cu" };

static match_t *GM;
static int cmpd(const void *p, const void *q) { const match_t *x = &GM[*(const u64 *)p], *y = &GM[*(const u64 *)q];
    u64 dx = x->i > x->k + 1 ? x->i : x->k + 1, dy = y->i > y->k + 1 ? y->i : y->k + 1; return dx < dy ? -1 : dx > dy; }
static u64 uf_find(u32 *nxt, u64 p) { u64 r = p; while (nxt[r] != r) r = nxt[r]; while (nxt[p] != r) { u64 w = nxt[p]; nxt[p] = (u32)r; p = w; } return r; }

static void analyse(u64 b, u64 a, u64 c, u64 cap) {
    base_t B; binit(&B, b);
    u64 m = B.m, L = B.L;
    int z2 = 0, z3 = 0;
    if (a == 0 || c == 0 || a >= m || c >= m) { printf("R %llu %llu %llu SPECIAL\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c); return; }
    u64 Ka = K_of(&B, a, &z2, &z3), Jc = J_of(&B, c);
    u64 Kc = K_of(&B, c, 0, 0), Ja = J_of(&B, a);
    if (a == c || Ka + Jc < L) { printf("R %llu %llu %llu NOTPASSING K=%llu J=%llu L=%llu\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)Ka, (unsigned long long)Jc, (unsigned long long)L); return; }
    u64 ulo = L > Jc ? L - Jc : 1; if (ulo < 1) ulo = 1;
    u64 uhi = Ka < L - 1 ? Ka : L - 1;
    u64 ns = uhi - ulo + 1;
    /* low digits of c, k < min(Jc, cap) */
    u64 nlow = Jc < cap ? Jc : cap, nhigh = Ka < cap ? Ka : cap;
    hmap_t H; hm_init(&H, 2 * nlow + 2);
    { ls_t l; cs_t cc; ls_init(&B, c, &l); lc_init(&B, c, &cc);
      for (u64 k = 0; k < nlow; k++) { u64 s = ls_next(&B, &l), q = cs_next(&B, &cc); hm_put(&H, s, (u32)(2 * k)); hm_put(&H, q, (u32)(2 * k + 1)); } }
    /* high digits of a: square index j (1-based) usable when j >= z2+1, j <= u-3; cube j >= z3+1, j <= u-4 */
    match_t *M = NULL; u64 nm = 0, mc = 0;
    { hs_t h; cs_t cc; hs_init(&B, a, &h); hc_init(&B, a, &cc);
      for (u64 j = 1; j <= nhigh; j++) {
          u64 ds = hs_next(&B, &h), dc = cs_next(&B, &cc);
          for (int t = 0; t < 2; t++) {
              u64 val = t ? dc : ds; u32 code;
              if (j < (u64)(t ? z3 : z2) + 1) continue;
              if (!hm_get(&H, val, &code)) continue;
              u64 k = code / 2; int lt = code & 1;
              u64 lo = j + (t ? 4 : 3), hi = L - 1 - k;   /* u in [lo, hi] */
              if (lo < ulo) lo = ulo; if (hi > uhi) hi = uhi;
              if (lo > hi) continue;
              if (nm == mc) { mc = mc ? 2 * mc : 64; M = realloc(M, sizeof(match_t) * mc); }
              M[nm].i = j; M[nm].ht = t; M[nm].k = k; M[nm].lt = lt; M[nm].ulo = lo; M[nm].uhi = hi; nm++;
          }
      } }
    hm_free(&H);
    /* classes and gaps */
    cls_t Ca, Cc; classify(&B, a, &Ca); classify(&B, c, &Cc);
    double G1 = gapG(a, &Ca, Cc.g);      /* orientation 1: source a (high cube), target c (low square), h = g_c */
    double G2 = gapG(c, &Cc, Ca.g);      /* orientation 2: source c (low cube), target a (high square), h = g_a */
    double ta = (double)(Ca.tau < 0 ? -Ca.tau : Ca.tau), tc = (double)(Cc.tau < 0 ? -Cc.tau : Cc.tau);
    /* per split */
    u64 cov_any = 0, cov1 = 0, cov2 = 0, unc = 0;
    u64 p1 = 0, p2 = 0, p1x = 0, p2x = 0, p66_1 = 0, p66_1x = 0, p66_2 = 0, p66_2x = 0;
    double minm1 = 1e9, minm2 = 1e9, minm66_1 = 1e9, minm66_2 = 1e9, minm1x = 1e9, minm2x = 1e9;
    u64 nA = 0, nB = 0, nC = 0, nNice = 0, ncong = 0;
    u64 bestfirst_i = 0, bestfirst_k = 0; int bf_ht = 0, bf_lt = 0; u64 maxdepth = 0; u64 deep_u = 0;
    u64 target = (u64)(((u128)b * (b - 1) / 2) % m);
    /* sweeps: difference arrays for coverage (any, lemma type 1 = a high cube vs c low square, type 2 = a high square
       vs c low cube); first collision per split = covering match of least depth max(i, k+1), painted in depth order */
    int32_t *dA = calloc(ns + 1, 4), *d1 = calloc(ns + 1, 4), *d2 = calloc(ns + 1, 4);
    int32_t *first = malloc(4 * ns); u32 *nxt = malloc(4 * (ns + 1));
    if (!dA || !d1 || !d2 || !first || !nxt) { fprintf(stderr, "oom ns\n"); exit(3); }
    for (u64 t = 0; t < ns; t++) first[t] = -1;
    for (u64 t = 0; t <= ns; t++) nxt[t] = (u32)t;
    for (u64 t = 0; t < nm; t++) {
        u64 lo = M[t].ulo - ulo, hi = M[t].uhi - ulo + 1;
        dA[lo]++; dA[hi]--;
        if (M[t].ht == 1 && M[t].lt == 0) { d1[lo]++; d1[hi]--; }
        if (M[t].ht == 0 && M[t].lt == 1) { d2[lo]++; d2[hi]--; }
    }
    /* order matches by depth */
    u64 *ord = malloc(8 * (nm + 1));
    for (u64 t = 0; t < nm; t++) ord[t] = t;
    GM = M; qsort(ord, nm, 8, cmpd);
    for (u64 r = 0; r < nm; r++) {
        u64 t = ord[r]; u64 lo = M[t].ulo - ulo, hi = M[t].uhi - ulo;
        u64 p = uf_find(nxt, lo);
        while (p <= hi) { first[p] = (int32_t)t; nxt[p] = (u32)(p + 1); p = uf_find(nxt, p + 1); }
    }
    free(ord);
    int64_t sA = 0, s1 = 0, s2 = 0;
    for (u64 u = ulo; u <= uhi; u++) {
        u64 v = L - u, ix = u - ulo;
        sA += dA[ix]; s1 += d1[ix]; s2 += d2[ix];
        int ca = sA > 0, c1 = s1 > 0, c2 = s2 > 0;
        u64 dmin = 0, fi = 0, fk = 0; int fht = 0, flt = 0;
        if (first[ix] >= 0) { match_t *F = &M[first[ix]]; fi = F->i; fk = F->k; fht = F->ht; flt = F->lt; dmin = fi > fk + 1 ? fi : fk + 1; }
        if (ca != (first[ix] >= 0)) { fprintf(stderr, "sweep inconsistency b=%llu\n", (unsigned long long)b); exit(5); }
        cov_any += ca; cov1 += c1; cov2 += c2;
        if (ca) { if (dmin > maxdepth) { maxdepth = dmin; deep_u = u; bestfirst_i = fi; bestfirst_k = fk; bf_ht = fht; bf_lt = flt; } }
        double al = (double)u / m, be = (double)v / m;
        double mg1 = G1 - al * ta / Ca.Q - 2.0 * Cc.g * be;
        double mg2 = G2 - be * tc / Cc.Q - 2.0 * Ca.g * al;
        double m661 = G1 - al * ta / Ca.Q - 2.0, m662 = G2 - be * tc / Cc.Q - 2.0;
        if (mg1 < minm1) minm1 = mg1; if (mg2 < minm2) minm2 = mg2;
        if (m661 < minm66_1) minm66_1 = m661; if (m662 < minm66_2) minm66_2 = m662;
        if (mg1 < 0) { p1++; if (!c1) { p1x++; if (mg1 < minm1x) minm1x = mg1; } }
        if (mg2 < 0) { p2++; if (!c2) { p2x++; if (mg2 < minm2x) minm2x = mg2; } }
        if (!Cc.cube && m661 < 0) { p66_1++; if (!c1) p66_1x++; }
        if (!Ca.cube && m662 < 0) { p66_2++; if (!c2) p66_2x++; }
        /* digit-sum congruence */
        u64 r = (u64)(((u128)u * a + (u128)v * c) % m);
        int cg = (u64)((u128)((u128)r * r % m) * ((r + 1) % m) % m) == target;
        ncong += cg;
        if (!ca && b > 16000001ULL) { unc++; printf("U %llu %llu %llu u=%llu SKIPPED-LARGE\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)u); }
        else if (!ca) {
            unc++;
            /* full digits: classify collisions */
            u64 l2, l3; word_digits(&B, a, c, u, &l2, &l3);
            /* region of a digit: 0 low (pos < v), 1 high (sq pos >= 2L-u, cu pos >= 3L-u), 2 middle */
            static int32_t *firstpos; static u64 fcap;
            if (fcap < b + 1) { fcap = b + 1; free(firstpos); firstpos = malloc(4 * fcap); }
            /* firstpos only for b <= 2^31 */
            memset(firstpos, 0xff, 4 * (b + 1));
            int hasA = 0, hasB = 0, hasC = 0; u64 ncol = 0;
            for (int t = 0; t < 2; t++) {
                u64 len = t ? l3 : l2; u64 *W = t ? W3 : W2; u64 top = t ? 3 * L : 2 * L;
                for (u64 p = 0; p < len; p++) {
                    u64 val = W[p];
                    int reg = p < v ? 0 : (p >= top - u ? 1 : 2);
                    int32_t code = (int32_t)((p << 3) | (t << 2) | reg);
                    if (firstpos[val] < 0) { firstpos[val] = code; continue; }
                    ncol++;
                    int r0 = firstpos[val] & 3;
                    if (r0 == 2 || reg == 2) hasC = 1; else if (r0 == reg) hasA = 1; else hasB = 1;
                }
            }
            int nice = (ncol == 0 && l2 + l3 == b);
            if (nice) nNice++;
            nA += hasA; nB += hasB; nC += hasC;
            if (nice || (!hasA && !hasB && !hasC && l2 + l3 == b))
                printf("NICE? %llu %llu %llu u=%llu v=%llu len=%llu+%llu\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)u, (unsigned long long)v, (unsigned long long)l2, (unsigned long long)l3);
            printf("U %llu %llu %llu u=%llu A=%d B=%d C=%d ncol=%llu len=%llu cong=%d\n", (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)u, hasA, hasB, hasC, (unsigned long long)ncol, (unsigned long long)(l2 + l3), cg);
        }
    }
    free(dA); free(d1); free(d2); free(first); free(nxt);
    printf("R %llu %llu %llu L=%llu Ka=%llu Jc=%llu Ja=%llu Kc=%llu u=%llu..%llu ns=%llu cov=%llu cov1=%llu cov2=%llu unc=%llu "
           "deep=%llu@u%llu(%s%llu=%s%llu) nm=%llu "
           "a:g=%llu,d=%llu,Q=%d,tau=%lld,cube=%d c:g=%llu,d=%llu,Q=%d,tau=%lld,cube=%d "
           "G1=%.4f min1=%.4f p1=%llu p1x=%llu min1x=%.4f G2=%.4f min2=%.4f p2=%llu p2x=%llu min2x=%.4f "
           "m66_1=%.4f p66_1=%llu p66_1x=%llu m66_2=%.4f p66_2=%llu p66_2x=%llu "
           "uA=%llu uB=%llu uC=%llu nice=%llu cong=%llu\n",
           (unsigned long long)b, (unsigned long long)a, (unsigned long long)c, (unsigned long long)L,
           (unsigned long long)Ka, (unsigned long long)Jc, (unsigned long long)Ja, (unsigned long long)Kc,
           (unsigned long long)ulo, (unsigned long long)uhi, (unsigned long long)ns, (unsigned long long)cov_any,
           (unsigned long long)cov1, (unsigned long long)cov2, (unsigned long long)unc,
           (unsigned long long)maxdepth, (unsigned long long)deep_u, TN[bf_ht], (unsigned long long)bestfirst_i, TN[bf_lt], (unsigned long long)bestfirst_k, (unsigned long long)nm,
           (unsigned long long)Ca.g, (unsigned long long)Ca.d, Ca.Q, (long long)Ca.tau, Ca.cube,
           (unsigned long long)Cc.g, (unsigned long long)Cc.d, Cc.Q, (long long)Cc.tau, Cc.cube,
           G1, minm1, (unsigned long long)p1, (unsigned long long)p1x, minm1x, G2, minm2, (unsigned long long)p2, (unsigned long long)p2x, minm2x,
           minm66_1, (unsigned long long)p66_1, (unsigned long long)p66_1x, minm66_2, (unsigned long long)p66_2, (unsigned long long)p66_2x,
           (unsigned long long)nA, (unsigned long long)nB, (unsigned long long)nC, (unsigned long long)nNice, (unsigned long long)ncong);
    fflush(stdout);
    free(M);
}

/* added for the cluster-run sample: candidate digits and batch ends */
static void do_cand(u64 b, i64 T, int QMAX) {      /* digits x with |centred(Q x^3 mod m)| <= T for some 1 <= Q <= QMAX */
    base_t B; binit(&B, b); u64 m = B.m;
    for (u64 x = 1; x < m; x++) {
        u64 r = (u64)((u128)((u128)x * x % m) * x % m);
        for (int Q = 1; Q <= QMAX; Q++) {
            u64 t = (u64)((u128)r * Q % m); i64 c = t > m / 2 ? -(i64)(m - t) : (i64)t;
            if (c <= T && c >= -T) { printf("%llu %llu\n", (unsigned long long)b, (unsigned long long)x); break; }
        }
    }
}
static void do_endsl(void) {                         /* stdin "b x" -> "b x J K" */
    unsigned long long b, x; u64 cur = 0;
    while (scanf("%llu %llu", &b, &x) == 2) {
        if (b != cur) { cur = b; seen_clear(&SEEN); }
        base_t B; binit(&B, b);
        printf("%llu %llu %llu %llu\n", b, x, (unsigned long long)J_of(&B, x), (unsigned long long)K_of(&B, x, 0, 0));
    }
}
int main(int argc, char **argv) {
    if (argc < 2) return 2;
#define A(i) strtoull(argv[i], 0, 10)
    if (!strcmp(argv[1], "cand") && argc >= 5) { do_cand(A(2), (i64)A(3), (int)A(4)); return 0; }
    if (!strcmp(argv[1], "endsl")) { seen_init(&SEEN, 16000002ULL, 1 << 22); do_endsl(); return 0; }
    if (!strcmp(argv[1], "brute") && argc >= 4) { seen_init(&SEEN, A(3) + 2, 1 << 22); do_brute(A(2), A(3)); return 0; }
    if (!strcmp(argv[1], "ends") && argc >= 4) { u64 b = A(2), x = A(3); base_t B; binit(&B, b); seen_init(&SEEN, b + 1, 1 << 22);
        printf("%llu %llu\n", (unsigned long long)J_of(&B, x), (unsigned long long)K_of(&B, x, 0, 0)); return 0; }
    if (!strcmp(argv[1], "digits") && argc >= 5) { u64 b = A(2), x = A(3), N = A(4); base_t B; binit(&B, b);
        hs_t h; cs_t c, d; ls_t l; hs_init(&B, x, &h); hc_init(&B, x, &c); ls_init(&B, x, &l); lc_init(&B, x, &d);
        printf("HS"); for (u64 i = 0; i < N; i++) printf(" %llu", (unsigned long long)hs_next(&B, &h)); printf("\n");
        printf("HC"); for (u64 i = 0; i < N; i++) printf(" %llu", (unsigned long long)cs_next(&B, &c)); printf("\n");
        printf("LS"); for (u64 i = 0; i < N; i++) printf(" %llu", (unsigned long long)ls_next(&B, &l)); printf("\n");
        printf("LC"); for (u64 i = 0; i < N; i++) printf(" %llu", (unsigned long long)cs_next(&B, &d)); printf("\n");
        return 0; }
    if (!strcmp(argv[1], "word") && argc >= 6) { u64 b = A(2), a = A(3), c = A(4), u = A(5); base_t B; binit(&B, b); u64 l2, l3;
        word_digits(&B, a, c, u, &l2, &l3);
        printf("W2"); for (u64 i = 0; i < l2; i++) printf(" %llu", (unsigned long long)W2[i]); printf("\n");
        printf("W3"); for (u64 i = 0; i < l3; i++) printf(" %llu", (unsigned long long)W3[i]); printf("\n"); return 0; }
    if (!strcmp(argv[1], "analyse")) {
        u64 cap = argc >= 3 ? A(2) : ~0ULL;
        u64 b, a, c; u64 curb = 0;
        seen_init(&SEEN, 2, 1 << 22);
        while (scanf("%llu %llu %llu", (unsigned long long *)&b, (unsigned long long *)&a, (unsigned long long *)&c) == 3) {
            if (b + 2 > curb) { free(SEEN.bits); free(SEEN.used); seen_init(&SEEN, b + 2, 1 << 22); curb = b + 2; }
            analyse(b, a, c, cap);
        }
        printf("END\n");
        return 0;
    }
    return 2;
}
