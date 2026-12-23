/* EX-B experiment: rational phases of a full permutation (Lemma 2 of turn 3).
 * Input lines on stdin: label b M d_0 ... d_{M-1}
 * For every q <= QMAX with gcd(q,b)=1 the exact histogram N_k = #{sigma : S_sigma == k mod q}
 * over all M! bijections sigma of positions 0..M-1 onto D is computed in int64 by a subset DP
 * (S_sigma = sum_j b^j sigma(j)); then E_sigma e(pS/q) = (1/M!) sum_k N_k e(pk/q) (long double).
 * Output: Fourier bias of D, sum over reduced p/q, q <= Q, q not dividing b-1, of |E|, at several Q;
 * the largest terms; the deviation from 1 of |E| on the frequencies a/(b-1) (must be 0).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

#ifndef QMAX
#define QMAX 200
#endif
static const int QS[] = {10, 20, 40, 60, 100, 150, 200};
#define NQS 7

static int gcd(int a, int b) { while (b) { int t = a % b; a = b; b = t; } return a; }

int main(void) {
    char label[64];
    int b, M;
    static long long f[1 << 13][QMAX];
    static long double perq[QMAX + 1];
    const long double TAU = 6.283185307179586476925286766559L;
    while (scanf("%63s %d %d", label, &b, &M) == 3) {
        int D[16];
        for (int i = 0; i < M; i++) if (scanf("%d", &D[i]) != 1) return 1;
        long double fact = 1; for (int i = 2; i <= M; i++) fact *= i;
        /* Fourier bias max_{h != 0} |mean_{d in D} e(hd/b)| */
        long double bias = 0;
        for (int h = 1; h < b; h++) {
            long double re = 0, im = 0;
            for (int i = 0; i < M; i++) { long double a = TAU * (long double)((h * D[i]) % b) / b; re += cosl(a); im += sinl(a); }
            long double m = sqrtl(re * re + im * im) / M; if (m > bias) bias = m;
        }
        long double cum = 0, oncong_dev = 0; long nfrac = 0;
        int qi = 0; long double cumQ[NQS]; long nQ[NQS];
        long double topv[5] = {0}; int topp[5] = {0}, topq[5] = {0};
        int full = (1 << M) - 1;
        for (int q = 1; q <= QMAX; q++) {
            perq[q] = 0;
            if (gcd(q, b) == 1) {
                int w[16]; long long pw = 1 % q;
                for (int j = 0; j < M; j++) { w[j] = (int)pw; pw = (pw * b) % q; }
                memset(f[0], 0, sizeof(long long) * q); f[0][0] = 1;
                for (int mask = 1; mask <= full; mask++) {
                    int j = __builtin_popcount(mask) - 1;
                    long long *out = f[mask]; memset(out, 0, sizeof(long long) * q);
                    for (int i = 0; i < M; i++) if (mask >> i & 1) {
                        long long *in = f[mask ^ (1 << i)];
                        int sh = (int)(((long long)w[j] * D[i]) % q);
                        for (int k = 0; k < q; k++) { int t = k + sh; if (t >= q) t -= q; out[t] += in[k]; }
                    }
                }
                long long tot = 0; for (int k = 0; k < q; k++) tot += f[full][k];
                if ((long double)tot != fact) { fprintf(stderr, "count error\n"); return 2; }
                int oncong = ((b - 1) % q == 0);
                for (int p = 0; p < q; p++) {
                    if (gcd(p, q) != 1) continue;
                    long double re = 0, im = 0;
                    for (int k = 0; k < q; k++) if (f[full][k]) {
                        long double a = TAU * (long double)((long long)p * k % q) / q;
                        re += f[full][k] * cosl(a); im += f[full][k] * sinl(a);
                    }
                    long double v = sqrtl(re * re + im * im) / fact;
                    if (oncong) { long double dv = fabsl(v - 1); if (dv > oncong_dev) oncong_dev = dv; continue; }
                    cum += v; nfrac++; perq[q] += v;
                    for (int t = 0; t < 5; t++) if (v > topv[t]) {
                        for (int u = 4; u > t; u--) { topv[u] = topv[u-1]; topp[u] = topp[u-1]; topq[u] = topq[u-1]; }
                        topv[t] = v; topp[t] = p; topq[t] = q; break;
                    }
                }
            }
            while (qi < NQS && QS[qi] == q) { cumQ[qi] = cum; nQ[qi] = nfrac; qi++; }
        }
        printf("%s b=%d M=%d dens=%.3f bias=%.3Lf D=", label, b, M, (double)M / b, bias);
        for (int i = 0; i < M; i++) printf("%d%s", D[i], i + 1 < M ? "," : "");
        printf(" oncong_dev=%.1Le\n", oncong_dev);
        printf("   sum|E| at Q:");
        for (int t = 0; t < NQS; t++) printf(" %d:%.4Lf", QS[t], cumQ[t]);
        printf("\n   random-benchmark (n_frac*sqrt(pi/(4 M!))):");
        for (int t = 0; t < NQS; t++) printf(" %d:%.4Lf", QS[t], nQ[t] * sqrtl(3.14159265358979323846L / (4 * fact)));
        printf("\n   top:");
        for (int t = 0; t < 5; t++) printf(" %d/%d:%.4Lf", topp[t], topq[t], topv[t]);
        printf("\n   perq:");
        for (int q = 1; q <= QMAX; q++) if (perq[q] > 0) printf(" %d:%.5Lf", q, perq[q]);
        printf("\n");
        fflush(stdout);
    }
    return 0;
}
