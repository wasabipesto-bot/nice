/* s2p16.c (C4-M16): tests of Theorem S2' at e = 1, prime base p, from the pinned definition
   (B = p^s, N = pB^2, prefixes x in [B, pB), Nx = (p-1)B, columns y in [0, B), window floor((xB + y)^3/N) mod B).
   Part B (every pair of columns y < y', delta = y' - y): the largest joint window class X at the pair against
     S2'  : 3.085 g_p' Nx/sqrt(q) + 24.36 sqrt(g) p/(p-1) sqrt(pB) + 6.169 p   (g = 2 for p = 2, else 1; gamma_p),
     S2   : (pi^2/4)(Nx/K + 2 sqrt2 gamma_p Nx/sqrt(q) + 2 sqrt(Nx (9 + 6 ln pB)))  (the old second form), K = floor(B/2),
     with q = pB/gcd(3 delta, pB). Mutants: (M1) the main term alone, 3.085 gamma_p Nx/sqrt(q); (M2) Nx/(2 sqrt(q)).
   Part A (only if B <= 49): the identity T_h = (1/q') sum_k what(beta + k/q') G(a, -k; q') for the trapezoid weight
     (R = ceil(Nx/4)), at the pair (0, delta) for every delta and every h < K: largest |difference|, and the per-h bound
     |T_h| <= sqrt(g'/q')(W + pi^2 q'^2/(4R)), g' = gcd(2, q'); its mutant without the q'^2 term.
   Usage: s2p16 p s */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <complex.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef long double ld; typedef long double _Complex cld;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
