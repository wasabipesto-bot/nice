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

int main(void) {
    u64 M, xp; long t;
    while (scanf("%lu %lu %ld", &M, &xp, &t) == 3) {
        u64 m = 3 * M, b = m + 1, L = (b + 4) / 5, x = 3 * xp, U = (13 * m + 99) / 100;
        UI m2 = (UI)m * m, m3 = m2 * m, x2 = (UI)x * x, X = x2 * x;
        u64 words = (b >> 6) + 2;
        if (words > bmw) { free(bm); bm = malloc(words * 8); bmw = words; }
        /* ---- J ---- */
        memset(bm, 0, words * 8);
        I Rs = (I)x2, Rc = -(I)X, B = (I)b, c3 = (I)b * b - 3 * (I)b + 3;
        u64 J = L - 1;
        for (u64 j = 0; j + 1 <= L - 1; j++) {
            I d2, rr;
            I q2 = fdiv(Rs, B, &d2); Rs = q2 - d2 * (B - 2);
            I q3 = fdiv(Rc, B, &rr); I d3 = rr ? B - rr : 0; Rc = q3 + (rr != 0) - d3 * c3;
            u64 s = (u64)d2, q = (u64)d3;
            if (s == q || seen(s) || seen(q)) { J = j; break; }
            mark(s); mark(q);
        }
        /* ---- K ---- */
        memset(bm, 0, words * 8);
        UI r2 = x2, r3 = X;
        u64 S[8], C[8];
        for (int i = 0; i < 8; i++) S[i] = ldig(&r2, m2, b);
        for (int i = 0; i < 8; i++) C[i] = ldig(&r3, m3, b);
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
                u64 ds = is < 8 ? S[is] : ldig(&r2, m2, b);
                u64 dc = ic < 8 ? C[ic] : ldig(&r3, m3, b);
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
