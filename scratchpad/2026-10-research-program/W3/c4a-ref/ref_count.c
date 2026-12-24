/* Referee's own exact counts for the complete lists X = [U/b, U), Y = [0, B) of conjecture 4.
   Written from the pinned Lean text (Basic.lean, Statements.lean), not from the author's count_small.c.
   For each n = x*B + y in [b^(L-1), b^L) with n in A b (len n^2 + len n^3 = b, n^2+n^3 = b(b-1)/2 mod b-1):
     A  = #{n in A b}
     Q  = #{n in A b : forcedDigits Nodup}
     lowW[w] = #{n counted in Q : no forced digit among cube digits at positions L..L+w-1}
     Z  = lowW[s] = #{JoinPasses}
     MUL = #{n in A b : MiddleUsesLeftover}, MULbad = those of them with not JoinPasses (Proposition 3.2)
   The n with len n^2 + len n^3 = b form an interval because len is monotone in n; its ends are found by
   bisection on the definition and the interval is scanned; n outside it fail the length clause of A b.
   forcedDigits uses commonTop of (xB)^2,(xB+B-1)^2 and of the cubes, recomputed whenever x changes.
   Usage: ref_count b [mulcheck 0/1]   (b <= 40: n^3 < 2^128) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b, L, s;
static u128 pw[140];
static int len128(u128 m) { int i = 0; while (i < 139 && pw[i] <= m) i++; return m == 0 ? 0 : i; }
static int lam(u128 n) { return len128(n * n) + len128(n * n * n); }
/* commonTop b u v k: digits most significant first while equal, at most k; [] if lengths differ */
static int common_top(u128 u, u128 v, int k, int *out) {
    int lu = len128(u), lv = len128(v);
    if (lu != lv) return 0;
    int c = 0;
    for (int i = lu - 1; i >= 0 && c < k; i--) {
        int du = (int)((u / pw[i]) % b), dv = (int)((v / pw[i]) % b);
        if (du != dv) break;
        out[c++] = du;
    }
    return c;
}
int main(int argc, char **argv) {
    b = atoi(argv[1]);
    int mulcheck = argc > 2 ? atoi(argv[2]) : 0;
    L = (b + 3) / 5; s = L / 2;
    pw[0] = 1; for (int i = 1; i < 140; i++) pw[i] = pw[i - 1] * (u128)b; /* overflow beyond what is used is harmless */
    u128 B = pw[s], lo = pw[L - 1], hi = pw[L];
    /* n_lo: least n in [lo,hi] with lam >= b ; n_hi: least with lam >= b+1 (hi if none) */
    u128 a1 = lo, a2 = hi; while (a1 < a2) { u128 m = a1 + (a2 - a1) / 2; if (lam(m) >= b) a2 = m; else a1 = m + 1; }
    u128 nlo = a1;
    a1 = lo; a2 = hi; while (a1 < a2) { u128 m = a1 + (a2 - a1) / 2; if (lam(m) >= b + 1) a2 = m; else a1 = m + 1; }
    u128 nhi = a1;
    uint64_t mod = (uint64_t)(b - 1), target = (uint64_t)((b * (b - 1) / 2) % (b - 1));
    unsigned long long cA = 0, cQ = 0, cMUL = 0, cMULbad = 0, lowW[16] = {0}, cI = 0;
    u128 curx = (u128)-1; int D[64]; int nD = 0;
    for (u128 n = nlo; n < nhi; n++) {
        cI++;
        uint64_t r = (uint64_t)(n % mod);
        if ((r * r % mod + r * r % mod * r % mod) % mod != target % mod) continue;
        cA++;
        u128 x = n / B;
        if (x != curx) {
            curx = x;
            u128 e0 = x * B, e1 = x * B + B - 1;
            int c2 = common_top(e0 * e0, e1 * e1, s, D);
            int c3 = common_top(e0 * e0 * e0, e1 * e1 * e1, s, D + c2);
            nD = c2 + c3;
        }
        u128 n2 = n * n, n3 = n2 * n;
        uint64_t mask = 0; int dup = 0;
        for (int i = 0; i < s; i++) { int d = (int)((n2 / pw[i]) % b); if (mask >> d & 1) dup = 1; mask |= 1ULL << d; }
        for (int i = 0; i < s; i++) { int d = (int)((n3 / pw[i]) % b); if (mask >> d & 1) dup = 1; mask |= 1ULL << d; }
        for (int i = 0; i < nD; i++) { if (mask >> D[i] & 1) dup = 1; mask |= 1ULL << D[i]; }
        int passes = 0;
        if (!dup) {
            cQ++;
            int w;
            for (w = 0; w < s; w++) { int d = (int)((n3 / pw[L + w]) % b); if (mask >> d & 1) break; lowW[w]++; }
            passes = (w == s);
        }
        if (mulcheck) {
            /* MiddleUsesLeftover: exterior = all digits of n^2 ++ cube digits at i < len(n^3), i<L or i>=2L */
            uint64_t ext = 0; int edup = 0;
            int l2 = len128(n2), l3 = len128(n3);
            for (int i = 0; i < l2; i++) { int d = (int)((n2 / pw[i]) % b); if (ext >> d & 1) edup = 1; ext |= 1ULL << d; }
            for (int i = 0; i < l3; i++) if (i < L || i >= 2 * L) { int d = (int)((n3 / pw[i]) % b); if (ext >> d & 1) edup = 1; ext |= 1ULL << d; }
            int ok = !edup;
            for (int i = 0; ok && i < L; i++) { int d = (int)((n3 / pw[L + i]) % b); if (ext >> d & 1) ok = 0; }
            if (ok) { cMUL++; if (!passes) cMULbad++; }
        }
    }
    printf("b=%d L=%d s=%d I=%llu A=%llu Q=%llu", b, L, s, cI, cA, cQ);
    for (int w = 0; w < s; w++) printf(" low%d=%llu", w + 1, lowW[w]);
    printf(" Z=%llu", s ? lowW[s - 1] : cQ);
    if (mulcheck) printf(" MUL=%llu MULbad=%llu", cMUL, cMULbad);
    printf("\n");
    return 0;
}
