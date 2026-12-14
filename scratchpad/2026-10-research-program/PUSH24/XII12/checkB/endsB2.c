/* endsB.c -- referee B: exact J, K of class digits from the definitions (no code from the author).
 * stdin: lines "M x' t".  stdout: "E M x' t J K U J/m K/m ok".
 * J: b-adic digits of x^2/m^2 and -x^3/m^3 by exact division: Y = R/m^e, d = R (m^e)^-1 mod b
 *    (m = -1 mod b: d = R mod b for e = 2, d = -R mod b for e = 3), R <- (R - d m^e)/b, written division-free:
 *    e = 2: R = qb + d,  R' = q - d(b - 2);   e = 3: R = qb + rr, d = (-rr) mod b, R' = q + [rr != 0] - d(b^2 - 3b + 3).
 *    J = number of steps j = 0..L-2 completed before the first repeat (s_j = q_j or a value seen before); L-1 if none.
 * K: long division of x^2/m^2, x^3/m^3: r <- r b, digit = floor(r/m^e), r <- r mod m^e.
 *    forced digits at u: S_i (z2 <= i <= u-4), C_i (z3 <= i <= u-5); K = largest u <= L-1 with them distinct (7 if
 *    they repeat at u = 8). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef __int128 I;
typedef unsigned __int128 UI;
typedef uint64_t u64;

static u64 *bm; static u64 bmw;
static inline int seen(u64 v) { return (bm[v >> 6] >> (v & 63)) & 1; }
static inline void mark(u64 v) { bm[v >> 6] |= 1ULL << (v & 63); }

static inline I fdiv(I R, I b, I *rem) {           /* floor division, 0 <= rem < b */
    I q = (I)floorl((long double)R / (long double)b);
    I r = R - q * b;
    while (r < 0) { r += b; q--; }
    while (r >= b) { r -= b; q++; }
    *rem = r; return q;
}
static inline u64 ldig(UI *r, UI me, u64 b) {     /* long division step */
    UI v = *r * b;
    I d = (I)floorl((long double)v / (long double)me);
    I rem = (I)v - d * (I)me;
    while (rem < 0) { rem += (I)me; d--; }
    while (rem >= (I)me) { rem -= (I)me; d++; }
    *r = (UI)rem; return (u64)d;
}

/* r = a1 m + a0 < m^2:  r b = a1 m^2 + (a1 + a0) m + a0;  digit = floor(r b / m^2), r <- r b mod m^2 */
static inline u64 sqdig(u64 *a1, u64 *a0, u64 m) {
    u64 p0 = *a0, p1 = *a0 + *a1, p2 = *a1;
    if (p1 >= m) { p1 -= m; p2++; }
    *a1 = p1; *a0 = p0; return p2;
}
/* r = c2 m^2 + c1 m + c0 < m^3:  r b = c2 m^3 + (c2 + c1) m^2 + (c1 + c0) m + c0 */
static inline u64 cudig(u64 *c2, u64 *c1, u64 *c0, u64 m) {
    u64 p0 = *c0, p1 = *c1 + *c0, p2 = *c2 + *c1, p3 = *c2;
    if (p1 >= m) { p1 -= m; p2++; }
    if (p2 >= m) { p2 -= m; p3++; }
    *c2 = p2; *c1 = p1; *c0 = p0; return p3;
}

int main(void) {
    u64 M, xp; long t;
    while (scanf("%lu %lu %ld", &M, &xp, &t) == 3) {
        u64 m = 3 * M, b = m + 1, L = (b + 4) / 5, x = 3 * xp, U = (13 * m + 99) / 100;
        UI m2 = (UI)m * m, m3 = m2 * m, x2 = (UI)x * x, X = x2 * x;
        u64 words = (b >> 6) + 2;
        if (words > bmw) { free(bm); bm = malloc(words * 8); bmw = words; }
        /* ---- J ---- */
        memset(bm, 0, words * 8);
        /* square: R in [-m^2, m^2) fits in int64; cube: P = -R in [0, m^3] kept as P1*b + P0 (P1 < m^2) */
        int64_t Rs = (int64_t)x2, Bs = (int64_t)b;
        u64 P1 = (u64)(X / b), P0 = (u64)(X % b);
        u64 J = L - 1;
        for (u64 j = 0; j + 1 <= L - 1; j++) {
            int64_t q2 = Rs / Bs, d2 = Rs % Bs; if (d2 < 0) { d2 += Bs; q2--; }
            Rs = q2 - d2 * (Bs - 2);
            u64 d3 = P0, T = P1 + 3 * P0;          /* P' = P1 + P0 (b^2 - 3b + 3) = (P0 (b-3) + T/b) b + T mod b */
            P1 = P0 * (b - 3) + T / b; P0 = T % b;
            u64 s = (u64)d2, q = d3;
            if (s == q || seen(s) || seen(q)) { J = j; break; }
            mark(s); mark(q);
        }
        /* ---- K ---- */
        memset(bm, 0, words * 8);
        /* long division in base-m limbs: r = (a1, a0) resp. (c2, c1, c0); r b = r m + r */
        u64 a1 = (u64)(x2 / m), a0 = (u64)(x2 % m), c2 = (u64)(X / m2), c1 = (u64)((X % m2) / m), c0 = (u64)(X % m);
        u64 S[8], C[8];
        for (int i = 0; i < 8; i++) { S[i] = sqdig(&a1, &a0, m); }
        for (int i = 0; i < 8; i++) { C[i] = cudig(&c2, &c1, &c0, m); }
        int z2 = 0, z3 = 0;
        while (z2 < 8 && S[z2] == 0) z2++;
        while (z3 < 8 && C[z3] == 0) z3++;
        u64 K; int dup = 0;
        for (int i = z2; i <= 4 && !dup; i++) { if (seen(S[i])) dup = 1; else mark(S[i]); }
        for (int i = z3; i <= 3 && !dup; i++) { if (seen(C[i])) dup = 1; else mark(C[i]); }
        if (dup) K = 7;
        else {
            K = 8;
            for (u64 u = 9; u <= L - 1; u++) {
                u64 is = u - 4, ic = u - 5;       /* new forced indices */
                u64 ds = is < 8 ? S[is] : sqdig(&a1, &a0, m);
                u64 dc = ic < 8 ? C[ic] : cudig(&c2, &c1, &c0, m);
                if (seen(ds)) break; mark(ds);
                if (seen(dc)) break; mark(dc);
                K = u;
            }
        }
        printf("E %lu %lu %ld %lu %lu %lu %.6f %.6f %s z2=%d z3=%d\n", M, xp, t, J, K, U, (double)J / m, (double)K / m,
               (J <= U - 1 && K <= U - 1) ? "ok" : "VIOLATION", z2, z3);
        fflush(stdout);
    }
    return 0;
}
