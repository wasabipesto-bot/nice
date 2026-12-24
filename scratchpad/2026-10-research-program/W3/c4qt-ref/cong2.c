/* cong2.c = cong.c with a fast pair predicate (thresholds per suffix; no mutants), for the large runs.
 * Second referee of W3/C4-QT.md: my own program, from the definition.
 * Usage: cong b s e [rect]
 *   b, s, e: the base and the (pinned or virtual) parameters; L = 2s + e, U = b^(s+e), B = b^s.
 *   Prefixes x in [U/b, U), suffixes y in [0, B).
 * (C) for (x, y): (b^s x + y)^3 = y^3 mod b^(L+s)  <=>  b^(2s+e) | T(x, y) = b^(2s) x^3 + 3 b^s x^2 y + 3 x y^2
 *   (exact identity: n^3 - y^3 = b^s * T). T is evaluated for every pair by finite differences mod b^(2s+e).
 * Part 1 (Theorem C): for every pair, (C) against AND_p [(S)_p or (L)_p] as written in the report (section 1),
 *   "never both", and three mutants: (L) without eta = a s + xi; (L) with modulus p^(a-3xi-1); (L) dropped.
 * Part 2 (rect): the distinct sets S_y = {x : (C)(x, y)} (hashed, deduplicated), every intersection of them
 *   (closure: all maximal rectangles X x Y(X)), with Y(X) = {y : X subset of S_y}. For each: sizes, whether it lies
 *   in a separated family (Lemma T0 test on valuation minima over X and over the nonzero y), the largest ratios
 *   |X||Y| / b^(s+e/3) (both sides >= 2; Y with a nonzero entry, any |X| >= 1), and at every prime where the
 *   family inequalities fail, the structure of Theorem R: equal suffix valuation a s + xi0, prefix valuations xi0
 *   or >= a - 2 xi0, classes W (of c^s x' mod p^k, v(x) = xi0) and V (of y' mod p^k), k = a - 3 xi0, and the
 *   value (|W| + 1)|V| (Theorem R says <= 4; the mutant says <= 3).
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>

typedef unsigned __int128 u128;
typedef uint64_t u64;

static int np; static u64 pr[8]; static int pa[8]; static u64 pc[8]; /* primes, a, cofactor */
static long b, s, e;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static int vp(u64 n, u64 p) { if (n == 0) return 1000; int k = 0; while (n % p == 0) { n /= p; k++; } return k; }

static int S_ok(int i, int xi, int eta) {
    int a = pa[i], t = (pr[i] == 3);
    return 3 * xi >= a * e && 2 * xi + eta + t >= a * (s + e) && xi + 2 * eta + t >= a * (2 * s + e);
}
/* Q(u, v) = u^2 + 3uv + 3v^2 mod m */
static u64 Qmod(u64 u, u64 v, u64 m) { u %= m; v %= m; return (u64)(((u128)u * u + (u128)3 * u * v + (u128)3 * v * v) % m); }
/* mode 0: (L)_p as written; 1: without eta = a s + xi; 2: modulus p^(a-3xi-1) */
static int L_ok(int i, u64 x, u64 y, int xi, int eta, int mode) {
    u64 p = pr[i]; int a = pa[i];
    if (e != 1 || p % 3 != 1 || y == 0 || !(3 * xi < a)) return 0;
    if (mode != 1 && eta != a * s + xi) return 0;
    int k = a - 3 * xi - (mode == 2 ? 1 : 0);
    if (k <= 0) return 1;
    u64 m = ipow(p, k);
    u64 xp = x; for (int j = 0; j < xi; j++) xp /= p;
    u64 yp = y; if (mode == 1) { while (yp % p == 0) yp /= p; } else for (int j = 0; j < eta; j++) yp /= p;
    u64 cs = 1; for (int j = 0; j < s; j++) cs = (u64)(((u128)cs * pc[i]) % m);
    return Qmod((u64)(((u128)cs * (xp % m)) % m), yp % m, m) == 0;
}

