/* ends.c -- exact ends J(x), K(x) for large bases (XII-12 kill tests).
 * Definitions exactly as J_exact / K_exact of PUSH24/XII6/bridge.c:
 *   J = largest v <= L-1 such that low positions 0..v-1 of the b-adic x^2/m^2 and -x^3/m^3 are 2v distinct values
 *       (step j adds square digit s_j then cube digit q_j; J = j at the first step with s_j == q_j or a repeat).
 *   K = largest u <= L-1 such that the forced high digits (square digit indices z2..u-4, cube z3..u-5, 0-based after
 *       the point) are distinct; K = 7 if they repeat at u = 8.
 * Digits:
 *   low, positions j <= 3: the carry recurrences of bridge.c (x^2 (j+1), x^3 C(j+2,2));
 *   low, j >= 4: the b-adic digit lemma (PROOF.md, Lemma 1): square c = -x^2 b^-(j+1) mod m^2, digit floor(b c/m^2);
 *                cube c = x^3 b^-(j+1) mod m^3, digit floor((b (c + [c=0] m^3) - 1)/m^3);
 *   high, every index i: c = x^e b^i mod m^e, digit floor(b c / m^e)  (definition of the expansion).
 *   States are kept as base-m digit vectors and multiplied by b = 1+m or b^-1 = 1-m+m^2 in O(1).
 * Values are marked in one bitmap of b bits.
 * Usage:  ends M  (stdin: list of primes M; prints  E M x' t J K J/m K/m)
 *         ends bx (stdin: lines "b x"; prints  V b x J K)   -- for validation against bridge.c */
#include "k3.h"

static unsigned char *bm = NULL; static u64 bmcap = 0;
static void bm_reset(u64 b) {
    u64 need = (b + 8) / 8;
    if (need > bmcap) { free(bm); bm = malloc(need); bmcap = need; if (!bm) { fprintf(stderr, "oom\n"); exit(2); } }
    memset(bm, 0, need);
}
static inline int bm_test_set(u64 v) { int r = (bm[v >> 3] >> (v & 7)) & 1; bm[v >> 3] |= (unsigned char)(1u << (v & 7)); return r; }

/* base-m vectors: c = c2 m^2 + c1 m + c0 */
typedef struct { u64 c0, c1, c2; } v3;
static inline u64 addm(u64 a, u64 b, u64 m) { u64 s = a + b; return s >= m ? s - m : s; }
static inline u64 subm(u64 a, u64 b, u64 m) { return a >= b ? a - b : a + m - b; }
static v3 v3_from(u128 c, u64 m) { v3 v; v.c0 = (u64)(c % m); c /= m; v.c1 = (u64)(c % m); c /= m; v.c2 = (u64)(c % m); return v; }
/* times (1+m) mod m^3 */
static inline v3 v3_mulb(v3 a, u64 m) {
    v3 r; r.c0 = a.c0;
    u64 s1 = a.c1 + a.c0; u64 k1 = s1 >= m; r.c1 = k1 ? s1 - m : s1;
    r.c2 = (u64)(((u128)a.c2 + a.c1 + k1) % m);
    return r;
}
/* times (1 - m + m^2) mod m^3 */
static inline v3 v3_mulbinv(v3 a, u64 m) {
    v3 r; r.c0 = a.c0;
    u64 bor = a.c1 < a.c0; r.c1 = bor ? a.c1 + m - a.c0 : a.c1 - a.c0;
    /* c2 - c1 + c0 - bor  mod m */
    i64 t = (i64)a.c2 - (i64)a.c1 + (i64)a.c0 - (i64)bor;
    t %= (i64)m; if (t < 0) t += m; r.c2 = (u64)t;
    return r;
}
/* floor(b c / m^3) for c = (c2,c1,c0); b c = c2 m^3 + (c1+c2) m^2 + (c0+c1) m + c0 */
static inline u64 dig3(v3 a, u64 m) {
    u128 m2 = (u128)m * m, m3 = m2 * m;
    u128 rem = (u128)(a.c1 + a.c2) * m2 + (u128)(a.c0 + a.c1) * m + a.c0;
    return a.c2 + (u64)(rem / m3);
}
/* floor((b (c + [c=0] m^3) - 1) / m^3) */
static inline u64 dig3low(v3 a, u64 m) {
    if (a.c0 == 0 && a.c1 == 0 && a.c2 == 0) return m;      /* (b m^3 - 1)/m^3 -> b - 1 */
    u128 m2 = (u128)m * m, m3 = m2 * m;
    u128 rem = (u128)(a.c1 + a.c2) * m2 + (u128)(a.c0 + a.c1) * m + a.c0 - 1;
    return a.c2 + (u64)(rem / m3);
}
/* square: c = c1 m + c0 mod m^2; times (1+m): (c1 + c0, c0); times (1-m): (c1 - c0, c0); digit floor(b c/m^2) */
static inline u64 dig2(u64 c1, u64 c0, u64 m) { u128 rem = (u128)(c1 + c0) * m + c0; return c1 + (u64)(rem / ((u128)m * m)); }

