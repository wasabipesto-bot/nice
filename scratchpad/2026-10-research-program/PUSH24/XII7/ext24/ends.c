/* ends.c -- independent re-derivation of the two end collisions of XII7 §4 for given (m, x), straight from the
 * [C12] definitions (PUSH24/XII2/PROOF.md §0), by digit-by-digit division; shares no code with gap.py / lib7 / lib5.
 *
 * Low end, window of length E0 = ceil(m/10): digits 0..E0-1 of the b-adic x^2/m^2 and of the b-adic -x^3/m^3
 *   (b-adic division: d = a * q^{-1} mod b, a <- (a - d q) / b).
 * High end, forced window for u = E0: digits z2+1..E0-3 after the point of (x/m)^2 and z3+1..E0-4 of (x/m)^3
 *   (long division: r <- r b, d = r / q, r <- r mod q), z2, z3 = numbers of leading zero digits.
 * For each end it prints the FIRST cube digit (in position order) whose value occurs among the square digits of the
 * window, with one square position carrying that value; -1 -1 -1 if there is none.
 *
 * Input: lines "m x". Output: "m x E0 z2 z3 lowcube lowsq lowdigit highcube highsq highdigit".
 * Build: cc -O2 -o ends ends.c
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef __int128 i128;

static int64_t modinv(int64_t a, int64_t n) {        /* a^{-1} mod n, gcd(a, n) = 1 */
    int64_t t = 0, nt = 1, r = n, nr = ((a % n) + n) % n;
    while (nr) { int64_t q = r / nr, tmp;
        tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; }
    if (r != 1) { fprintf(stderr, "not invertible\n"); exit(2); }
    return t < 0 ? t + n : t;
}

static int64_t badic_digit(i128 *a, i128 q, int64_t b, int64_t qinv) {  /* next b-adic digit of a/q */
    i128 am = *a % b; if (am < 0) am += b;
    int64_t d = (int64_t)((am * qinv) % b);
    i128 t = *a - (i128)d * q;
    if (t % b != 0) { fprintf(stderr, "inexact b-adic step\n"); exit(3); }
    *a = t / b;
    return d;
}

static int64_t long_digit(i128 *r, i128 q, int64_t b) {               /* next digit after the point of r/q */
    i128 t = *r * b; int64_t d = (int64_t)(t / q); *r = t % q; return d;
}

int main(void) {
    int64_t m, x;
    uint32_t *pos = NULL; int64_t cap = 0;
    while (scanf("%ld %ld", &m, &x) == 2) {
        int64_t b = m + 1, E0 = (m + 9) / 10;
        i128 m2 = (i128)m * m, m3 = m2 * m, X2 = (i128)x * x, X3 = X2 * x;
        if (b + 1 > cap) { free(pos); cap = b + 1; pos = malloc(cap * sizeof(uint32_t)); if (!pos) return 4; }
        /* ---- low end */
        memset(pos, 0xff, b * sizeof(uint32_t));
        int64_t inv2 = modinv((int64_t)(m2 % b), b), inv3 = modinv((int64_t)(m3 % b), b);
        i128 a = X2;
        for (int64_t j = 0; j < E0; j++) { int64_t d = badic_digit(&a, m2, b, inv2); if (pos[d] == 0xffffffffu) pos[d] = (uint32_t)j; }
        a = -X3;
        int64_t lc = -1, ls = -1, ld = -1;
        for (int64_t j = 0; j < E0; j++) { int64_t d = badic_digit(&a, m3, b, inv3);
            if (pos[d] != 0xffffffffu) { lc = j; ls = pos[d]; ld = d; break; } }
        /* ---- high end */
        memset(pos, 0xff, b * sizeof(uint32_t));
        i128 r = X2; int64_t z2 = 0, j = 1, d;
        while ((d = long_digit(&r, m2, b)) == 0) { z2++; j++; }
        /* digit j = z2+1 is d */
        for (; j <= E0 - 3; j++) { if (j > z2 + 1) d = long_digit(&r, m2, b); if (pos[d] == 0xffffffffu) pos[d] = (uint32_t)j; }
        r = X3; int64_t z3 = 0; j = 1;
        while ((d = long_digit(&r, m3, b)) == 0) { z3++; j++; }
        int64_t hc = -1, hs = -1, hd = -1;
        for (; j <= E0 - 4; j++) { if (j > z3 + 1) d = long_digit(&r, m3, b);
            if (pos[d] != 0xffffffffu) { hc = j; hs = pos[d]; hd = d; break; } }
        printf("%ld %ld %ld %ld %ld %ld %ld %ld %ld %ld %ld\n", m, x, E0, z2, z3, lc, ls, ld, hc, hs, hd);
        fflush(stdout);
    }
    free(pos);
    return 0;
}
