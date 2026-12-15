/* brute.c -- plain brute force for conjecture 12 (two-run nice numbers).
 *
 * For every base b in [b_lo, b_hi] and every n whose base-b digits are
 * u copies of a (on top) followed by v copies of c, with u, v >= 1, a != c,
 * a != 0, this program computes n^2 and n^3 exactly (schoolbook arithmetic in
 * base b) and tests the definition of "nice" directly: the digits of n^2 and
 * n^3 together are each of 0..b-1 exactly once.  No filter of any kind.
 *
 * Which lengths L = u + v are enumerated: every L from 2 up to Lmax, where
 * Lmax is the largest L with 5L - 4 <= b ... plus one more (L + 1) as a
 * margin.  Justification (the only fact used): if n has L digits then
 * n >= b^(L-1), so len(n^2) >= 2L-1 and len(n^3) >= 3L-2, total >= 5L-3; a
 * nice n needs total = b, so 5L - 3 <= b.  All L with 5L - 3 <= b + 5 are
 * tried; the length test inside the loop does the rest.
 *
 * Output: one line per base: "b <b> cand <count> nice <k> [list]".
 *   cc -O2 -o brute brute.c
 *   ./brute b_lo b_hi
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

typedef uint64_t u64;

/* x (len lx) * y (len ly) -> r (len lx+ly), all little-endian base-b digits */
static void mul(const u64 *x, int lx, const u64 *y, int ly, u64 *r, u64 b) {
    memset(r, 0, sizeof(u64) * (lx + ly));
    for (int i = 0; i < lx; i++) {
        u64 carry = 0;
        for (int j = 0; j < ly; j++) {
            u64 t = r[i + j] + x[i] * y[j] + carry;
            r[i + j] = t % b;
            carry = t / b;
        }
        int k = i + ly;
        while (carry) { u64 t = r[k] + carry; r[k] = t % b; carry = t / b; k++; }
    }
}

static int trim(const u64 *x, int l) { while (l > 0 && x[l - 1] == 0) l--; return l; }

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: brute b_lo b_hi\n"); return 1; }
    long blo = atol(argv[1]), bhi = atol(argv[2]);
    for (long b = blo; b <= bhi; b++) {
        if (b < 2) continue;
        long cand = 0; int nnice = 0;
        char list[4096]; list[0] = 0;
        int Ltop = (int)((b + 3 + 5) / 5) + 1;
        u64 *n = calloc(Ltop + 1, sizeof(u64));
        u64 *sq = calloc(2 * Ltop + 2, sizeof(u64));
        u64 *cu = calloc(3 * Ltop + 3, sizeof(u64));
        int *cnt = calloc(b, sizeof(int));
        for (int L = 2; L <= Ltop; L++) {
            for (int v = 1; v <= L - 1; v++) {
                int u = L - v;
                for (u64 a = 1; a < (u64)b; a++)
                    for (u64 c = 0; c < (u64)b; c++) {
                        if (c == a) continue;
                        cand++;
                        for (int i = 0; i < v; i++) n[i] = c;
                        for (int i = v; i < L; i++) n[i] = a;
                        mul(n, L, n, L, sq, b);
                        int ls = trim(sq, 2 * L);
                        mul(sq, ls, n, L, cu, b);
                        int lc = trim(cu, ls + L);
                        if (ls + lc != b) continue;
                        memset(cnt, 0, sizeof(int) * b);
                        int ok = 1;
                        for (int i = 0; i < ls && ok; i++) if (++cnt[sq[i]] > 1) ok = 0;
                        for (int i = 0; i < lc && ok; i++) if (++cnt[cu[i]] > 1) ok = 0;
                        if (ok) {
                            nnice++;
                            char t[128];
                            snprintf(t, sizeof t, " [a=%lu u=%d c=%lu v=%d]",
                                     (unsigned long)a, u, (unsigned long)c, v);
                            if (strlen(list) + strlen(t) < sizeof list) strcat(list, t);
                        }
                    }
            }
        }
        printf("b %ld cand %ld nice %d%s\n", b, cand, nnice, list);
        fflush(stdout);
        free(n); free(sq); free(cu); free(cnt);
    }
    return 0;
}
