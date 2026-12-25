/* rect8.c (referee of W3/C4-M8.md): every maximal (W*) rectangle (closure of window classes, |X| >= 2, Y = Y(X)) at (b, s, e);
 * fibres of x -> x^3 mod b.  Checks Corollary W0 on maximal rectangles: (0 in Y(X)) iff (X in one fibre); mutant: iff X in one
 * class mod b.  For |Y| >= 2: largest |X||Y| overall; largest meeting >= 2 fibres (all |X|, and |X| >= 3), as ratios to b^s
 * and b^(s+1/3); one-fibre rectangles: Theorem F1 with c = classes of X mod b (C2' constant at prime powers, s >= 2; E1
 * constant otherwise), and the largest in a fibre of non-units (p | kappa at b = p^a) and in a fibre of units.
 * Derived from my rect1.c (referee of W3/C4-M5.md), whose header follows.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static long nx, words; static u64 B;
static u64 *W, *C; static u64 gy;
static int cmpw(const void *a, const void *bb) { long p = *(const long *)a, q = *(const long *)bb; u64 wp = W[p * B + gy], wq = W[q * B + gy]; return wp < wq ? -1 : (wp > wq ? 1 : (p < q ? -1 : 1)); }
static u64 hb(const u64 *v) { u64 h = 1469598103934665603ULL; for (long i = 0; i < words; i++) { h ^= v[i]; h *= 1099511628211ULL; h ^= h >> 31; } return h; }
/* hash set of bitsets */
static u64 **tab; static u64 tcap; static u64 tcount;
static int insert(u64 *v) { u64 h = hb(v); u64 i = h & (tcap - 1); while (tab[i]) { if (!memcmp(tab[i], v, words * 8)) return 0; i = (i + 1) & (tcap - 1); } tab[i] = v; tcount++; return 1; }
static int popc(const u64 *v) { int c = 0; for (long i = 0; i < words; i++) c += __builtin_popcountll(v[i]); return c; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), e = atol(argv[3]);
    int L = 2 * s + e; u64 U = ipow(b, s + e); B = ipow(b, s); u64 BL = ipow(b, L), BLS = ipow(b, L + s);
    u64 x0 = U / b; nx = U - x0; words = (nx + 63) / 64;
    W = malloc(nx * B * 8); C = malloc(nx * B * 8);
    for (long i = 0; i < nx; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(x0 + i) * B + y; u128 c = (n * n % BLS) * n % BLS; C[i * B + y] = (u64)c; W[i * B + y] = (u64)(c / BL); }
    tcap = 1 << 22; tab = calloc(tcap, sizeof(u64 *)); tcount = 0;
    long cap = 1 << 22; if ((long)(2000000000L / (words * 8)) < cap) cap = 2000000000L / (words * 8); /* memory guard: <= 2 GB of bitsets */
    u64 **list = malloc(sizeof(u64 *) * (1 << 22)); long nl = 0;
    /* generators */
    long *ord = malloc(nx * sizeof(long));
    long ngen = 0;
    for (u64 y = 0; y < B; y++) {
        /* group x by window (counting sort over window values is too big: use simple sort) */
        for (long i = 0; i < nx; i++) ord[i] = i;
        /* insertion by window via qsort on keys */
        gy = y; qsort(ord, nx, sizeof(long), cmpw);
        for (long a = 0; a < nx;) { long c = a; while (c < nx && W[ord[c] * B + y] == W[ord[a] * B + y]) c++;
            if (c - a >= 2) { u64 *v = calloc(words, 8); for (long q = a; q < c; q++) v[ord[q] >> 6] |= 1ULL << (ord[q] & 63);
                if (insert(v)) { if (nl == cap) { printf("b=%ld s=%ld e=%ld: closure too large (memory guard)\n", b, s, e); return 1; } list[nl++] = v; ngen++; } else free(v); }
            a = c; }
    }
    long gens = nl;
    /* closure: intersect every list element with every generator */
    u64 *tmp = malloc(words * 8);
    for (long i = 0; i < nl; i++) {
        for (long g = 0; g < gens; g++) {
            int cnt = 0; for (long w = 0; w < words; w++) { tmp[w] = list[i][w] & list[g][w]; cnt += __builtin_popcountll(tmp[w]); }
            if (cnt < 2) continue;
            u64 *v = malloc(words * 8); memcpy(v, tmp, words * 8);
            if (insert(v)) { if (nl == cap) { printf("b=%ld s=%ld e=%ld: closure too large (memory guard)\n", b, s, e); return 1; } list[nl++] = v; } else free(v);
            if (tcount * 2 > tcap) { printf("b=%ld s=%ld e=%ld: hash full\n", b, s, e); return 1; }
        }
    }
    double best = 0; long bX = 0, bY = 0; long fails = 0, mut = 0, nrect = 0; double bestk[5] = {0}; long bx[5] = {0}, by[5] = {0}, bfirst[5] = {0}, bsecond[5] = {0};
    long w0fail = 0, w0mut = 0, f1fail = 0, bestnf = 0; double mf = 0, mf3 = 0, fnu = 0, fu = 0; long mfX = 0, mfY = 0, mfn = 0, mf3X = 0, mf3Y = 0, mf3n = 0, mfx0 = 0, mf3x0 = 0, fnuX = 0, fnuY = 0, fnuc = 0, fuX = 0, fuY = 0, fuc = 0, fnux0 = 0;
    long nmf = 0, nmf2 = 0;
    u64 p0 = 0; { u64 n = b; for (u64 d = 2; d * d <= n; d++) if (n % d == 0) { p0 = d; break; } if (!p0) p0 = n; }
    int pp = 1; { u64 n = b; while (n % p0 == 0) n /= p0; if (n != 1) pp = 0; }
    double rho = p0 == 2 ? 4 : 2, C0 = sqrt(3) + 2 * rho * (double)(p0 * p0) / (p0 * p0 - 1) + rho * (double)p0 / (p0 - 1);
    long *xs = malloc(nx * sizeof(long));
    for (long i = 0; i < nl; i++) {
        long K = 0; for (long w = 0; w < words; w++) { u64 m = list[i][w]; while (m) { xs[K++] = w * 64 + __builtin_ctzll(m); m &= m - 1; } }
        long k = 0;
        for (u64 y = 0; y < B; y++) { int same = 1; for (long q = 1; q < K; q++) if (W[xs[q] * B + y] != W[xs[0] * B + y]) { same = 0; break; } if (same) k++; }
        nrect++;
        int has0 = 1; for (long q = 1; q < K; q++) if (W[xs[q] * B + 0] != W[xs[0] * B + 0]) { has0 = 0; break; }
        int nf = 0, nc = 0; { char *sk = calloc(b, 1), *sc = calloc(b, 1); for (long q = 0; q < K; q++) { u64 x = x0 + xs[q]; long kk = (long)((u128)x * x % b * x % b); long r = (long)(x % b); if (!sk[kk]) { sk[kk] = 1; nf++; } if (!sc[r]) { sc[r] = 1; nc++; } } free(sk); free(sc); }
        if (has0 != (nf == 1)) w0fail++;
        if (has0 != (nc == 1)) w0mut++;
        if (nf >= 2) nmf++;
        if (k < 2) continue;
        double pr = (double)K * k;
        char *seen = calloc(b, 1); int kap = 0; long xm = 0;
        for (long q = 0; q < K; q++) { long r = (long)((x0 + xs[q]) % b); if (!seen[r]) { seen[r] = 1; kap++; } }
        free(seen);
        int kb = kap >= 4 ? 4 : kap;
        double rr = pr / pow((double)b, s + e / 3.0);
        if (rr > bestk[kb]) { bestk[kb] = rr; bx[kb] = K; by[kb] = k; bfirst[kb] = (long)(x0 + xs[0]); bsecond[kb] = K > 1 ? (long)(x0 + xs[1]) : 0; }
        if (rr > best) { best = rr; bX = K; bY = k; bestnf = nf; }
        { double r0 = pr / (double)B;
          if (nf >= 2) { nmf2++; if (r0 > mf) { mf = r0; mfX = K; mfY = k; mfn = nf; mfx0 = (long)(x0 + xs[0]); } if (K >= 3 && r0 > mf3) { mf3 = r0; mf3X = K; mf3Y = k; mf3n = nf; mf3x0 = (long)(x0 + xs[0]); } }
          else { double Cc = (pp && s >= 2) ? (34 + 88.2 * cbrt((double)b)) : 2 * (17 + 4.17 * cbrt((double)b) + 25.5 * sqrt((double)b));
                 if (!(pr < nc * (2.0 * k + Cc * (double)B))) f1fail++;
                 u64 x = x0 + xs[0]; long kk = (long)((u128)x * x % b * x % b);
                 int nonunit = pp ? (kk % (long)p0 == 0) : 0;
                 if (pp && nonunit) { if (rr > fnu) { fnu = rr; fnuX = K; fnuY = k; fnuc = nc; fnux0 = (long)x; } }
                 else if (rr > fu) { fu = rr; fuX = K; fuY = k; fuc = nc; } } }
        (void)xm;
    }
    { double bs3 = pow((double)b, 1.0 / 3);
      printf("FIB b=%ld s=%ld e=%ld: maximal %ld (meeting >= 2 fibres %ld, with |Y| >= 2: %ld); W0 on maximal rectangles failures %ld, mutant 'one class' fails %ld; F1 failures %ld; best overall (|Y|>=2) %.4f b^(s+1/3) in %ld fibre(s); >=2 fibres: %.4f b^s = %.4f b^(s+1/3) (%ld x %ld, %ld fibres, x1=%ld); >=2 fibres and |X|>=3: %.4f b^s = %.4f b^(s+1/3) (%ld x %ld, %ld fibres, x1=%ld); one fibre of non-units (prime power): %.4f b^(s+1/3) (%ld x %ld, %ld classes, x1=%ld); one fibre of units%s: %.4f b^(s+1/3) (%ld x %ld, %ld classes)\n",
             b, s, e, nrect, nmf, nmf2, w0fail, w0mut, f1fail, best, bestnf, mf, mf / bs3, mfX, mfY, mfn, mfx0, mf3, mf3 / bs3, mf3X, mf3Y, mf3n, mf3x0, fnu, fnuX, fnuY, fnuc, fnux0, pp ? "" : " (any fibre, not a prime power)", fu, fuX, fuY, fuc); }
    printf("b=%ld s=%ld e=%ld: maximal rectangles (|X| >= 2) %ld; largest |X||Y|/b^(s+e/3) with |Y| >= 2: %.4f (%ld x %ld); by kappa = 1: %.4f (%ld x %ld), 2: %.4f (%ld x %ld), 3: %.4f (%ld x %ld, x = %ld, %ld, ...), >=4: %.4f (%ld x %ld)\n",
           b, s, e, nrect, best, bX, bY, bestk[1], bx[1], by[1], bestk[2], bx[2], by[2], bestk[3], bx[3], by[3], bfirst[3], bsecond[3], bestk[4], bx[4], by[4]);
    (void)fails; (void)mut; (void)pp; (void)C0; (void)rho;
    return 0;
}