static u64 J_end(u64 b, u64 x) {
    u64 m = b - 1, L = (b + 4) / 5;
    bm_reset(b);
    u128 x2 = (u128)x * x, x3 = x2 * x, k2 = 0, k3 = 0;
    u128 m2 = (u128)m * m, m3 = m2 * m;
    /* lemma states at "j = -1": square c = -x^2 mod m^2, cube c = x^3 mod m^3; advanced by b^-1 each step */
    u128 cs = (m2 - x2 % m2) % m2; u64 s1 = (u64)(cs / m), s0 = (u64)(cs % m);
    v3 cc = v3_from(x3 % m3, m);
    for (u64 j = 0; j + 1 <= L - 1; j++) {
        /* advance lemma states to j */
        { u64 n1 = subm(s1, s0, m); s1 = n1; }
        cc = v3_mulbinv(cc, m);
        u64 s, q;
        if (j <= 3) {
            u128 t = x2 * (j + 1) + k2; s = (u64)(t % b); k2 = t / b;
            t = x3 * ((u128)(j + 1) * (j + 2) / 2) + k3; q = (u64)(t % b); k3 = t / b;
            if (j >= 2) {   /* consistency of the lemma where it applies (square j>=2, cube j>=3) */
                if (s != dig2(s1, s0, m)) { fprintf(stderr, "lemma sq mismatch b=%llu x=%llu j=%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)j); exit(5); }
                if (j >= 3 && q != dig3low(cc, m)) { fprintf(stderr, "lemma cu mismatch b=%llu x=%llu j=%llu\n", (unsigned long long)b, (unsigned long long)x, (unsigned long long)j); exit(5); }
            }
        } else {
            s = dig2(s1, s0, m); q = dig3low(cc, m);
        }
        if (s == q) return j;
        if (bm_test_set(s)) return j;
        if (bm_test_set(q)) return j;
    }
    return L - 1;
}

static u64 K_end(u64 b, u64 x) {
    u64 m = b - 1, L = (b + 4) / 5;
    if (L - 1 < 8) return L - 1;
    bm_reset(b);
    u128 x2 = (u128)x * x, x3 = x2 * x, m2 = (u128)m * m, m3 = m2 * m;
    /* square state c_i = x^2 b^i mod m^2 as (s1, s0); cube state x^3 b^i mod m^3 */
    u128 cs = x2 % m2; u64 s1 = (u64)(cs / m), s0 = (u64)(cs % m);
    v3 cc = v3_from(x3 % m3, m);
    /* generate digits on demand: index is (square), ic (cube) */
    u64 is = 0, ic = 0;
    #define SQ_NEXT(d) do { d = dig2(s1, s0, m); u64 n1 = addm(s1, s0, m); s1 = n1; is++; } while (0)
    #define CU_NEXT(d) do { d = dig3(cc, m); cc = v3_mulb(cc, m); ic++; } while (0)
    u64 d, z2 = 0, z3 = 0;
    /* leading zeros */
    u64 sq0[2], cu0[3];
    SQ_NEXT(sq0[0]); SQ_NEXT(sq0[1]);
    CU_NEXT(cu0[0]); CU_NEXT(cu0[1]); CU_NEXT(cu0[2]);
    if (sq0[0] == 0) z2 = 1;
    if (sq0[0] == 0 && sq0[1] == 0) { fprintf(stderr, "z2>1\n"); exit(3); }
    if (cu0[0] == 0) { z3 = 1; if (cu0[1] == 0) { z3 = 2; if (cu0[2] == 0) { fprintf(stderr, "z3>2\n"); exit(3); } } }
    /* u = 8: square indices z2..4, cube z3..3 */
    int dup = 0;
    for (u64 i = z2; i <= 4 && !dup; i++) { if (i < 2) d = sq0[i]; else SQ_NEXT(d); if (bm_test_set(d)) dup = 1; }
    for (u64 i = z3; i <= 3 && !dup; i++) { if (i < 3) d = cu0[i]; else CU_NEXT(d); if (bm_test_set(d)) dup = 1; }
    if (dup) return 7;
    /* is == 5 and ic == 4 now (or less if dup) */
    for (u64 u = 9; u <= L - 1; u++) {
        SQ_NEXT(d); if (bm_test_set(d)) return u - 1;
        CU_NEXT(d); if (bm_test_set(d)) return u - 1;
    }
    return L - 1;
}

int main(int argc, char **argv) {
    if (argc < 2) { fprintf(stderr, "usage: ends M|bx < input\n"); return 1; }
    if (!strcmp(argv[1], "bx")) {
        unsigned long long b, x;
        while (scanf("%llu %llu", &b, &x) == 2)
            printf("V %llu %llu %llu %llu\n", b, x, (unsigned long long)J_end(b, x), (unsigned long long)K_end(b, x));
        return 0;
    }
    unsigned long long Mi;
    while (scanf("%llu", &Mi) == 1) {
        u64 M = Mi, xp[6]; int tt[6];
        int n = class_digits(M, xp, tt);
        u64 m = 3 * M, b = m + 1;
        for (int i = 0; i < n; i++) {
            u64 J = J_end(b, 3 * xp[i]), K = K_end(b, 3 * xp[i]);
            printf("E %llu %llu %d %llu %llu %.6f %.6f\n", (unsigned long long)M, (unsigned long long)xp[i], tt[i],
                   (unsigned long long)J, (unsigned long long)K, (double)J / m, (double)K / m);
            fflush(stdout);
        }
        if (n == 0) { printf("Z %llu\n", (unsigned long long)M); fflush(stdout); }
    }
    return 0;
}
