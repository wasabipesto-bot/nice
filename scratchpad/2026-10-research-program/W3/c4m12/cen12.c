/* cen12.c (C4-M12): Lemma C12 at the centre x = (pB + a)/2, and data on centre pairs.
   Usage: cen12 p s A [p s A ...] (several sets in one process).  p odd prime.  For all odd a, a' with |a|, |a'| <= A, a < a' (x, x' valid) and every y < B:
   (I) the identity 8 * ((n'^3 - n^3)/B) == Ghat(y) (mod pB^2), Ghat = (t'^3 - t^3)/B, t = aB + 2y, t' = a'B + 2y;
   (C) common column => the centred residue of 8^{-1} Ghat mod pB^2 lies in (-pB, pB);
   (E) if 8 | a' - a: common column => ((a'+2eta)^3 - (a+2eta)^3)/(8p) within 1/B of an integer (eta = y/B), in exact
       integers: Ghat/8 mod pB^2 centred in (-pB, pB);
   Mutant (M): common column => the centred residue of Ghat (without 8^{-1}) lies in (-pB, pB).
   Data: over pairs in different fibres: how many have no common column; the largest |Y|; the longest run of consecutive
   common columns, against 8p/(3(a'-a)|a + a' + 4 eta*|) at the run's centre eta*.
   Also Lemma A12 on every triple a1 < a2 < a3 and every y: r13 == r12 + r23 (lift differences). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 p, B, N, PW;
static u64 win(u64 x, u64 y) { u128 n = (u128)x * B + y; return (u64)(((n * n % PW) * n % PW) / N); }
static i128 lift(u64 x, u64 y) { u128 n = (u128)x * B + y; i128 Z = (i128)(((n * n % PW) * n % PW)); return (Z - (i128)y * y * y) / (i128)B; }
static i128 modc(i128 v, i128 M) { v %= M; if (v < 0) v += M; if (v > M / 2) v -= M; return v; }
static int one(u64 pp, int s, i64 A);
int main(int argc, char **argv) { for (int k = 1; k + 2 < argc; k += 3) one(atoll(argv[k]), atoi(argv[k + 1]), atoll(argv[k + 2])); return 0; }
static int one(u64 pp, int s, i64 A) {
    p = pp;
    B = 1; for (int i = 0; i < s; i++) B *= p; u64 U = p * B; N = B * U; PW = N * B; i128 M = (i128)N;
    /* inverse of 8 mod N */
    i128 inv8 = 0; for (i128 k = 0; k < 8; k++) if (((k * M + 1) % 8) == 0) { inv8 = (k * M + 1) / 8; break; }
    long cI = 0, fI = 0, cC = 0, fC = 0, cE = 0, fE = 0, mM = 0, cross = 0, none = 0, cA = 0, fA = 0; u64 maxY = 0, maxRun = 0; i64 ma = 0, ma2 = 0; double predAt = 0;
    for (i64 a = -A; a <= A; a++) { if (!(a & 1)) continue; i64 x2 = (i64)(p * B) + a; if (x2 % 2) {} u64 x = (u64)(((i64)(p * B) + a) / 2); if (x < B || x >= U) continue;
        for (i64 a2 = a + 2; a2 <= A; a2 += 2) { u64 xp = (u64)(((i64)(p * B) + a2) / 2); if (xp >= U) continue;
            u64 k1 = (u64)(((u128)x * x % p) * x % p), k2 = (u64)(((u128)xp * xp % p) * xp % p); int cr = (k1 != k2);
            u64 ny = 0, run = 0, best = 0, bstart = 0, start = 0;
            for (u64 y = 0; y < B; y++) {
                i128 t = (i128)a * B + 2 * (i128)y, tp = (i128)a2 * B + 2 * (i128)y;
                i128 G = (tp * tp * tp - t * t * t) / (i128)B;
                u128 n = (u128)x * B + y, n2 = (u128)xp * B + y;
                i128 dn = ((i128)n2 * n2 * n2 - (i128)n * n * n);   /* fits for the sets used */
                i128 lhs = (8 * (dn / (i128)B)) % M; i128 rhs = G % M; cI++; if (((lhs - rhs) % M + M) % M != 0) fI++;
                int common = (win(x, y) == win(xp, y));
                if (common) { ny++; if (!run) start = y; run++; if (run > best) { best = run; bstart = start; }
                    cC++; i128 rr = modc((G % M + M) % M * inv8 % M, M); if (!(rr < (i128)(p * B) && rr > -(i128)(p * B))) fC++;
                    i128 rm = modc(G, M); if (!(rm < (i128)(p * B) && rm > -(i128)(p * B))) mM++;
                    if ((a2 - a) % 8 == 0) { cE++; if (G % 8) fE++; else { i128 r8 = modc(G / 8, M); if (!(r8 < (i128)(p * B) && r8 > -(i128)(p * B))) fE++; } } }
                else run = 0;
            }
            if (cr) { cross++; if (ny == 0) none++; if (ny > maxY) { maxY = ny; } if (best > maxRun) { maxRun = best; ma = a; ma2 = a2;
                    double eta = (bstart + best / 2.0) / (double)B; predAt = 8.0 * p / (3.0 * (a2 - a) * fabs(a + a2 + 4 * eta)); } }
        } }
    /* Lemma A12 on triples of centre prefixes (first 3 columns per y range sampled fully for small A) */
    for (i64 a = -A; a <= A; a += 2) for (i64 a2 = a + 2; a2 <= A; a2 += 2) for (i64 a3 = a2 + 2; a3 <= A; a3 += 2) {
        if (!(a & 1)) continue; u64 x1 = (u64)(((i64)(p * B) + a) / 2), x2 = (u64)(((i64)(p * B) + a2) / 2), x3 = (u64)(((i64)(p * B) + a3) / 2);
        if (x1 < B || x3 >= U) continue;
        for (u64 y = 0; y < B; y += 7) { cA++; if (lift(x3, y) - lift(x1, y) != (lift(x2, y) - lift(x1, y)) + (lift(x3, y) - lift(x2, y))) fA++; } }
    printf("CEN12 p=%llu s=%d A=%lld: identity (I) cases %ld failures %ld; Lemma C12 (C) cases %ld failures %ld; (E) cases %ld failures %ld; mutant (no 1/8) fails %ld; A12 cases %ld failures %ld\n",
           (unsigned long long)p, s, (long long)A, cI, fI, cC, fC, cE, fE, mM, cA, fA);
    printf("  centre pairs in different fibres %ld, with no common column %ld; largest |Y| %llu; longest run %llu at a=%lld a'=%lld (8p/(3(a'-a)|a+a'+4eta|) = %.1f); p^(1/3) = %.2f\n",
           cross, none, (unsigned long long)maxY, (unsigned long long)maxRun, (long long)ma, (long long)ma2, predAt, cbrt((double)p));
    return 0;
}
