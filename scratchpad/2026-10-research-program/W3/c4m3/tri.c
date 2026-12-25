/* tri.c (C4-M3): Lemma T by direct windows: for EVERY triple x1 < x2 < x3 of valid prefixes with x3 - x1 <= Smax
   (e = 0, B = b^s), |Y(triple)| (all y < B with three equal windows) <= C0 * D, D = max gap; C0 = 20.41 (p = 2),
   9.24 (p = 3), 8.41 (p >= 5).  Mutant: |Y(triple)| <= p^floor((t+m)/2) (the carry-free part alone), m = v_p(h),
   h = gcd of the gaps, t = v_p(3).  Usage: tri b s p Smax */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]); u64 p = atoi(argv[3]); u64 Smax = atoi(argv[4]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 X0 = B / b, NX = B - X0;
    double C0 = p == 2 ? 20.41 : p == 3 ? 9.24 : 8.41;
    u128 M3 = (u128)B * B * B; u64 *W = malloc(sizeof(u64) * NX * B);
    for (u64 i = 0; i < NX; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(X0 + i) * B + y; W[i * B + y] = (u64)(((n * n % M3) * n % M3) / ((u128)B * B)); }
    long tri = 0, fail = 0, mut = 0; double mx = 0;
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i < Smax; j++) for (u64 k = j + 1; k < NX && k - i <= Smax; k++) {
        u64 cnt = 0; for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y] && W[j * B + y] == W[k * B + y]) cnt++;
        u64 g1 = j - i, g2 = k - j, D = g1 > g2 ? g1 : g2, h = gcdu(g1, g2);
        int m = 0; { u64 hh = h; while (hh % p == 0) { hh /= p; m++; } } int t = (p == 3);
        u64 Z = 1; for (int q = 0; q < (t + m) / 2; q++) Z *= p;
        tri++; if (cnt > C0 * D) fail++; if (cnt > Z) mut++; if ((double)cnt / D > mx) mx = (double)cnt / D;
    }
    printf("b=%llu s=%d (p=%llu) span<=%llu: triples %ld, max |Y|/D %.4f, failures of |Y| <= %.2f D: %ld; mutant (carry-free part only) fails %ld\n",
           (unsigned long long)b, s, (unsigned long long)p, (unsigned long long)Smax, tri, mx, C0, fail, mut);
    return 0;
}
