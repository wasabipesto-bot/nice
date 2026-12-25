/* t3.c (C4-M10): test of Lemma T3.  Usage: t3 b s t (needs t | B and B >= t^3 b).  For every triple k1 < k2 < k3 < t:
   group all valid x by their three windows at k_i B/t (computed from n^3), and check that every x in a group is
   congruent to the group's first element modulo L = t^2 b / gcd(t^2 b, 3 Pi).  Mutant: modulus 2L (or L*p for the least
   prime p of b). Reports cases (x compared), failures, mutant failures, and the number of groups meeting two fibres. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static u64 *key, *ord; static int cmp(const void *a, const void *c) { u64 x = key[*(const u64 *)a], y = key[*(const u64 *)c]; return x < y ? -1 : x > y; }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 t = atoll(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, PW = N * B, NX = U - B;
    if (B % t || B < t * t * t * b) { printf("T3 b=%llu s=%d t=%llu: hypothesis fails\n", (unsigned long long)b, s, (unsigned long long)t); return 0; }
    u64 pmin = 2; while (b % pmin) pmin++;
    u64 **W = malloc(sizeof(u64 *) * t);
    for (u64 k = 1; k < t; k++) { W[k] = malloc(8 * NX); for (u64 i = 0; i < NX; i++) { u128 n = (u128)(B + i) * B + k * (B / t); W[k][i] = (u64)(((n * n % PW) * n % PW) / N); } }
    key = malloc(8 * NX); ord = malloc(8 * NX);
    long cases = 0, fail = 0, mut = 0, two = 0;
    for (u64 k1 = 1; k1 < t; k1++) for (u64 k2 = k1 + 1; k2 < t; k2++) for (u64 k3 = k2 + 1; k3 < t; k3++) {
        u64 Pi = (k2 - k1) * (k3 - k2) * (k3 - k1), T2b = t * t * b, L = T2b / gcdu(T2b, 3 * Pi);
        for (u64 i = 0; i < NX; i++) { key[i] = (W[k1][i] * B + W[k2][i]) * B + W[k3][i]; ord[i] = i; }
        qsort(ord, NX, 8, cmp);
        for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && key[ord[j]] == key[ord[i]]) j++;
            u64 x0 = B + ord[i], k0 = (u64)(((u128)x0 * x0 % b) * x0 % b); int tw = 0;
            for (u64 q = i + 1; q < j; q++) { u64 x = B + ord[q]; cases++; u64 d = x > x0 ? x - x0 : x0 - x; if (d % L) fail++; if (d % (L * pmin)) mut++;
                if ((u64)(((u128)x * x % b) * x % b) != k0) tw = 1; }
            if (tw) two++; i = j; } }
    printf("T3 b=%llu s=%d t=%llu: (pair in a 3-column group) cases %ld, failures %ld; mutant (modulus L*%llu) fails %ld; groups meeting two fibres %ld\n",
           (unsigned long long)b, s, (unsigned long long)t, cases, fail, (unsigned long long)pmin, mut, two);
    return 0;
}
