/* lw8.c (referee of W3/C4-M8.md; my own program from the pinned definitions, e = 1: B = b^s, U = bB, N = bB^2, valid x in
 * [B, bB), y in [0, B), n = xB + y, w(x, y) = floor(n^3/N) mod B, H(x, y) = (n^3 mod NB - y^3)/B, kappa(x) = x^3 mod b).
 * Modes:
 *  W b s       Lemma W on every (x, y): w = (kappa b^(s-1) + floor(phi)) mod B, phi = (3x^2yB^2 + 3xy^2B + y^3)/N; Corollary W0:
 *              w(x, 0) = kappa b^(s-1).  Mutant: w = floor(phi) mod B.
 *  F bmax      Lemma FS for every b <= bmax and every kappa < b: number of classes mod b of the fibre against the formula
 *              (product over p^a || b of the cases (i)-(iv)); for prime powers also case (ii)'s "v_p(x) = v and at most 3
 *              classes mod p^(a-2v)".  Mutants: 0-fibre with p^(a - floor(a/3)); every unit fibre at a prime power one class.
 *  L b s cap   Lemma LYF on every triple x1 < x2 < x3 in one fibre with x3 - x1 <= cap and every common y; Lemma 2C on every
 *              triple with x3 - x1 <= cap and every pair y < y' of common columns; the case y = 0 of 2C on one fibre (spread of
 *              D < U and |eps| < Pb).  Mutants: LYF modulo b^2 B; 2C with |eps| < Pb (any columns).
 *  T b s [x]   b = p^a: the 0-fibre triples (x, x + b', x + 2b'), b' = p^ceil(a/3), x = 0 mod b': |Y(triple)| and |Y| b^(2/3)/b'.
 *  S b s       two-column count: for every pair y < y', S2 = the largest number of valid x with 3 delta x (Bx + sigma) mod N
 *              in 2U - 1 cyclically consecutive residues; and, for the maximising pair, the true largest X with both columns.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
static long b, s; static u64 B, U, N, NB, nx;
static u64 *Wt; static i128 *Ht;
static void tables(int withH) {
    B = ipow(b, s); U = b * B; N = U * B; NB = N * B; nx = U - B;
    Wt = malloc(sizeof(u64) * nx * B); if (withH) Ht = malloc(sizeof(i128) * nx * B);
    for (u64 i = 0; i < nx; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; u128 c = n * n % NB * n % NB;
        Wt[i * B + y] = (u64)((n * n * n / N) % B); if (withH) Ht[i * B + y] = ((i128)c - (i128)y * y * y) / (i128)B; }
}
static int cmpu(const void *a, const void *c) { u64 p = *(const u64 *)a, q = *(const u64 *)c; return p < q ? -1 : p > q; }
static long vp(long x, long p) { long v = 0; if (x == 0) return 999; while (x % p == 0) { x /= p; v++; } return v; }
static long mu3(long p, long m) { if (m <= 0) return 1; if (p % 3 == 1) return 3; if (p == 3 && m >= 2) return 3; return 1; }
int main(int argc, char **argv) {
    char mode = argv[1][0];
    if (mode == 'W') {
        b = atol(argv[2]); s = atol(argv[3]); B = ipow(b, s); U = b * B; N = U * B; nx = U - B;
        long fail = 0, w0 = 0, mut = 0, cnt = 0; u64 bs1 = ipow(b, s - 1);
        for (u64 x = B; x < U; x++) for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; u64 w = (u64)((n * n * n / N) % B);
            u64 kap = (u64)((u128)x * x % b * x % b); u128 phi = ((u128)3 * x * x * y * B * B + (u128)3 * x * y * y * B + (u128)y * y * y) / N;
            u64 f = (u64)((kap * bs1 + phi) % B); if (f != w) fail++; if ((u64)(phi % B) != w) mut++;
            if (y == 0 && w != kap * bs1) w0++; cnt++; }
        printf("W b=%ld s=%ld: pairs %ld; Lemma W failures %ld; W0 (w(x,0) = kappa b^(s-1)) failures %ld; mutant without kappa fails %ld\n", b, s, cnt, fail, w0, mut);
        return 0;
    }
    if (mode == 'F') {
        long bmax = atol(argv[2]); long cases = 0, fail = 0, iifail = 0, iicases = 0, m1 = 0, m2 = 0, maxunit = 0, maxunitb = 0;
        long *cnt = malloc(sizeof(long) * (bmax + 1));
        for (b = 2; b <= bmax; b++) {
            for (long k = 0; k < b; k++) cnt[k] = 0;
            for (long x = 0; x < b; x++) cnt[(long)((i128)x * x % b * x % b)]++;
            long pf[20], af[20], nf = 0; { long n = b; for (long p = 2; p * p <= n; p++) if (n % p == 0) { pf[nf] = p; af[nf] = 0; while (n % p == 0) { n /= p; af[nf]++; } nf++; } if (n > 1) { pf[nf] = n; af[nf] = 1; nf++; } }
            for (long k = 0; k < b; k++) {
                long pred = 1, pm1 = 1, pm2 = 1; int empty = 0;
                for (long t = 0; t < nf; t++) { long p = pf[t], a = af[t], pa = (long)ipow(p, a), kp = k % pa;
                    if (kp == 0) { long c3 = (a + 2) / 3; pred *= (long)ipow(p, a - c3); pm1 *= (long)ipow(p, a - a / 3); pm2 *= (long)ipow(p, a - c3); }
                    else { long v = vp(kp, p); if (v % 3) { empty = 1; } else { long v3 = v / 3; long c = mu3(p, a - 3 * v3) * (long)ipow(p, 2 * v3); pred *= c; pm1 *= c; pm2 *= (v3 == 0 ? 1 : c); } } }
                if (cnt[k] == 0) continue; /* empty fibres: the formula counts nonempty ones; (iv) checked below */
                cases++;
                if (empty) { fail++; continue; }
                if (cnt[k] != pred) fail++;
                if (cnt[k] != pm1) m1++;
                if (nf == 1 && cnt[k] != pm2) m2++;
                if (nf == 1 && k % pf[0] != 0 && cnt[k] > maxunit) { maxunit = cnt[k]; maxunitb = b; }
                if (nf == 1 && k != 0 && k % pf[0] == 0) { /* case (ii) */
                    long p = pf[0], a = af[0], v = vp(k, p) / 3; long m = (long)ipow(p, a - 2 * v); char *seen = calloc(m, 1); long nc = 0; iicases++;
                    for (long x = 0; x < b; x++) if ((long)((i128)x * x % b * x % b) == k) { if (vp(x, p) != v) iifail++; if (!seen[x % m]) { seen[x % m] = 1; nc++; } }
                    if (nc > 3) iifail++; free(seen); }
            }
        }
        printf("F b <= %ld: nonempty fibres %ld; Lemma FS count failures %ld (incl. (iv)); case (ii) fibres %ld, failures of v_p(x) = v / <= 3 classes mod p^(a-2v): %ld; largest unit fibre at a prime power %ld classes (b = %ld); mutant 0-fibre p^(a - floor(a/3)) fails %ld; mutant every unit fibre at a prime power one class fails %ld\n",
               bmax, cases, fail, iicases, iifail, maxunit, maxunitb, m1, m2);
        return 0;
    }
    b = atol(argv[2]); s = atol(argv[3]);
    if (mode == 'L') {
        long cap = atol(argv[4]); tables(1);
        long lc = 0, lf = 0, lcol = 0, lcolf = 0, lmut = 0, cc = 0, cf = 0, cmut = 0, c0 = 0, c0f = 0, hspread = 0; char *in = malloc(B);
        for (u64 i = 0; i < nx; i++) for (u64 j = i + 1; j < nx && j - i < (u64)cap; j++) for (u64 k = j + 1; k < nx && k - i <= (u64)cap; k++) {
            long d1 = j - i, d2 = k - j, h = gcdl(d1, d2), al = d1 / h, be = d2 / h, P = al + be; i128 Q = (i128)h * h * al * be * P;
            long ny = 0; for (u64 y = 0; y < B; y++) { in[y] = (Wt[i * B + y] == Wt[j * B + y] && Wt[j * B + y] == Wt[k * B + y]); ny += in[y]; }
            if (ny == 0) continue;
            u64 xi = B + i, xj = B + j, xk = B + k; long ki = (long)((u128)xi * xi % b * xi % b), kj = (long)((u128)xj * xj % b * xj % b), kk = (long)((u128)xk * xk % b * xk % b);
            int onef = (ki == kj && kj == kk);
            long G = (long)gcdl((long)(((i128)3 * Q) % (i128)(b * B)), (long)(b * B)); if (G == 0) G = b * B;
            for (u64 y = 0; y < B; y++) if (in[y]) {
                i128 H1 = Ht[i * B + y], H2 = Ht[j * B + y], H3 = Ht[k * B + y];
                i128 mx = H1 > H2 ? H1 : H2; if (H3 > mx) mx = H3; i128 mn = H1 < H2 ? H1 : H2; if (H3 < mn) mn = H3; if (mx - mn >= (i128)U) hspread++;
                if (onef) { lc++; i128 z = be * H1 - P * H2 + al * H3; int bad = 0;
                    if (z % (i128)B) bad = 1; else { i128 zp = z / B; i128 r = (zp - 3 * Q * (i128)y) % (i128)(b * B); if (r) bad = 1; if (!(zp < (i128)P * b && zp > -(i128)P * b)) bad = 1;
                        i128 r2 = (zp - 3 * Q * (i128)y) % (i128)(b * b * B); if (r2) lmut++;
                        if (G >= b * P) { lcol++; if (zp != 0 || (y % ((b * B) / G))) { lcolf++; bad = 1; } } }
                    if (bad) lf++; }
                for (u64 y2 = y + 1; y2 < B; y2++) if (in[y2]) {
                    i128 D1 = Ht[i * B + y2] - H1, D2 = Ht[j * B + y2] - H2, D3 = Ht[k * B + y2] - H3; cc++;
                    i128 dmx = D1 > D2 ? D1 : D2; if (D3 > dmx) dmx = D3; i128 dmn = D1 < D2 ? D1 : D2; if (D3 < dmn) dmn = D3;
                    i128 S = be * D1 - P * D2 + al * D3; long dl = y2 - y; int bad = 0;
                    if (dmx - dmn >= 2 * (i128)U) bad = 1;
                    if (S % (i128)B) bad = 1; else { i128 ep = S / B; if ((ep - 3 * Q * (i128)dl) % (i128)(b * B)) bad = 1; if (!(ep < 2 * (i128)P * b && ep > -2 * (i128)P * b)) bad = 1;
                        if (!(ep < (i128)P * b && ep > -(i128)P * b)) cmut++;
                        if (y == 0 && onef) { c0++; if (dmx - dmn >= (i128)U || !(ep < (i128)P * b && ep > -(i128)P * b)) c0f++; } }
                    if (bad) cf++; }
            }
        }
        printf("L b=%ld s=%ld cap=%ld: Lemma 0 spread >= U: %ld; LYF (one-fibre triple, y) cases %ld, failures %ld; collinear case G >= bP %ld, failures %ld; mutant mod b^2 B fails %ld | 2C (triple, pair) cases %ld, failures %ld; mutant |eps| < Pb fails %ld; pairs (0, y') on one fibre %ld, failures of 'spread < U and |eps| < Pb' %ld\n",
               b, s, cap, hspread, lc, lf, lcol, lcolf, lmut, cc, cf, cmut, c0, c0f);
        return 0;
    }
    if (mode == 'T') {
        B = ipow(b, s); U = b * B; N = U * B; nx = U - B; /* windows computed on the fly (no table) */
        long p = 0, a = 0; { long n = b; for (long d = 2; d <= n; d++) if (n % d == 0) { p = d; while (n % d == 0) { n /= d; a++; } break; } }
        long bp = (long)ipow(p, (a + 2) / 3); long tri = 0, two = 0, mxY = 0, ex = -1; long exY[8]; int nex = 0; long only = argc > 4 ? atol(argv[4]) : 0;
        for (u64 x = only ? (u64)only : B + ((bp - B % bp) % bp); x + 2 * bp < U; x += bp) { long ny = 0; long ys[8]; int nys = 0;
            for (u64 y = 0; y < B; y++) { u128 n1 = (u128)x * B + y, n2 = n1 + (u128)bp * B, n3 = n2 + (u128)bp * B;
                u64 w1 = (u64)((n1 * n1 * n1 / N) % B), w2 = (u64)((n2 * n2 * n2 / N) % B); if (w1 != w2) continue; u64 w3 = (u64)((n3 * n3 * n3 / N) % B);
                if (w2 == w3) { if (nys < 8) ys[nys++] = y; ny++; } }
            tri++; if (ny >= 2) two++; if (ny > mxY) { mxY = ny; ex = x; nex = nys; memcpy(exY, ys, sizeof(ys)); } if (only) break; }
        printf("T b=%ld s=%ld%s: b' = %ld; 0-fibre triples %ld, with |Y| >= 2: %ld; largest |Y| %ld (x = %ld, Y = {", b, s, only ? " (one x)" : "", bp, tri, two, mxY, ex);
        for (int t = 0; t < nex; t++) printf("%s%ld", t ? ", " : "", exY[t]); printf("}); |Y| b^(2/3)/b' = %.3f\n", mxY * pow(b, 2.0 / 3) / bp);
        return 0;
    }
    if (mode == 'S') {
        tables(0); u64 *r = malloc(sizeof(u64) * nx * 2); long best = 0, bd = 0, by = 0;
        for (u64 y = 0; y < B; y++) for (u64 y2 = y + 1; y2 < B; y2++) { u64 dl = y2 - y, sg = y + y2;
            for (u64 i = 0; i < nx; i++) { u64 x = B + i; r[i] = (u64)((u128)3 * dl % N * x % N * ((u128)B * x + sg) % N); }
            qsort(r, nx, sizeof(u64), cmpu); for (u64 i = 0; i < nx; i++) r[nx + i] = r[i] + N;
            u64 len = 2 * U - 1; long m = 0; u64 q = 0; for (u64 i = 0; i < nx; i++) { if (q < i) q = i; while (q < 2 * nx && r[q] < r[i] + len) q++; if ((long)(q - i) > m) m = q - i; }
            if (m > best) { best = m; bd = dl; by = y; } }
        /* true largest X for the maximising pair */
        u64 *key = malloc(sizeof(u64) * nx); for (u64 i = 0; i < nx; i++) key[i] = Wt[i * B + by] * B + Wt[i * B + by + bd];
        qsort(key, nx, sizeof(u64), cmpu); long tm = 0; for (u64 i = 0; i < nx;) { u64 j = i; while (j < nx && key[j] == key[i]) j++; if ((long)(j - i) > tm) tm = j - i; i = j; }
        printf("S b=%ld s=%ld: max S2 = %ld = %.3f b^s = %.3f b^(s+2/3) at y = %ld, y' = %ld; true largest X with these two columns %ld\n", b, s, best, best / (double)B, best / pow(b, s + 2.0 / 3), by, by + bd, tm);
        return 0;
    }
    return 1;
}
