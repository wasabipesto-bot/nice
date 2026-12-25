/* Referee of W3/C4-M2.md: Lemma K and Theorem NB1 on every triple (my own program, from the pinned definitions).
 * e = 0, virtual (b, s): B = U = b^s, N = B^2, window w(x, y) = floor(n^3 / N) mod B, lift H = (n^3 mod B^3 - y^3)/B.
 * Every triple x1 < x2 = x1 + g1 < x3 = x2 + g2 of valid prefixes with g1, g2 <= Gmax; Y = all y < B with three equal
 * windows (computed directly).  h = gcd(g1, g2), al = g1/h, be = g2/h, P, D = h max(al, be), g = gcd(3 h^2 al be P, B),
 * G0 = B/g, A = gcd(3h, g^2), u, v with u al + v P = 1 (two different choices, to test that nu mod g^2 does not depend
 * on them), K = u al^2 + v P^2, c = (2 x1 + h K) mod g.
 * Lemma K (g >= P): every y in Y is G0 z; Lam = (H(x2) - H(x1))/al is an integer (collinear); G0^2 | Lam; nu = Lam/G0^2
 *   satisfies nu = 3 h z (z + c g) (mod g^2) and |nu| < g^2/(P B); |Y| <= kub(c) (counted directly); carry iff nu != 0.
 * NB1: if g < P or g^2 <= P B A: |Y| < 6D; if g >= P and g^2 <= P B A: no carry and |Y| <= 3^(2/3) h + 1.
 *   Also recorded: triples with g < P having |Y| > 3^(2/3) h + 1 or a carry column (the "Equivalently" sentence).
 * Mutants: |nu| < g^2/(2 P B); c without the term hK; NB1 threshold 4 P B A.  Usage: ktest b s Gmax
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
static long modl(i128 a, long m) { long r = (long)(a % m); return r < 0 ? r + m : r; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), G = atol(argv[3]);
    long B = 1; for (int i = 0; i < s; i++) B *= b; long U = B, x0 = U / b, nx = U - x0;
    u128 N = (u128)B * B, B3 = N * B;
    long *W = malloc(sizeof(long) * nx * B); i128 *H = malloc(sizeof(i128) * nx * B);
    for (long i = 0; i < nx; i++) for (long y = 0; y < B; y++) {
        u128 n = (u128)(x0 + i) * B + y; u128 c = (n * n % B3) * n % B3;
        W[i * B + y] = (long)(c / N); H[i * B + y] = ((i128)c - (i128)((u128)y * y * y)) / B;
    }
    long trip = 0, kfail = 0, kubfail = 0, cfail = 0, uvfail = 0, nb1fail = 0, nb1weak = 0, gltP_big = 0, gltP_carry = 0;
    long mutV = 0, mutC = 0, mut4 = 0, hard = 0, carries = 0; double maxYD = 0, maxYDhard = 0;
    long *Ys = malloc(sizeof(long) * B);
    for (long i = 0; i < nx; i++) for (long g1 = 1; g1 <= G; g1++) for (long g2 = 1; g2 <= G; g2++) {
        long j2 = i + g1, j3 = j2 + g2; if (j3 >= nx) break;
        long k = 0;
        for (long y = 0; y < B; y++) if (W[i * B + y] == W[j2 * B + y] && W[i * B + y] == W[j3 * B + y]) Ys[k++] = y;
        trip++;
        long h = gcdl(g1, g2), al = g1 / h, be = g2 / h, P = al + be, D = h * (al > be ? al : be);
        i128 Q = (i128)h * h * al * be * P;
        long g = gcdl((long)((3 * Q) % B), B); if (g == 0) g = B;
        long G0 = B / g; i128 g2s = (i128)g * g; long A = gcdl(3 * h, (long)(g2s % (i128)(3 * h)));
        double V = (double)g2s / ((double)P * B);
        int isHard = (g >= P) && (g2s > (i128)P * B * A);
        if (isHard) hard++;
        double rYD = (double)k / D; if (rYD > maxYD) maxYD = rYD; if (isHard && rYD > maxYDhard) maxYDhard = rYD;
        /* NB1 */
        int nonhard = (g < P) || (g2s <= (i128)P * B * A);
        if (nonhard && !(k < 6 * D)) nb1fail++;
        if (g < P) {
            if ((double)k > pow(3, 2.0 / 3) * h + 1) { if (!gltP_big) { printf("  g<P example: x=(%ld,%ld,%ld) h=%ld al=%ld be=%ld P=%ld g=%ld |Y|=%ld Y=", x0 + i, x0 + j2, x0 + j3, h, al, be, P, g, k); for (long t = 0; t < k && t < 12; t++) printf("%ld ", Ys[t]); printf("\n"); } gltP_big++; }
            for (long t = 0; t < k; t++) { long y = Ys[t]; if (H[i * B + y] != H[j2 * B + y] || H[i * B + y] != H[j3 * B + y]) { gltP_carry++; break; } }
            continue;
        }
        /* g >= P: Lemma K */
        long u1 = 0, v1 = 0; /* solve u al + v P = 1 */
        { long a0 = al, b0 = P, x = 1, y = 0, x1 = 0, y1 = 1; while (b0) { long q = a0 / b0, t; t = a0 - q * b0; a0 = b0; b0 = t; t = x - q * x1; x = x1; x1 = t; t = y - q * y1; y = y1; y1 = t; } u1 = x; v1 = y; }
        long u2 = u1 + 7 * P, v2 = v1 - 7 * al;
        i128 K1 = (i128)u1 * al * al + (i128)v1 * P * P, K2 = (i128)u2 * al * al + (i128)v2 * P * P;
        long c1 = modl((i128)2 * (x0 + i) + (i128)h * K1, g), c2 = modl((i128)2 * (x0 + i) + (i128)h * K2, g), c3 = modl((i128)2 * (x0 + i), g);
        long kub1 = 0, kub2 = 0;
        for (long z = 0; z < g; z++) {
            for (int which = 0; which < 2; which++) {
                long c = which ? c2 : c1;
                i128 nu = ((i128)3 * h * z % g2s) * (((i128)z + (i128)c * g) % g2s) % g2s;
                if (nu > g2s / 2) nu -= g2s;
                i128 an = nu < 0 ? -nu : nu;
                if ((double)an < V) { if (which) kub2++; else kub1++; }
            }
        }
        if (kub1 != kub2) uvfail++;
        if (k > kub1) kubfail++;
        int hasCarry = 0;
        for (long t = 0; t < k; t++) {
            long y = Ys[t];
            if (y % G0) { kfail++; continue; }
            long z = y / G0;
            i128 d = H[j2 * B + y] - H[i * B + y];
            if (d % al) { kfail++; continue; }
            i128 Lam = d / al;
            if (H[j3 * B + y] - H[i * B + y] != Lam * P) { kfail++; continue; }
            i128 GG = (i128)G0 * G0;
            if (Lam % GG) { kfail++; continue; }
            i128 nu = Lam / GG;
            i128 want = ((i128)3 * h * z % g2s) * (((i128)z + (i128)c1 * g) % g2s) % g2s;
            if (((nu - want) % g2s) != 0) cfail++;
            i128 an = nu < 0 ? -nu : nu;
            if (!((double)an < V)) kfail++;
            if (!((double)an < V / 2)) mutV++;
            i128 wantC = ((i128)3 * h * z % g2s) * (((i128)z + (i128)c3 * g) % g2s) % g2s;
            if (((nu - wantC) % g2s) != 0) mutC++;
            int carry = (H[i * B + y] != H[j2 * B + y]) || (H[i * B + y] != H[j3 * B + y]);
            if (carry != (nu != 0)) kfail++;
            if (carry) { hasCarry = 1; carries++; }
        }
        if (g2s <= (i128)P * B * A) {
            if (hasCarry) nb1fail++;
            if (!((double)k <= pow(3, 2.0 / 3) * h + 1 + 1e-9)) nb1fail++;
            if (!(k <= h)) nb1weak++;
        } else if (g2s <= (i128)4 * P * B * A && hasCarry) mut4++;
    }
    printf("b=%ld s=%ld Gmax=%ld: triples %ld (hard %ld), carry columns on g>=P triples %ld\n", b, s, G, trip, hard, carries);
    printf("  Lemma K failures %ld (residue form %ld, |Y| <= kub %ld, u,v-independence of kub %ld) | NB1 failures %ld | g<P triples with |Y| > 3^(2/3)h+1: %ld, with a carry column: %ld\n",
           kfail, cfail, kubfail, uvfail, nb1fail, gltP_big, gltP_carry);
    printf("  mutants: |nu| < V/2 fails %ld; c without hK fails %ld; NB1 threshold 4PBA (carry in a triple it would declare non-hard) %ld; NB1 with |Y| <= h fails %ld | largest |Y|/D %.3f, on hard triples %.3f\n",
           mutV, mutC, mut4, nb1weak, maxYD, maxYDhard);
    return 0;
}
