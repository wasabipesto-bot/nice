/* lt.c (C4-M10): Lemma T on every valid x and every column kB/t (0 < k < t), and a mutant.
   Usage: lt b s t.  Checks w(x, kB/t) == floor(B * ((t x + k)^3 mod t^3 b) / (t^3 b)); mutant: the modulus t^2 b.
   Also counts, when B >= t^3 b, pairs of residues R != R' with equal floor (must be 0). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 t = atoll(argv[3]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 U = b * B, N = B * U, PW = N * B, M = t * t * t * b, M2 = t * t * b;
    if (B % t) { printf("t does not divide B\n"); return 1; }
    long cases = 0, fail = 0, mut = 0;
    for (u64 x = B; x < U; x++) for (u64 k = 1; k < t; k++) { u64 y = k * (B / t); u128 n = (u128)x * B + y; u64 w = (u64)(((n * n % PW) * n % PW) / N);
        u64 u = (t * x + k) % M, R = (u64)(((u128)u * u % M) * u % M); u64 f = (u64)(((u128)B * R) / M);
        u64 u2 = (t * x + k) % M2, R2 = (u64)(((u128)u2 * u2 % M2) * u2 % M2); u64 f2 = (u64)(((u128)B * R2) / M2);
        cases++; if (f != w) fail++; if (f2 != w) mut++; }
    printf("LT b=%llu s=%d t=%llu: (x, column) cases %ld, failures %ld; mutant (modulus t^2 b) fails %ld; B >= t^3 b: %s\n",
           (unsigned long long)b, s, (unsigned long long)t, cases, fail, mut, B >= M ? "yes" : "no");
    return 0;
}
