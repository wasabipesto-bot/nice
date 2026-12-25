/* lyf.c (C4-M8): test of Lemma LYF (Lemma LY on one fibre, e = 1).  For every triple x1 < x2 < x3 of valid prefixes
   in ONE fibre of x -> x^3 mod b with x3 - x1 <= Dcap, and every y < B with three equal windows: the lifts
   H(x) = (n^3 mod NB - y^3)/B (n = xB + y; Lemma 0 of [M]), z = beta H1 - P H2 + alpha H3 (gaps h alpha, h beta);
   checks B | z, z' = z/B == 3Qy (mod bB), |z'| < P b; and, when G = gcd(3Q, bB) >= bP: z' = 0 and (bB/G) | y.
   Mutant: z' == 3Qy (mod b^2 B).
   Also Lemma 2C (two columns) on EVERY triple (any fibres) with x3 - x1 <= Dcap and every pair y < y' of its common
   suffixes: with D = H_y' - H_y, the sum beta D1 - P D2 + alpha D3 is divisible by B, eps = sum/B == 3 Q (y' - y)
   (mod bB) and |eps| < 2Pb.  Mutant: |eps| < Pb.  Usage: lyf b s Dcap.  B = b^s, U = bB, N = BU, valid x in [B, bB). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]); u64 Dcap = atoll(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, PW = N * B, NX = U - B;
    u64 *W = malloc(8 * NX * B); i128 *H = malloc(sizeof(i128) * NX * B); u64 *kap = malloc(8 * NX);
    for (u64 i = 0; i < NX; i++) { u64 x = B + i; kap[i] = (u64)(((u128)x * x % b) * x % b);
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; u128 Z = (n * n % PW) * n % PW; W[i * B + y] = (u64)(Z / N); H[i * B + y] = ((i128)Z - (i128)y * y * y) / (i128)B; } }
    long cases = 0, fail = 0, failG = 0, mut = 0, nG = 0;
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i < Dcap; j++) { if (kap[j] != kap[i]) continue;
        for (u64 k = j + 1; k < NX && k - i <= Dcap; k++) { if (kap[k] != kap[i]) continue;
            u64 d1 = j - i, d2 = k - j, h = gcdu(d1, d2), al = d1 / h, be = d2 / h, P = al + be; u128 Q = (u128)h * h * al * be * P;
            u64 G = gcdu((u64)((3 * Q) % (u128)U), U);
            for (u64 y = 0; y < B; y++) { if (W[i * B + y] != W[j * B + y] || W[i * B + y] != W[k * B + y]) continue;
                cases++;
                i128 z = (i128)be * H[i * B + y] - (i128)P * H[j * B + y] + (i128)al * H[k * B + y];
                if (z % (i128)B) { fail++; continue; }
                i128 zp = z / (i128)B, r = (zp - (i128)((3 * Q % U) * y % U)) % (i128)U; if (r < 0) r += U;
                if (r != 0 || zp >= (i128)(P * b) || zp <= -(i128)(P * b)) fail++;
                i128 r2 = (zp - (i128)((3 * Q % ((u128)U * b)) * y % ((u128)U * b))) % (i128)(U * b); if (r2 < 0) r2 += U * b; if (r2 != 0) mut++;
                if (G >= b * P) { nG++; if (zp != 0 || y % (U / G)) failG++; }
            } } }
    long c2 = 0, f2 = 0, m2 = 0; u64 *ys = malloc(8 * B);
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i < Dcap; j++) for (u64 k = j + 1; k < NX && k - i <= Dcap; k++) {
        u64 ny = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y] && W[i * B + y] == W[k * B + y]) ys[ny++] = y;
        if (ny < 2) continue;
        u64 d1 = j - i, d2 = k - j, h = gcdu(d1, d2), al = d1 / h, be = d2 / h, P = al + be; u128 Q = (u128)h * h * al * be * P;
        for (u64 a = 0; a < ny; a++) for (u64 c = a + 1; c < ny; c++) { u64 y = ys[a], y2 = ys[c]; c2++;
            i128 z = (i128)be * (H[i * B + y2] - H[i * B + y]) - (i128)P * (H[j * B + y2] - H[j * B + y]) + (i128)al * (H[k * B + y2] - H[k * B + y]);
            if (z % (i128)B) { f2++; continue; }
            i128 ep = z / (i128)B, r = (ep - (i128)((3 * Q % U) * (y2 - y) % U)) % (i128)U; if (r < 0) r += U;
            if (r != 0 || ep >= (i128)(2 * P * b) || ep <= -(i128)(2 * P * b)) f2++;
            if (ep >= (i128)(P * b) || ep <= -(i128)(P * b)) m2++; } }
    printf("2C b=%llu s=%d Dcap=%llu: (triple, pair y<y') cases %ld, failures %ld; mutant (|eps| < Pb) fails %ld\n", (unsigned long long)b, s, (unsigned long long)Dcap, c2, f2, m2);
    printf("LYF b=%llu s=%d Dcap=%llu: (one-fibre triple, y) cases %ld, failures %ld, G>=bP cases %ld failures %ld; mutant (mod b^2 B) fails %ld\n",
           (unsigned long long)b, s, (unsigned long long)Dcap, cases, fail, nG, failG, mut);
    return 0;
}
