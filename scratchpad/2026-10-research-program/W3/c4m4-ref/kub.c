/* Independent recount of max over c of kub(c) for one shape (referee of W3/C4-M2.md; my own program).
 * kub(c) = #{z in [0, g) : |centered residue of 3 h z (z + c g) mod g^2| < g^2/(P B)}, g = gcd(3 h^2 al be P, B).
 * Brute force over every c in [0, g) and every z, with nu(z, c) = (3 h z^2 + g * (3 h z c mod g)) mod g^2 updated additively in c.
 * Usage: kub b s h al be */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    u64 b = atoll(argv[1]); int s = atoi(argv[2]); u64 h = atoll(argv[3]), al = atoll(argv[4]), be = atoll(argv[5]);
    u64 B = 1; for (int i = 0; i < s; i++) B *= b; u64 P = al + be;
    u64 g = gcdu((u64)(((u128)3 * h * h % B) * (al * be % B) % B * (P % B) % B), B); if (!g) g = B;
    u64 g2 = g * g; long double V = (long double)g2 / ((long double)P * B);
    unsigned *cnt = calloc(g, sizeof(unsigned));
    for (u64 z = 0; z < g; z++) {
        u64 a = (u64)((u128)3 * h % g2 * ((u128)z * z % g2) % g2);
        u64 t = (u64)((u128)3 * h % g * z % g);
        u64 r = 0; /* r = t*c mod g */
        for (u64 c = 0; c < g; c++) {
            u64 nu = (u64)(((u128)a + (u128)g * r) % g2);
            long double cen = nu > g2 / 2 ? (long double)(g2 - nu) : (long double)nu;
            if (cen < V) cnt[c]++;
            r += t; if (r >= g) r -= g;
        }
    }
    unsigned mx = 0; u64 cm = 0; for (u64 c = 0; c < g; c++) if (cnt[c] > mx) { mx = cnt[c]; cm = c; }
    u64 D = h * (al > be ? al : be);
    printf("b=%llu s=%d h=%llu al=%llu be=%llu: B=%llu g=%llu V=%.3Lf  max_c kub = %u (c=%llu), 6D = %llu, ratio %.4f\n",
           (unsigned long long)b, s, (unsigned long long)h, (unsigned long long)al, (unsigned long long)be, (unsigned long long)B, (unsigned long long)g, V, mx, (unsigned long long)cm, (unsigned long long)(6 * D), mx / (6.0 * D));
    return 0;
}
