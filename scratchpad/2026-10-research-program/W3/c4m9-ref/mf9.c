/* mf9.c (referee of W3/C4-M9.md; my own program from the pinned definitions, e = 1: B = b^s, U = bB, N = bB^2, valid x in
 * [B, bB), y in [0, B), n = xB + y, w(x, y) = floor(n^3/N) mod B, H(x, y) = (n^3 mod NB - y^3)/B, kappa(x) = x^3 mod b).
 * Usage: mf9 b s [x1 x2 x3]
 * For every pair x < x' (all pairs): Y(x, x') = the common columns (bitset).
 *   Pairs: largest |Y| for pairs in two fibres ("cross", with the pair) and in one fibre ("same").
 *   Lemma P on every cross pair and every common column: r = H(x', y) - H(x, y), |r| < bB and B^2 Delta + F(y) = r (mod N),
 *     Delta = (x'^3 - x^3) mod b, F = 3 d y (B m + y).  Mutant: |r| < B.
 *   Corollary P1 (when B > 2b): q = nearest integer to F/B^2 satisfies q = -Delta (mod b); at most one common column per q
 *     (checked per pair).  Mutant: q = +Delta (mod b).
 *   Lemma X (b prime): v_p(y) <= floor(s/2) for every common column of a cross pair; is the bound attained.
 *     Mutant: v_p(y) <= floor(s/2) - 1.
 * Triples meeting >= 2 fibres: every triple x1 < x2 < x3 with |Y(x1, x2)| >= 2 and |Y(x1, x3)| >= 2 is examined (a triple with
 *   |Y(triple)| >= 2 has both); histogram of |Y(triple)| >= 2 and the largest, with the triple and its columns.  (Every triple
 *   meeting two fibres with |Y| >= 1 that is not examined has |Y| <= 1.)
 * Rectangles meeting >= 2 fibres with |X| >= 3, |Y| >= 2: for every examined triple T meeting two fibres and every subset Y' of
 *   Y(T) with |Y'| >= 2, X(Y') = {x : w(x, y) = w(x1, y) for y in Y'}; X(Y') x Y' is (W*) and every such rectangle X x Y lies in
 *   X(Y) x Y for a triple T in X meeting two fibres (Y within Y(T)), so the largest |X(Y')| |Y'| over (T, Y') with X(Y') meeting
 *   two fibres is the exact largest |X||Y|.  Reported with the rectangle, / b^s.
 * With x1 x2 x3: print their fibres and common columns.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static u64 ipow(u64 x, int k) { u64 r = 1; while (k--) r *= x; return r; }
static long b, s; static u64 B, U, N, NB, nx, words;
static uint32_t *Wt; static i128 *Ht; static long *kap;
static int pc(const u64 *v) { int c = 0; for (u64 i = 0; i < words; i++) c += __builtin_popcountll(v[i]); return c; }
/* hash of candidate keys */
static u64 *hk; static u64 hcap = 1 << 24, hcount = 0;
static int hins(u64 k) { if (!k) k = 1; u64 i = (k * 0x9E3779B97F4A7C15ULL) & (hcap - 1); while (hk[i]) { if (hk[i] == k) return 0; i = (i + 1) & (hcap - 1); } hk[i] = k; hcount++; return 1; }
int main(int argc, char **argv) {
    b = atol(argv[1]); s = atol(argv[2]); B = ipow(b, s); U = b * B; N = U * B; NB = N * B; nx = U - B; words = (B + 63) / 64;
    Wt = malloc(sizeof(uint32_t) * nx * B); Ht = malloc(sizeof(i128) * nx * B); kap = malloc(sizeof(long) * nx);
    for (u64 i = 0; i < nx; i++) { u64 x = B + i; kap[i] = (long)((u128)x * x % b * x % b);
        for (u64 y = 0; y < B; y++) { u128 n = (u128)x * B + y; u128 c = n * n % NB * n % NB; Wt[i * B + y] = (uint32_t)((n * n * n / N) % B); Ht[i * B + y] = ((i128)c - (i128)y * y * y) / (i128)B; } }
    if (argc > 5) { long t[3] = {atol(argv[3]), atol(argv[4]), atol(argv[5])}; printf("triple b=%ld s=%ld: x = %ld %ld %ld, kappa = %ld %ld %ld; common columns {", b, s, t[0], t[1], t[2], kap[t[0] - B], kap[t[1] - B], kap[t[2] - B]);
        int f = 1; for (u64 y = 0; y < B; y++) if (Wt[(t[0] - B) * B + y] == Wt[(t[1] - B) * B + y] && Wt[(t[1] - B) * B + y] == Wt[(t[2] - B) * B + y]) { printf("%s%ld", f ? "" : ", ", (long)y); f = 0; } printf("}\n"); return 0; }
    int prime = 1; for (long d = 2; d * d <= b; d++) if (b % d == 0) prime = 0;
    long vmax = s / 2;
    u64 *bs = malloc(sizeof(u64) * nx * words); long *cnt = malloc(sizeof(long) * nx);
    long bestc = 0, bcx = 0, bcx2 = 0, bests = 0; long pF = 0, pM = 0, p1F = 0, p1M = 0, p1u = 0, xF = 0, xM = 0, xatt = 0, pcases = 0;
    long hist[64] = {0}; long bestT = 0, T1 = 0, T2 = 0, T3 = 0; u64 TY[64]; int nTY = 0;
    long bestR = 0, RX = 0, RY = 0, Rx1 = 0; u64 RYs[64]; int nRYs = 0; long Rnf = 0; long maxX = 0;
    hk = calloc(hcap, sizeof(u64));
    long *L = malloc(sizeof(long) * nx); u64 *tmp = malloc(sizeof(u64) * words);
    long *xs = malloc(sizeof(long) * nx);
    for (u64 i = 0; i < nx; i++) {
        long nL = 0;
        for (u64 j = i + 1; j < nx; j++) {
            u64 *v = bs + j * words; memset(v, 0, words * 8); const uint32_t *a = Wt + i * B, *c = Wt + j * B;
            for (u64 y = 0; y < B; y++) if (a[y] == c[y]) v[y >> 6] |= 1ULL << (y & 63);
            int k = pc(v); cnt[j] = k;
            int cross = kap[i] != kap[j];
            if (cross) { if (k > bestc) { bestc = k; bcx = B + i; bcx2 = B + j; } } else if (k > bests) bests = k;
            if (cross && k) { /* Lemma P, P1, X */
                long d = j - i, m = 2 * B + i + j; long Dl = ((kap[j] - kap[i]) % b + b) % b; long lastq = -1; int dupq = 0;
                for (u64 y = 0; y < B; y++) if (v[y >> 6] >> (y & 63) & 1) { pcases++;
                    i128 r = Ht[j * B + y] - Ht[i * B + y]; i128 F = (i128)3 * d * y * ((i128)B * m + y);
                    i128 lhs = (i128)B * B * Dl + F - r; if (!(r < (i128)U && r > -(i128)U) || lhs % (i128)N) pF++;
                    if (!(r < (i128)B && r > -(i128)B)) pM++;
                    if (B > (u64)(2 * b)) { i128 B2 = (i128)B * B; i128 q = (F + B2 / 2) / B2; /* F >= 0: the nearest integer to F/B^2 */
                        if (((q + Dl) % b + b) % b) p1F++; if (((q - Dl) % b + b) % b) p1M++; if ((long)q == lastq) dupq = 1; lastq = (long)q; }
                    if (prime && y == 0) xF++; else if (prime) { long vv = 0; u64 yy = y; while (yy % b == 0) { yy /= b; vv++; } if (vv > vmax) xF++; if (vv > vmax - 1) xM++; if (vv == vmax) xatt++; } }
                if (dupq) p1u++; }
            if (k >= 2) L[nL++] = j;
        }
        /* triples (i, L[a], L[c]) */
        for (long a = 0; a < nL; a++) for (long c = a + 1; c < nL; c++) {
            u64 j = L[a], k = L[c]; if (kap[i] == kap[j] && kap[j] == kap[k]) continue;
            const u64 *v1 = bs + j * words, *v2 = bs + k * words; int n = 0; for (u64 w = 0; w < words; w++) { tmp[w] = v1[w] & v2[w]; n += __builtin_popcountll(tmp[w]); }
            if (n < 2) continue; hist[n < 63 ? n : 63]++;
            u64 ys[64]; int ny = 0; for (u64 w = 0; w < words; w++) { u64 mm = tmp[w]; while (mm && ny < 64) { ys[ny++] = w * 64 + __builtin_ctzll(mm); mm &= mm - 1; } }
            if (n > bestT) { bestT = n; T1 = B + i; T2 = B + j; T3 = B + k; nTY = ny; memcpy(TY, ys, sizeof(u64) * ny); }
            if (ny > 16) ny = 16; /* subsets: at most 2^16 */
            for (u64 mask = 0; mask < (1ULL << ny); mask++) { if (__builtin_popcountll(mask) < 2) continue;
                u64 key = 1469598103934665603ULL; for (int t = 0; t < ny; t++) if (mask >> t & 1) { key ^= ys[t] * 1000003ULL + Wt[i * B + ys[t]]; key *= 1099511628211ULL; key ^= key >> 29; }
                if (!hins(key)) continue; if (hcount * 2 > hcap) { printf("hash full\n"); return 1; }
                long nX = 0; long k0 = -1; int mf = 0;
                for (u64 x = 0; x < nx; x++) { int ok = 1; for (int t = 0; t < ny; t++) if (mask >> t & 1) if (Wt[x * B + ys[t]] != Wt[i * B + ys[t]]) { ok = 0; break; }
                    if (ok) { xs[nX++] = x; if (k0 < 0) k0 = kap[x]; else if (kap[x] != k0) mf = 1; } }
                if (!mf || nX < 3) continue;
                long yc = __builtin_popcountll(mask); if (nX > maxX) maxX = nX;
                if (nX * yc > bestR) { bestR = nX * yc; RX = nX; RY = yc; Rx1 = B + xs[0]; nRYs = 0; for (int t = 0; t < ny; t++) if (mask >> t & 1) RYs[nRYs++] = ys[t];
                    char *sk = calloc(b, 1); Rnf = 0; for (long q = 0; q < nX; q++) if (!sk[kap[xs[q]]]) { sk[kap[xs[q]]] = 1; Rnf++; } free(sk); } }
        }
    }
    printf("b=%ld s=%ld: pairs: largest |Y| cross %ld (%ld, %ld), same %ld | Lemma P cases %ld failures %ld, mutant |r|<B fails %ld | P1 %s: failures %ld, pairs with two columns on one q %ld, mutant q=+Delta fails %ld | Lemma X %s: failures %ld, bound attained %ld times, mutant floor(s/2)-1 fails %ld\n",
           b, s, bestc, bcx, bcx2, bests, pcases, pF, pM, B > (u64)(2 * b) ? "(B > 2b)" : "(not applicable)", p1F, p1u, p1M, prime ? "(prime)" : "(not prime)", xF, xatt, xM);
    printf("  triples meeting >= 2 fibres with |Y| >= 2:"); for (int n = 2; n < 64; n++) if (hist[n]) printf(" %d:%ld", n, hist[n]);
    printf("; largest %ld (%ld, %ld, %ld; kappa %ld %ld %ld; Y = {", bestT, T1, T2, T3, bestT ? kap[T1 - B] : -1, bestT ? kap[T2 - B] : -1, bestT ? kap[T3 - B] : -1);
    for (int t = 0; t < nTY; t++) printf("%s%ld", t ? ", " : "", (long)TY[t]); printf("})\n");
    printf("  rectangles meeting >= 2 fibres, |X| >= 3, |Y| >= 2: largest |X||Y| = %ld (%ld x %ld, %ld fibres, x1 = %ld, Y = {", bestR, RX, RY, Rnf, Rx1);
    for (int t = 0; t < nRYs; t++) printf("%s%ld", t ? ", " : "", (long)RYs[t]); printf("}) = %.4f b^s = %.4f b^(s+1/3); largest |X| %ld; candidates %lu\n", bestR / (double)B, bestR / pow(b, s + 1.0 / 3), maxX, (unsigned long)hcount);
    return 0;
}
