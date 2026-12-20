/* Referee B, PR 134: exact ends J(x), K(x) of the F12S definitions at m = 2^e, b = m + 1.
 *
 * K (high end): HighOK b x u <=> the digits fracDig(x^2, m^2, j), j = z2+1 .. u-3, and fracDig(x^3, m^3, j),
 *   j = z3+1 .. u-4, are pairwise distinct (z2, z3 = lead0).  Step u adds S_{u-3} then C_{u-4}; the first u with a
 *   repeat is u*; K = min(u* - 1, L - 1), L = ceil(b/5).
 * J (low end): LowOK b x v <=> the low v b-adic digits of y = x^2/m^2 and of z = -x^3/m^3 are 2v distinct values.
 *   Step v adds y_{v-1}, z_{v-1}; first v with a repeat is v*; J = min(v* - 1, L - 1).
 * Long <=> J >= bar or K >= bar, bar = ceil(m/10) (>= 8 here, so the K >= 7 convention plays no part).
 *
 * usage: ends E list x1 x2 ...      exact J, K (capped at L-1), positions of the first repeat
 *        ends E scan lo hi step     every x = lo, lo+step, ... < hi: stop each end at bar; print any long digit
 * valid for E <= 31: largest product r3*b < 2^(3E) * 2^(E+1) <= 2^125 and |B - d*m^3| < 2^(4E+1) < 2^127.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef unsigned __int128 u128;
typedef __int128 i128;

static int E;
static uint64_t m, b, L, bar;
static uint8_t *bits;          /* one bit per value 0..b-1 */
static uint64_t *used; static uint64_t nused; static int listmode;

static inline int mark(uint64_t v) {         /* returns 1 if v was already present */
    uint64_t w = v >> 3; uint8_t k = (uint8_t)(1u << (v & 7));
    if (bits[w] & k) return 1;
    bits[w] |= k; if (!listmode) used[nused++] = v; return 0;
}
static void clear_all(void) { if (listmode) { memset(bits, 0, (b >> 3) + 1); return; } for (uint64_t i = 0; i < nused; i++) bits[used[i] >> 3] = 0; nused = 0; }

static int lead0(u128 p, u128 q) {           /* F12S.lead0 */
    if (q <= (u128)b * p) return 0;
    if (q <= (u128)b * b * p) return 1;
    return 2;
}

/* high end: returns u* - 1 capped at cap (cap = L-1 in list mode, bar in scan mode) ; *pos gets details */
static uint64_t highK(uint64_t x, uint64_t cap, uint64_t *u_star) {
    u128 q2 = (u128)1 << (2 * E), q3 = (u128)1 << (3 * E);
    u128 p2 = (u128)x * x, p3 = p2 * x;
    int z2 = lead0(p2, q2), z3 = lead0(p3, q3);
    u128 r2 = p2, r3 = p3;          /* r_j = b^j p mod q ; digit_j = floor(b r_{j-1} / q) */
    uint64_t j2 = 0, j3 = 0;        /* last index generated */
    u128 M2 = q2 - 1, M3 = q3 - 1;
    uint64_t u;
    *u_star = 0;
    for (u = 1; u <= cap + 1; u++) {
        if (u >= 3) {                /* add S_{u-3} if u-3 >= z2+1 */
            uint64_t j = u - 3;
            while (j2 < j) { u128 t = r2 * b; uint64_t d = (uint64_t)(t >> (2 * E)); r2 = t & M2; j2++;
                if (j2 == j && j >= (uint64_t)z2 + 1) { if (mark(d)) { *u_star = u; clear_all(); return u - 1; } } }
        }
        if (u >= 4) {
            uint64_t j = u - 4;
            while (j3 < j) { u128 t = r3 * b; uint64_t d = (uint64_t)(t >> (3 * E)); r3 = t & M3; j3++;
                if (j3 == j && j >= (uint64_t)z3 + 1) { if (mark(d)) { *u_star = u; clear_all(); return u - 1; } } }
        }
    }
    clear_all();
    return cap;   /* no repeat up to cap+1: K >= cap (>= the cap) */
}

