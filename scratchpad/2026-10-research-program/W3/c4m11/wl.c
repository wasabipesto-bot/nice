/* wl.c (C4-M11): tests of the lemmas inside Theorem S2 at a prime base b = p.
   Usage: wl p s SSTEP.  For every delta in [1, B) and every sigma = delta, delta + 2*SSTEP, ... (sigma + delta <= 2B - 2):
   f(x) = (3 delta x (B x + sigma) mod N) / N for x in [B, pB) (N = p B^2), and for every h in [1, K), K = floor(B/2):
   (W) Lemma W2: |S_h|^2 <= 2 Nx^2 / q'_h + Nx (9 + 6 ln(pB)), S_h = sum_x e(h f(x)), q'_h = q / gcd(2h, q),
       q = pB / gcd(3 delta, pB), Nx = (p - 1) B.
   (G) Lemma G: sum_{h=1}^{K-1} sqrt(gcd(2h, q)) <= (K - 1) * gamma_p (gamma_p = 1 + p^(-1/2), p odd; 1 + sqrt2, p = 2).
   (F) the Fejer step: for the arc of length 2/B centred at each f(x0), x0 in [B, pB) (every x0 when Nx <= 4000, else
       every 7th), #{x : f(x) in the open arc} <= (pi^2/(4K)) * sum_x F_K(f(x) - f(x0)), F_K the Fejer kernel.
   Mutants: (W') |S_h|^2 <= Nx^2 / q'_h + Nx;  (G') gamma_p replaced by 1. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <complex.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
int main(int argc, char **argv) {
    u64 p = atoi(argv[1]); int s = atoi(argv[2]); u64 SSTEP = atoll(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= p; u64 U = p * B, N = B * U, NX = U - B, K = B / 2;
    double gam = (p == 2) ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p), L = log((double)(p * B)), Nx = (double)NX;
    double *f = malloc(sizeof(double) * NX);
    long cW = 0, fW = 0, mW = 0, cG = 0, fG = 0, mG = 0, cF = 0, fF = 0; double rW = 0;
    for (u64 d = 1; d < B; d++) {
        u64 g3 = (3 * d) % (p * B); u64 q = (p * B) / gcdu(g3 ? g3 : p * B, p * B);
        double sg = 0; for (u64 h = 1; h < K; h++) sg += sqrt((double)gcdu((2 * h) % q ? (2 * h) % q : q, q));
        cG++; if (sg > (K - 1) * gam + 1e-9) fG++; if (sg > (K - 1) + 1e-9) mG++;
        for (u64 sgm = d; sgm + d <= 2 * (B - 1); sgm += 2 * SSTEP) {
            for (u64 i = 0; i < NX; i++) { u64 x = B + i; f[i] = (double)(u64)(((u128)3 * d % N) * (((u128)x * ((u128)B * x + sgm)) % N) % N) / (double)N; }
            double complex Sh[1024];
            for (u64 h = 1; h < K && h < 1024; h++) { double complex S = 0; for (u64 i = 0; i < NX; i++) S += cexp(2 * M_PI * I * (double)h * f[i]);
                Sh[h] = S; u64 qh = q / gcdu((2 * h) % q ? (2 * h) % q : q, q); double a2 = creal(S) * creal(S) + cimag(S) * cimag(S);
                double bnd = 2 * Nx * Nx / qh + Nx * (9 + 6 * L); cW++; if (a2 > bnd * (1 + 1e-9)) fW++; if (a2 > (Nx * Nx / qh + Nx) * (1 + 1e-9)) mW++; if (a2 / bnd > rW) rW = a2 / bnd; }
            if (K < 1024) {
                u64 step = NX <= 4000 ? 1 : 7;
                for (u64 i0 = 0; i0 < NX; i0 += step) { double th0 = f[i0]; long cnt = 0; double sumF = 0;
                    for (u64 i = 0; i < NX; i++) { double t = f[i] - th0; t -= floor(t + 0.5); if (fabs(t) < 1.0 / B) cnt++;
                        double fk; double st = sin(M_PI * t); if (fabs(st) < 1e-15) fk = K; else { double r = sin(M_PI * K * t) / st; fk = r * r / K; } sumF += fk; }
                    cF++; if ((double)cnt > M_PI * M_PI / (4.0 * K) * sumF * (1 + 1e-9) + 1e-9) fF++; }
            }
        }
    }
    printf("WL p=%llu s=%d sigma-step %llu: Lemma W2 cases %ld failures %ld (max ratio %.4f), mutant fails %ld; Lemma G cases %ld failures %ld, mutant fails %ld; Fejer step cases %ld failures %ld\n",
           (unsigned long long)p, s, (unsigned long long)SSTEP, cW, fW, rW, mW, cG, fG, mG, cF, fF);
    return 0;
}
