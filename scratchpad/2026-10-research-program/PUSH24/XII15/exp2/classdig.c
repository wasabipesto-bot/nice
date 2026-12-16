/* classdig.c -- XII-15 exp2: list the digits of a base that lie in one of the 25 classes of Theorem S' (XII15 PROOF.md
 * section 13.2), or that are slow in the wider sense Q <= 4, |tau|/g <= 12 (class "other").
 * For every 1 <= x <= m-1: g = gcd(x^2, m); for Q = 1..4: tau = Q x^3 mod (g m), centred; A = (Q x^3 - tau)/(g m);
 * keep the first Q (least) with tau != 0, gcd(Q, A) = 1, g | tau, |tau| <= 12 g, 2 <= g <= 12.
 * stdin: bases b; stdout: "C b x g Q tau".   cc -O2 -o classdig classdig.c */
#include <stdio.h>
#include <stdint.h>
typedef __int128 i128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(void) {
    unsigned long long bb;
    while (scanf("%llu", &bb) == 1) {
        u64 m = bb - 1;
        for (u64 x = 1; x < m; x++) {
            u64 x2m = (u64)((unsigned __int128)x * x % m);
            u64 g = gcdu(x2m, m);
            if (g < 2 || g > 12) continue;
            i128 M = (i128)g * m;
            i128 X = (i128)x * x % M * x % M;   /* x^3 mod g m */
            i128 Xfull = (i128)x * x * x;
            for (int Q = 1; Q <= 4; Q++) {
                i128 t = (i128)Q * X % M; if (2 * t > M) t -= M;
                if (t == 0) continue;
                i128 at = t < 0 ? -t : t;
                if (at % g || at > 12 * (i128)g) continue;
                i128 A = ((i128)Q * Xfull - t) / M;
                u64 aA = (u64)(A < 0 ? -A : A);
                if (gcdu((u64)Q, aA) != 1) continue;
                printf("C %llu %llu %llu %d %lld\n", bb, (unsigned long long)x, (unsigned long long)g, Q, (long long)t);
                break;
            }
        }
        printf("B %llu\n", bb);
        fflush(stdout);
    }
    return 0;
}