static u64 *keyg; static int cmpk(const void *a, const void *c) { u64 x = keyg[*(const u64 *)a], y = keyg[*(const u64 *)c]; return x < y ? -1 : x > y; }
static cld ee(ld t) { t = t - floorl(t); return cexpl(2.0L * M_PI * I * t); }
int main(int argc, char **argv) {
    u64 p = atoll(argv[1]); int s = atoi(argv[2]); u64 B = 1; for (int i = 0; i < s; i++) B *= p;
    u64 N = p * B * B, PW = N * B, NX = p * B - B, K = B / 2;
    double gam = (p == 2) ? 1 + sqrt(2.0) : 1 + 1 / sqrt((double)p), g = (p == 2) ? 2 : 1;
    uint32_t *W = malloc(4 * NX * B);
    for (u64 i = 0; i < NX; i++) for (u64 y = 0; y < B; y++) { u128 n = (u128)(B + i) * B + y; W[i * B + y] = (uint32_t)(((n * n % PW) * n % PW) / N); }
    u64 *ord = malloc(8 * NX); keyg = malloc(8 * NX);
    long pairs = 0, f1 = 0, f0 = 0, m1 = 0, m2 = 0; double r1 = 0, r0 = 0; u64 ry = 0, rd = 0, rc = 0;
    double rv[64] = {0};
    for (u64 y = 0; y < B; y++) for (u64 y2 = y + 1; y2 < B; y2++) {
        for (u64 i = 0; i < NX; i++) { keyg[i] = (u64)W[i * B + y] * B + W[i * B + y2]; ord[i] = i; }
        qsort(ord, NX, 8, cmpk); u64 mx = 0;
        for (u64 i = 0; i < NX; ) { u64 j = i; while (j < NX && keyg[ord[j]] == keyg[ord[i]]) j++; if (j - i > mx) mx = j - i; i = j; }
        u64 d = y2 - y, q = p * B / gcdu(3 * d, p * B); int v = 0; { u64 t = d; while (t % p == 0) { t /= p; v++; } }
        double main1 = 3.085 * gam * NX / sqrt((double)q);
        double bnew = main1 + 24.36 * sqrt(g) * p / (p - 1.0) * sqrt((double)p * B) + 6.169 * p;
        double bold = (M_PI * M_PI / 4) * ((double)NX / K + 2 * sqrt(2.0) * gam * NX / sqrt((double)q) + 2 * sqrt(NX * (9 + 6 * log((double)p * B))));
        pairs++; if (mx > bnew) f1++; if (mx > bold) f0++; if (mx > main1) m1++; if (mx > NX / (2 * sqrt((double)q))) m2++;
        if (mx / bnew > r1) { r1 = mx / bnew; ry = y; rd = d; rc = mx; } if (mx / bold > r0) r0 = mx / bold;
        if (v < 64 && mx / bnew > rv[v]) rv[v] = mx / bnew;
    }
    printf("S2P16 p=%llu s=%d B=%llu: column pairs %ld; S2' failures %ld, old S2 failures %ld; largest class/S2' %.4f (y=%llu, delta=%llu, class %llu), largest class/old %.4f; mutant M1 (main term alone) failures %ld, M2 (Nx/(2 sqrt q)) failures %ld\n",
           (unsigned long long)p, s, (unsigned long long)B, pairs, f1, f0, r1, (unsigned long long)ry, (unsigned long long)rd, (unsigned long long)rc, r0, m1, m2);
    printf("  largest class/S2' by v = v_p(delta):"); for (int v = 0; v < s; v++) printf(" v=%d: %.4f", v, rv[v]); printf("\n");
    if (B <= 49) {
        /* Part A: the identity and the per-h bound */
        u64 R = (NX + 3) / 4, Mlen = NX + R - 1; long long j0 = (long long)B - (long long)R + 1; ld Wt = (ld)Mlen;
        /* w(x) = (1/R) #{0 <= i < R : x - i in [j0, j0 + Mlen)}, support [j0, j0 + Mlen + R - 1) */
        long long xs = j0, xe = j0 + (long long)Mlen + (long long)R - 1;
        ld maxdiff = 0; long hcases = 0, hfail = 0, hmut = 0; ld hr = 0;
        for (u64 d = 1; d < B; d++) {
            u64 q = p * B / gcdu(3 * d, p * B); u64 a0 = 3 * d / gcdu(3 * d, p * B);
            ld al2 = (ld)3 * d / ((ld)p * B), al1 = (ld)3 * d * d / ((ld)p * B * B); /* y = 0, y' = d: sigma = d */
            for (u64 h = 1; h < K; h++) {
                u64 gg = gcdu(h, q), qp = q / gg, a = (h / gg * a0) % qp; ld beta = (ld)h * al1;
                cld Td = 0;
                for (long long x = xs; x < xe; x++) {
                    long long lo = x - (long long)R + 1; if (lo < j0) lo = j0; long long hi = x; if (hi > j0 + (long long)Mlen - 1) hi = j0 + (long long)Mlen - 1;
                    if (hi < lo) continue; ld wx = (ld)(hi - lo + 1) / R;
                    ld ph = (ld)h * (al2 * (ld)x * (ld)x + al1 * (ld)x); /* the phase h f(x) computed directly */
                    u64 xm = (u64)(((x % (long long)qp) + (long long)qp) % (long long)qp);
                    ld quad = (ld)((u128)a * xm % qp * xm % qp) / qp; 
                    Td += wx * ee(ph - floorl(ph)); (void)quad;
                }
                cld Tg = 0;
                for (u64 k = 0; k < qp; k++) {
                    cld wh = 0;
                    for (long long x = xs; x < xe; x++) {
                        long long lo = x - (long long)R + 1; if (lo < j0) lo = j0; long long hi = x; if (hi > j0 + (long long)Mlen - 1) hi = j0 + (long long)Mlen - 1;
                        if (hi < lo) continue; wh += ((ld)(hi - lo + 1) / R) * ee((beta + (ld)k / qp) * (ld)x);
                    }
                    cld G = 0; for (u64 r = 0; r < qp; r++) G += ee((ld)(((u128)a * r % qp * r + (qp - k % qp) % qp * r) % qp) / qp);
                    Tg += wh * G;
                }
                Tg /= qp;
                ld df = cabsl(Td - Tg); if (df > maxdiff) maxdiff = df;
                ld gp = (qp % 2 == 0) ? 2 : 1, bound = sqrtl(gp / qp) * (Wt + M_PI * M_PI * (ld)qp * qp / (4 * R)), mb = sqrtl(gp / qp) * Wt;
                hcases++; if (cabsl(Td) > bound) hfail++; if (cabsl(Td) > mb) hmut++; if (cabsl(Td) / bound > hr) hr = cabsl(Td) / bound;
            }
        }
        printf("  identity: (delta, h) cases %ld, largest |direct - Gauss form| %.3Le; per-h bound failures %ld, largest |T_h|/bound %.4Lf; mutant (q'^2 term dropped) failures %ld\n", hcases, maxdiff, hfail, hr, hmut);
    }
    return 0;
}
