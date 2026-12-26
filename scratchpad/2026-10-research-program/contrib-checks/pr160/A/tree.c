/* Referee A, PR 160: exact T_d(b) for every d <= maxd by depth-first search.
   T_d = #{v mod b^d : the d low digits of v^2 and of v^3 (zero padded) are 2d distinct values}.
   Digit p of v^2, v^3 depends only on v_0..v_p: convolution sums plus a carry chain.
   At a node of depth d >= 1 the new digit t enters position d only through 2 v_0 t (square) and
   3 v_0^2 t (cube); the rest of the position-d sums is computed once per node.
   usage: tree b maxd   -> prints "d T_d" lines */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

static int b, maxd;
static int v[64];
static uint64_t c2[65], c3[65];       /* carry into position p */
static uint64_t T[65];
static int used[256];

static void dfs(int d) {               /* digits v_0..v_{d-1} fixed, node alive at depth d */
    T[d]++;
    if (d == maxd) return;
    uint64_t base2 = c2[d], base3 = c3[d], m2 = 0, m3 = 0;
    if (d >= 1) {
        for (int i = 1; i < d; i++) base2 += (uint64_t)v[i] * v[d - i];
        for (int i = 0; i < d; i++)
            for (int k = 0; k < d && i + k <= d; k++) {
                int l = d - i - k;
                if (l < d) base3 += (uint64_t)v[i] * v[k] * v[l];
            }
        m2 = 2 * (uint64_t)v[0];
        m3 = 3 * (uint64_t)v[0] * v[0];
    }
    for (int t = 0; t < b; t++) {
        uint64_t a2, a3;
        if (d == 0) { a2 = (uint64_t)t * t; a3 = (uint64_t)t * t * t; }
        else { a2 = base2 + m2 * t; a3 = base3 + m3 * t; }
        int x = (int)(a2 % b), y = (int)(a3 % b);
        if (x == y || used[x] || used[y]) continue;
        v[d] = t;
        c2[d + 1] = a2 / b; c3[d + 1] = a3 / b;
        used[x] = used[y] = 1;
        dfs(d + 1);
        used[x] = used[y] = 0;
    }
}

int main(int argc, char **argv) {
    b = atoi(argv[1]); maxd = atoi(argv[2]);
    if (maxd > 60 || b > 255) return 1;
    dfs(0);
    for (int d = 0; d <= maxd; d++) printf("%d %llu\n", d, (unsigned long long)T[d]);
    fflush(stdout);
    return 0;
}
