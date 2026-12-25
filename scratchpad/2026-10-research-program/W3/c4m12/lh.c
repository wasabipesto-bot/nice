/* lh.c (C4-M12): tests of Lemma H and Corollary H at a prime base p (p does not divide t), e = 1.
   Usage: lh p s t Dcap [p s t Dcap ...] (several sets in one process).  For every k prime to t, every pair x < x' (d = x' - x <= Dcap) and every column y = (kB + eps)/t in
   [0, B) (eps = t*y - kB):
   (H) with D = n'^3 - n^3, delta_num = D mod (N B) centred (delta = delta_num / N), f = n^3 mod N:
       "w(x, y) == w(x', y)"  <=>  "0 <= f + delta_num < N"   (Lemma H, exact integers);
   (C) for pairs with u'^3 == u^3 (mod t^2 p), 3d(2u + td) = R + K t p B with |R| <= t p, and (u'^3 - u^3)/(t^2 p) == K k B
       (mod t) (Corollary H's hypotheses): t^2 delta_num == R eps B^2 + 3 d eps^2 B (mod t^2 p B^3).
   Mutants: (H') "|delta_num| < N/2" in place of the fractional condition; (C') without the term 3 d eps^2 B. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static void one(i64 p, int s, i64 t, i64 Dcap);
int main(int argc, char **argv) { for (int i = 1; i + 3 < argc; i += 4) { one(atoll(argv[i]), atoi(argv[i + 1]), atoll(argv[i + 2]), atoll(argv[i + 3])); fflush(stdout); } return 0; }
static void one(i64 p, int s, i64 t, i64 Dcap) {
    i64 B = 1; for (int i = 0; i < s; i++) B *= p; i64 U = p * B; i128 N = (i128)p * B * B, NB = N * B;
    long cH = 0, fH = 0, mH = 0, cC = 0, fC = 0, mC = 0, pairsC = 0;
    for (i64 k = 1; k < t; k++) { i64 g = k, h = t; while (h) { i64 r = g % h; g = h; h = r; } if (g != 1) continue;
        for (i64 x = B; x < U; x++) for (i64 x2 = x + 1; x2 < U && x2 - x <= Dcap; x2++) {
            i64 d = x2 - x; i128 u = (i128)t * x + k, u2 = u + (i128)t * d;
            i128 M3 = (i128)t * t * p; int hyp = 0; i128 R = 0;
            if (((u2 * u2 % M3) * u2 - (u * u % M3) * u) % M3 == 0) {
                i128 L = 3 * (i128)d * (2 * u + (i128)t * d); i128 tpB = (i128)t * p * B; R = L % tpB; if (R > tpB / 2) R -= tpB; if (R < -tpB / 2) R += tpB;
                if (R <= t * p && R >= -t * p) { i128 K = (L - R) / tpB; i128 Q = (u2 * u2 * u2 - u * u * u) / M3; i128 lhs = ((Q - K * k * B) % t + t) % t; if (lhs == 0) hyp = 1; } }
            if (hyp) pairsC++;
            for (i64 y = 0; y < B; y++) { i128 eps = (i128)t * y - (i128)k * B;   /* every integer y: eps = t y - kB, so eps == -kB (mod t) */
                i128 n = (i128)x * B + y, n2 = (i128)x2 * B + y;
                i128 c1 = n * n * n, c2 = n2 * n2 * n2;   /* small sets only */
                i128 w1 = (c1 / N) % B, w2 = (c2 / N) % B; int common = (w1 == w2);
                i128 D = c2 - c1; i128 dn = D % NB; if (dn < 0) dn += NB; if (dn >= NB / 2) dn -= NB;
                i128 f = c1 % N; int pred = (f + dn >= 0 && f + dn < N);
                cH++; if (pred != common) fH++; int mpred = (dn < N / 2 && dn > -N / 2); if (mpred != common) mH++;
                if (hyp) { cC++; i128 M = (i128)t * t * p * B * B * B; i128 l = ((i128)t * t * dn - R * eps * B * B - 3 * (i128)d * eps * eps * B) % M; if (l != 0) fC++;
                    i128 l2 = ((i128)t * t * dn - R * eps * B * B) % M; if (l2 != 0) mC++; } } } }
    printf("LH p=%lld s=%d t=%lld Dcap=%lld: Lemma H cases %ld failures %ld (mutant fails %ld); Corollary H pairs %ld, cases %ld failures %ld (mutant fails %ld)\n",
           (long long)p, s, (long long)t, (long long)Dcap, cH, fH, mH, pairsC, cC, fC, mC);
}
