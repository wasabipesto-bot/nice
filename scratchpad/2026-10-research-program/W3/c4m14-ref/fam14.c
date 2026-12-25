/* fam14.c (referee of W3/C4-M14.md).
 * (a) The range of Theorem L: for primes p <= 101, the least s >= 2 with T0 <= min(N_x, 30B) (the statement can have an
 *     instance), and the least s with T0 <= B; T0 = max{(pi^2/2)A0, (4 c_p^2 p^3 B^3/3)^(1/4)}, c_p as in the report.
 * (b) A one-fibre family at p = 2 (from Lemma T at t = 4): X = {x in [B, 2B) : x = x0 mod 32}, Y >= {0, B/4, B/2, 3B/4}.
 *     At s = 6 ... 12 the four windows are checked equal on all of X from the pinned definition (exact), and Y(X) is computed
 *     over every column (exact).  |X| = B/32; Theorem L's hypothesis |X| >= T0 holds from the s printed in (a)-style terms. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static double cp(double p) { double g = p == 2 ? 1 + sqrt(2.0) : 1 + 1 / sqrt(p); return p == 3 ? 8.0 / 3 * pow(M_PI, 4) * g * g : 2 * pow(M_PI, 4) * g * g * pow((p - 1) / p, 2); }
static double T0(double p, double s) { double B = pow(p, s), Nx = (p - 1) * B, K = floor(B / 2), A0 = Nx / K + 2 * sqrt(Nx * (9 + 6 * log(p * B))); double t1 = M_PI * M_PI / 2 * A0, c = cp(p), t2 = pow(4 * c * c * p * p * p * B * B * B / 3, 0.25); return t1 > t2 ? t1 : t2; }
int main(void) {
    int pr[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101};
    printf("(a) p: c_p; least s with T0 <= min(N_x, 30B); least s with T0 <= B\n");
    for (int i = 0; i < 26; i++) { double p = pr[i]; int s1 = -1, s2 = -1; for (int s = 2; s < 80; s++) { double B = pow(p, s), t = T0(p, s); double cap = (p - 1) * B < 30 * B ? (p - 1) * B : 30 * B; if (s1 < 0 && t <= cap) s1 = s; if (s2 < 0 && t <= B) s2 = s; }
        printf("  p=%d: c_p = %.1f; instance possible from s = %d; T0 <= B from s = %d\n", pr[i], cp(p), s1, s2); }
    printf("(b) p = 2, X = {x = x0 mod 32}, columns jB/4:\n");
    for (int s = 6; s <= 12; s++) { u64 B = 1ULL << s, N = 2 * B * B; long ok = 1; long yc = 0; u64 x0 = B + 5; /* x0 = 5 mod 32 */
        for (u64 x = x0; x < 2 * B; x += 32) for (int j = 0; j < 4; j++) { u64 y = j * (B / 4); u128 n = (u128)x * B + y, n0 = (u128)x0 * B + y; if ((n * n * n / N) % B != (n0 * n0 * n0 / N) % B) ok = 0; }
        for (u64 y = 0; y < B; y++) { u128 n0 = (u128)x0 * B + y; u64 w0 = (u64)((n0 * n0 * n0 / N) % B); int a = 1; for (u64 x = x0 + 32; x < 2 * B; x += 32) { u128 n = (u128)x * B + y; if ((u64)((n * n * n / N) % B) != w0) { a = 0; break; } } yc += a; }
        printf("  s=%d: B=%lu, |X| = %lu, the four windows equal on X: %s; |Y(X)| = %ld; T0 = %.0f (|X| >= T0: %s)\n", s, (unsigned long)B, (unsigned long)(B / 32), ok ? "yes" : "NO", yc, T0(2, s), B / 32 >= T0(2, s) ? "yes" : "no"); }
    { int s; for (s = 6; s < 80; s++) if (pow(2, s) / 32 >= T0(2, s)) break; printf("  |X| = B/32 >= T0 first at s = %d (B = 2^%d)\n", s, s); }
    return 0;
}
