/* kd.c (C4-M4): composite bases, e = 0.  Usage: kd b s Pmax Hmax NTOP
   For every shape (h <= Hmax, gcd(al, be) = 1, P = al + be <= Pmax, h P < B - B/b) with g = gcd(3 h^2 al be P, B) >= P:
   K(h,al,be) = max over c of kub(c) (Lemma K of W3/C4-M2.md, exact count over z in [0, g) and every c).
   Reports max K/D over all shapes, over hard shapes, and over "full" shapes (every prime of b divides al*be*P),
   and verifies the NTOP shapes with the largest K/D by DIRECT windows: for every valid x1 the exact |Y(triple)|
   (all y in (B/g)Z, which contains Y(triple) by Lemma K; y outside is checked too when B <= 5000). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static i64 egcd(i64 a, i64 b, i64 *x, i64 *y) { if (!b) { *x = 1; *y = 0; return a; } i64 x1, y1; i64 d = egcd(b, a % b, &x1, &y1); *x = y1; *y = x1 - (a / b) * y1; return d; }
static u64 inv(u64 a, u64 m) { i64 x, y; egcd((i64)(a % m), (i64)m, &x, &y); x %= (i64)m; if (x < 0) x += m; return (u64)x; }
typedef struct { double r; u64 h, K, g; int al, be, hard, full; } Rec;
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]), Pmax = atoi(argv[3]); u64 Hmax = atoll(argv[4]); int NTOP = atoi(argv[5]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 X0 = B / b;
    u64 pr[16]; int np = 0; { u64 n = b; for (u64 d = 2; d * d <= n; d++) if (n % d == 0) { pr[np++] = d; while (n % d == 0) n /= d; } if (n > 1) pr[np++] = n; }
    Rec *top = calloc(NTOP + 1, sizeof(Rec)); int nt = 0;
    double best = 0, besth = 0, bestf = 0; long shapes = 0, hard = 0, full = 0;
    u64 *cnt = NULL, cap = 0;
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue; int mx = al > be ? al : be;
        int isfull = 1; for (int i = 0; i < np; i++) if (((u64)al * be * P) % pr[i]) isfull = 0;
        for (u64 h = 1; h <= Hmax && h * P < B - X0; h++) {
            u64 g = gcdu((u64)(((u128)3 * h * h * al * be * P) % B), B);
            if (g < (u64)P) continue;
            shapes++;
            u128 g2 = (u128)g * g; double V = (double)g * (double)g / ((double)P * (double)B);
            if (g > cap) { cap = g; cnt = realloc(cnt, cap * sizeof(u64)); }
            memset(cnt, 0, g * sizeof(u64)); u64 base = 0;
            for (u64 z = 0; z < g; z++) {
                u128 a = ((u128)3 * h % g2) * ((u128)z * z % g2) % g2;
                u64 q = (u64)(a / g), rho = (u64)(a % g);
                for (int side = 0; side < 2; side++) {
                    u64 r; double val;
                    if (side == 0) { val = (double)rho; r = (g - q % g) % g; } else { if (rho == 0) continue; val = (double)(g - rho); r = (g - (q + 1) % g) % g; }
                    if (!(val < V)) continue;
                    u64 m3 = (u64)(((u128)3 * h % g) * (z % g) % g); u64 d = gcdu(m3, g);
                    if (r % d) continue;
                    if (m3 == 0) { base++; continue; }
                    u64 gd = g / d; u64 c0 = (u64)((u128)(r / d) * inv(m3 / d, gd) % gd);
                    for (u64 c = c0; c < g; c += gd) cnt[c]++;
                }
            }
            u64 K = 0; for (u64 c = 0; c < g; c++) if (cnt[c] > K) K = cnt[c]; K += base;
            u64 D = h * mx; double r = (double)K / D;
            int ishard = g2 > (u128)P * B * gcdu((u64)g2, 3 * h);
            hard += ishard; full += isfull;
            if (r > best) best = r; if (ishard && r > besth) besth = r; if (isfull && r > bestf) bestf = r;
            /* keep top NTOP by r among hard shapes */
            if (ishard) {
                int pos = nt < NTOP ? nt++ : NTOP;
                if (pos == NTOP && r <= top[NTOP - 1].r) continue;
                if (pos == NTOP) pos = NTOP - 1;
                while (pos > 0 && top[pos - 1].r < r) { top[pos] = top[pos - 1]; pos--; }
                top[pos] = (Rec){ r, h, K, g, al, be, ishard, isfull };
            }
        }
    }
    printf("b=%llu s=%d B=%llu Pmax=%d Hmax=%llu primes=%d: shapes(g>=P) %ld, hard %ld, full %ld; max K/D all %.4f, hard %.4f, full %.4f\n",
           (unsigned long long)b, s, (unsigned long long)B, Pmax, (unsigned long long)Hmax, np, shapes, hard, full, best, besth, bestf);
    u128 M3 = (u128)B * B * B;
    for (int i = 0; i < nt; i++) {
        Rec *R = &top[i]; int P = R->al + R->be; u64 G0 = B / R->g; u64 maxY = 0, maxYall = 0;
        for (u64 x1 = X0; x1 + R->h * P < B; x1++) {
            u64 x[3] = { x1, x1 + R->h * R->al, x1 + R->h * P }, k = 0;
            u64 step = B <= 5000 ? 1 : G0;
            u64 kall = 0;
            for (u64 y = 0; y < B; y += step) {
                u64 w[3]; for (int j = 0; j < 3; j++) { u128 n = (u128)x[j] * B + y; w[j] = (u64)(((n * n % M3) * n % M3) / ((u128)B * B)); }
                if (w[0] == w[1] && w[1] == w[2]) { kall++; if (y % G0 == 0) k++; }
            }
            if (k > maxY) maxY = k; if (kall > maxYall) maxYall = kall;
        }
        u64 D = R->h * (R->al > R->be ? R->al : R->be);
        printf("  top hard shape: h=%llu al=%d be=%d full=%d g=%llu K=%llu K/D=%.4f | direct max_x1 |Y(triple)| = %llu (%s) |Y|/D=%.4f%s\n",
               (unsigned long long)R->h, R->al, R->be, R->full, (unsigned long long)R->g, (unsigned long long)R->K, R->r,
               (unsigned long long)maxYall, B <= 5000 ? "all y" : "y in (B/g)Z", (double)maxYall / D,
               (B <= 5000 && maxYall != maxY) ? " MISMATCH: a y outside (B/g)Z" : "");
    }
    return 0;
}
