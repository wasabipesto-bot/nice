/* lw.c (C4-M8): tests of Lemma W (window formula), Corollary W0 (y = 0 column) and Lemma FS (classes per fibre).
   Usage: lw W b s      -> every valid x in [B, bB) and every y < B: w(x, y) == (kappa(x) b^(s-1) + floor(phi)) mod B,
                           floor(phi) = floor((3x^2 y B^2 + 3x y^2 B + y^3) / N); and w(x, 0) == kappa(x) b^(s-1).
                           Mutant: the formula without the kappa term.
          lw F bmax     -> every b in [2, bmax], every kappa in [0, b): the number of classes mod b with x^3 == kappa,
                           against the formula of Lemma FS (product over p^a || b of the prime-power counts).
                           Mutant: "every unit fibre has one class mod p^a".  */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 p, int a) { u64 r = 1; while (a-- > 0) r *= p; return r; }
/* Lemma FS count for b = p^a and kappa mod p^a */
static u64 fs(u64 p, int a, u64 k) {
    u64 q = ipow(p, a); k %= q;
    if (k == 0) { int c = (a + 2) / 3; return ipow(p, a - c); }
    int v = 0; u64 kk = k; while (kk % p == 0) { kk /= p; v++; }
    if (v % 3) return 0;
    int w = v / 3;                       /* x = p^w u, 3w = v < a */
    int a2 = a - 3 * w;                  /* u^3 == kk mod p^a2 */
    /* number of solutions u mod p^a2 of u^3 == kk: 0 or |mu_3(p^a2)| */
    u64 q2 = ipow(p, a2), sol = 0; for (u64 u = 1; u < q2; u++) if (u % p && (u64)(((u128)u * u % q2) * u % q2) == kk % q2) sol++;
    u64 mu = (p == 2) ? 1 : ((p == 3) ? (a2 >= 2 ? 3 : 1) : ((p % 3 == 1) ? 3 : 1));
    if (sol != 0 && sol != mu) { printf("  mu mismatch p=%llu a2=%d sol=%llu mu=%llu\n", (unsigned long long)p, a2, (unsigned long long)sol, (unsigned long long)mu); }
    return sol ? mu * ipow(p, 2 * w) : 0;
}
int main(int argc, char **argv) {
    if (argv[1][0] == 'W') {
        u64 b = atoi(argv[2]); int s = atoi(argv[3]); u64 B = ipow(b, s), U = b * B, N = B * U, PW = N * B, bs1 = ipow(b, s - 1);
        long fail = 0, f0 = 0, mut = 0, n = 0;
        for (u64 x = B; x < U; x++) { u64 kap = (u64)(((u128)x * x % b) * x % b);
            for (u64 y = 0; y < B; y++) { u128 nn = (u128)x * B + y; u64 w = (u64)(((nn * nn % PW) * nn % PW) / N);
                u128 num = (u128)3 * x * x * y * B * B + (u128)3 * x * y * y * B + (u128)y * y * y; u64 fl = (u64)((num / N) % B);
                u64 f = (kap * bs1 + fl) % B; n++;
                if (f != w) fail++; if (fl % B != w) mut++; if (y == 0 && w != kap * bs1) f0++; } }
        printf("W b=%llu s=%d: pairs %ld, Lemma W failures %ld, W0 failures %ld; mutant (no kappa term) fails %ld\n", (unsigned long long)b, s, n, fail, f0, mut);
    } else {
        u64 bmax = atoi(argv[2]); long fail = 0, mut = 0, cases = 0; u64 maxunit = 0, maxzero = 0;
        for (u64 b = 2; b <= bmax; b++) {
            u64 pr[16]; int ex[16], np = 0; { u64 n = b; for (u64 d = 2; d * d <= n; d++) if (n % d == 0) { pr[np] = d; ex[np] = 0; while (n % d == 0) { n /= d; ex[np]++; } np++; } if (n > 1) { pr[np] = n; ex[np] = 1; np++; } }
            u64 *cnt = calloc(b, 8); for (u64 x = 0; x < b; x++) cnt[(u64)(((u128)x * x % b) * x % b)]++;
            for (u64 k = 0; k < b; k++) { u64 f = 1; int unitmut = 1;
                for (int i = 0; i < np; i++) { u64 q = ipow(pr[i], ex[i]); f *= fs(pr[i], ex[i], k % q); if ((k % q) % pr[i] == 0) unitmut = 0; }
                cases++; if (f != cnt[k]) fail++;
                if (np == 1 && unitmut && cnt[k] > 1) mut++;
                if (np == 1 && unitmut && cnt[k] > maxunit) maxunit = cnt[k];
                if (np == 1 && k == 0 && cnt[k] * cnt[k] * cnt[k] > maxzero * maxzero * maxzero) maxzero = cnt[k]; }
            free(cnt); }
        printf("F bmax=%llu: (b, kappa) cases %ld, Lemma FS failures %ld; mutant (unit fibres of prime powers have 1 class) fails %ld; largest unit fibre at a prime power %llu\n",
               (unsigned long long)bmax, cases, fail, mut, (unsigned long long)maxunit);
    }
    return 0;
}
