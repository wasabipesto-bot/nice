/* wl.c (referee of W3/C4-M11.md; my own program): Lemma W2, Lemma G and the Fejer step of Theorem S2, b = p prime.
 * Usage: wl p s ystep x0step
 * f(x) = g(x)/N, g(x) = 3 delta x (Bx + sigma), N = pB^2, x in I = [B, pB), N_x = (p - 1)B, K = floor(B/2), q = pB/gcd(3 delta, pB).
 * For every delta in [1, B) and sigma = delta + 2y, y = 0, ystep, 2 ystep, ... (y + delta < B):
 *   Lemma W2: for every 1 <= h < K, |S_h|^2 <= 2 N_x^2/q'_h + N_x (9 + 6 ln pB), q'_h = q/gcd(2h, q); S_h = sum e(h f(x)) with the
 *     phase h g(x) mod N computed exactly in integers (floating error per term about 1e-15; a margin of 1e-6 relative is used).
 *     Mutant: without the error term.
 *   The majorant: (pi^2/(4K))(N_x + 2 sum_h |S_h|) >= S2 (the arc count, as in s2.c) for this (delta, sigma).
 *   Lemma G: for q and every H < K: sum_{h <= H} sqrt gcd(2h, q) <= gamma_p H.  Mutant: gamma = 1.
 *   The Fejer step: for x0 = B, B + x0step, ...: #{x : ||f(x) - f(x0)|| < 1/B} <= (pi^2/(4K)) sum_x F_K(f(x) - f(x0)).
 *     Mutant: the lower bound F_K >= 4K/pi^2 on ||theta|| <= 1/K (twice the range): count of x with ||.|| < 2/B against it.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
static int cmpu(const void *a, const void *c) { u64 p = *(const u64 *)a, q = *(const u64 *)c; return p < q ? -1 : p > q; }
int main(int argc, char **argv) {
    u64 p = atol(argv[1]), s = atol(argv[2]), ystep = atol(argv[3]), x0step = atol(argv[4]); u64 B = 1; for (u64 i = 0; i < s; i++) B *= p;
    u64 U = p * B, N = U * B, nx = U - B, K = B / 2; double Nx = nx, gam = p == 2 ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p);
    u64 *g = malloc(sizeof(u64) * nx), *r = malloc(sizeof(u64) * nx * 2);
    long w2 = 0, w2f = 0, w2m = 0, maj = 0, majf = 0, gf = 0, gm = 0, fe = 0, fef = 0, fem = 0; double w2r = 0, majr = 0, fer = 0;
    for (u64 dl = 1; dl < B; dl++) {
        u64 q = U / gcdu((3 * dl) % U == 0 ? U : (3 * dl) % U, U);
        /* Lemma G for this q */
        { double sum = 0; for (u64 h = 1; h < K; h++) { sum += sqrt((double)gcdu(2 * h, q)); if (sum > gam * h * (1 + 1e-12)) gf++; if (sum > 1.0 * h * (1 + 1e-12)) gm++; } }
        for (u64 y = 0; y + dl < B; y += ystep) { u64 sg = 2 * y + dl;
            for (u64 i = 0; i < nx; i++) { u64 x = B + i; g[i] = (u64)((u128)3 * dl % N * x % N * ((u128)B * x + sg) % N); }
            double sumabs = 0;
            for (u64 h = 1; h < K; h++) { double cr = 0, ci = 0; for (u64 i = 0; i < nx; i++) { u64 ph = (u64)((u128)h * g[i] % N); double a = 2 * M_PI * (double)ph / (double)N; cr += cos(a); ci += sin(a); }
                double S2h = cr * cr + ci * ci; u64 qp = q / gcdu(2 * h, q); double bd = 2 * Nx * Nx / qp + Nx * (9 + 6 * log((double)p * B));
                w2++; if (S2h > bd * (1 + 1e-6)) w2f++; if (S2h > 2 * Nx * Nx / qp * (1 + 1e-6)) w2m++; if (S2h / bd > w2r) w2r = S2h / bd; sumabs += sqrt(S2h); }
            /* arc count */
            for (u64 i = 0; i < nx; i++) r[i] = g[i]; qsort(r, nx, sizeof(u64), cmpu); for (u64 i = 0; i < nx; i++) r[nx + i] = r[i] + N;
            long S = 0; u64 qq = 0; for (u64 i = 0; i < nx; i++) { if (qq < i) qq = i; while (qq < 2 * nx && r[qq] <= r[i] + 2 * U - 2) qq++; if ((long)(qq - i) > S) S = qq - i; }
            double mj = M_PI * M_PI / (4.0 * K) * (Nx + 2 * sumabs); maj++; if (S > mj * (1 + 1e-9)) majf++; if (S / mj > majr) majr = S / mj;
            /* Fejer step */
            for (u64 i0 = 0; i0 < nx; i0 += x0step) { double F = 0; long c = 0, c2 = 0;
                for (u64 i = 0; i < nx; i++) { u64 d = (g[i] + N - g[i0]) % N; double th = (double)d / (double)N; if (th > 0.5) th -= 1.0; double ath = fabs(th);
                    if (ath < 1.0 / B) c++; if (ath < 2.0 / B) c2++;
                    double v = ath < 1e-15 ? (double)K : pow(sin(M_PI * K * th) / sin(M_PI * th), 2) / K; F += v; }
                double rhs = M_PI * M_PI / (4.0 * K) * F; fe++; if (c > rhs * (1 + 1e-9)) fef++; if (c2 > rhs * (1 + 1e-9)) fem++; if (c / rhs > fer) fer = c / rhs; }
        }
    }
    printf("WL p=%lu s=%lu (ystep %lu, x0step %lu): Lemma W2 cases %ld failures %ld (largest |S_h|^2/bound %.4f), mutant without error term fails %ld | majorant (pi^2/4K)(N_x + 2 sum|S_h|) >= arc count: cases %ld failures %ld (largest ratio %.4f) | Lemma G failures %ld, mutant gamma = 1 fails %ld | Fejer step cases %ld failures %ld (largest ratio %.4f), mutant range 2/B fails %ld\n",
           (unsigned long)p, (unsigned long)s, (unsigned long)ystep, (unsigned long)x0step, w2, w2f, w2r, w2m, maj, majf, majr, gf, gm, fe, fef, fer, fem);
    return 0;
}
