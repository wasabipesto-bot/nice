/* lx.c (C4-M9): test of Lemma X (prime base b = p: a common column y of two prefixes in different fibres has
   v_p(y) <= floor(s/2)).  Usage: lx p s Dcap.  Every pair x < x' of valid prefixes in different fibres with
   x' - x <= Dcap, every common column y (direct windows).  Reports cases, failures, the largest v_p(y) seen, and the
   mutant "v_p(y) <= floor(s/2) - 1" (fails where a column with v_p(y) = floor(s/2) occurs).
   B = p^s, U = pB, N = BU, valid x in [B, pB). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 p = atoi(argv[1]); int s = atoi(argv[2]); u64 Dcap = atoll(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= p; u64 U = p * B, N = B * U, PW = N * B, NX = U - B;
    uint32_t *W = malloc(4 * NX * B); u64 *kap = malloc(8 * NX); int *vy = malloc(sizeof(int) * B);
    for (u64 y = 0; y < B; y++) { int v = 0; u64 t = y; if (!t) v = s; else while (t % p == 0) { t /= p; v++; } vy[y] = v; }
    for (u64 i = 0; i < NX; i++) { u64 x = B + i; kap[i] = (u64)(((u128)x * x % p) * x % p);
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); } }
    long cases = 0, fail = 0, mut = 0; int vmax = -1;
    for (u64 i = 0; i < NX; i++) for (u64 j = i + 1; j < NX && j - i <= Dcap; j++) { if (kap[i] == kap[j]) continue;
        for (u64 y = 0; y < B; y++) if (W[i * B + y] == W[j * B + y]) { cases++; int v = vy[y]; if (v > vmax) vmax = v; if (v > s / 2) fail++; if (v > s / 2 - 1) mut++; } }
    printf("LX p=%llu s=%d Dcap=%llu: (cross pair, y) cases %ld, failures %ld, largest v_p(y) %d (bound %d); mutant (v <= %d) fails %ld\n",
           (unsigned long long)p, s, (unsigned long long)Dcap, cases, fail, vmax, s / 2, s / 2 - 1, mut);
    return 0;
}
