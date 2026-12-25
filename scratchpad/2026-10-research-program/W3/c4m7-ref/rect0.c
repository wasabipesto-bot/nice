/* rect0.c (referee of W3/C4-M7.md): as z1rect.c, plus Corollary E0 on every maximal (W*) rectangle at e = 0: the largest
 * (|X||Y| - 2|Y|)/b^s and failures of |X||Y| < 2|Y| + 93.4 b^s; mutant |X||Y| < 2|Y| + 0.5 b^s.
 * z1rect.c (referee of W3/C4-M4.md): Corollary Z1' on every maximal (W*) rectangle at e = 0, any base: runs of X with
 * gaps < k/9.2; if no consecutive triple inside a run is very hard (g >= P, g^2 > P B max(gcd(3h, g^2), 1.5h)), the bound
 * |X||Y| < 2k + 18.4 B is checked.  Derived from maxrect.c (referee of W3/C4-M3.md), whose header follows.
 * maxrect.c (referee of W3/C4-M3.md): Theorem MP directly: every maximal (W*) rectangle (closure, |X| >= 2) at e = 0;
 * largest |X||Y| / b^s, check |X||Y| < 2|Y| + 2 C0 b^s (C0 of Theorem KP for b = p^k), mutant |X||Y| <= b^s.
 * Derived from my maxcarry.c (referee of W3/C4-M.md), whose header follows.
 * Usage: maxcarry b s e
 * window w(x, y) = floor(n^3/b^L) mod B, cube c(x, y) = n^3 mod b^(L+s); prefixes [U/b, U), suffixes [0, B).
 * Generators: for every y, every window class of >= 2 prefixes.  Every maximal (W*) rectangle with |X| >= 2 has as X
 * an intersection of generators (X = intersection over y in Y of the class containing X); the closure of the
 * generators under intersection (sets of size >= 2) is enumerated.  For each closed X: Y(X) = {y : w constant on X};
 * a carry = some y in Y(X) with two different cubes on X.  A carry rectangle inside a maximal one keeps a carry only
 * if it keeps the pair, so the largest carry rectangle is found by also trying, for each closed X with a carry in
 * some column, X itself (all of Y(X)): the carry is inherited by X x Y(X) (Y(X) contains that column).  Reported:
 * largest |X||Y| with a carry and |X|, |Y| >= 2, the rectangle, and its ratios to b^(s+e/3) and b^((s+e)/2).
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
    u64 **list = malloc(sizeof(u64 *) * (1 << 22)); long nl = 0, cap = 1 << 22;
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
                if (insert(v)) { list[nl++] = v; ngen++; } else free(v); }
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
            if (insert(v)) { if (nl == cap) { printf("closure too large\n"); return 1; } list[nl++] = v; } else free(v);
            if (tcount * 2 > tcap) { printf("hash full\n"); return 1; }
        }
    }
    double best = 0; long bX = 0, bY = 0; double bestE = -1e300; long eX = 0, eY = 0, fE0 = 0, mE0 = 0; long fails = 0, mut = 0, nrect = 0, z1skip = 0, z1chk = 0, z1fail = 0;
    u64 p0 = 0; { u64 n = b; for (u64 d = 2; d * d <= n; d++) if (n % d == 0) { p0 = d; break; } if (!p0) p0 = n; }
    int pp = 1; { u64 n = b; while (n % p0 == 0) n /= p0; if (n != 1) pp = 0; }
    double rho = p0 == 2 ? 4 : 2, C0 = sqrt(3) + 2 * rho * (double)(p0 * p0) / (p0 * p0 - 1) + rho * (double)p0 / (p0 - 1);
    long *xs = malloc(nx * sizeof(long));
    for (long i = 0; i < nl; i++) {
        long K = 0; for (long w = 0; w < words; w++) { u64 m = list[i][w]; while (m) { xs[K++] = w * 64 + __builtin_ctzll(m); m &= m - 1; } }
        long k = 0;
        for (u64 y = 0; y < B; y++) { int same = 1; for (long q = 1; q < K; q++) if (W[xs[q] * B + y] != W[xs[0] * B + y]) { same = 0; break; } if (same) k++; }
        nrect++;
        double pr = (double)K * k;
        if (pr > best) { best = pr; bX = K; bY = k; }
        { double ex = (pr - 2.0 * k) / (double)B; if (ex > bestE) { bestE = ex; eX = K; eY = k; } if (!(pr < 2.0 * k + 93.4 * B)) fE0++; if (!(pr < 2.0 * k + 0.5 * B)) mE0++; }
        if (pp && !(pr < 2.0 * k + 2 * C0 * B)) fails++;
        { int vh = 0; long st = 0;
          for (long q = 1; q <= K; q++) {
              if (q == K || (double)(xs[q] - xs[q - 1]) >= k / 9.2) {
                  for (long a = st; a + 2 < q; a++) {
                      u64 g1 = xs[a + 1] - xs[a], g2v = xs[a + 2] - xs[a + 1], hh = g1, t2 = g2v; while (t2) { u64 tt = hh % t2; hh = t2; t2 = tt; }
                      u64 al = g1 / hh, be = g2v / hh, P = al + be;
                      unsigned __int128 Q3 = (unsigned __int128)3 * hh * hh * al * be * P;
                      u64 g = (u64)(Q3 % B), gg = B; while (g) { u64 tt = gg % g; gg = g; g = tt; } g = gg;
                      u64 A = 3 * hh, g2m = (u64)((unsigned __int128)g * g % A), aa = A; while (g2m) { u64 tt = aa % g2m; aa = g2m; g2m = tt; } A = aa;
                      double mx = (double)A > 1.5 * hh ? (double)A : 1.5 * hh;
                      if (g >= P && (double)g * g > (double)P * B * mx) vh = 1;
                  }
                  st = q;
              }
          }
          if (vh) z1skip++; else { z1chk++; if (!(pr < 2.0 * k + 18.4 * B)) z1fail++; }
        }
        if (pr > (double)B) mut++;
    }
    printf("E0: b=%ld s=%ld e=%ld: largest (|X||Y| - 2|Y|)/b^s = %.4f (%ld x %ld); failures of |X||Y| < 2|Y| + 93.4 b^s: %ld; mutant 0.5 b^s fails %ld\n", b, s, e, bestE, eX, eY, fE0, mE0);
    printf("b=%ld s=%ld e=%ld: maximal (W*) rectangles with |X| >= 2: %ld; largest %ld x %ld = %.0f, |X||Y|/b^s = %.4f; prime power: %s, C0 = %.2f, Theorem MP failures %ld (bound (2 + 2C0) b^s = %.2f b^s); mutant |X||Y| <= b^s fails %ld | Z1': rectangles meeting its hypothesis %ld, failures %ld; with a close very hard triple %ld\n",
           b, s, e, nrect, bX, bY, best, best / (double)B, pp ? "yes" : "no", C0, fails, 2 + 2 * C0, mut, z1chk, z1fail, z1skip);
    return 0;
}
