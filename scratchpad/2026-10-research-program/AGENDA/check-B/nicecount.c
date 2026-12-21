// nicecount.c: direct count over I_b = {n : len_b(n^2) + len_b(n^3) = b} (Stoyell's lengthRoots b 2 3, range
// n < b^((b-2)/5+1)) of (a) nice n, (b) n whose low L digits of n^2 and of n^3 are 2L distinct values (L = (b+3)/5),
// (c) |I_b| and the min/max of I_b.  Independent of the tree program.  Needs n^3 < 2^128.
// Usage: nicecount b
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int len(u128 x, int b) { int l = 0; while (x) { x /= b; l++; } return l; }
int main(int argc, char **argv) {
    int b = atoi(argv[1]);
    int L = (b + 3) / 5, rb = (b - 2) / 5 + 1;
    u128 top = 1; for (int i = 0; i < rb; i++) top *= b;
    // I_b is a union of intervals; find it by scanning lengths: monotone in n, so binary search the endpoints of
    // {n : len(n^2)+len(n^3) = b}: f(n) = len(n^2)+len(n^3) is nondecreasing.
    u128 lo = 0, hi = top; // first n with f(n) >= b
    while (lo < hi) { u128 m = lo + (hi - lo) / 2; if (len(m * m, b) + len(m * m * m, b) >= b) hi = m; else lo = m + 1; }
    u128 start = lo; lo = start; hi = top;
    while (lo < hi) { u128 m = lo + (hi - lo) / 2; if (len(m * m, b) + len(m * m * m, b) > b) hi = m; else lo = m + 1; }
    u128 end = lo; // I_b = [start, end) intersected with [0, top)
    unsigned long long N = (unsigned long long)(end - start), nice = 0, lowdist = 0;
    u128 bL = 1; for (int i = 0; i < L; i++) bL *= b;
    for (u128 n = start; n < end; n++) {
        u128 s = n * n, c = s * n;
        uint64_t used = 0; int ok = 1, cnt = 0;
        // low L digits of each
        u128 x = s, y = c; int lowok = 1; uint64_t lu = 0;
        for (int i = 0; i < L; i++) {
            int d = (int)(x % b); x /= b; if (lu >> d & 1) { lowok = 0; break; } lu |= 1ULL << d;
            d = (int)(y % b); y /= b; if (lu >> d & 1) { lowok = 0; break; } lu |= 1ULL << d;
        }
        if (!lowok) continue;
        lowdist++;
        x = s; while (x) { int d = (int)(x % b); x /= b; if (used >> d & 1) { ok = 0; break; } used |= 1ULL << d; cnt++; }
        if (ok) { y = c; while (y) { int d = (int)(y % b); y /= b; if (used >> d & 1) { ok = 0; break; } used |= 1ULL << d; cnt++; } }
        if (ok && cnt == b) { nice++; printf("nice n=%llu\n", (unsigned long long)n); }
    }
    long double ub = b - 2; for (int i = 1; i < L; i++) ub *= (b - 2 * i);
    printf("b=%d L=%d I_b=[%llu,%llu) N_b=%llu b^L=%.0Lf start>=b^(L-1):%d end<=b^L:%d lowdistinct_L=%llu nice=%llu bound=%.0Lf\n", b, L,
           (unsigned long long)start, (unsigned long long)end, N, (long double)bL,
           start * b >= bL, end <= bL, lowdist, nice, ub);
    return 0;
}
