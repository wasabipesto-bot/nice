/* Referee of W3/C4-M5.md: the class chain at e = 1 on every class triple, by the pinned definitions (my own program).
 * Usage: kct b s Tmax     (e = 1: L = 2s+1, B = b^s, U = bB, N = bB^2; prefixes x in [B, bB) = [U/b, U))
 * Class triples: x1, x2 = x1 + b*h*al, x3 = x2 + b*h*be (t-gaps h al, h be <= Tmax), all valid x1.
 * Y = all y < B with three equal windows (window = floor(n^3 / b^L) mod B), lifts H = (n^3 mod bB^3 ... ) as exact integers.
 * Checks: LY0c |Y| <= g_c(2 floor((P-1)/g_c) + 1), g_c = gcd(3 b Q_t, B), Q_t = h^2 al be P; AFc (g_c >= P: collinear and
 * y in (B/g_c)Z); Kc (g_c >= P: Lam = (H2-H1)/al divisible by b, Lam/b = (B/g_c)^2 nu, nu = 3hz(z + c g_c) mod g_c^2,
 * |nu| < g_c^2/(PB), |Y| <= kub(c) recounted by brute force); LTc on carry-free triples: |Y| <= 3^(2/3) b^(1/3) h + 1
 * (stated) and my sharper |Y| <= 3^(1/2) h + 1 (h + 1 if 3 does not divide b).
 * Mutants: LY0c with "|Y| <= g_c" (the second term dropped); Kc with V/2; LTc with |Y| <= h/2 + 1. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static long gcdl(long a, long b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { long t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), Tm = atol(argv[3]);
    long B = 1; for (int i = 0; i < s; i++) B *= b; long U = b * B; int L = 2 * s + 1;
    u128 BL = 1; for (int i = 0; i < L; i++) BL *= b; u128 BLS = BL * B; /* b^(L+s) = N*B */
    long x0 = U / b, nx = U - x0;
    long *W = malloc(sizeof(long) * nx * B); i128 *H = malloc(sizeof(i128) * nx * B);
    for (long i = 0; i < nx; i++) for (long y = 0; y < B; y++) {
        u128 n = (u128)(x0 + i) * B + y; u128 c = (n * n % BLS) * n % BLS;
        W[i * B + y] = (long)(c / BL); H[i * B + y] = ((i128)c - (i128)((u128)y * y * y)) / B;
    }
    int three = (b % 3 == 0);
    long ly0m2 = 0, afm = 0; long trip = 0, ly0f = 0, ly0m = 0, aff = 0, kf = 0, kubf = 0, kmV = 0, ltf = 0, lts = 0, ltm = 0, cf = 0; double maxlt = 0, maxkubD = 0;
    long *Ys = malloc(sizeof(long) * B);
    for (long i = 0; i < nx; i++) for (long g1 = 1; g1 <= Tm; g1++) for (long g2 = 1; g2 <= Tm; g2++) {
        long j2 = i + b * g1, j3 = j2 + b * g2; if (j3 >= nx) break;
        long k = 0; for (long y = 0; y < B; y++) if (W[i * B + y] == W[j2 * B + y] && W[i * B + y] == W[j3 * B + y]) Ys[k++] = y;
        trip++;
        long h = gcdl(g1, g2), al = g1 / h, be = g2 / h, P = al + be;
        i128 Qt = (i128)h * h * al * be * P;
        long gc = gcdl((long)((3 * (i128)b * Qt) % B), B); if (gc == 0) gc = B;
        long bound = gc * (2 * ((P - 1) / gc) + 1);
        if (k > bound) ly0f++;
        if (k > gc) ly0m++;
        if (k > 2 * (P - 1)) ly0m2++;
        if (gc < P) { for (long q = 0; q < k; q++) if (Ys[q] % (B / gc)) { afm++; break; } }
        int carry = 0;
        for (long t = 0; t < k; t++) { long y = Ys[t]; if (H[i * B + y] != H[j2 * B + y] || H[i * B + y] != H[j3 * B + y]) carry = 1; }
        if (!carry && k >= 1) { lts++; double a = three ? pow(3, 2.0 / 3) * cbrt((double)b) * h + 1 : cbrt((double)b) * h + 1; if (k > a + 1e-9) ltf++;
            double mine = three ? sqrt(3.0) * h + 1 : h + 1.0; if (k > mine + 1e-9) cf++; if (2 * (k - 1) > h) ltm++; double r = (k - 1.0) / h; if (r > maxlt) maxlt = r; }
        if (gc < P) continue;
        long G0 = B / gc; i128 g2s = (i128)gc * gc; double V = (double)g2s / ((double)P * B);
        long u = 0, v = 0; { long a0 = al, b0 = P, xa = 1, ya = 0, xb = 0, yb = 1; while (b0) { long q = a0 / b0, tt; tt = a0 - q * b0; a0 = b0; b0 = tt; tt = xa - q * xb; xa = xb; xb = tt; tt = ya - q * yb; ya = yb; yb = tt; } u = xa; v = ya; }
        i128 K = (i128)u * al * al + (i128)v * P * P;
        long c = (long)((((i128)2 * (x0 + i) + (i128)b * h * K) % gc + gc) % gc);
        long kub = 0; for (long z = 0; z < gc; z++) { i128 nu = ((i128)3 * h % g2s) * (((i128)z * ((i128)z + (i128)c * gc)) % g2s) % g2s; if (nu > g2s / 2) nu -= g2s; if ((double)(nu < 0 ? -nu : nu) < V) kub++; }
        if (k > kub) kubf++;
        double kd = (double)kub / (h * (al > be ? al : be)); if (kd > maxkubD) maxkubD = kd;
        for (long t = 0; t < k; t++) {
            long y = Ys[t];
            i128 H1 = H[i * B + y], H2 = H[j2 * B + y], H3 = H[j3 * B + y];
            if ((H2 - H1) * P != (H3 - H1) * al) { aff++; continue; }
            if (y % G0) { aff++; continue; }
            if ((H2 - H1) % al) { kf++; continue; }
            i128 Lam = (H2 - H1) / al;
            if (Lam % b) { kf++; continue; }
            i128 Lt = Lam / b; i128 GG = (i128)G0 * G0;
            if (Lt % GG) { kf++; continue; }
            i128 nu = Lt / GG; long z = y / G0;
            i128 want = ((i128)3 * h % g2s) * (((i128)z * ((i128)z + (i128)c * gc)) % g2s) % g2s;
            if ((nu - want) % g2s) kf++;
            double an = (double)(nu < 0 ? -nu : nu); if (!(an < V)) kf++; if (!(an < V / 2)) kmV++;
        }
    }
    printf("b=%ld s=%ld e=1 Tmax=%ld: class triples %ld; LY0c failures %ld (mutant |Y| <= g_c: %ld); AFc failures %ld; Kc failures %ld, |Y| > kub %ld (mutant V/2: %ld); largest kub/D_t %.3f\n",
           b, s, Tm, trip, ly0f, ly0m, aff, kf, kubf, kmV, maxkubD);
    printf("  more mutants: LY0c with |Y| <= 2(P-1) (g_c dropped) fails %ld; AFc divisibility y in (B/g_c)Z also when g_c < P fails %ld\n", ly0m2, afm);
    printf("  LTc: carry-free triples %ld, stated bound failures %ld, my bound (sqrt3 h + 1, or h + 1 if 3 does not divide b) failures %ld, largest (|Y|-1)/h %.3f; mutant |Y| <= h/2 + 1 fails %ld\n",
           lts, ltf, cf, maxlt, ltm);
    return 0;
}
