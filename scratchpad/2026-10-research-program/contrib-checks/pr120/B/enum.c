/* PR 120 referee B: exhaustive enumeration of the combined-length-b interval.
   Usage: enum b
   For every root n with len_b(n^2)+len_b(n^3) == b (ordinary digits, all positions):
   - per class mod b-1: N, and counts of the balanced events
       H0: #digits in [0, floor(b/2))  == floor(b/2)     (two-part, floor half size)
       H1: #digits in [0, ceil(b/2))   == floor(b/2)     (ceil half size, odd b)
       H2: #digits in [q, q+ceil(b/2)) == floor(b/2), q = floor(b/4)   (an interior interval, ceil size)
       H3: #digits in [q, q+floor(b/2)) == floor(b/2)
       E3: three-part [0,t1),[t1,t2),[t2,b) with t1=floor(b/3), t2=floor(2b/3), counts == sizes
   - digit histograms at interior positions P1 = w2/2 (square), P2 = P1+1 (square), P3 = w3/2 (cube):
       singles at P1, P3 and pairs (P1,P2), (P1,P3), for conditions all/H0/E3, pooled and sieve union.
   Output: plain text. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef unsigned __int128 u128;
static int b;

static int len128(u128 x) { int l = 0; while (x) { x /= (u128)b; l++; } return l; }
static int total_len(uint64_t n) { u128 s = (u128)n * n; return len128(s) + len128(s * n); }

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    b = atoi(argv[1]);
    if (b < 5 || b > 40 || b % 5 == 1) { printf("bad base\n"); return 1; }
    int l = (b + 3) / 5;
    uint64_t lo0 = 1, hi0;
    for (int i = 0; i < l - 1; i++) lo0 *= b;
    hi0 = lo0 * b; /* roots of length l: [lo0, hi0) */
    /* first n with total >= b, first n with total >= b+1 (monotone) */
    uint64_t a = lo0, z = hi0;
    while (a < z) { uint64_t mid = a + (z - a) / 2; if (total_len(mid) >= b) z = mid; else a = mid + 1; }
    uint64_t lo = a;
    a = lo0; z = hi0;
    while (a < z) { uint64_t mid = a + (z - a) / 2; if (total_len(mid) >= b + 1) z = mid; else a = mid + 1; }
    uint64_t hi = a;
    if (lo >= hi) { printf("b %d empty\n", b); return 0; }
    int c = b - 1;
    u128 s0 = (u128)lo * lo;
    int w2 = len128(s0), w3 = len128(s0 * lo);
    {   u128 s1 = (u128)(hi - 1) * (hi - 1);
        if (len128(s1) != w2 || len128(s1 * (hi - 1)) != w3) { printf("word lengths vary\n"); return 1; } }
    int P1 = w2 / 2, P2 = P1 + 1, P3 = w3 / 2;
    int h0 = b / 2, h1 = (b + 1) / 2, q = b / 4;
    int t1 = b / 3, t2 = (2 * b) / 3;
    int m1 = t1, m2 = t2 - t1, m3 = b - t2;
    int target = (b % 2 == 0) ? 0 : (b - 1) / 2;
    char *sieve = calloc(c, 1);
    for (int r = 0; r < c; r++) { long v = (long)r * r % c * ((r + 1) % c) % c; sieve[r] = (v == target); }
    uint64_t *N = calloc(c, 8), *H[4], *E3 = calloc(c, 8);
    for (int i = 0; i < 4; i++) H[i] = calloc(c, 8);
    /* hist[cond][set][...] cond 0 all,1 H0,2 E3; set 0 pooled, 1 sieve */
    size_t sz = (size_t)2 * b + 2 * (size_t)b * b;
    uint64_t *hist = calloc(3 * 2 * sz, 8);
    int lab[64];
    int ltab[64]; /* part index for three-part */
    for (int d = 0; d < b; d++) ltab[d] = d < t1 ? 0 : (d < t2 ? 1 : 2);
    for (uint64_t n = lo; n < hi; n++) {
        uint64_t s = n * n;
        int k = 0;
        while (s) { lab[k++] = (int)(s % (uint64_t)b); s /= (uint64_t)b; }
        /* cube = square * n, digitwise */
        int sq[64]; memcpy(sq, lab, sizeof(int) * w2);
        uint64_t carry = 0; int kk = 0; int cu[64];
        for (int i = 0; i < w2; i++) { uint64_t x = (uint64_t)sq[i] * n + carry; cu[kk++] = (int)(x % (uint64_t)b); carry = x / (uint64_t)b; }
        while (carry) { cu[kk++] = (int)(carry % (uint64_t)b); carry /= (uint64_t)b; }
        /* kk == w3 by construction of the interval */
        int cnt0 = 0, cnt1 = 0, cnt2 = 0, cnt3 = 0, p3[3] = {0, 0, 0};
        for (int i = 0; i < w2; i++) { int d = sq[i]; cnt0 += d < h0; cnt1 += d < h1; cnt2 += (d >= q && d < q + h1); cnt3 += (d >= q && d < q + h0); p3[ltab[d]]++; }
        for (int i = 0; i < kk; i++) { int d = cu[i]; cnt0 += d < h0; cnt1 += d < h1; cnt2 += (d >= q && d < q + h1); cnt3 += (d >= q && d < q + h0); p3[ltab[d]]++; }
        int cl = (int)(n % (uint64_t)c);
        N[cl]++;
        int e0 = cnt0 == h0, e3 = (p3[0] == m1 && p3[1] == m2 && p3[2] == m3);
        H[0][cl] += e0; H[1][cl] += cnt1 == h0; H[2][cl] += cnt2 == h0; H[3][cl] += cnt3 == h0;
        E3[cl] += e3;
        int d1 = sq[P1], d2 = sq[P2], d3 = cu[P3];
        for (int cond = 0; cond < 3; cond++) {
            if (cond == 1 && !e0) continue;
            if (cond == 2 && !e3) continue;
            for (int set = 0; set < 2; set++) {
                if (set == 1 && !sieve[cl]) continue;
                uint64_t *hh = hist + (size_t)(cond * 2 + set) * sz;
                hh[d1]++; hh[b + d3]++;
                hh[2 * b + (size_t)d1 * b + d2]++;
                hh[2 * b + (size_t)b * b + (size_t)d1 * b + d3]++;
            }
        }
    }
    printf("b %d l %d lo %llu hi %llu count %llu w2 %d w3 %d P1 %d P2 %d P3 %d parts3 %d %d %d\n", b, l,
           (unsigned long long)lo, (unsigned long long)hi, (unsigned long long)(hi - lo), w2, w3, P1, P2, P3, m1, m2, m3);
    for (int r = 0; r < c; r++)
        printf("class %d sieve %d N %llu H0 %llu H1 %llu H2 %llu H3 %llu E3 %llu\n", r, sieve[r], (unsigned long long)N[r],
               (unsigned long long)H[0][r], (unsigned long long)H[1][r], (unsigned long long)H[2][r], (unsigned long long)H[3][r],
               (unsigned long long)E3[r]);
    for (int cond = 0; cond < 3; cond++) for (int set = 0; set < 2; set++) {
        uint64_t *hh = hist + (size_t)(cond * 2 + set) * sz;
        printf("hist %d %d", cond, set);
        for (size_t i = 0; i < sz; i++) printf(" %llu", (unsigned long long)hh[i]);
        printf("\n");
    }
    return 0;
}
