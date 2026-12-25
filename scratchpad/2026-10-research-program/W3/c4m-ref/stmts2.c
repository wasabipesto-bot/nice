/* stmts.c: tests of the [P] statements of W3/C4-M.md on every maximal (W*) rectangle (closure as in maxcarry.c).
 * Original header of maxcarry.c follows.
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
typedef __int128 i128;
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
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

    /* lifts H = (cube - y^3)/B, exact integers (cube < BLS, y^3 < B^3 <= BLS) */
    double base = pow((double)b, (double)s);
    long nrect = 0, cnt[32] = {0}; double g0ratio = 0, g0ratio2 = 0, ltr = 0;
    /* indices: 0 LY fail, 1 LY0 fail, 2 AF fail, 3 G0 fail, 4 G0 mut smaller constant (4), 5 G0 mut g of another triple, 6 G0 mut author's (g dropped),
       7 S0c fail, 8 C0 fail, 9 C0 diff-set fail, 10 LT fail, 11 LT mut (M+1), 12 AB(e any) fail on pairs, 13 LY0 mut gcd(Q,B), 14 triples tested, 15 pairs tested,
       16 LY mut |z'| < (P-1) b^e, 17 rect with K>=3, 18 blocks>=3, 19 S0+ fail, 20 LT classes, 21 C0 carry pairs */
    long *xs = malloc(nx * sizeof(long)); long *ys = malloc(B * sizeof(long));
    u64 be_ = ipow(b, e);
    for (long i = 0; i < nl; i++) {
        long K = 0; for (long w = 0; w < words; w++) { u64 m = list[i][w]; while (m) { xs[K++] = w * 64 + __builtin_ctzll(m); m &= m - 1; } }
        long k = 0;
        for (u64 y = 0; y < B; y++) { int same = 1; for (long q = 1; q < K; q++) if (W[xs[q] * B + y] != W[xs[0] * B + y]) { same = 0; break; } if (same) ys[k++] = y; }
        if (k < 1) continue;
        nrect++;
        #define HH(ix, y) (((i128)C[(ix) * B + (y)] - (i128)(((u128)(y) * (y) * (y)) % BLS)) / (i128)B)
        /* pairs: Lemma AB (any e) with X' = pair; Corollary C0 at e = 0 */
        for (long p = 0; p < K; p++) for (long q = p + 1; q < K; q++) for (long t = 0; t < k; t++) {
            u64 y = ys[t]; long M = xs[q] - xs[p];
            i128 Lam = HH(xs[q], y) - HH(xs[p], y);
            i128 want = ((i128)3 * (M % (long)B) % (i128)B) * ((i128)((u128)y * y % B)) % (i128)B;
            cnt[15]++;
            if ((((Lam - want) % (i128)B) + (i128)B) % (i128)B != 0) cnt[12]++;
            i128 aL = Lam < 0 ? -Lam : Lam; if (!(aL < (i128)U)) cnt[12]++;
            { i128 wantU = ((i128)3 * (M % (long)U) % (i128)U) * ((i128)((u128)y * y % U)) % (i128)U; if (e >= 1 && (((Lam - wantU) % (i128)U) + (i128)U) % (i128)U != 0) cnt[26]++; }
            if (e == 0) { i128 w3 = ((i128)(M % (long)B)) * ((i128)((u128)y * y % B)) % (i128)B; if ((Lam != 0) != (w3 != 0)) cnt[27]++; }
            if (e == 0) { i128 w5 = ((i128)3 * (M % (long)B)) % (i128)B; if ((Lam != 0) != (w5 != 0)) cnt[29]++; if (Lam != want) cnt[30]++; }
            if (e == 0) { i128 w4 = ((i128)3 * (M % (long)B) % (i128)B) * ((i128)(y % B)) % (i128)B; if ((Lam != 0) != (w4 != 0)) cnt[28]++; }
            if (e == 0) { int carry = Lam != 0; int crit = want != 0; if (carry != crit) cnt[8]++; if (carry) cnt[21]++;
                if (!(Lam == want || Lam == want - (i128)B)) cnt[9]++; }
        }
        /* triples: Lemma LY (any e), LY0 and AF (e = 0) -- every triple of X, every y */
        for (long p = 0; p < K; p++) for (long q = p + 1; q < K; q++) for (long r = q + 1; r < K; r++) {
            long g1 = xs[q] - xs[p], g2 = xs[r] - xs[q], h = gcdl(g1, g2), al = g1 / h, bt = g2 / h, P = al + bt;
            i128 Q = (i128)h * h * al * bt * (al + bt); i128 S = (i128)(3 * x0 + xs[p] + xs[q] + xs[r]);
            long g = gcdl((long)((3 * Q) % (i128)B), (long)B), gm = gcdl((long)(Q % (i128)B), (long)B);
            for (long t = 0; t < k; t++) {
                u64 y = ys[t]; cnt[14]++;
                i128 z = (i128)bt * HH(xs[p], y) - (i128)P * HH(xs[q], y) + (i128)al * HH(xs[r], y);
                if (z % (i128)B) { cnt[0]++; continue; }
                i128 zp = z / (i128)B; i128 lim = (i128)P * be_;
                if (!(zp < lim && -zp < lim)) cnt[0]++;
                if (!(zp < lim - (i128)be_ && -zp < lim - (i128)be_)) cnt[16]++;
                i128 rhs = ((i128)B % (i128)U * (Q % (i128)U) % (i128)U * (S % (i128)U) + 3 * (Q % (i128)U) * (i128)y) % (i128)U;
                if (((zp - rhs) % (i128)U) != 0) cnt[0]++;
                if (e == 0 && g >= P && zp != 0) cnt[2]++;
            }
            if (e == 0) { long bound = g * (2 * ((P - 1) / g) + 1); if (k > bound) cnt[1]++; long bm = gm * (2 * ((P - 1) / gm) + 1); if (k > bm) cnt[13]++; }
        }
        if (e == 0 && K >= 3) {
            cnt[17]++;
            /* G0: least consecutive span */
            long wmin = -1, im = -1; long gmin_all = (long)B;
            for (long p = 0; p + 2 < K; p++) { long w = xs[p + 2] - xs[p]; if (wmin < 0 || w < wmin) { wmin = w; im = p; }
                long g1 = xs[p + 1] - xs[p], g2 = xs[p + 2] - xs[p + 1], h = gcdl(g1, g2); i128 Q = (i128)h * h * (g1 / h) * (g2 / h) * ((g1 + g2) / h);
                long gg = gcdl((long)((3 * Q) % (i128)B), (long)B); if (gg < gmin_all) gmin_all = gg; }
            long g1 = xs[im + 1] - xs[im], g2 = xs[im + 2] - xs[im + 1], h = gcdl(g1, g2); i128 Q = (i128)h * h * (g1 / h) * (g2 / h) * ((g1 + g2) / h);
            long g = gcdl((long)((3 * Q) % (i128)B), (long)B);
            if (!(2 * (double)B / (K - 2) > wmin && k <= 2 * (wmin - 1) + g && K * k < 12 * (long)B + K * g)) cnt[3]++;
            if (!(K * k < 4 * (long)B + K * g)) cnt[4]++;
            if (!(k <= 2 * (wmin - 1) + gmin_all)) cnt[5]++;
            if (!(k <= 2 * (wmin - 1))) cnt[6]++;
            if (!(k <= (wmin - 1) + g)) cnt[22]++;
            if (!((double)B / (K - 2) > wmin)) cnt[24]++;
            { double r = (double)k / (2 * (wmin - 1) + g); if (r > g0ratio) g0ratio = r; double r2 = (double)K * k / (12.0 * B + (double)K * g); if (r2 > g0ratio2) g0ratio2 = r2; }
            { long g3 = gcdl((long)(Q % (i128)B), (long)B); if (!(k <= 2 * (wmin - 1) + g3)) cnt[23]++; }
        }
        if (e == 0) {
            /* S0 (c) and S0+: blocks with threshold k/6 */
            long J = 1, sumrest = 0, cur = 1; double plus = 0; long nb3 = 0;
            for (long p = 1; p <= K; p++) {
                if (p == K || 6 * (xs[p] - xs[p - 1]) > k) {
                    sumrest += cur - 1;
                    if (cur >= 3) { nb3++; }
                    if (p < K) { J++; cur = 1; }
                } else cur++;
            }
            cnt[18] += nb3;
            if (!((double)J < 1 + 6 * (double)B / k && K * k < 6 * (long)B + k + k * sumrest)) cnt[7]++;
            if (nb3 == 0 && !(K * (double)k < 17.1 * B)) cnt[19]++;
            (void)plus;
            /* Proposition LT on every (C*)-class with >= 2 prefixes (class = equal cubes in every column of Y) */
            char *done = calloc(K, 1);
            for (long p = 0; p < K; p++) { if (done[p]) continue; long cls[4096]; long nc = 0; cls[nc++] = xs[p]; done[p] = 1;
                for (long q = p + 1; q < K; q++) { if (done[q]) continue; int same = 1; for (long t = 0; t < k; t++) if (C[xs[q] * B + ys[t]] != C[xs[p] * B + ys[t]]) { same = 0; break; }
                    if (same && nc < 4096) { cls[nc++] = xs[q]; done[q] = 1; } }
                if (nc >= 2) { long M = 0; for (long q = 1; q < nc; q++) M = gcdl(M, cls[q] - cls[0]); cnt[20]++;
                    if (!((double)k <= pow(3, 2.0 / 3) * M + 1 + 1e-9)) cnt[10]++;
                    if (!(k <= M + 1)) cnt[11]++; if (!(2 * (k - 1) <= M)) cnt[25]++; { double r = (double)(k - 1) / M; if (r > ltr) ltr = r; } }
            }
            free(done);
        }
    }
    printf("b=%ld s=%ld e=%ld: maximal (W*) rectangles %ld (|X|>=3: %ld; blocks of >=3 prefixes found: %ld); triple-columns %ld, pair-columns %ld\n", b, s, e, nrect, cnt[17], cnt[18], cnt[14], cnt[15]);
    printf("  LY fail %ld (mutant |z'|<(P-1)b^e: %ld) | LY0 fail %ld (mutant gcd(Q,B): %ld) | AF fail %ld | AB fail %ld | C0 fail %ld, diff-set fail %ld (carry pair-columns %ld)\n",
           cnt[0], cnt[16], cnt[1], cnt[13], cnt[2], cnt[12], cnt[8], cnt[9], cnt[21]);
    printf("  G0 fail %ld (mutants: constant 4: %ld; g of the worst consecutive triple: %ld; g dropped: %ld; k <= (w-1)+g: %ld; g := gcd(Q,B): %ld) | S0(c) fail %ld | S0+ (no block) fail %ld | LT classes %ld fail %ld (mutant M+1: %ld)\n",
           cnt[3], cnt[4], cnt[5], cnt[6], cnt[22], cnt[23], cnt[7], cnt[19], cnt[20], cnt[10], cnt[11]);
    printf("  G0 extra: mutant span < B/(K-2): %ld failures; largest k/(2(w-1)+g) %.3f; largest Kk/(12B+Kg) %.4f | LT largest (k-1)/M %.3f, mutant k <= M/2+1: %ld failures | mutants: AB mod U (e>=1) %ld, C0 without the 3 %ld, C0 with y for y^2 %ld, C0 with y dropped %ld, difference = rho only %ld\n", cnt[24], g0ratio, g0ratio2, ltr, cnt[25], cnt[26], cnt[27], cnt[28], cnt[29], cnt[30]);
    (void)base;
    return 0;
}
