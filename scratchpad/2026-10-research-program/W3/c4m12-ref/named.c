/* named.c (referee of W3/C4-M12.md; my own program from the pinned definition, e = 1, b = p prime: B = p^s, N = pB^2,
 * w(x, y) = floor(n^3/N) mod B with n = xB + y, computed EXACTLY as floor((n^3 mod NB)/N) with a 128-bit mulmod
 * (shift-and-add, no overflow for moduli below 2^126).  Usage: named p s x1 x2 x3
 * Prints the fibres (x^3 mod p), validity (B <= x < pB), and the exact set of common columns y in [0, B) as ranges. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u128 mulmod(u128 a, u128 b, u128 m) { a %= m; b %= m; u128 r = 0; while (b) { if (b & 1) { r += a; if (r >= m) r -= m; } a <<= 1; if (a >= m) a -= m; b >>= 1; } return r; }
int main(int argc, char **argv) {
    u64 p = atol(argv[1]), s = atol(argv[2]); u64 X[3] = {atol(argv[3]), atol(argv[4]), atol(argv[5])};
    u128 B = 1; for (u64 i = 0; i < s; i++) B *= p; u128 N = (u128)p * B * B, NB = N * B;
    printf("named p=%lu s=%lu B=%lu:", (unsigned long)p, (unsigned long)s, (unsigned long)B);
    for (int i = 0; i < 3; i++) printf(" x=%lu (valid %s, x^3 mod p = %lu)", (unsigned long)X[i], (X[i] >= B && X[i] < p * B) ? "yes" : "NO", (unsigned long)((u128)X[i] * X[i] % p * X[i] % p));
    printf("\n  common columns:"); long cnt = 0; long rs = -1, prev = -2;
    for (u64 y = 0; y < (u64)B; y++) { u128 w[3]; for (int i = 0; i < 3; i++) { u128 n = (u128)X[i] * B + y; u128 c = mulmod(mulmod(n, n, NB), n, NB); w[i] = c / N; }
        if (w[0] == w[1] && w[1] == w[2]) { cnt++; if ((long)y != prev + 1) { if (rs >= 0) printf(" [%ld..%ld]", rs, prev); rs = y; } prev = y; } }
    if (rs >= 0) printf(" [%ld..%ld]", rs, prev); printf("\n  number of common columns %ld\n", cnt);
    return 0;
}
