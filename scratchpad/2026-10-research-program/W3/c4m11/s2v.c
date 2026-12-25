/* s2v.c (C4-M11): test of Theorem S2 at a prime base b = p.
   Usage: s2v p s.  For every pair of columns y < y' (delta = y' - y, sigma = y + y'), S2(delta, sigma) = the largest number
   of valid x in [B, pB) whose g(x) = 3 delta x (B x + sigma) mod N (N = p B^2) lie in 2U - 1 consecutive residues (cyclic),
   U = pB: the bound of Lemma 2C ([M9]) for every (W*) rectangle containing the columns y, y'.  Checks, for every pair:
   (S) S2 <= the bound of Theorem S2 for this delta:
       (pi^2/(4K)) * ( Nx + 2(K-1) * ( sqrt2 * gamma_p * Nx / sqrt(q) + sqrt(Nx (9 + 6 ln(pB))) ) ),
       Nx = (p-1)B prefixes, K = floor(B/2), q = pB / gcd(3 delta, pB), gamma_p = 1 + p^(-1/2) (p odd), 1 + sqrt2 (p = 2);
   (U) S2 <= 30 B (the uniform form).
   Mutant (M): S2 <= Nx / sqrt(q) (the shape of the main term with constant 1).
   Reports max S2 / B by v = v_p(delta), max S2 / bound, max S2 / (Nx/sqrt q), and the true largest |X| with the two
   columns (from the windows) at the pair maximising S2. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static int cmp(const void *a, const void *c) { u64 x = *(const u64 *)a, y = *(const u64 *)c; return x < y ? -1 : x > y; }
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
int main(int argc, char **argv) {
    u64 p = atoi(argv[1]); int s = atoi(argv[2]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= p; u64 U = p * B, N = B * U, X0 = B, NX = U - B, PW = N * B;
    u64 *v = malloc(16 * NX); u64 K = B / 2;
    double gam = (p == 2) ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p), L = log((double)(p * B)), Nx = (double)NX;
    double mxv[64] = {0}, mxr = 0, mxm = 0, mxS = 0; long pairs = 0, fS = 0, fU = 0, fM = 0; u64 bd = 0, bs = 0, best = 0;
    for (u64 d = 1; d < B; d++) {
        int vv = 0; { u64 t = d; while (t % p == 0) { t /= p; vv++; } }
        u64 q = (p * B) / gcdu((3 * d) % (p * B) ? (3 * d) % (p * B) : p * B, p * B);
        double bound = (M_PI * M_PI / (4.0 * K)) * (Nx + 2.0 * (K - 1) * (sqrt(2.0) * gam * Nx / sqrt((double)q) + sqrt(Nx * (9 + 6 * L))));
        double mut = Nx / sqrt((double)q);
        for (u64 sg = d; sg + d <= 2 * (B - 1); sg += 2) {
            for (u64 i = 0; i < NX; i++) { u64 x = X0 + i; v[i] = (u64)(((u128)3 * d % N) * (((u128)x * ((u128)B * x + sg)) % N) % N); }
            qsort(v, NX, 8, cmp); for (u64 i = 0; i < NX; i++) v[NX + i] = v[i] + N;
            u64 j = 0, m = 0; for (u64 i = 0; i < NX; i++) { if (j < i) j = i; while (j < i + NX && v[j] - v[i] <= 2 * U - 2) j++; if (j - i > m) m = j - i; }
            pairs++;
            if ((double)m > bound + 1e-9) fS++; if (m > 30 * B) fU++; if ((double)m > mut + 1e-9) fM++;
            if (m / (double)B > mxv[vv]) mxv[vv] = m / (double)B;
            if (m / bound > mxr) mxr = m / bound; if (m / mut > mxm) mxm = m / mut;
            if (m > best) { best = m; bd = d; bs = sg; }
        }
    }
    u64 bestT = 0;
    { u64 y = (bs - bd) / 2, y2 = (bs + bd) / 2; u64 *key = malloc(8 * NX);
      for (u64 i = 0; i < NX; i++) { u64 x = X0 + i; u128 n = (u128)x * B + y, n2 = (u128)x * B + y2;
        u64 w1 = (u64)(((n * n % PW) * n % PW) / N), w2 = (u64)(((n2 * n2 % PW) * n2 % PW) / N); key[i] = w1 * B + w2; }
      qsort(key, NX, 8, cmp); u64 run = 1; for (u64 i = 1; i <= NX; i++) { if (i < NX && key[i] == key[i - 1]) run++; else { if (run > bestT) bestT = run; run = 1; } } }
    (void)mxS;
    printf("S2V p=%llu s=%d: pairs %ld; failures of Theorem S2 %ld, of S2 <= 30B %ld; mutant S2 <= Nx/sqrt(q) fails %ld; max S2/bound %.4f, max S2/(Nx/sqrt q) %.3f; max S2/B by v:",
           (unsigned long long)p, s, pairs, fS, fU, fM, mxr, mxm);
    for (int vv = 0; vv < s; vv++) printf(" v=%d:%.3f", vv, mxv[vv]);
    printf("; largest S2 = %llu = %.3f B at delta %llu sigma %llu, true |X| there %llu\n", (unsigned long long)best, best / (double)B, (unsigned long long)bd, (unsigned long long)bs, (unsigned long long)bestT);
    return 0;
}
