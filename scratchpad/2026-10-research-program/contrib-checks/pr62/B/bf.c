/* Referee B, PR 62: all-digit brute force of both ends against E = ceil(.0888 m).
   Own derivation (not the contribution's code):
   high square digit j>=1 : A=[B+(j-1)s]_m, digit A+[A+s>=m]          (x^2 = B m + s)
   low  square digit j>=0 : e_j = A+[A+s>=m], A=[B-(j+1)s]_m are the digits of -x^2/m^2;
                            x^2/m^2 = complement(e)+1 (carry from j=0)
   cube digit at position k: floor(b*[b^k x^3]_{m^3}/m^3); high digit j <-> k=j-1, low digit j <-> k=-j-1;
     G=[b^k x^3]_{m^3} kept as base-m limbs (A,R1,R0); b*G = G + m*G, so the step and the digit need no division.
   Modes: dump m x v  (digits for validation against refdigits.py)
          run m [x0 x1]  (all x in [x0,x1) of [1,m-1]; reports survivors of the SUB windows (the contribution's
                          windows, subsets of the true ones) and, for each, the TRUE-window result)
   m < 2^31 required. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
typedef uint64_t u64; typedef __int128 i128; typedef unsigned __int128 u128;

static u64 m, b, E;
static u64 *bits; static u64 *used; static u64 nused;

typedef struct { u64 A, R1, R0; } G3;

static G3 cube0(u64 x) {           /* x^3 < m^3 as base-m limbs */
    u64 x2 = x * x, B = x2 / m, s = x2 % m;
    u64 xs = x * s, q1 = xs / m, r0 = xs % m;
    u64 T = x * B + q1;
    G3 g = { T / m, T % m, r0 };
    return g;
}
static inline u64 cdigit(const G3 *g) {   /* digit at this position */
    u64 c1 = (g->R1 + g->R0 >= m);
    u64 c2 = (g->A + g->R1 + c1 >= m);
    return g->A + c2;
}
static inline void cfwd(G3 *g) {
    u64 t1 = g->R1 + g->R0, c1 = t1 >= m; t1 -= c1 * m;
    u64 t2 = g->A + g->R1 + c1, c2 = t2 >= m; t2 -= c2 * m;
    g->A = t2; g->R1 = t1;
}
static inline void cbwd(G3 *g) {
    int64_t t = (int64_t)g->R1 - (int64_t)g->R0; u64 c1 = t < 0; if (c1) t += m;
    u64 R1 = (u64)t;
    int64_t a = (int64_t)g->A - (int64_t)R1 - (int64_t)c1; while (a < 0) a += m;
    g->A = (u64)a; g->R1 = R1;
}

static inline int ins(u64 v) {     /* 1 if v already present */
    u64 w = v >> 6, bt = 1ULL << (v & 63);
    if (bits[w] & bt) return 1;
    bits[w] |= bt; used[nused++] = w; return 0;
}
static void clr(void) { for (u64 i = 0; i < nused; i++) bits[used[i]] = 0; nused = 0; }

/* returns 1 if the end SURVIVES (no repeat among the window digits), 0 if a repeat is found.
   side 0 low, 1 high; sub=1: contribution's windows; sub=0: true windows */
static int survives(u64 x, int side, int sub) {
    u64 x2 = x * x, B = x2 / m, s = x2 % m;
    G3 g = cube0(x);
    int rep = 0;
    if (side == 0) {
        u64 A = (B + m - s) % m; u64 carry = 1;   /* square j=0 */
        cbwd(&g);                                  /* cube k=-1 (j=0) */
        for (u64 j = 0; j < E && !rep; j++) {
            u64 e = A + (A + s >= m);
            u64 t = (m - e) + carry; u64 d; if (t >= b) { d = t - b; carry = 1; } else { d = t; carry = 0; }
            if (!sub || (j >= 2 && j + 3 <= E)) rep |= ins(d);
            A = (A >= s) ? A - s : A + m - s;
            if (!rep) { rep |= ins(cdigit(&g)); cbwd(&g); }
        }
    } else {
        u64 A = B % m; int lz2 = 1, lz3 = 1;       /* square j=1, cube j=1 (k=0) */
        for (u64 j = 1; j + 3 <= E && !rep; j++) {
            u64 d = A + (A + s >= m);
            if (lz2 && d != 0) lz2 = 0;
            int in2 = sub ? (j >= 2) : !lz2;
            if (in2) rep |= ins(d);
            A += s; if (A >= m) A -= m;
            if (j + 4 <= E && !rep) {
                u64 c = cdigit(&g);
                if (lz3 && c != 0) lz3 = 0;
                int in3 = sub ? (j >= 3) : !lz3;
                if (in3) rep |= ins(c);
                cfwd(&g);
            }
        }
    }
    clr();
    return !rep;
}

