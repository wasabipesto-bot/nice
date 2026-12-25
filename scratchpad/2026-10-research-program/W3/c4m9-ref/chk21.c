/* chk21.c (referee of W3/C4-M9.md): independent check of one rectangle: X = {valid x : w(x, y) = w(x1, y) for y in Y},
 * its fibres, its classes mod b, its full column set Y(X), and |X||Y(X)| / b^s.  Usage: chk21 b s x1 y1 y2 ... */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 b = atol(argv[1]), s = atol(argv[2]), x1 = atol(argv[3]); int ny = argc - 4; u64 ys[16]; for (int i = 0; i < ny; i++) ys[i] = atol(argv[4 + i]);
    u64 B = 1; for (u64 i = 0; i < s; i++) B *= b; u64 U = b * B, N = U * B;
    #define W(x, y) ((u64)(((u128)((x) * B + (y)) * ((x) * B + (y)) * ((x) * B + (y)) / N) % B))
    u64 *X = malloc(sizeof(u64) * U); long nX = 0; char *fk = calloc(b, 1), *fc = calloc(b, 1); int nf = 0, nc = 0;
    for (u64 x = B; x < U; x++) { int ok = 1; for (int i = 0; i < ny; i++) if (W(x, ys[i]) != W(x1, ys[i])) { ok = 0; break; }
        if (ok) { X[nX++] = x; u64 k = (u64)((u128)x * x % b * x % b); if (!fk[k]) { fk[k] = 1; nf++; } if (!fc[x % b]) { fc[x % b] = 1; nc++; } } }
    long yc = 0; for (u64 y = 0; y < B; y++) { int ok = 1; for (long q = 1; q < nX; q++) if (W(X[q], y) != W(X[0], y)) { ok = 0; break; } if (ok) yc++; }
    printf("b=%lu s=%lu x1=%lu: |X| = %ld, fibres %d, classes mod b %d, |Y(X)| = %ld, |X||Y(X)| = %ld = %.4f b^s = %.4f b^(s+1/3); X starts", (unsigned long)b, (unsigned long)s, (unsigned long)x1, nX, nf, nc, yc, nX * yc, nX * yc / (double)B, nX * yc / pow(b, s + 1.0 / 3));
    for (long q = 0; q < nX && q < 8; q++) printf(" %lu", (unsigned long)X[q]); printf(" ... gaps:"); for (long q = 1; q < nX && q < 8; q++) printf(" %lu", (unsigned long)(X[q] - X[q - 1])); printf("\n");
    return 0;
}
