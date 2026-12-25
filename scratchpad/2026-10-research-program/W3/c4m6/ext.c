/* ext.c (C4-M6): exact max over c of kub(c) for class progressions at e = 1, b = p^a.
   Usage: ext p a s mmax [P al]    (default progression al = be = 1, P = 2)
   Class shape (h; al, be) with h = p^m (t-gaps h al, h be): g = gcd(3 b h^2 al be P, B), B = b^s, V = g^2/(P B),
   kub(c) = #{z in [0, g) : |3 h z (z + c g) mod+- g^2| < V}.  For each m: g, V, max_c kub, an argmax c, the number of
   z with nu = 0 (for every c), kub/h, and for the argmax c the contributing z grouped by v_p(z), with min and max z. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static i64 egcd(i64 a, i64 b, i64 *x, i64 *y) { if (!b) { *x = 1; *y = 0; return a; } i64 x1, y1; i64 d = egcd(b, a % b, &x1, &y1); *x = y1; *y = x1 - (a / b) * y1; return d; }
static u64 inv(u64 a, u64 m) { i64 x, y; egcd((i64)(a % m), (i64)m, &x, &y); x %= (i64)m; if (x < 0) x += m; return (u64)x; }
int main(int argc, char **argv) {
    u64 p = atoi(argv[1]); int a = atoi(argv[2]), s = atoi(argv[3]), mmax = atoi(argv[4]);
    int al = argc > 6 ? atoi(argv[6]) : 1, P = argc > 5 ? atoi(argv[5]) : 2; int be = P - al;
    u64 b = 1; for (int i = 0; i < a; i++) b *= p; u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    for (int m = 0; m <= mmax; m++) {
        u64 h = 1; for (int i = 0; i < m; i++) h *= p;
        if (b * h * P >= b * B - B) break;
        u64 g = gcdu((u64)(((u128)3 * b * h * h * al * be * P) % B), B);
        if (g < (u64)P) { printf("p=%llu a=%d s=%d m=%d h=%llu: g=%llu < P\n", (unsigned long long)p, a, s, m, (unsigned long long)h, (unsigned long long)g); continue; }
        u128 g2 = (u128)g * g; double V = (double)g * g / ((double)P * B);
        u64 *cnt = calloc(g, 8); u64 base = 0, zeros = 0;
        for (u64 z = 0; z < g; z++) {
            u128 aa = ((u128)3 * h % g2) * ((u128)z * z % g2) % g2;
            u64 q = (u64)(aa / g), rho = (u64)(aa % g);
            if (aa == 0 && ((u128)3 * h * z) % g == 0) zeros++;
            for (int side = 0; side < 2; side++) {
                u64 r; double val;
                if (side == 0) { val = (double)rho; r = (g - q % g) % g; } else { if (rho == 0) continue; val = (double)(g - rho); r = (g - (q + 1) % g) % g; }
                if (!(val < V)) continue;
                u64 m3 = (u64)(((u128)3 * h % g) * (z % g) % g), d = gcdu(m3, g);
                if (r % d) continue;
                if (m3 == 0) { base++; continue; }
                u64 gd = g / d, c0 = (u64)((u128)(r / d) * inv(m3 / d, gd) % gd);
                for (u64 c = c0; c < g; c += gd) cnt[c]++;
            }
        }
        u64 K = 0, cb = 0; for (u64 c = 0; c < g; c++) if (cnt[c] > K) { K = cnt[c]; cb = c; } K += base;
        int D = (int)h * (al > be ? al : be);
        printf("p=%llu a=%d s=%d m=%d h=%llu (al,be)=(%d,%d): g=p^%d V=%.1f max kub=%llu at c=%llu (v_p(c)=%d) zeros=%llu kub/D=%.3f  sqrt(V/(3h))=%.2f  b^(1/3)=%.2f\n",
               (unsigned long long)p, a, s, m, (unsigned long long)h, al, be, (int)round(log((double)g) / log((double)p)), V, (unsigned long long)K, (unsigned long long)cb,
               cb ? (int)({ u64 x = cb; int v = 0; while (x % p == 0) { x /= p; v++; } v; }) : 99, (unsigned long long)zeros, (double)K / D, sqrt(V / (3.0 * h)), cbrt((double)b));
        /* structure of the argmax: contributing z by valuation */
        int cntv[64] = {0}; u64 zmin[64], zmax[64]; for (int i = 0; i < 64; i++) { zmin[i] = (u64)-1; zmax[i] = 0; }
        for (u64 z = 0; z < g; z++) {
            u128 aa = ((u128)3 * h % g2) * (((u128)z * ((u128)z + (u128)cb * g)) % g2) % g2;
            double av = aa > g2 / 2 ? (double)(g2 - aa) : (double)aa;
            if (av < V) { int v = 0; u64 x = z; if (!x) v = 63; else while (x % p == 0) { x /= p; v++; } cntv[v]++; if (z < zmin[v]) zmin[v] = z; if (z > zmax[v]) zmax[v] = z; }
        }
        printf("   by v_p(z):"); for (int v = 0; v < 64; v++) if (cntv[v]) printf(" v%d:%d[%llu..%llu]", v == 63 ? -1 : v, cntv[v], (unsigned long long)zmin[v], (unsigned long long)zmax[v]); printf("\n");
        free(cnt);
    }
    return 0;
}
