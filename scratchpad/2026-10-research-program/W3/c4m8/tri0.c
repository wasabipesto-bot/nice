/* tri0.c (C4-M8): the triples (x, x + d, x + 2d), x = 0 mod m, at e = 1: |Y(triple)| from the windows (exact).
   Usage: tri0 b s d m.   Reports the largest |Y(triple)|, the number of triples with |Y| >= 2 and >= 3, one example,
   and the ratio |Y| b^(2/3) / D (D = d) for the largest.  B = b^s, U = b^(s+1), N = B U, valid x in [B, bB). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 win(u64 x, u64 y, u64 B, u64 N, u64 PW) { u128 n = (u128)x * B + y; return (u64)(((n * n % PW) * n % PW) / N); }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]); u64 d = atoll(argv[3]), m = atoll(argv[4]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, PW = N * B;
    u64 best = 0, bx = 0, n2 = 0, n3 = 0, ntr = 0, by[8] = {0};
    for (u64 x = ((B + m - 1) / m) * m; x + 2 * d < U; x += m) {
        u64 ny = 0, ys[8];
        for (u64 y = 0; y < B; y++) { u64 w = win(x, y, B, N, PW); if (win(x + d, y, B, N, PW) == w && win(x + 2 * d, y, B, N, PW) == w) { if (ny < 8) ys[ny] = y; ny++; } }
        ntr++; if (ny >= 2) n2++; if (ny >= 3) n3++;
        if (ny > best) { best = ny; bx = x; for (int i = 0; i < 8 && i < (int)ny; i++) by[i] = ys[i]; }
    }
    printf("b=%llu s=%d d=%llu m=%llu: triples %llu, |Y|>=2: %llu, |Y|>=3: %llu; largest |Y| = %llu at x = %llu (Y starts", (unsigned long long)b, s,
           (unsigned long long)d, (unsigned long long)m, (unsigned long long)ntr, (unsigned long long)n2, (unsigned long long)n3, (unsigned long long)best, (unsigned long long)bx);
    for (int i = 0; i < 8 && i < (int)best; i++) printf(" %llu", (unsigned long long)by[i]);
    printf("); |Y| b^(2/3)/D = %.3f\n", best * pow((double)b, 2.0 / 3) / d);
    return 0;
}
