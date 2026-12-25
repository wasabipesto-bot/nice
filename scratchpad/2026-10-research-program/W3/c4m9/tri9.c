/* tri9.c (C4-M9; tri8.c of C4-M8 plus, for triples NOT in one fibre, the |Y| histogram and the columns of the largest): per-triple data at any (b, s, e): for every triple x1 < x2 < x3 of valid prefixes with x3 - x1 <= Dcap,
   Y(triple) = {y < B : w(x1, y) = w(x2, y) = w(x3, y)}, D = max(x2 - x1, x3 - x2).
   Usage: tri8 b s e Dcap KMAX
   Definitions as en5.c / en8.c: B = b^s, U = b^(s+e), N = B U, valid x in [U/b, U), w(x, y) = floor(n^3/N) mod B, n = xB + y.
   Output: for k = 1 .. KMAX: the smallest D of a triple with |Y(triple)| >= k, separately for triples inside one fibre of
   x -> x^3 mod b ("F") and the others ("notF"), with one example; the largest |Y(triple)| of a notF triple; the largest
   |Y(triple)| * b^(2/3) / D over F triples (and over all). Exact (direct windows, 128-bit). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]), e = atoi(argv[3]); u64 Dcap = atoll(argv[4]); int KMAX = atoi(argv[5]);
    u64 B = 1, U = 1; for (int i = 0; i < s; i++) B *= b; for (int i = 0; i < s + e; i++) U *= b;
    u64 N = B * U, PW = N * B, X0 = U / b, NX = U - X0;
    uint32_t *W = malloc(sizeof(uint32_t) * NX * B);
    for (u64 xi = 0; xi < NX; xi++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(xi + X0) * B + y; u128 c3 = (n * n % PW) * n % PW; W[xi * B + y] = (uint32_t)(c3 / N); }
    u64 *fib = malloc(8 * NX); for (u64 xi = 0; xi < NX; xi++) { u64 x = xi + X0; fib[xi] = (u64)(((u128)x * x % b) * x % b); }
    u64 *dF = malloc(8 * (KMAX + 1)), *dN = malloc(8 * (KMAX + 1)), exF[64][3], exN[64][3];
    for (int k = 0; k <= KMAX; k++) { dF[k] = UINT64_MAX; dN[k] = UINT64_MAX; }
    u64 maxYN = 0, exYN[3] = {0, 0, 0}, ntri = 0; double maxrF = 0, maxrA = 0; u64 exrF[4] = {0};
    double b23 = pow((double)b, 2.0 / 3.0);
    u64 *L = malloc(8 * B); long histN[8] = {0}; u64 yl[16], nyl = 0;
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i < Dcap; j++) {
        u64 nl = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y]) L[nl++] = y;
        if (nl == 0) continue;
        for (u64 k3 = j + 1; k3 < NX && k3 - i <= Dcap; k3++) {
            u64 ny = 0; for (u64 t = 0; t < nl; t++) if (W[k3 * B + L[t]] == W[i * B + L[t]]) ny++;
            ntri++;
            if (ny == 0) continue;
            u64 D = (j - i > k3 - j) ? j - i : k3 - j;
            int F = (fib[i] == fib[j] && fib[j] == fib[k3]);
            int kk = ny > (u64)KMAX ? KMAX : (int)ny;
            for (int k = 1; k <= kk; k++) {
                if (F) { if (D < dF[k]) { dF[k] = D; exF[k][0] = i + X0; exF[k][1] = j + X0; exF[k][2] = k3 + X0; } }
                else { if (D < dN[k]) { dN[k] = D; exN[k][0] = i + X0; exN[k][1] = j + X0; exN[k][2] = k3 + X0; } }
            }
            if (!F) { histN[ny > 7 ? 7 : ny]++; }
            if (!F && ny > maxYN) { maxYN = ny; exYN[0] = i + X0; exYN[1] = j + X0; exYN[2] = k3 + X0; nyl = 0; for (u64 t = 0; t < nl; t++) if (W[k3 * B + L[t]] == W[i * B + L[t]] && nyl < 16) yl[nyl++] = L[t]; }
            if (ny >= 2) { double r = ny * b23 / D; if (r > maxrA) maxrA = r; if (F && r > maxrF) { maxrF = r; exrF[0] = i + X0; exrF[1] = j + X0; exrF[2] = k3 + X0; exrF[3] = ny; } }
        }
    }
    printf("b=%llu s=%d e=%d Dcap=%llu triples %llu\n", (unsigned long long)b, s, e, (unsigned long long)Dcap, (unsigned long long)ntri);
    printf("  largest |Y| of a triple NOT in one fibre: %llu (%llu %llu %llu)\n", (unsigned long long)maxYN, (unsigned long long)exYN[0], (unsigned long long)exYN[1], (unsigned long long)exYN[2]);
    printf("  NOT-one-fibre triples: |Y| histogram 0..6,>=7:"); for (int k = 0; k < 8; k++) printf(" %ld", histN[k]);
    printf("; columns of the largest:"); for (u64 t = 0; t < nyl; t++) printf(" %llu", (unsigned long long)yl[t]);
    if (maxYN) printf("; fibres %llu %llu %llu\n", (unsigned long long)fib[exYN[0] - X0], (unsigned long long)fib[exYN[1] - X0], (unsigned long long)fib[exYN[2] - X0]); else printf("\n");
    printf("  largest |Y|*b^(2/3)/D with |Y|>=2: one fibre %.3f (%llu %llu %llu, |Y|=%llu), all %.3f\n", maxrF, (unsigned long long)exrF[0], (unsigned long long)exrF[1], (unsigned long long)exrF[2], (unsigned long long)exrF[3], maxrA);
    for (int k = 1; k <= KMAX; k++) {
        printf("  k=%d: Dmin F %s", k, dF[k] == UINT64_MAX ? "-" : "");
        if (dF[k] != UINT64_MAX) printf("%llu (%llu %llu %llu) D/(k b^(2/3))=%.3f", (unsigned long long)dF[k], (unsigned long long)exF[k][0], (unsigned long long)exF[k][1], (unsigned long long)exF[k][2], dF[k] / (k * b23));
        printf(" | notF %s", dN[k] == UINT64_MAX ? "-" : "");
        if (dN[k] != UINT64_MAX) printf("%llu (%llu %llu %llu)", (unsigned long long)dN[k], (unsigned long long)exN[k][0], (unsigned long long)exN[k][1], (unsigned long long)exN[k][2]);
        printf("\n");
    }
    return 0;
}
