/* blk.c (C4-M2): do block triples exist at e = 0?  Usage: blk b s Pmax [verify]
   e = 0: B = b^s, U = B, N = B^2; prefixes x in [B/b, B), suffixes y in [0, B), window w = floor(n^3/B^2) mod B.
   A block triple (Theorem S0 of W3/C4-M.md): x1 < x2 < x3, gaps h*al, h*be (gcd(al, be) = 1, P = al + be), whose
   set Y of suffixes with three equal windows has |Y| >= 6 D, D = h*max(al, be).
   Necessary conditions used (proved in W3/C4-M2.md, Lemma K):
     g := gcd(3 h^2 al be P, B) >= 6 D (|Y| <= g, as Y lies in (B/g) Z once the triple is collinear), and
     |Y| <= kub(c) := #{ z in [0, g) : |nu(z)| < V },  nu(z) = 3 h z (z + c g) mod+- g^2,  V = g^2/(P B),
     c = (2 x1 + h K) mod g, K = u al^2 + v P^2 with u al + v P = 1.
   For every shape (h, al, be) with g >= 6D and h P < B - B/b the program computes max over c of kub(c) (exactly,
   by adding for each z the coset of c that makes |nu(z)| < V), and reports the largest kub/(6D).
   With verify = 1 (only if b^(3s) < 2^63) every shape with max kub >= 6D is checked by direct windows over all x1. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef int64_t i64; typedef __int128 i128;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static i64 egcd(i64 a, i64 b, i64 *x, i64 *y) { if (!b) { *x = 1; *y = 0; return a; } i64 x1, y1; i64 d = egcd(b, a % b, &x1, &y1); *x = y1; *y = x1 - (a / b) * y1; return d; }
static u64 inv(u64 a, u64 m) { i64 x, y; egcd((i64)(a % m), (i64)m, &x, &y); x %= (i64)m; if (x < 0) x += m; return (u64)x; }
int main(int argc, char **argv) {
    int b = atoi(argv[1]), s = atoi(argv[2]), Pmax = atoi(argv[3]), verify = argc > 4 ? atoi(argv[4]) : 0;
    u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    u64 X0 = B / b;
    double best = 0; u64 bh = 0; int bal = 0, bbe = 0; u64 bk = 0, bg = 0;
    long shapes = 0, cand = 0, verified_blocks = 0, hard = 0; double besthard = 0; u64 hh = 0, hg = 0, hk = 0; int hal = 0, hbe = 0;
    u64 *cnt = NULL, *cntm = NULL; u64 cap = 0; long tested = 0, tfail = 0, tmut = 0, nbt = 0, nbf = 0, nbm = 0, nbc = 0, nbcm = 0; u64 maxk = 0;
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue;
        int mx = al > be ? al : be;
        for (u64 h = 1; h * P < B - X0; h++) {
            u64 D = h * mx;
            u128 Q3 = (u128)3 * h * h * al * be * P;
            u64 g = (u64)gcdu((u64)(Q3 % B), B); if (g == 0) g = B;
            if (Q3 % B == 0) g = B;
            if (verify == 2 ? g < (u64)P : g < 6 * D) continue;
            shapes++;
            /* K = u al^2 + v P^2 mod g, u al + v P = 1 */
            i64 u, v; egcd(al, P, &u, &v);
            i128 Kz = (i128)u * al * al + (i128)v * P * P; i64 K = (i64)(Kz % (i128)g); if (K < 0) K += g;
            u128 g2 = (u128)g * g; double V = (double)g * (double)g / ((double)P * (double)B);
            if (g > cap) { cap = g; cnt = realloc(cnt, cap * sizeof(u64)); cntm = realloc(cntm, cap * sizeof(u64)); }
            memset(cnt, 0, g * sizeof(u64)); memset(cntm, 0, g * sizeof(u64));
            u64 base = 0, basem = 0;
            for (u64 z = 0; z < g; z++) {
                u128 a = ((u128)3 * h % g2) * ((u128)z * z % g2) % g2;
                u64 q = (u64)(a / g), rho = (u64)(a % g);
                for (int side = 0; side < 2; side++) {
                    u64 r; double val;
                    if (side == 0) { val = (double)rho; r = (g - q % g) % g; }               /* value rho */
                    else { if (rho == 0) continue; val = (double)(g - rho); r = (g - (q + 1) % g) % g; } /* value rho - g */
                    if (!(val < V)) continue;
                    int inm = val < V / 2;
                    u64 m3 = (u64)(((u128)3 * h % g) * (z % g) % g);   /* need m3 * c == r (mod g) */
                    u64 d = gcdu(m3, g);                                /* d = g when m3 == 0 */
                    if (r % d) continue;
                    if (m3 == 0) { base++; basem += inm; continue; }    /* every c */
                    u64 gd = g / d; u64 c0 = (u64)((u128)(r / d) * inv(m3 / d, gd) % gd);
                    for (u64 c = c0; c < g; c += gd) { cnt[c]++; cntm[c] += inm; }
                }
            }
            u64 mxc = 0, argc_ = 0; for (u64 c = 0; c < g; c++) if (cnt[c] > mxc) { mxc = cnt[c]; argc_ = c; }
            mxc += base;
            double ratio = (double)mxc / (6.0 * D);
            { u64 Aa = gcdu((u64)g2, 3 * h);   /* A = gcd(3h, g^2); g^2 < 2^64 here */
              if (g2 > (u128)P * B * Aa) { hard++; if (ratio > besthard) { besthard = ratio; hh = h; hal = al; hbe = be; hg = g; hk = mxc; } } }
            if (ratio > best) { best = ratio; bh = h; bal = al; bbe = be; bk = mxc; bg = g; }
            if (verify == 2) {   /* test of Lemma K: for EVERY x1, |Y(triple)| (all y < B, direct) <= kub(c(x1)); mutant V/2 */
                u128 M3 = (u128)B * B * B;
                for (u64 x1 = X0; x1 + h * P < B; x1++) {
                    u64 c = (u64)((2 * (u128)x1 + (u128)h * K) % g);
                    u64 x[3] = { x1, x1 + h * al, x1 + h * P }; u64 k = 0, kc = 0;
                    for (u64 y = 0; y < B; y++) {
                        u64 w[3]; u128 cc[3];
                        for (int i = 0; i < 3; i++) { u128 n = (u128)x[i] * B + y; u128 c3 = (n * n % M3) * n % M3; cc[i] = c3; w[i] = (u64)(c3 / ((u128)B * B)); }
                        if (w[0] == w[1] && w[1] == w[2]) { k++; if (cc[0] != cc[1] || cc[1] != cc[2]) kc++; }
                    }
                    tested++;
                    { u64 Aa = gcdu((u64)g2, 3 * h);
                      if (g2 <= (u128)P * B * Aa && kc) nbc++;                       /* NB1: no carry column */
                      if (g2 <= (u128)4 * P * B * Aa && kc) nbcm++; }               /* mutant: threshold 4PBA */ if (k > maxk) maxk = k;
                    if (k > cnt[c] + base) tfail++;
                    if (k > cntm[c] + basem) tmut++;
                    if (g2 <= (u128)P * B * gcdu((u64)g2, 3 * h)) {   /* Theorem NB1: not hard => |Y| <= 3^(2/3) h + 1 < 6D */
                        nbt++; if ((double)k > 2.0801 * h + 1 || k >= 6 * D) nbf++;
                        if (k > h) nbm++;                               /* mutant: |Y| <= h */
                    }
                }
                continue;
            }
            if (mxc >= 6 * D) {
                cand++;
                if (verify) {   /* direct windows: every x1 with c(x1) having kub >= 6D */
                    u64 G0 = B / g; u128 M3 = (u128)B * B * B;
                    for (u64 x1 = X0; x1 + h * P < B; x1++) {
                        u64 c = (u64)((2 * (u128)x1 + (u128)h * K) % g);
                        if (cnt[c] + base < 6 * D) continue;
                        u64 x[3] = { x1, x1 + h * al, x1 + h * P }; u64 k = 0;
                        for (u64 y = 0; y < B; y += G0) {
                            u64 w[3];
                            for (int i = 0; i < 3; i++) { u128 n = (u128)x[i] * B + y; u128 c3 = (n * n % M3) * n % M3; w[i] = (u64)(c3 / ((u128)B * B)); }
                            if (w[0] == w[1] && w[1] == w[2]) k++;
                        }
                        if (k >= 6 * D) { verified_blocks++; if (verified_blocks <= 20) printf("  BLOCK b=%d s=%d x=(%llu,%llu,%llu) h=%llu al=%d be=%d |Y|=%llu 6D=%llu\n", b, s, (unsigned long long)x[0], (unsigned long long)x[1], (unsigned long long)x[2], (unsigned long long)h, al, be, (unsigned long long)k, (unsigned long long)(6 * D)); }
                    }
                }
            }
        }
    }
    if (verify == 2) { printf("TEST b=%d s=%d Pmax=%d: triples tested %ld (shapes with g >= P %ld), largest |Y(triple)| %llu; failures of |Y| <= kub: %ld; mutant (V/2): %ld; NB1 triples %ld, failures %ld (bound), %ld (carry column present); mutants: |Y| <= h fails %ld, threshold 4PBA has carry columns %ld\n", b, s, Pmax, tested, shapes, (unsigned long long)maxk, tfail, tmut, nbt, nbf, nbc, nbm, nbcm); return 0; }
    printf("  hard shapes (g^2 > P B gcd(3h, g^2)): %ld; largest max_c kub/(6D) among them %.4f at h=%llu al=%d be=%d (kub=%llu, g=%llu)\n", hard, besthard, (unsigned long long)hh, hal, hbe, (unsigned long long)hk, (unsigned long long)hg);
    printf("b=%d s=%d B=%llu Pmax=%d: shapes with g>=6D %ld; shapes with max kub>=6D %ld; verified blocks %ld; largest max_c kub/(6D) %.4f at h=%llu al=%d be=%d (kub=%llu, g=%llu)\n",
           b, s, (unsigned long long)B, Pmax, shapes, cand, verified_blocks, best, (unsigned long long)bh, bal, bbe, (unsigned long long)bk, (unsigned long long)bg);
    return 0;
}
