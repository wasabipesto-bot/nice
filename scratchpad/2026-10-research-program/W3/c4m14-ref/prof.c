/* prof.c (referee of W3/C4-M14.md; my own program from the pinned definition, e = 1, any b: B = b^s, N = bB^2,
 * valid x in [B, bB), w(x, y) = floor(n^3/N) mod B, n = xB + y; exact).
 * Usage: prof b s
 * Enumerates every closed set of prefixes X (|X| >= 2) with its full column set Y(X) (|Y| >= 1), each exactly once, by
 * close-by-one over columns: a node (X, A = Y(X), last column c); for each column y > c not in A, X is split by its window
 * at y; each part X' with |X'| >= 2 gets A' = Y(X') (all columns where X' agrees); the child is kept iff A' contains no column
 * < y that A lacks (canonicity), so each closed set is generated once (from its least column not in the parent's A).
 * m1(r) = the largest |X| over closed X with |Y(X)| >= r; m(r) the same over X meeting >= 2 fibres (x^3 mod b not all equal).
 * By closure these are the largest X of any (W*) rectangle with |Y| >= r (X lies in the closure of X with Y(closure) >= Y).
 * Reported for r = 2, 3, 4, 5, 6, 8; the number of closed sets; the largest m(r) r / (B b^(1/3)) and m1(r) r / (B b^(1/3)). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef uint32_t u32;
static u64 b, s, B, N, nx; static u32 *W; static u32 *kap; static long closed = 0; static long m[4096], m1[4096]; static long maxY = 0;
static u32 *tmpk; static int cmpx(const void *a, const void *c) { u32 p = tmpk[*(const u32 *)a], q = tmpk[*(const u32 *)c]; return p < q ? -1 : (p > q ? 1 : (*(const u32 *)a < *(const u32 *)c ? -1 : 1)); }
static void agree(const u32 *X, long n, char *A) { for (u64 y = 0; y < B; y++) { u32 w0 = W[X[0] * B + y]; char ok = 1; for (long i = 1; i < n; i++) if (W[X[i] * B + y] != w0) { ok = 0; break; } A[y] = ok; } }
static void node(u32 *X, long n, char *A, long c) {
    /* record */
    long ny = 0; for (u64 y = 0; y < B; y++) ny += A[y];
    if (ny >= 1) { closed++; int two = 0; for (long i = 1; i < n; i++) if (kap[X[i]] != kap[X[0]]) { two = 1; break; }
        if (ny > maxY) maxY = ny; long lim = ny < 4095 ? ny : 4095; for (long r = 1; r <= lim; r++) { if (n > m1[r]) m1[r] = n; if (two && n > m[r]) m[r] = n; } }
    char *A2 = malloc(B); u32 *ord = malloc(sizeof(u32) * n);
    for (u64 y = c + 1; y < B; y++) { if (A[y]) continue;
        for (long i = 0; i < n; i++) ord[i] = X[i]; tmpk = W + 0; /* sort by window at y */
        { static u32 *key = NULL; static long kcap = 0; (void)kcap; (void)key; }
        /* simple sort by key W[x*B+y] */
        for (long i = 1; i < n; i++) { u32 v = ord[i], kv = W[v * B + y]; long j = i - 1; while (j >= 0 && W[ord[j] * B + y] > kv) { ord[j + 1] = ord[j]; j--; } ord[j + 1] = v; }
        for (long a = 0; a < n;) { long e = a; while (e < n && W[ord[e] * B + y] == W[ord[a] * B + y]) e++;
            if (e - a >= 2) { u32 *X2 = malloc(sizeof(u32) * (e - a)); memcpy(X2, ord + a, sizeof(u32) * (e - a));
                agree(X2, e - a, A2); int canon = 1; for (u64 z = 0; z < y; z++) if (A2[z] && !A[z]) { canon = 0; break; }
                if (canon) { char *A3 = malloc(B); memcpy(A3, A2, B); node(X2, e - a, A3, y); free(A3); }
                free(X2); }
            a = e; } }
    free(A2); free(ord);
}
int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); B = 1; for (u64 i = 0; i < s; i++) B *= b; N = b * B * B; nx = b * B - B;
    W = malloc(sizeof(u32) * nx * B); kap = malloc(sizeof(u32) * nx);
    for (u64 i = 0; i < nx; i++) { u64 x = B + i; kap[i] = (u32)((u128)x * x % b * x % b); for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[i * B + y] = (u32)(n * n * n / N % B); } }
    /* root: X = all prefixes; its A (columns where all prefixes agree) */
    u32 *X = malloc(sizeof(u32) * nx); for (u64 i = 0; i < nx; i++) X[i] = i; char *A = malloc(B); agree(X, nx, A);
    /* the root itself is counted only if |A| >= 1; children from every column not in A (c = -1) */
    { long ny = 0; for (u64 y = 0; y < B; y++) ny += A[y]; if (ny >= 1) { closed++; } }
    /* children of the root: as in node() with c = -1, but the root's own record is done above */
    { char *A2 = malloc(B); u32 *ord = malloc(sizeof(u32) * nx);
      for (u64 y = 0; y < B; y++) { if (A[y]) continue;
        for (u64 i = 0; i < nx; i++) ord[i] = i; tmpk = malloc(sizeof(u32) * nx); for (u64 i = 0; i < nx; i++) tmpk[i] = W[i * B + y]; qsort(ord, nx, sizeof(u32), cmpx); free(tmpk);
        for (u64 a = 0; a < nx;) { u64 e = a; while (e < nx && W[ord[e] * B + y] == W[ord[a] * B + y]) e++;
            if (e - a >= 2) { u32 *X2 = malloc(sizeof(u32) * (e - a)); memcpy(X2, ord + a, sizeof(u32) * (e - a)); agree(X2, e - a, A2);
                int canon = 1; for (u64 z = 0; z < y; z++) if (A2[z] && !A[z]) { canon = 0; break; }
                if (canon) { char *A3 = malloc(B); memcpy(A3, A2, B); node(X2, e - a, A3, y); free(A3); } free(X2); }
            a = e; } } }
    double sc = (double)B * cbrt((double)b); double bm = 0, bm1 = 0; long rm = 0, rm1 = 0;
    for (long r = 2; r <= maxY && r < 4096; r++) { if (m[r] * r / sc > bm) { bm = m[r] * r / sc; rm = r; } if (m1[r] * r / sc > bm1) { bm1 = m1[r] * r / sc; rm1 = r; } }
    long lastr = 0; for (long r = 2; r <= maxY && r < 4096; r++) if (m[r] >= 2) lastr = r;
    printf("PROF b=%lu s=%lu: closed sets (|X| >= 2, |Y| >= 1) %ld; m(2..6,8) = %ld %ld %ld %ld %ld %ld; largest r with m(r) >= 2: %ld; max m(r) r/(B b^(1/3)) %.4f (r = %ld); m1(2,3,4,6) = %ld %ld %ld %ld; max m1(r) r/(B b^(1/3)) %.4f (r = %ld)\n",
           (unsigned long)b, (unsigned long)s, closed, m[2], m[3], m[4], m[5], m[6], m[8], lastr, bm, rm, m1[2], m1[3], m1[4], m1[6], bm1, rm1);
    return 0;
}
