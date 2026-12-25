/* lh.c (referee of W3/C4-M12.md; my own program from the pinned definition, e = 1, b = p prime: B = p^s, N = pB^2,
 * n = xB + y, w = floor(n^3/N) mod B, H(x, y) = (n^3 mod NB - y^3)/B; exact integers).
 * Modes:
 *  H p s t cap   Lemma H and Corollary H: every k in [1, t), every pair x < x' with d = x' - x <= cap, every y in [0, B)
 *                (eps = ty - kB, u = tx + k):
 *                (a) the expansion t^3 (n'^3 - n^3) = (u'^3 - u^3) B^3 + 3td(2u + td) eps B^2 + 3td eps^2 B;
 *                (b) the criterion: equal windows <=> 0 <= (n^3 mod N) + D < N, D = n'^3 - n^3 reduced mod BN into [-BN/2, BN/2);
 *                (c) Corollary H on every pair meeting its hypotheses (u'^3 = u^3 mod t^2 p; R = centred residue of 3d(2u + td)
 *                    mod tpB, K = (3d(2u + td) - R)/(tpB); A = (u'^3 - u^3)/(t^2 p) = K k B mod t):
 *                    t^2 D/B = R eps B + 3d eps^2 (mod t^2 p B^2).
 *                Mutants: (b) without the fractional part (|D| < N/2); (c) without the quadratic term.
 *  C             the two hand checks at p = 31, s = 2, t = 2, k = 1: pairs (6826, 7038) and (7038, 7540).
 *  R p s cap     Lemma RUN: every pair with d <= cap, q = 1..6, every maximal run y, y+q, ... of common columns with L >= 3:
 *                hypothesis 6dq^2 + 4pB < pB^2; exact second difference r = 6dq^2 on the run; L <= 2 sqrt(2pB/(3dq^2)) + 2.
 *                Also counted: runs above the unproved sharper cap (+1).  Mutant: the cap without the factor 2.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static i128 md(i128 a, i128 m) { i128 r = a % m; return r < 0 ? r + m : r; }
static i128 cen(i128 a, i128 m) { i128 r = md(a, m); if (2 * r >= m) r -= m; return r; } /* into [-m/2, m/2) */
int main(int argc, char **argv) {
    char mode = argv[1][0];
    if (mode == 'C') {
        i128 p = 31, B = 961, N = p * B * B, t = 2, k = 1; long prs[2][2] = {{6826, 7038}, {7038, 7540}};
        for (int q = 0; q < 2; q++) { i128 x = prs[q][0], x2 = prs[q][1], d = x2 - x, u = t * x + k, u2 = t * x2 + k;
            i128 c3 = md(u2 * u2 * u2 - u * u * u, t * t * p); i128 v = 3 * d * (2 * u + t * d); i128 R = cen(v, t * p * B), K = (v - R) / (t * p * B);
            i128 A = c3 == 0 ? (u2 * u2 * u2 - u * u * u) / (t * t * p) : 0;
            printf("hand check p=31 t=2 k=1 pair (%ld, %ld): d = %ld, u mod p = %ld, u' mod p = %ld, u^3 mod p = %ld, u'^3 mod p = %ld; u'^3 = u^3 mod t^2 p: %s; R = %ld, K = %ld (%s); A = (u'^3 - u^3)/(t^2 p) %s; A = K k B mod t: %s; x^3 mod p: %ld, %ld\n",
                   (long)x, (long)x2, (long)d, (long)md(u, p), (long)md(u2, p), (long)md(u * u * u, p), (long)md(u2 * u2 * u2, p), c3 == 0 ? "yes" : "no", (long)R, (long)K, (K & 1) ? "odd" : "even",
                   c3 == 0 ? ((A & 1) ? "odd" : "even") : "(n/a)", c3 == 0 ? (md(A - K * k * B, t) == 0 ? "yes" : "no") : "(n/a)", (long)md(x * x * x, p), (long)md(x2 * x2 * x2, p)); }
        return 0;
    }
    i128 p = atol(argv[2]), s = atol(argv[3]); i128 B = 1; for (int i = 0; i < s; i++) B *= p; i128 N = p * B * B, NB = N * B; long nx = (long)(p * B - B);
    if (mode == 'H') {
        i128 t = atol(argv[4]); long cap = atol(argv[5]); long ca = 0, fa = 0, fb = 0, mb = 0, cc = 0, fc = 0, mc = 0, alig = 0, common = 0;
        for (i128 k = 1; k < t; k++) for (long i = 0; i < nx; i++) for (long j = i + 1; j < nx && j - i <= cap; j++) {
            i128 x = B + i, x2 = B + j, d = x2 - x, u = t * x + k, u2 = t * x2 + k;
            i128 cu = u2 * u2 * u2 - u * u * u; int hyp = 0; i128 R = 0, eps0 = 0, A = 0; (void)eps0;
            i128 v = 3 * d * (2 * u + t * d);
            if (md(cu, t * t * p) == 0) { R = cen(v, t * p * B); i128 K = (v - R) / (t * p * B); A = cu / (t * t * p); if (md(A - K * k * B, t) == 0) { hyp = 1; alig++; } }
            for (i128 y = 0; y < B; y++) { i128 eps = t * y - k * B; i128 n = x * B + y, n2 = x2 * B + y;
                i128 lhs = t * t * t * (n2 * n2 * n2 - n * n * n), rhs = cu * B * B * B + 3 * t * d * (2 * u + t * d) * eps * B * B + 3 * t * d * eps * eps * B; ca++; if (lhs != rhs) fa++;
                i128 w1 = (n * n * n / N) % B, w2 = (n2 * n2 * n2 / N) % B; int eq = w1 == w2; common += eq;
                i128 D = cen(n2 * n2 * n2 - n * n * n, NB); i128 f = md(n * n * n, N); int crit = (f + D >= 0 && f + D < N); if (crit != eq) fb++;
                int mut = (2 * D < N && 2 * D > -N); if (mut != eq) mb++;
                if (hyp) { cc++; i128 lhs2 = t * t * (D / B), r1 = R * eps * B + 3 * d * eps * eps, r2 = R * eps * B; if (D % B) fc++; if (md(lhs2 - r1, t * t * p * B * B)) fc++; if (md(lhs2 - r2, t * t * p * B * B)) mc++; } } }
        printf("H p=%ld s=%ld t=%ld cap=%ld: (pair, column, k) cases %ld (common %ld); expansion failures %ld; criterion failures %ld, mutant without the fractional part fails %ld | aligned pairs (Corollary H hypotheses) %ld, cases %ld, failures %ld, mutant without the quadratic term fails %ld\n",
               (long)p, (long)s, (long)t, cap, ca, common, fa, fb, mb, alig, cc, fc, mc);
        return 0;
    }
    if (mode == 'R') {
        long cap = atol(argv[4]); i128 *H = malloc(sizeof(i128) * nx * (long)B); i128 *W = malloc(sizeof(i128) * nx * (long)B);
        for (long i = 0; i < nx; i++) for (i128 y = 0; y < B; y++) { i128 n = (B + i) * B + y; i128 c = md(n * n % NB * n, NB); H[i * (long)B + (long)y] = (c - y * y * y) / B; W[i * (long)B + (long)y] = c / N; }
        long runs = 0, hypf = 0, quadf = 0, capf = 0, cap1 = 0, mut = 0, maxL = 0; double maxrat = 0; char *cm = malloc((long)B);
        for (long i = 0; i < nx; i++) for (long j = i + 1; j < nx && j - i <= cap; j++) { long d = j - i;
            for (long y = 0; y < (long)B; y++) cm[y] = W[i * (long)B + y] == W[j * (long)B + y];
            for (long q = 1; q <= 6; q++) for (long y0 = 0; y0 < q && y0 < (long)B; y0++) {
                long y = y0; while (y < (long)B) { if (!cm[y]) { y += q; continue; } long st = y; while (y < (long)B && cm[y]) y += q; long L = (y - st) / q;
                    if (L >= 3) { runs++; i128 lhsh = 6 * (i128)d * q * q + 4 * p * B; int hyp = lhsh < p * B * B; if (!hyp) hypf++;
                        for (long a = 0; a + 2 < L; a++) { long ya = st + a * q; i128 r0 = H[j * (long)B + ya] - H[i * (long)B + ya], r1 = H[j * (long)B + ya + q] - H[i * (long)B + ya + q], r2 = H[j * (long)B + ya + 2 * q] - H[i * (long)B + ya + 2 * q];
                            if (hyp && r2 - 2 * r1 + r0 != 6 * (i128)d * q * q) quadf++; }
                        double c2 = 2 * sqrt(2.0 * (double)(p * B) / (3.0 * d * q * q)); if (hyp && L > c2 + 2 + 1e-9) capf++; if (hyp && L > c2 + 1 + 1e-9) cap1++; if (hyp && L > c2 / 2 + 2 + 1e-9) mut++;
                        if (L > maxL) maxL = L; if (L / (c2 + 2) > maxrat) maxrat = L / (c2 + 2); } } } }
        printf("R p=%ld s=%ld cap=%ld: runs of >= 3 terms (q = 1..6) %ld; outside the hypothesis %ld; second difference != 6dq^2 %ld; L > 2 sqrt(2pB/(3dq^2)) + 2 (the lemma): %ld; L > ... + 1 (the sharper, unproved cap): %ld; mutant without the factor 2 fails %ld; longest run %ld, largest L/cap %.3f\n",
               (long)p, (long)s, cap, runs, hypf, quadf, capf, cap1, mut, maxL, maxrat);
        return 0;
    }
    return 1;
}
