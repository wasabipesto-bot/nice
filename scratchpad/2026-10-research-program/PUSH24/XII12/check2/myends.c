/* myends.c -- check2: exact ends J(x), K(x) from the definitions only (no digit lemma, no closed forms).
 * J: b-adic x^2/m^2 = sum x^2 (j+1) b^j and -x^3/m^3 = sum x^3 C(j+2,2) b^j by carry recurrences; step j = 0..L-2
 *    adds (s_j, q_j); J = first j with s_j == q_j or a value seen before; J = L-1 if none.
 * K: long division of x^2/m^2 and x^3/m^3 (digit index 0 = first after the point); z2, z3 leading zeros; at u = 8
 *    the forced digits are S_i (z2 <= i <= 4), C_i (z3 <= i <= 3); each u = 9..L-1 adds S_{u-4}, C_{u-5};
 *    K = the last u without a repeat (7 if a repeat at u = 8).
 * Usage: myends small LO HI   (every prime LO <= M < HI, class by brute force over x')
 *        myends list          (stdin: "M x' t" lines)
 * Output: E M x' t J K U   */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;

static unsigned char *bm; static u64 bmsz;
static void bm_clear(u64 b) { u64 n = b / 8 + 1; if (n > bmsz) { free(bm); bm = malloc(n); bmsz = n; } memset(bm, 0, n); }
static int seen(u64 v) { return (bm[v >> 3] >> (v & 7)) & 1; }
static void mark(u64 v) { bm[v >> 3] |= 1u << (v & 7); }

static u64 Jend(u64 M, u64 x) {
    u64 m = 3 * M, b = m + 1, L = (b + 4) / 5;
    u128 x2 = (u128)x * x, X = x2 * x;
    u128 A = X / b, B = X % b;             /* X = A b + B */
    u128 k2 = 0, k3 = 0;
    bm_clear(b);
    for (u64 j = 0; j + 1 <= L - 1; j++) {
        u128 t = x2 * (j + 1) + k2; u64 s = (u64)(t % b); k2 = t / b;
        u128 C = (u128)(j + 1) * (j + 2) / 2;
        u128 lo = B * C + k3;                /* x^3 C + k3 = A C b + lo */
        u64 q = (u64)(lo % b); k3 = A * C + lo / b;
        if (s == q || seen(s) || seen(q)) return j;
        mark(s); mark(q);
    }
    return L - 1;
}
static u64 Kend(u64 M, u64 x) {
    u64 m = 3 * M, b = m + 1, L = (b + 4) / 5;
    u128 m2 = (u128)m * m, m3 = m2 * m, r2 = (u128)x * x % m2, r3 = (u128)x * x * x % m3;
    u64 S[8], C[8];
    for (int i = 0; i < 8; i++) { r2 *= b; S[i] = (u64)(r2 / m2); r2 %= m2; r3 *= b; C[i] = (u64)(r3 / m3); r3 %= m3; }
    int z2 = 0, z3 = 0; while (z2 < 8 && !S[z2]) z2++; while (z3 < 8 && !C[z3]) z3++;
    if (z2 > 1 || z3 > 2) { fprintf(stderr, "zeros M=%llu x=%llu\n", (unsigned long long)M, (unsigned long long)x); exit(3); }
    bm_clear(b);
    int dup = 0;
    for (int i = z2; i <= 4; i++) { if (seen(S[i])) dup = 1; mark(S[i]); }
    for (int i = z3; i <= 3; i++) { if (seen(C[i])) dup = 1; mark(C[i]); }
    if (dup) return 7;
    /* next square index 5, next cube index 4; buffered digits S[5..7], C[4..7] then continue the division */
    u64 is = 5, ic = 4;
    for (u64 u = 9; u <= L - 1; u++) {
        u64 ds, dc;
        if (is < 8) ds = S[is]; else { r2 *= b; ds = (u64)(r2 / m2); r2 %= m2; }
        is++;
        if (ic < 8) dc = C[ic]; else { r3 *= b; dc = (u64)(r3 / m3); r3 %= m3; }
        ic++;
        if (seen(ds)) return u - 1; mark(ds);
        if (seen(dc)) return u - 1; mark(dc);
    }
    return L - 1;
}
static int isprime(u64 n) { if (n < 2) return 0; for (u64 d = 2; d * d <= n; d++) if (n % d == 0) return 0; return 1; }
static void one(u64 M, u64 xp, int t) {
    u64 m = 3 * M, U = (13 * m + 99) / 100;
    u64 J = Jend(M, 3 * xp), K = Kend(M, 3 * xp);
    printf("E %llu %llu %d %llu %llu %llu\n", (unsigned long long)M, (unsigned long long)xp, t, (unsigned long long)J,
           (unsigned long long)K, (unsigned long long)U);
    fflush(stdout);
}
int main(int argc, char **argv) {
    if (argc >= 4 && !strcmp(argv[1], "small")) {
        u64 lo = strtoull(argv[2], 0, 10), hi = strtoull(argv[3], 0, 10);
        for (u64 M = lo; M < hi; M++) {
            if (M < 5 || !isprime(M)) continue;
            for (u64 xp = 1; xp < M; xp++) {
                u64 c = 3 * xp % M * xp % M * xp % M;
                if (c == 1) one(M, xp, 1); else if (c == M - 1) one(M, xp, -1);
            }
        }
    } else {
        unsigned long long M, xp; int t;
        while (scanf("%llu %llu %d", &M, &xp, &t) == 3) one(M, xp, t);
    }
    return 0;
}