static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage\n"); return 1; }
    m = strtoull(argv[2], 0, 10); b = m + 1;
    E = (888 * m + 9999) / 10000;   /* ceil(.0888 m) */
    if (m >= (1ULL << 31)) { fprintf(stderr, "m too large\n"); return 1; }
    if (!strcmp(argv[1], "dump")) {
        u64 x = strtoull(argv[3], 0, 10), v = strtoull(argv[4], 0, 10);
        u64 x2 = x * x, B = x2 / m, s = x2 % m;
        /* low square */
        u64 A = (B + m - s) % m, carry = 1;
        for (u64 j = 0; j < v; j++) { u64 e = A + (A + s >= m); u64 t = (m - e) + carry, d;
            if (t >= b) { d = t - b; carry = 1; } else { d = t; carry = 0; }
            printf("%llu%c", (unsigned long long)d, j + 1 < v ? ' ' : '\n'); A = (A >= s) ? A - s : A + m - s; }
        G3 g = cube0(x); cbwd(&g);
        for (u64 j = 0; j < v; j++) { printf("%llu%c", (unsigned long long)cdigit(&g), j + 1 < v ? ' ' : '\n'); cbwd(&g); }
        A = B % m;
        for (u64 j = 1; j <= v; j++) { printf("%llu%c", (unsigned long long)(A + (A + s >= m)), j < v ? ' ' : '\n'); A += s; if (A >= m) A -= m; }
        g = cube0(x);
        for (u64 j = 1; j <= v; j++) { printf("%llu%c", (unsigned long long)cdigit(&g), j < v ? ' ' : '\n'); cfwd(&g); }
        return 0;
    }
    if (!strcmp(argv[1], "len")) {   /* exact J(x), K(x) (true windows, capped at L-1) for the given digits */
        u64 L = (b + 4) / 5;
        bits = calloc((b >> 6) + 2, 8); used = malloc(sizeof(u64) * (4 * L + 16));
        for (int t = 3; t < argc; t++) {
            u64 x = strtoull(argv[t], 0, 10), x2 = x * x, B = x2 / m, s = x2 % m, J = L - 1, K = L - 1;
            G3 g = cube0(x); cbwd(&g);
            u64 A = (B + m - s) % m, carry = 1;
            for (u64 j = 0; j < L - 1; j++) {
                u64 e = A + (A + s >= m); u64 tt = (m - e) + carry, d; if (tt >= b) { d = tt - b; carry = 1; } else { d = tt; carry = 0; }
                A = (A >= s) ? A - s : A + m - s;
                int r = ins(d); r |= ins(cdigit(&g)); cbwd(&g);
                if (r) { J = j; break; }
            }
            clr();
            /* high: at u, add square digit u-3 and cube digit u-4 (forced: after the leading zeros) */
            u64 Ah = B % m; G3 gh = cube0(x); int lz2 = 1, lz3 = 1;
            u64 sqj = 1, cuj = 1;   /* next digit index to generate */
            for (u64 u = 5; u <= L - 1; u++) {
                int r = 0;
                while (sqj <= u - 3) { u64 d = Ah + (Ah + s >= m); Ah += s; if (Ah >= m) Ah -= m; if (lz2 && d) lz2 = 0; if (!lz2) r |= ins(d); sqj++; }
                while (cuj <= u - 4) { u64 c = cdigit(&gh); cfwd(&gh); if (lz3 && c) lz3 = 0; if (!lz3) r |= ins(c); cuj++; }
                if (r) { K = u - 1; break; }
            }
            clr();
            printf("LEN m=%llu x=%llu J=%llu K=%llu E=%llu J/m=%.6f K/m=%.6f\n", (unsigned long long)m, (unsigned long long)x,
                   (unsigned long long)J, (unsigned long long)K, (unsigned long long)E, (double)J / m, (double)K / m);
        }
        return 0;
    }
    u64 x0 = 1, x1 = m;
    if (argc >= 5) { x0 = strtoull(argv[3], 0, 10); x1 = strtoull(argv[4], 0, 10); }
    bits = calloc((b >> 6) + 2, 8); used = malloc(sizeof(u64) * (4 * E + 16));
    time_t t0 = time(0);
    u64 nsub[2] = {0, 0}, ntrue[2] = {0, 0};
    for (u64 x = x0; x < x1; x++) {
        for (int side = 0; side < 2; side++) {
            if (survives(x, side, 1)) {
                nsub[side]++;
                int tr = survives(x, side, 0); ntrue[side] += tr;
                printf("SURV m=%llu x=%llu side=%s gcd(x,m)=%llu true=%d\n", (unsigned long long)m,
                       (unsigned long long)x, side ? "high" : "low", (unsigned long long)gcdu(x, m), tr);
            }
        }
    }
    printf("DONE m=%llu E=%llu x=[%llu,%llu) sub_surv low=%llu high=%llu true_surv low=%llu high=%llu secs=%ld\n",
           (unsigned long long)m, (unsigned long long)E, (unsigned long long)x0, (unsigned long long)x1,
           (unsigned long long)nsub[0], (unsigned long long)nsub[1], (unsigned long long)ntrue[0],
           (unsigned long long)ntrue[1], (long)(time(0) - t0));
    return 0;
}
