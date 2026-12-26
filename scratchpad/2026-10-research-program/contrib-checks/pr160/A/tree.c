/* Referee A, PR 160: exact T_d(b) for every d <= maxd by depth-first search.
   T_d = #{v mod b^d : the d low digits of v^2 and of v^3 (zero padded) are 2d distinct values}.
   Digits of v^2, v^3 at position p depend only on v_0..v_p: convolution sums plus carry chain.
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
    for (int t = 0; t < b; t++) {
        v[d] = t;
        uint64_t s2 = 0, s3 = 0;
        for (int i = 0; i <= d; i++) s2 += (uint64_t)v[i] * v[d - i];
        for (int i = 0; i <= d; i++)
            for (int k = 0; i + k <= d; k++) s3 += (uint64_t)v[i] * v[k] * v[d - i - k];
        uint64_t a2 = s2 + c2[d], a3 = s3 + c3[d];
        int x = (int)(a2 % b), y = (int)(a3 % b);
        if (x == y || used[x] || used[y]) continue;
        c2[d + 1] = a2 / b; c3[d + 1] = a3 / b;
        used[x] = used[y] = 1;
        dfs(d + 1);
        used[x] = used[y] = 0;
    }
}

int main(int argc, char **argv) {
    b = atoi(argv[1]); maxd = atoi(argv[2]);
    if (maxd > 60 || b > 255) return 1;
    c2[0] = c3[0] = 0;
    dfs(0);
    for (int d = 0; d <= maxd; d++) printf("%d %llu\n", d, (unsigned long long)T[d]);
    return 0;
}
