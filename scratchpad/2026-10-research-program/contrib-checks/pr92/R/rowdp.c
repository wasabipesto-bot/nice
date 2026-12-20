/* Maximum of sum x_j over a set S of integer positions j with jmin <= |j| <= J,
   such that any two elements of S differ by >= d and any three elements
   p<q<z of S have z-p >= e.  Weights are nonnegative int64 (upper bounds,
   fixed point), so the result is an exact integer maximum.
   stdin: J, then x[1..J], then lines "jmin d e"; stdout: one integer per line.
   DP over the last two chosen positions; for a chain, the triple condition
   only needs checking on consecutive triples. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef long long ll;
#define MAXP 600
static ll f[MAXP][MAXP];   /* f[a][b]: best chain whose last two are a<b */
static ll G[MAXP][MAXP];   /* G[a][c] = max_{c' <= c} f[c'][a], c<a; -1 if none */
/* last index c with pos[c] <= v, or -1 (pos sorted increasing) */
static int lastle(const int *pos, int n, int v) {
    int lo = -1, hi = n;            /* invariant: pos[lo] <= v < pos[hi] */
    while (hi - lo > 1) { int mid = (lo + hi) / 2; if (pos[mid] <= v) lo = mid; else hi = mid; }
    return lo;
}

int main(void) {
    int J; if (scanf("%d", &J) != 1) return 1;
    ll *x = calloc(J + 1, sizeof(ll));
    for (int j = 1; j <= J; j++) if (scanf("%lld", &x[j]) != 1) return 1;
    int jmin, d, e;
    int pos[MAXP]; ll wt[MAXP];
    while (scanf("%d %d %d", &jmin, &d, &e) == 3) {
        int n = 0;
        if (jmin <= J) {
            for (int j = -J; j <= -jmin; j++) { pos[n] = j; wt[n] = x[-j]; n++; }
            for (int j = jmin; j <= J; j++) { pos[n] = j; wt[n] = x[j]; n++; }
        }
        ll best = 0;
        for (int b = 0; b < n; b++) if (wt[b] > best) best = wt[b];
        /* last index with pos <= v : helper by linear scan pointer is fine (n small) */
        for (int b = 0; b < n; b++) {
            for (int a = 0; a < b; a++) {
                if (pos[b] - pos[a] < d) { f[a][b] = -1; continue; }
                /* predecessor c < a with pos[a]-pos[c] >= d and pos[b]-pos[c] >= e */
                int l1 = lastle(pos, n, pos[a] - d), l2 = lastle(pos, n, pos[b] - e);
                int lim = l1 < l2 ? l1 : l2;
                ll v = wt[a];
                if (lim >= 0 && G[a][lim] > v) v = G[a][lim];
                f[a][b] = v + wt[b];
                if (f[a][b] > best) best = f[a][b];
            }
            /* now all f[c][b] (c<b) known: build prefix maxima G[b][.] */
            ll m = -1;
            for (int c = 0; c < b; c++) { if (f[c][b] > m) m = f[c][b]; G[b][c] = m; }
        }
        printf("%lld\n", best);
    }
    return 0;
}
