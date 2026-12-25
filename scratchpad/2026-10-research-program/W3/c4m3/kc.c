/* kc.c (C4-M3): tests of the prime-power count (Theorem KP) and data for composite b, e = 0.
   Usage: kc b s Pmax
   For every shape (h, al, be), gcd(al, be) = 1, P = al + be <= Pmax, h P < B - B/b, with g = gcd(3 h^2 al be P, B) >= P:
   kub(c) = #{ z in [0, g) : |3 h z (z + c g) mod+- g^2| < V }, V = g^2/(P B)   (Lemma K of W3/C4-M2.md), for every c.
   Reported: max over shapes and c of kub/D (D = h max(al, be)); and, when b = p^k is a prime power, checks of
     (Z)  #{z : nu(z) = 0} = p^floor((t+m)/2) (or g if t + m >= 2 gamma)       mutant: p^ceil((t+m)/2)
     (W)  V / p^(t+m) <= p^m * p^q / P <= h when t + m < 2 gamma                 mutant: <= h / p
     (KP) kub(c) <= Z + 2 rho [ p^2/(p^2-1) V/p^(t+m) + p/(p-1) V/g ]         mutant: kub <= Z (carry term dropped)
   with m = v_p(h), t = v_p(3), q = v_p(al be P), gamma = v_p(g), rho = 2 (p odd), 4 (p = 2).
   For composite b the hard shapes (g^2 > P B gcd(3h, g^2)) are reported with their largest kub/D. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static i64 egcd(i64 a, i64 b, i64 *x, i64 *y) { if (!b) { *x = 1; *y = 0; return a; } i64 x1, y1; i64 d = egcd(b, a % b, &x1, &y1); *x = y1; *y = x1 - (a / b) * y1; return d; }
static u64 inv(u64 a, u64 m) { i64 x, y; egcd((i64)(a % m), (i64)m, &x, &y); x %= (i64)m; if (x < 0) x += m; return (u64)x; }
static int vp(u64 x, u64 p) { int v = 0; if (!x) return 99; while (x % p == 0) { x /= p; v++; } return v; }
static u64 ipow(u64 p, int k) { u64 r = 1; while (k-- > 0) r *= p; return r; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]), Pmax = atoi(argv[3]);
    u64 B = ipow(b, s), X0 = B / b;
    /* prime power? */
    u64 p = 0; { u64 n = b; for (u64 d = 2; d <= n; d++) if (n % d == 0) { p = d; while (n % d == 0) n /= d; break; } if (n != 1) p = 0; }
    long shapes = 0, hard = 0, failZ = 0, mutZ = 0, failW = 0, mutW = 0, failKP = 0, mutKP = 0, nW = 0;
    double best = 0, besthard = 0, bestKPratio = 0; u64 bh = 0, hh = 0; int bal = 0, bbe = 0, hal = 0, hbe = 0; u64 bk = 0, hk = 0;
    u64 *cnt = NULL; u64 cap = 0;
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue; int mx = al > be ? al : be;
        for (u64 h = 1; h * P < B - X0; h++) {
            u64 g = gcdu((u64)(((u128)3 * h * h * al * be * P) % B), B);
            if (g < (u64)P) continue;
            shapes++;
            i64 u, v; egcd(al, P, &u, &v);
            __int128 Kz = (__int128)u * al * al + (__int128)v * P * P; i64 K = (i64)(Kz % (__int128)g); if (K < 0) K += g;
            u128 g2 = (u128)g * g; double V = (double)g * (double)g / ((double)P * (double)B);
            if (g > cap) { cap = g; cnt = realloc(cnt, cap * sizeof(u64)); }
            memset(cnt, 0, g * sizeof(u64));
            u64 base = 0, zeros = 0;
            for (u64 z = 0; z < g; z++) {
                u128 a = ((u128)3 * h % g2) * ((u128)z * z % g2) % g2;
                u64 q = (u64)(a / g), rho = (u64)(a % g);
                /* nu == 0 for every c iff 3 h z^2 == 0 and 3 h z g == 0 mod g^2 */
                if (a == 0 && ((u128)3 * h * z) % g == 0) zeros++;
                for (int side = 0; side < 2; side++) {
                    u64 r; double val;
                    if (side == 0) { val = (double)rho; r = (g - q % g) % g; }
                    else { if (rho == 0) continue; val = (double)(g - rho); r = (g - (q + 1) % g) % g; }
                    if (!(val < V)) continue;
                    u64 m3 = (u64)(((u128)3 * h % g) * (z % g) % g);
                    u64 d = gcdu(m3, g);
                    if (r % d) continue;
                    if (m3 == 0) { base++; continue; }
                    u64 gd = g / d; u64 c0 = (u64)((u128)(r / d) * inv(m3 / d, gd) % gd);
                    for (u64 c = c0; c < g; c += gd) cnt[c]++;
                }
            }
            u64 mxc = 0; for (u64 c = 0; c < g; c++) if (cnt[c] > mxc) mxc = cnt[c];
            mxc += base;
            u64 D = h * mx; double ratio = (double)mxc / D;
            if (ratio > best) { best = ratio; bh = h; bal = al; bbe = be; bk = mxc; }
            u64 A = gcdu((u64)g2, 3 * h);
            if (g2 > (u128)P * B * A) { hard++; if (ratio > besthard) { besthard = ratio; hh = h; hal = al; hbe = be; hk = mxc; } }
            if (p) {
                int m = vp(h, p), t = (p == 3), q = vp((u64)al * be * P, p), gam = vp(g, p);
                u64 Zf = (t + m >= 2 * gam) ? g : ipow(p, (t + m) / 2);
                u64 Zm = (t + m >= 2 * gam) ? g : ipow(p, (t + m + 1) / 2);
                if (zeros != Zf) failZ++;
                if (zeros != Zm) mutZ++;
                double carryb = 0, carrym = 0;
                if (t + m < 2 * gam) {
                    nW++;
                    double W = V / (double)ipow(p, t + m);
                    if (W > (double)ipow(p, m) * ipow(p, q) / P * (1 + 1e-12) || W > h * (1 + 1e-12)) failW++;
                    if (W > (double)h / p * (1 + 1e-12)) mutW++;
                    double rh = (p == 2) ? 4 : 2;
                    carryb = 2 * rh * ((double)p * p / (p * p - 1) * W + (double)p / (p - 1) * V / g);
                    carrym = 0;   /* mutant: no carry term (kub <= Z) */
                }
                if ((double)mxc > Zf + carryb + 1e-9) failKP++;
                if ((double)mxc > Zf + carrym + 1e-9) mutKP++;
                double kpr = (Zf + carryb) / D; (void)kpr;
                if ((double)mxc / (Zf + carryb) > bestKPratio) bestKPratio = (double)mxc / (Zf + carryb);
            }
        }
    }
    printf("b=%llu s=%d B=%llu Pmax=%d prime=%llu: shapes(g>=P) %ld; max kub/D %.4f (h=%llu al=%d be=%d kub=%llu); hard %ld, max kub/D among hard %.4f (h=%llu al=%d be=%d kub=%llu)",
           (unsigned long long)b, s, (unsigned long long)B, Pmax, (unsigned long long)p, shapes, best, (unsigned long long)bh, bal, bbe, (unsigned long long)bk, hard, besthard, (unsigned long long)hh, hal, hbe, (unsigned long long)hk);
    if (p) printf("; (Z) fails %ld mutant %ld; (W) checked %ld fails %ld mutant %ld; (KP) fails %ld mutant %ld, max kub/bound %.4f", failZ, mutZ, nW, failW, mutW, failKP, mutKP, bestKPratio);
    printf("\n");
    return 0;
}
