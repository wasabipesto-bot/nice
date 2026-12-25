/* (Kc-1/3) statistics: max over c of kub(c) for class shapes at e = 1 (my own program).
 * Usage: kcs b s Pmax Hmax [brute]
 * Class shape (h, al, be), gcd(al, be) = 1, P = al + be <= Pmax, h <= Hmax with b h P < bB (t-range), g = gcd(3 b h^2 al be P, B),
 * kept if g >= P.  kub(c) = #{z in [0, g) : |centred 3 h z (z + c g) mod g^2| < V}, V = g^2/(P B).
 * Fast count: since V < g, |nu| < V means nu = a0 (u = 0) with a0 < V, or nu = a0 - g (u = g - 1) with g - a0 < V, where
 * 3 h z^2 = a1 g + a0; the c with (a1 + 3hz c) = u (mod g) form a coset; every z adds 1 on its coset(s).
 * With "brute" also the O(g^2) count, compared.  Output: largest max_c kub / D_t (D_t = h max(al, be)) and the shape. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
static long inv(long a, long m) { long t = 0, nt = 1, r = m, nr = a % m; while (nr) { long q = r / nr, x; x = t - q * nt; t = nt; nt = x; x = r - q * nr; r = nr; nr = x; } return t < 0 ? t + m : t; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), Pmax = atol(argv[3]), Hmax = atol(argv[4]); int brute = argc > 5;
    long B = 1; for (int i = 0; i < s; i++) B *= b;
    unsigned *cnt = malloc(sizeof(unsigned) * (B + 1));
    double best = 0, besthard = 0; long bh = 0, bal = 0, bbe = 0, bk = 0, bg = 0, shapes = 0, mism = 0, hard = 0;
    for (long P = 2; P <= Pmax; P++) for (long al = 1; al < P; al++) {
        long be = P - al; if (gcdl(al, be) != 1) continue;
        for (long h = 1; h <= Hmax && h * P < B; h++) {
            i128 Q3 = (i128)3 * b * h * h * al * be * P;
            long g = gcdl((long)(Q3 % B), B); if (g == 0) g = B;
            if (g < P) continue;
            shapes++;
            i128 g2 = (i128)g * g; double V = (double)g2 / ((double)P * B);
            for (long c = 0; c < g; c++) cnt[c] = 0;
            long all = 0;
            for (long z = 0; z < g; z++) {
                i128 a = ((i128)3 * h % g2) * ((i128)z * z % g2) % g2;
                long a1 = (long)(a / g), a0 = (long)(a % g);
                long tz = (long)(((i128)3 * h % g) * (z % g) % g);
                long d = gcdl(tz, g);
                for (int side = 0; side < 2; side++) {
                    long u; if (side == 0) { if (!(a0 < V)) continue; u = 0; } else { if (a0 == 0 || !((double)(g - a0) < V)) continue; u = g - 1; }
                    long rhs = ((u - a1) % g + g) % g;
                    if (tz == 0) { if (rhs == 0) all++; continue; }
                    if (rhs % d) continue;
                    long gd = g / d; long c0 = (long)((i128)(rhs / d) * inv(tz / d, gd) % gd);
                    for (long c = c0; c < g; c += gd) cnt[c]++;
                }
            }
            long mx = 0; for (long c = 0; c < g; c++) if ((long)cnt[c] + all > mx) mx = cnt[c] + all;
            if (brute) {
                long mb = 0;
                for (long c = 0; c < g; c++) { long kk = 0; for (long z = 0; z < g; z++) { i128 nu = ((i128)3 * h % g2) * (((i128)z * ((i128)z + (i128)c * g)) % g2) % g2; if (nu > g2 / 2) nu -= g2; if ((double)(nu < 0 ? -nu : nu) < V) kk++; } if (kk > mb) mb = kk; }
                if (mb != mx) mism++;
            }
            long D = h * (al > be ? al : be); double r = (double)mx / D;
            long A = gcdl(3 * h, (long)(g2 % (3 * h)));
            int isHard = g2 > (i128)P * B * A;
            if (isHard) { hard++; if (r > besthard) besthard = r; }
            if (r > best) { best = r; bh = h; bal = al; bbe = be; bk = mx; bg = g; }
        }
    }
    printf("b=%ld s=%ld Pmax=%ld Hmax=%ld: class shapes with g>=P %ld (hard %ld); largest max_c kub/D_t %.3f at h=%ld al=%ld be=%ld (kub=%ld, g=%ld); over hard %.3f; b^(1/3) = %.3f%s\n",
           b, s, Pmax, Hmax, shapes, hard, best, bh, bal, bbe, bk, bg, besthard, cbrt((double)b), brute ? (mism ? " BRUTE MISMATCH" : " (brute force agrees)") : "");
    if (brute && mism) printf("  mismatches %ld\n", mism);
    return 0;
}