static inline uint64_t modb(i128 A) { i128 r = A % (i128)b; if (r < 0) r += b; return (uint64_t)r; }

static uint64_t lowJ(uint64_t x, uint64_t cap, uint64_t *v_star) {
    i128 q2 = (i128)1 << (2 * E), q3 = (i128)1 << (3 * E);
    i128 A = (i128)x * x;            /* y m^2 = x^2  (mod b^v) ; m^2 = 1 mod b */
    i128 B = -((i128)x * x * x);     /* z m^3 = -x^3 (mod b^v) ; m^3 = -1 mod b */
    uint64_t v;
    *v_star = 0;
    for (v = 1; v <= cap + 1; v++) {
        uint64_t dy = modb(A);
        A = (A - (i128)dy * q2) / (i128)b;
        uint64_t dz = modb(-B);
        B = (B - (i128)dz * q3) / (i128)b;
        if (mark(dy)) { *v_star = v; clear_all(); return v - 1; }
        if (mark(dz)) { *v_star = v; clear_all(); return v - 1; }
    }
    clear_all();
    return cap;
}

int main(int argc, char **argv) {
    if (argc < 3) return 2;
    E = atoi(argv[1]);
    if (E < 1 || E > 31) { fprintf(stderr, "E out of range\n"); return 2; }
    m = 1ull << E; b = m + 1; L = (b + 4) / 5; bar = (m + 9) / 10;
    bits = calloc((b >> 3) + 1, 1);
    listmode = !strcmp(argv[2], "list");
    used = listmode ? NULL : malloc(sizeof(uint64_t) * 2 * (L + 8));
    if (!bits || (!listmode && !used)) { fprintf(stderr, "alloc\n"); return 3; }
    printf("e=%d m=%llu L=%llu L-1=%llu bar=%llu\n", E, (unsigned long long)m, (unsigned long long)L,
           (unsigned long long)(L - 1), (unsigned long long)bar);
    if (!strcmp(argv[2], "list")) {
        for (int i = 3; i < argc; i++) {
            uint64_t x = strtoull(argv[i], 0, 10), us, vs;
            uint64_t K = highK(x, L - 1, &us), J = lowJ(x, L - 1, &vs);
            printf("x=%llu J=%llu (first repeat at v=%llu) K=%llu (first repeat at u=%llu) long=%d\n",
                   (unsigned long long)x, (unsigned long long)J, (unsigned long long)vs, (unsigned long long)K,
                   (unsigned long long)us, (J >= bar || K >= bar));
        }
    } else if (!strcmp(argv[2], "scan")) {
        uint64_t lo = strtoull(argv[3], 0, 10), hi = strtoull(argv[4], 0, 10), st = strtoull(argv[5], 0, 10);
        uint64_t nlong = 0, cnt = 0, maxJ = 0, maxK = 0, argJ = 0, argK = 0, us, vs;
        for (uint64_t x = lo; x < hi; x += st) {
            uint64_t K = highK(x, bar, &us), J = lowJ(x, bar, &vs);
            cnt++;
            if (J > maxJ) { maxJ = J; argJ = x; }
            if (K > maxK) { maxK = K; argK = x; }
            if (J >= bar || K >= bar) { nlong++; printf("LONG x=%llu J>=%llu K>=%llu\n", (unsigned long long)x,
                (unsigned long long)J, (unsigned long long)K); fflush(stdout); }
        }
        printf("scanned %llu digits, long %llu, max J %llu at x=%llu, max K %llu at x=%llu\n",
               (unsigned long long)cnt, (unsigned long long)nlong, (unsigned long long)maxJ,
               (unsigned long long)argJ, (unsigned long long)maxK, (unsigned long long)argK);
    }
    return 0;
}
