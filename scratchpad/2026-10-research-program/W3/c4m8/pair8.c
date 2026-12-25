/* pair8.c (C4-M8): the two-column count at e = 1.  For y < y' in [0, B) (delta = y' - y, sigma = y + y'), every
   (W*) rectangle X x Y with y, y' in Y has, for all x in X, H_y'(x) - H_y(x) in one open interval of length 2U, and
   H_y'(x) - H_y(x) == q(x) := 3 delta x (B x + sigma) (mod N).  So |X| <= S2(delta, sigma) := the largest number of
   valid x whose q(x) mod N lie in 2U - 1 consecutive residues (circular).  This program computes S2 for every pair
   (or, with STEP > 1, for delta in steps of STEP) and reports max S2 / b^s, max S2 / b^(s+1/3), and the true pair
   count T2(y, y') = the largest number of valid x with equal windows at y AND at y' (exact, from the windows) for the
   maximising pair.  Usage: pair8 b s STEP.   B = b^s, U = b^(s+1), N = B U, valid x in [B, bB). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static int cmp(const void *a, const void *b) { u64 x = *(const u64 *)a, y = *(const u64 *)b; return x < y ? -1 : x > y; }
int main(int argc, char **argv) {
    u64 b = atoi(argv[1]); int s = atoi(argv[2]); u64 STEP = argc > 3 ? atoll(argv[3]) : 1;
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, X0 = B, NX = U - B, PW = N * B;
    u64 *v = malloc(8 * NX * 2);
    u64 best = 0, bd = 0, bs = 0, bestT = 0; long pairs = 0;
    for (u64 d = 1; d < B; d += STEP) for (u64 sg = d; sg + d <= 2 * (B - 1); sg += 2) {
        for (u64 i = 0; i < NX; i++) { u64 x = X0 + i; v[i] = (u64)(((u128)3 * d % N) * (((u128)x * ((u128)B * x + sg)) % N) % N); }
        qsort(v, NX, 8, cmp);
        for (u64 i = 0; i < NX; i++) v[NX + i] = v[i] + N;
        u64 j = 0, m = 0;
        for (u64 i = 0; i < NX; i++) { if (j < i) j = i; while (j < i + NX && v[j] - v[i] <= 2 * U - 2) j++; if (j - i > m) m = j - i; }
        pairs++;
        if (m > best) { best = m; bd = d; bs = sg; }
    }
    /* true pair count for the maximising pair */
    { u64 y = (bs - bd) / 2, y2 = (bs + bd) / 2; u64 *key = malloc(8 * NX);
      for (u64 i = 0; i < NX; i++) { u64 x = X0 + i; u128 n = (u128)x * B + y, n2 = (u128)x * B + y2;
        u64 w1 = (u64)(((n * n % PW) * n % PW) / N), w2 = (u64)(((n2 * n2 % PW) * n2 % PW) / N); key[i] = w1 * B + w2; }
      qsort(key, NX, 8, cmp); u64 run = 1; for (u64 i = 1; i <= NX; i++) { if (i < NX && key[i] == key[i - 1]) run++; else { if (run > bestT) bestT = run; run = 1; } }
      free(key); }
    double bs1 = pow((double)b, s), bs13 = pow((double)b, s + 1.0 / 3);
    printf("b=%llu s=%d STEP=%llu pairs %ld: max S2 = %llu (delta %llu, sigma %llu) = %.3f b^s = %.3f b^(s+1/3) = %.3f b^(s+2/3); true count at that pair %llu\n",
           (unsigned long long)b, s, (unsigned long long)STEP, pairs, (unsigned long long)best, (unsigned long long)bd, (unsigned long long)bs,
           best / bs1, best / bs13, best / pow((double)b, s + 2.0 / 3), (unsigned long long)bestT);
    return 0;
}
