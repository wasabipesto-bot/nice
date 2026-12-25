/* per10.c (C4-M10): the rectangles X x {k1 B/t, k2 B/t} through Lemma T, by residues (no windows computed).
   Usage: per10 b s t k1 k2.  For x mod L = t^2 b the residues R_k = (t x + k)^3 mod t^3 b (k = k1, k2) depend only on
   x mod L.  Residues with equal (R_k1, R_k2) give prefixes with equal windows at both columns (Lemma T), for every s
   with t | B; when B >= t^3 b the converse holds too, and the largest group is the largest X with these two columns.
   Reports the largest group meeting >= 2 fibres: the number of residues mod L, mod t*b, mod b, of fibres, and
   |X| = the number of valid x in [B, bB) in these residues (exact count), with |X||Y|/b^s and /b^(s+1/3) (|Y| = 2),
   against the formula 2^k (b - 1) B / (3b) of Theorem F3 when t = 3 (k = number of primes = 1 mod 3 dividing b). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static int cmp(const void *a, const void *c) { const u64 *x = a, *y = c; return x[0] < y[0] ? -1 : x[0] > y[0] ? 1 : (x[1] < y[1] ? -1 : x[1] > y[1]); }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 t = atoll(argv[3]), k1 = atoll(argv[4]), k2 = atoll(argv[5]);
    u128 B = 1; for (int i = 0; i < s; i++) B *= b; u128 U = B * b;
    u64 L = t * t * b, M = t * t * t * b;
    u64 *a = malloc(8 * 3 * L);
    for (u64 r = 0; r < L; r++) { u64 u1 = (t * r + k1) % M, u2 = (t * r + k2) % M;
        u64 R1 = (u64)(((u128)u1 * u1 % M) * u1 % M), R2 = (u64)(((u128)u2 * u2 % M) * u2 % M);
        a[3 * r] = R1; a[3 * r + 1] = R2; a[3 * r + 2] = r; }
    /* sort triples by (R1, R2): pack R1*M + R2 into the first word */
    u64 *k = malloc(16 * L); for (u64 r = 0; r < L; r++) { k[2 * r] = a[3 * r] * M + a[3 * r + 1]; k[2 * r + 1] = r; }
    qsort(k, L, 16, cmp);
    u128 best = 0; u64 bi = 0, bl = 0, bf = 0;
    for (u64 i = 0; i < L; ) { u64 j = i; while (j < L && k[2 * j] == k[2 * i]) j++;
        /* fibres */
        u64 k0 = 0; int two = 0; for (u64 q = i; q < j; q++) { u64 r = k[2 * q + 1] % b; u64 kk = (u64)(((u128)r * r % b) * r % b); if (q == i) k0 = kk; else if (kk != k0) two = 1; }
        if (two) { u128 cnt = 0; for (u64 q = i; q < j; q++) { u64 r = k[2 * q + 1];
                /* number of x in [B, bB) with x = r mod L */
                u128 hi = (U > r) ? (U - 1 - r) / L + 1 : 0, lo = (B > r) ? (B - 1 - r) / L + 1 : 0; cnt += hi - lo; }
            if (cnt > best) { best = cnt; bi = i; bl = j - i; } }
        i = j; }
    if (!best) { printf("b=%llu s=%d t=%llu k=(%llu,%llu): no group meets two fibres\n", (unsigned long long)b, s, (unsigned long long)t, (unsigned long long)k1, (unsigned long long)k2); return 0; }
    char *sb = calloc(b, 1), *sf = calloc(b, 1), *stb = calloc(t * b, 1); u64 cb = 0, cf = 0, ctb = 0;
    for (u64 q = bi; q < bi + bl; q++) { u64 r = k[2 * q + 1]; if (!sb[r % b]) { sb[r % b] = 1; cb++; } if (!stb[r % (t * b)]) { stb[r % (t * b)] = 1; ctb++; }
        u64 kk = (u64)(((u128)(r % b) * (r % b) % b) * (r % b) % b); if (!sf[kk]) { sf[kk] = 1; cf++; } }
    int kp = 0; { u64 n = b; for (u64 p = 2; p <= n; p++) if (n % p == 0) { if (p % 3 == 1) kp++; while (n % p == 0) n /= p; } }
    double Bd = (double)B, bs = pow((double)b, s), pred = (t == 3) ? (double)(1u << kp) * (double)(b - 1) * Bd / (3.0 * b) : 0;
    printf("b=%llu s=%d t=%llu k=(%llu,%llu) exact=%s: largest two-fibre group: residues mod t^2 b %llu, mod t b %llu, mod b %llu, fibres %llu; |X| = %.0f; |X||Y|/b^s = %.4f, /b^(s+1/3) = %.4f; k(primes = 1 mod 3) = %d, formula |X| = %.1f\n",
           (unsigned long long)b, s, (unsigned long long)t, (unsigned long long)k1, (unsigned long long)k2, (B >= (u128)M) ? "yes" : "no (lower bound)",
           (unsigned long long)bl, (unsigned long long)ctb, (unsigned long long)cb, (unsigned long long)cf, (double)best, 2.0 * (double)best / bs, 2.0 * (double)best / pow((double)b, s + 1.0 / 3), kp, pred);
    return 0;
}
