/* Theorem KP of W3/C4-M3.md (prime-power b) and composite statistics; my own program.
 * Usage: kp b s Pmax gmax   (e = 0; B = b^s)
 * For every shape (h, al, be), gcd(al, be) = 1, P = al + be <= Pmax, h P < B - B/b, with g = gcd(3 h^2 al be P, B) >= P
 * and g <= gmax: kub(c) = #{z in [0, g): |centred 3 h z (z + c g) mod g^2| < g^2/(P B)} for EVERY c in [0, g) by brute force.
 * Prime power b = p^k: checks kub(c) <= Z + 2 rho [p^2/(p^2-1) W + p/(p-1) V/g] (the theorem's first form), the second form
 * sqrt(3h) + 2 rho p^2/(p^2-1) h + rho p/(p-1), and kub <= C0 D; also the count of z with nu = 0 against Z.
 * Mutants: kub <= Z (carry term dropped); C0 with rho halved.
 * All b: largest max_c kub / D and / h over hard shapes (g^2 > P B gcd(3h, g^2)), and over hard shapes with (al be P)_b / P >= 4. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); int Pmax = atoi(argv[3]); u64 gmax = atoll(argv[4]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b;
    /* prime structure of b */
    u64 ps[16]; int np = 0; { u64 n = b; for (u64 d = 2; d * d <= n; d++) if (n % d == 0) { ps[np++] = d; while (n % d == 0) n /= d; } if (n > 1) ps[np++] = n; }
    int pp = (np == 1); u64 p = ps[0];
    double rho = (p == 2 ? 4 : 2);
    double C0 = sqrt(3) + 2 * rho * (double)(p * p) / (p * p - 1) + rho * (double)p / (p - 1);
    long shapes = 0, skipped = 0, f1 = 0, f2 = 0, f3 = 0, fz = 0, mz = 0, mr = 0, hard = 0;
    double r1max = 0, bestD = 0, besth = 0, bestDq = 0; u64 bh = 0; int bal = 0, bbe = 0;
    unsigned *cnt = malloc(sizeof(unsigned) * (gmax + 1));
    for (int P = 2; P <= Pmax; P++) for (int al = 1; al < P; al++) {
        int be = P - al; if (gcdu(al, be) != 1) continue;
        u64 abP = (u64)al * be * P, abPb = 1; { u64 n = abP; for (int i = 0; i < np; i++) while (n % ps[i] == 0) { n /= ps[i]; abPb *= ps[i]; } }
        for (u64 h = 1; h * P < B - B / b; h++) {
            u64 g = gcdu((u64)(((u128)3 * h * h % B) * (abP % B) % B), B); if (g == 0) g = B;
            if (g < (u64)P) continue;
            if (g > gmax) { skipped++; continue; }
            shapes++;
            u64 g2 = g * g; double V = (double)g2 / ((double)P * B);
            for (u64 c = 0; c < g; c++) cnt[c] = 0;
            long zeros_c0 = 0;
            for (u64 z = 0; z < g; z++) {
                u64 a = (u64)((u128)3 * h % g2 * ((u128)z * z % g2) % g2), t = (u64)((u128)3 * h % g * z % g), r = 0;
                for (u64 c = 0; c < g; c++) {
                    u64 nu = (u64)(((u128)a + (u128)g * r) % g2);
                    double cen = nu > g2 / 2 ? (double)(g2 - nu) : (double)nu;
                    if (cen < V) cnt[c]++;
                    if (c == 0 && nu == 0) zeros_c0++;
                    r += t; if (r >= g) r -= g;
                }
            }
            u64 mx = 0; for (u64 c = 0; c < g; c++) if (cnt[c] > mx) mx = cnt[c];
            u64 D = h * (al > be ? al : be);
            u64 Aa = gcdu(3 * h, g2 % (3 * h)); if (g2 % (3 * h) == 0) Aa = 3 * h;
            int isHard = (u128)g2 > (u128)P * B * Aa;
            if (isHard) { hard++; double rd = (double)mx / D, rh = (double)mx / h; if (rd > bestD) { bestD = rd; bh = h; bal = al; bbe = be; } if (rh > besth) besth = rh; if (abPb >= 4 * (u64)P && rd > bestDq) bestDq = rd; }
            if (pp) {
                int t = (p == 3); int m = 0; { u64 hh = h; while (hh % p == 0) { hh /= p; m++; } }
                int gam = 0; { u64 gg = g; while (gg % p == 0) { gg /= p; gam++; } }
                double Z = (t + m < 2 * gam) ? pow((double)p, (t + m) / 2) : (double)g;
                double W = V / pow((double)p, t + m);
                double bound1 = Z + ((t + m < 2 * gam) ? 2 * rho * ((double)(p * p) / (p * p - 1) * W + (double)p / (p - 1) * V / g) : 0);
                double bound2 = sqrt(3.0 * h) + 2 * rho * (double)(p * p) / (p * p - 1) * h + rho * (double)p / (p - 1);
                if (mx > bound1 + 1e-9) f1++;
                if (mx > bound2 + 1e-9) f2++;
                if (mx > C0 * D + 1e-9) f3++;
                if ((double)zeros_c0 != Z) fz++;
                if (mx > Z + 1e-9) mz++;
                double halfC0 = sqrt(3) + rho * (double)(p * p) / (p * p - 1) + rho / 2 * (double)p / (p - 1);
                if (mx > halfC0 * D + 1e-9) mr++;
                double rr = mx / bound1; if (rr > r1max) r1max = rr;
            }
        }
    }
    printf("b=%llu s=%d B=%llu Pmax=%d: shapes with g>=P %ld (skipped g>%llu: %ld), hard %ld\n", (unsigned long long)b, s, (unsigned long long)B, Pmax, shapes, (unsigned long long)gmax, skipped, hard);
    if (pp) printf("  prime power p=%llu: KP first form failures %ld, second form %ld, kub <= C0 D (C0 = %.3f) failures %ld, count of nu = 0 (c = 0) != Z: %ld; largest kub/bound1 %.4f | mutants: kub <= Z fails %ld, C0 with rho halved fails %ld\n",
                   (unsigned long long)p, f1, f2, C0, f3, fz, r1max, mz, mr);
    printf("  hard shapes: largest max_c kub/D %.4f (h=%llu al=%d be=%d), largest kub/h %.4f; on hard shapes with (al be P)_b >= 4P: largest kub/D %.4f\n", bestD, (unsigned long long)bh, bal, bbe, besth, bestDq);
    return 0;
}
