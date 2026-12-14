/* C6M: exact count of D_clean = |S0 u C0| from the proved digit formulas (PROOF.md Lemma 2.2),
 * and pre-carry injectivity of the three cube strings, with two bitmaps of p+1 bits.
 * usage: bitmap31 k p h d E J T N M     (values from c6m_lib.params, printed by run31.py)
 * cc -O2 -o bitmap31 bitmap31.c                                   Written 2026-12-14. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
static uint64_t P;
static uint64_t md(i128 x) { i128 r = x % (i128)P; if (r < 0) r += P; return (uint64_t)r; }
static int getb(uint64_t *bm, uint64_t v) { return (bm[v >> 6] >> (v & 63)) & 1; }
static void setb(uint64_t *bm, uint64_t v) { bm[v >> 6] |= (uint64_t)1 << (v & 63); }
/* direct formulas, used to seed and to audit the incremental recurrences */
static uint64_t ydirect(int i, i128 r, i128 h, i128 d, i128 E, i128 J, i128 T, i128 N, i128 M) {
    if (i == 1) return md(3*J + 3*h*h + 3*h*r + r*(r-1)/2);
    if (i == 2) return md(N - 1 + M*r - r*(r-1));
    i128 s = r - E;
    return md(3*d*d - 3*T - 3*d*s + s*(s-1)/2 - 1);
}
int main(int argc, char **argv) {
    if (argc != 10) { fprintf(stderr, "args: k p h d E J T N M\n"); return 2; }
    int k = atoi(argv[1]);
    P = strtoull(argv[2], 0, 10);
    i128 h = strtoll(argv[3], 0, 10), d = strtoll(argv[4], 0, 10), E = strtoll(argv[5], 0, 10);
    i128 J = strtoll(argv[6], 0, 10), T = strtoll(argv[7], 0, 10), N = strtoll(argv[8], 0, 10), M = strtoll(argv[9], 0, 10);
    uint64_t words = (P + 1) / 64 + 2;
    uint64_t *U = calloc(words, 8), *Y = calloc(words, 8);
    if (!U || !Y) { fprintf(stderr, "alloc\n"); return 3; }
    /* square: two strings, r = 0..E-8 (window 7) */
    for (i128 r = 0; r <= E - 8; r++) { setb(U, (uint64_t)(2*h + r)); setb(U, (uint64_t)(2*d + E - r)); }
    uint64_t nS0 = 0; for (uint64_t w = 0; w < words; w++) nS0 += __builtin_popcountll(U[w]);
    uint64_t repeats = 0, audit_bad = 0, nR = (uint64_t)(E - 11);
    for (int i = 1; i <= 3; i++) {
        uint64_t y = ydirect(i, 0, h, d, E, J, T, N, M);
        for (uint64_t r = 0; r < nR; r++) {
            if ((r & 0xFFFFF) == 0 || r == nR - 1)   /* audit every 2^20-th value and the last */
                if (y != ydirect(i, (i128)r, h, d, E, J, T, N, M)) audit_bad++;
            i128 zeta = (i == 1) ? 3*h + (i128)r : (i == 2) ? (i128)P + M - 2*(i128)r : (i128)P + (i128)r - E - 3*d;
            if (getb(Y, y)) repeats++; else setb(Y, y);
            uint64_t dig = y + (((i128)y + zeta >= (i128)P) ? 1 : 0);
            setb(U, dig);
            /* y(r+1) - y(r): top 3h + r ; middle M - 2r ; bottom (r - E) - 3d */
            i128 inc = (i == 1) ? 3*h + (i128)r : (i == 2) ? M - 2*(i128)r : ((i128)r - E) - 3*d;
            y = md((i128)y + inc);
        }
    }
    uint64_t D = 0; for (uint64_t w = 0; w < words; w++) D += __builtin_popcountll(U[w]);
    uint64_t b = P + 1;
    printf("k=%d p=%llu |S0|=%llu cube positions=%llu pre-carry repeats=%llu audit mismatches=%llu\n",
           k, (unsigned long long)P, (unsigned long long)nS0, (unsigned long long)(3*nR),
           (unsigned long long)repeats, (unsigned long long)audit_bad);
    printf("D_clean=%llu  3b/4=%llu  D_clean/b=%.6f  4*D_clean>=3b: %s\n", (unsigned long long)D,
           (unsigned long long)(3*b/4), (double)D/(double)b, (4*D >= 3*b) ? "YES" : "NO");
    free(U); free(Y);
    return 0;
}