/* bitsets */
static long nx, words;
typedef struct { u64 *bits; long cnt; long *ys; long ny, cap; u64 h; } Set;
static Set *sets; static long nsets, capsets;
static u64 hashbits(u64 *w) { u64 h = 1469598103934665603ULL; for (long i = 0; i < words; i++) { h ^= w[i]; h *= 1099511628211ULL; h ^= h >> 29; } return h; }
static long popc(u64 *w) { long c = 0; for (long i = 0; i < words; i++) c += __builtin_popcountll(w[i]); return c; }

int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); e = atol(argv[3]);
    int rect = argc > 4;
    long n = b; np = 0;
    for (u64 p = 2; p * p <= (u64)n; p++) if (n % p == 0) { pr[np] = p; pa[np] = 0; while (n % p == 0) { n /= p; pa[np]++; } np++; }
    if (n > 1) { pr[np] = n; pa[np] = 1; np++; }
    for (int i = 0; i < np; i++) pc[i] = b / ipow(pr[i], pa[i]);
    u64 U = ipow(b, s + e), B = ipow(b, s), M = ipow(b, 2 * s + e), x0 = U / b;
    nx = U - x0; words = (nx + 63) / 64;
    printf("b=%ld s=%ld e=%ld U=%llu B=%llu M=%llu primes:", b, s, e, (unsigned long long)U, (unsigned long long)B, (unsigned long long)M);
    for (int i = 0; i < np; i++) printf(" %llu^%d", (unsigned long long)pr[i], pa[i]);
    printf("\n"); fflush(stdout);
    /* per-x valuations */
    unsigned char *xv = malloc(nx * np);
    for (long i = 0; i < nx; i++) for (int j = 0; j < np; j++) xv[i * np + j] = vp(x0 + i, pr[j]);
    uint32_t *xr = malloc(nx * np * sizeof(uint32_t));
    for (long i = 0; i < nx; i++) for (int j = 0; j < np; j++) { u64 q = x0 + i; for (int k = 0; k < xv[i * np + j]; k++) q /= pr[j]; xr[i * np + j] = (uint32_t)(q % ipow(pr[j], pa[j])); }
    long mism = 0, both = 0, mut1 = 0, mut2 = 0, mut3 = 0, cpairs = 0, lpairs = 0, pairs = 0;
    long fm1[2] = {-1, -1}, fm2[2] = {-1, -1}, fm3[2] = {-1, -1};
    u64 *cur = calloc(words, 8);
    long *degx = calloc(nx, sizeof(long)); double base0 = pow((double)b, s + e / 3.0); double besty1d = 0; long besty1y = -1;
    capsets = 1024; sets = malloc(capsets * sizeof(Set)); nsets = 0;
    for (u64 y = 0; y < B; y++) {
        int ev[8]; for (int j = 0; j < np; j++) ev[j] = vp(y, pr[j]);
        int thr[8], lx[8]; u64 mj[8], csj[8], ypj[8];
        for (int j = 0; j < np; j++) {
            thr[j] = 1000; for (int q = 0; q < 200; q++) if (S_ok(j, q, ev[j])) { thr[j] = q; break; }
            lx[j] = -1; int a = pa[j]; u64 p = pr[j]; int xi = ev[j] - a * (int)s;
            if (e == 1 && p % 3 == 1 && y != 0 && xi >= 0 && 3 * xi < a) {
                lx[j] = xi; mj[j] = ipow(p, a - 3 * xi); csj[j] = 1; for (int q = 0; q < s; q++) csj[j] = csj[j] * (pc[j] % mj[j]) % mj[j];
                u64 yp = y; for (int q = 0; q < ev[j]; q++) yp /= p; ypj[j] = yp % mj[j];
            }
        }
        u64 A = ipow(b, 2 * s) % M, Bc = (u64)(((u128)3 * (ipow(b, s) % M) * y) % M), Cc = (u64)(((u128)3 * y % M * y) % M);
        u128 X = x0;
        u64 T = (u64)(((u128)A * ((X * X % M) * X % M) + (u128)Bc * (X * X % M) + (u128)Cc * X) % M);
        u64 D1 = (u64)(((u128)A * ((3 * X * X + 3 * X + 1) % M) + (u128)Bc * ((2 * X + 1) % M) + Cc) % M);
        u64 D2 = (u64)(((u128)A * ((6 * X + 6) % M) + (u128)2 * Bc) % M);
        u64 D3 = (u64)(((u128)6 * A) % M);
        memset(cur, 0, words * 8);
        long cnt = 0;
        for (long i = 0; i < nx; i++) {
            int C = (T == 0);
            if (C) { cur[i >> 6] |= 1ULL << (i & 63); cnt++; }
            /* Theorem C, pair by pair (fast form of the same predicate) */
            int pred = 1, anyL = 0;
            u64 x = x0 + i;
            for (int j = 0; j < np; j++) {
                int xi = xv[i * np + j];
                int so = xi >= thr[j];
                int lo = 0;
                if (xi == lx[j]) { u64 m = mj[j]; u64 u = csj[j] * (xr[i * np + j] % m) % m; lo = Qmod(u, ypj[j], m) == 0; }
                if (so && lo) both++;
                if (lo) anyL = 1;
                pred &= (so || lo);
            }
            pairs++;
            if (pred != C) { if (mism < 5) printf("MISMATCH x=%llu y=%llu C=%d pred=%d\n", (unsigned long long)x, (unsigned long long)y, C, pred); mism++; }
            if (C) { cpairs++; if (anyL) lpairs++; degx[i]++; }
            T += D1; if (T >= M) T -= M;
            D1 += D2; if (D1 >= M) D1 -= M;
            D2 += D3; if (D2 >= M) D2 -= M;
        }
        if (y > 0 && cnt / base0 > besty1d) { besty1d = cnt / base0; besty1y = y; }
        if (rect && cnt > 0) {
            u64 h = hashbits(cur); long f = -1;
            for (long k = 0; k < nsets; k++) if (sets[k].h == h && memcmp(sets[k].bits, cur, words * 8) == 0) { f = k; break; }
            if (f < 0) {
                if (nsets == capsets) { capsets *= 2; sets = realloc(sets, capsets * sizeof(Set)); }
                Set *S = &sets[nsets++]; S->bits = malloc(words * 8); memcpy(S->bits, cur, words * 8); S->cnt = cnt; S->h = h;
                S->cap = 4; S->ys = malloc(4 * sizeof(long)); S->ny = 0; f = nsets - 1;
                if ((long)nsets * words * 8 > 1000000000L) { printf("too many distinct S_y, stop rect\n"); rect = 0; }
            }
            Set *S = &sets[f]; if (S->ny == S->cap) { S->cap *= 2; S->ys = realloc(S->ys, S->cap * sizeof(long)); } S->ys[S->ny++] = y;
        }
    }
    printf("Theorem C: pairs=%ld (C)-pairs=%ld with an (L)_p=%ld mismatches=%ld both(S)&(L)=%ld\n", pairs, cpairs, lpairs, mism, both);
    printf("mutant (L) without eta=as+xi: %ld mismatches, first x=%ld y=%ld\n", mut1, fm1[0], fm1[1]);
    printf("mutant (L) modulus p^(a-3xi-1): %ld mismatches, first x=%ld y=%ld\n", mut2, fm2[0], fm2[1]);
    { double bx = 0; long bxi = -1; for (long i = 0; i < nx; i++) if (degx[i] / base0 > bx) { bx = degx[i] / base0; bxi = x0 + i; }
      printf("one-entry sides (T' hypothesis): max over nonzero y of |S_y|/b^(s+e/3) = %.4f (y=%ld); max over x of #{y: (C)}/b^(s+e/3) = %.4f (x=%ld)\n", besty1d, besty1y, bx, bxi); }
    printf("mutant (L) dropped: %ld mismatches, first x=%ld y=%ld\n", mut3, fm3[0], fm3[1]);
    fflush(stdout);
    if (!rect) return 0;
    /* closure of intersections */
    printf("distinct nonempty S_y: %ld\n", nsets); fflush(stdout);
    long cl_cap = 1 << 16, ncl = 0; u64 **cl = malloc(cl_cap * sizeof(u64 *)); u64 *clh = malloc(cl_cap * 8);
    for (long k = 0; k < nsets; k++) { cl[ncl] = sets[k].bits; clh[ncl] = sets[k].h; ncl++; }
    /* dedupe is already done for the generators */
    u64 *tmp = malloc(words * 8);
    for (long i = 0; i < ncl; i++) {
        for (long k = 0; k < nsets; k++) {
            int nonempty = 0, same = 1;
            for (long w = 0; w < words; w++) { tmp[w] = cl[i][w] & sets[k].bits[w]; if (tmp[w]) nonempty = 1; if (tmp[w] != cl[i][w]) same = 0; }
            if (!nonempty || same) continue;
            u64 h = hashbits(tmp); int found = 0;
            for (long j = 0; j < ncl; j++) if (clh[j] == h && memcmp(cl[j], tmp, words * 8) == 0) { found = 1; break; }
            if (found) continue;
            if (ncl == cl_cap) { cl_cap *= 2; cl = realloc(cl, cl_cap * sizeof(u64 *)); clh = realloc(clh, cl_cap * 8); }
            cl[ncl] = malloc(words * 8); memcpy(cl[ncl], tmp, words * 8); clh[ncl] = h; ncl++;
            if (ncl > 200000) { printf("closure too large, stop\n"); i = ncl; break; }
        }
    }
    printf("closed sets (maximal rectangles' X sides): %ld\n", ncl); fflush(stdout);
    double base = pow((double)b, s + e / 3.0);
    double best2 = 0, bestnz = 0, bestL2 = 0, bestLnz = 0, bestx1 = 0, besty1 = 0;
    long b2[2] = {0, 0}, bL2[2] = {0, 0}, bnz[2] = {0, 0}, bLnz[2] = {0, 0};
    long nonsep = 0, rfail = 0, rmax = 0, r4 = 0, w2 = 0, xi0pos = 0;
    for (long i = 0; i < ncl; i++) {
        long cx = popc(cl[i]);
        long ny = 0, nnz = 0; int gam[8]; for (int j = 0; j < np; j++) gam[j] = 1000;
        /* Y(X): union of ys of generators containing cl[i] */
        static long *Ylist = NULL; static long Ycap = 0; long yl = 0;
        for (long k = 0; k < nsets; k++) {
            int sub = 1; for (long w = 0; w < words; w++) if (cl[i][w] & ~sets[k].bits[w]) { sub = 0; break; }
            if (!sub) continue;
            for (long t = 0; t < sets[k].ny; t++) {
                long y = sets[k].ys[t]; ny++;
                if (yl == Ycap) { Ycap = Ycap ? 2 * Ycap : 1024; Ylist = realloc(Ylist, Ycap * sizeof(long)); }
                Ylist[yl++] = y;
                if (y) { nnz++; for (int j = 0; j < np; j++) { int v = vp(y, pr[j]); if (v < gam[j]) gam[j] = v; } }
            }
        }
        int alp[8]; for (int j = 0; j < np; j++) alp[j] = 1000;
        for (long w = 0; w < words; w++) { u64 m = cl[i][w]; while (m) { int bt = __builtin_ctzll(m); m &= m - 1; long ix = w * 64 + bt; for (int j = 0; j < np; j++) if (xv[ix * np + j] < alp[j]) alp[j] = xv[ix * np + j]; } }
        int sep = 1;
        for (int j = 0; j < np; j++) if (!S_ok(j, alp[j], gam[j])) {
            sep = 0;
            /* Theorem R structure at prime j */
            u64 p = pr[j]; int a = pa[j];
            int xi0 = 1000; for (long w = 0; w < words; w++) { u64 m = cl[i][w]; while (m) { int bt = __builtin_ctzll(m); m &= m - 1; long ix = w * 64 + bt; if (xv[ix * np + j] < xi0) xi0 = xv[ix * np + j]; } }
            int ok = (e == 1 && p % 3 == 1 && 3 * xi0 < a);
            int k = a - 3 * xi0; u64 m = ok ? ipow(p, k) : 1;
            u64 cs = 1; for (int t = 0; t < s && ok; t++) cs = (u64)(((u128)cs * pc[j]) % m);
            u64 Wc[64]; int nW = 0; u64 Vc[64]; int nV = 0; int zero = 0;
            for (long t = 0; t < yl && ok; t++) { long y = Ylist[t]; if (y == 0 || vp(y, p) != a * s + xi0) { ok = 0; break; } u64 yp = y; for (int q = 0; q < a * s + xi0; q++) yp /= p; yp %= m; int f = 0; for (int q = 0; q < nV; q++) if (Vc[q] == yp) f = 1; if (!f && nV < 64) Vc[nV++] = yp; }
            for (long w = 0; w < words && ok; w++) { u64 mm = cl[i][w]; while (mm) { int bt = __builtin_ctzll(mm); mm &= mm - 1; long ix = w * 64 + bt; int v = xv[ix * np + j];
                if (v == xi0) { u64 xp = x0 + ix; for (int q = 0; q < xi0; q++) xp /= p; u64 c = (u64)(((u128)cs * (xp % m)) % m); int f = 0; for (int q = 0; q < nW; q++) if (Wc[q] == c) f = 1; if (!f && nW < 64) Wc[nW++] = c; }
                else if (v >= a - 2 * xi0) zero = 1; else ok = 0; } }
            if (!ok) { rfail++; printf("Theorem R structure FAILS at closed set %ld prime %llu\n", i, (unsigned long long)p); continue; }
            long val = (nW + 1) * nV; if (val > rmax) rmax = val; if (val == 4) r4++; if (nW == 2) w2++; if (xi0 > 0) xi0pos++;
            if (nW > 2 || nV > 2 || (nV == 2 && nW != 1)) { rfail++; printf("class count FAILS W=%d V=%d\n", nW, nV); }
            (void)zero;
        }
        if (!sep) nonsep++;
        double r = cx * (double)ny / base;
        if (cx >= 2 && ny >= 2 && r > best2) { best2 = r; b2[0] = cx; b2[1] = ny; }
        if (cx >= 2 && ny >= 2 && !sep && r > bestL2) { bestL2 = r; bL2[0] = cx; bL2[1] = ny; }
        if (nnz >= 1 && r > bestnz) { bestnz = r; bnz[0] = cx; bnz[1] = ny; }
        if (nnz >= 1 && !sep && r > bestLnz) { bestLnz = r; bLnz[0] = cx; bLnz[1] = ny; }
        if (cx == 1 && nnz >= 1 && r > bestx1) bestx1 = r;
        if (ny == 1 && nnz == 1 && r > besty1) besty1 = r;
    }
    printf("maximal rectangles: %ld, outside every separated family: %ld\n", ncl, nonsep);
    printf("largest ratio |X||Y|/b^(s+e/3): both>=2: %.4f (%ld x %ld); both>=2 non-separated: %.4f (%ld x %ld)\n", best2, b2[0], b2[1], bestL2, bL2[0], bL2[1]);
    printf("Y with a nonzero entry: %.4f (%ld x %ld); non-separated: %.4f (%ld x %ld); |X|=1 (maximal): %.4f; Y={one nonzero} (maximal): %.4f\n", bestnz, bnz[0], bnz[1], bestLnz, bLnz[0], bLnz[1], bestx1, besty1);
    printf("Theorem R at non-separated primes: failures=%ld, max (|W|+1)|V|=%ld, rectangles with value 4 (mutant <=3 fails)=%ld, with |W|=2: %ld, with xi0>0: %ld\n", rfail, rmax, r4, w2, xi0pos);
    printf("T' bounds: 18.72 exceeded: %s; 8.33 exceeded: %s\n", (bestnz > 18.72 ? "YES" : "no"), (bestnz > 8.3203 ? "YES" : "no"));
    return 0;
}
