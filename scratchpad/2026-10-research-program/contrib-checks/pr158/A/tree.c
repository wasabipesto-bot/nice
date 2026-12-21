/* Referee A, PR 158: exact low-digit tree T_k(b) with survivors split by the
   valuation vector of the root.  Own code.
   usage: tree b K [verify]
   For each depth k = 1..K prints lines  "k <k> v <v_p1> <v_p2> ... n <count>"
   where v_p = min(ord_p(r), k*e_p) over the primes p of b, and "T <k> <T_k>".
   Exact: a node at depth i keeps s = floor(r^2 / b^i), c = floor(r^3 / b^i) as
   unsigned 128-bit integers; a child r' = r + t b^i has
     floor(r'^2 / b^i) = s + 2 r t + t^2 b^i,
     floor(r'^3 / b^i) = c + 3 r^2 t + 3 r t^2 b^i + t^3 b^(2i)        (exact identities)
   and its digit i is that value mod b.  verify=1 recomputes every child's digits
   from r'^2, r'^3 directly (needs b^K small). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;

static int b, K, verify;
static int np, pr[8], ex[8];
static u128 B[64];
static u64 *hist[64];   /* hist[k][class index] */
static int dims[64][8]; /* per k: k*e_p + 1 */
static u64 Tcount[64];

static int ordcap(u128 r, int p, int cap) {
    int v = 0;
    if (r == 0) return cap;
    while (v < cap && r % p == 0) { r /= p; v++; }
    return v;
}

static void record(int k, u128 r) {
    size_t idx = 0;
    for (int j = 0; j < np; j++) {
        int cap = k * ex[j];
        int v = ordcap(r, pr[j], cap);
        idx = idx * (size_t)(cap + 1) + (size_t)v;
    }
    hist[k][idx]++;
    Tcount[k]++;
}

static u128 used;

static void dfs(int i, u128 r, u128 s, u128 c) {
    /* node r at depth i (i >= 1), used labels in 'used' */
    if (i == K) return;
    u128 bi = B[i];
    u128 r2 = r * r;
    for (int t = 0; t < b; t++) {
        u128 tt = (u128)t;
        u128 S = s + 2 * r * tt + tt * tt * bi;
        u128 C = c + 3 * r2 * tt + 3 * r * tt * tt * bi + tt * tt * tt * bi * bi;
        int ds = (int)(S % (u128)b), dc = (int)(C % (u128)b);
        if (verify) {
            u128 rr = r + tt * bi;
            int vs = (int)((rr * rr / bi) % (u128)b);
            int vc = (int)((rr * rr * rr / bi) % (u128)b);
            if (vs != ds || vc != dc) { fprintf(stderr, "MISMATCH b=%d i=%d\n", b, i); exit(2); }
        }
        if (ds == dc) continue;
        if ((used >> ds) & 1) continue;
        if ((used >> dc) & 1) continue;
        u128 rr = r + tt * bi;
        used |= ((u128)1 << ds) | ((u128)1 << dc);
        record(i + 1, rr);
        dfs(i + 1, rr, S / (u128)b, C / (u128)b);
        used &= ~(((u128)1 << ds) | ((u128)1 << dc));
    }
}

int main(int argc, char **argv) {
    if (argc < 3) return 1;
    b = atoi(argv[1]); K = atoi(argv[2]); verify = argc > 3 ? atoi(argv[3]) : 0;
    if (b < 2 || b > 127) return 1;
    int m = b;
    for (int p = 2; p <= m; p++) if (m % p == 0) { pr[np] = p; ex[np] = 0; while (m % p == 0) { m /= p; ex[np]++; } np++; }
    B[0] = 1;
    for (int i = 1; i <= K + 1; i++) B[i] = B[i - 1] * (u128)b;
    /* need r < b^K, r^3 * ... : (b^K)^3 < 2^127 */
    {
        long double lim = 1; for (int i = 0; i < 3 * K; i++) lim *= b;
        if (lim > 1.0e38L) { fprintf(stderr, "too deep\n"); return 1; }
    }
    for (int k = 1; k <= K; k++) {
        size_t n = 1;
        for (int j = 0; j < np; j++) { dims[k][j] = k * ex[j] + 1; n *= (size_t)dims[k][j]; }
        hist[k] = calloc(n, sizeof(u64));
    }
    for (int r0 = 0; r0 < b; r0++) {
        int ds = (r0 * r0) % b, dc = (r0 * r0 * r0) % b;
        if (ds == dc) continue;
        used = ((u128)1 << ds) | ((u128)1 << dc);
        record(1, (u128)r0);
        u128 s = (u128)(r0 * r0 / b), c = (u128)(r0 * r0 * r0 / b);
        dfs(1, (u128)r0, s, c);
    }
    printf("b %d K %d primes", b, K);
    for (int j = 0; j < np; j++) printf(" %d^%d", pr[j], ex[j]);
    printf("\n");
    for (int k = 1; k <= K; k++) {
        printf("T %d %llu\n", k, Tcount[k]);
        size_t n = 1; for (int j = 0; j < np; j++) n *= (size_t)dims[k][j];
        for (size_t idx = 0; idx < n; idx++) {
            if (!hist[k][idx]) continue;
            int v[8]; size_t x = idx;
            for (int j = np - 1; j >= 0; j--) { v[j] = (int)(x % (size_t)dims[k][j]); x /= (size_t)dims[k][j]; }
            printf("k %d v", k);
            for (int j = 0; j < np; j++) printf(" %d", v[j]);
            printf(" n %llu\n", hist[k][idx]);
        }
    }
    fflush(stdout);
    return 0;
}
