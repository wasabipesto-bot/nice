/* The pinned b = 24 rectangle of W3/C4-M6.md §1 from the pinned definitions (my own program).
 * b = 24: L = 5, s = 2, e = 1, B = 576, U = 13824.  X = 576 + 18 [0, 736).  Y = every y < B with one window on X;
 * cube classes per column (carry iff > 1); classes of X mod 24, 2, 3; X' = every valid x with the same windows at Y (maximality). */
#include <stdio.h>
#include <stdint.h>
typedef unsigned __int128 u128;
int main(void) {
    long b = 24, B = 576, U = 13824; u128 BL = 1; for (int i = 0; i < 5; i++) BL *= b; u128 BLS = BL * B;
    long X[736]; for (int i = 0; i < 736; i++) X[i] = 576 + 18 * i;
    long Y[576]; int ny = 0;
    for (long y = 0; y < B; y++) {
        long w0 = -1; int ok = 1;
        for (int i = 0; i < 736 && ok; i++) { u128 n = (u128)X[i] * B + y; u128 c = (n * n % BLS) * n % BLS; long w = (long)(c / BL); if (w0 < 0) w0 = w; else if (w != w0) ok = 0; }
        if (ok) Y[ny++] = y;
    }
    printf("|X| = 736, x in [%ld, %ld] (valid range [%ld, %ld)); Y with one window on X: %d suffixes:", X[0], X[735], U / b, U, ny);
    for (int j = 0; j < ny; j++) printf(" %ld", Y[j]); printf("\n");
    for (int j = 0; j < ny; j++) {
        u128 seen[800]; int ns = 0;
        for (int i = 0; i < 736; i++) { u128 n = (u128)X[i] * B + Y[j]; u128 c = (n * n % BLS) * n % BLS; int f = 0; for (int q = 0; q < ns; q++) if (seen[q] == c) { f = 1; break; } if (!f && ns < 800) seen[ns++] = c; }
        printf("  column y = %ld: %d cube classes mod b^(L+s) (carry iff > 1)\n", Y[j], ns);
    }
    int c24[24] = {0}, k24 = 0, k2 = 0, k3 = 0, c2[2] = {0}, c3[3] = {0};
    for (int i = 0; i < 736; i++) { if (!c24[X[i] % 24]++) k24++; if (!c2[X[i] % 2]++) k2++; if (!c3[X[i] % 3]++) k3++; }
    printf("classes of X: mod 24: %d (", k24); for (int r = 0; r < 24; r++) if (c24[r]) printf(" %d", r); printf(" ), mod 2: %d, mod 3: %d\n", k2, k3);
    /* maximality: all valid x with the same windows as X[0] at every y in Y */
    long wref[576]; for (int j = 0; j < ny; j++) { u128 n = (u128)X[0] * B + Y[j]; u128 c = (n * n % BLS) * n % BLS; wref[j] = (long)(c / BL); }
    long cntx = 0; for (long x = U / b; x < U; x++) { int ok = 1; for (int j = 0; j < ny && ok; j++) { u128 n = (u128)x * B + Y[j]; u128 c = (n * n % BLS) * n % BLS; if ((long)(c / BL) != wref[j]) ok = 0; } if (ok) cntx++; }
    printf("valid prefixes with the same windows at Y: %ld (maximal iff 736); ratio 736*%d / 24^(7/3) = %.4f\n", cntx, ny, 736.0 * ny / 1658.94);
    return 0;
}
