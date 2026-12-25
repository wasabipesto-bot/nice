/* Lemma L4 and Lemma TT of W3/C4-M5.md (my own program).  Usage: l4tt b s e cap
 * For every y < B, the prefixes with equal window at y are grouped; L4 on every 4-subset of each group (groups truncated to
 * their first `cap` prefixes in increasing order, all if cap = 0); TT on every pair of distinct triples among the first 12 of
 * each group.  Lifts H = (n^3 mod b^(L+s) - y^3)/B exact.
 * L4: c_i = V / prod_{j != i}(x_i - x_j), delta = gcd, c' = c/delta, M+ = positive mass; z = sum c'_i H_i:
 *   z = B^2 V/delta (mod N), |z| < M+ U; if M+ b^e <= B: z = 0 and b^e | V/delta.  Mutant: the last conclusion under M+ b^e <= bB.
 * TT: for triples with (P_i, Q_i, S_i) and z'_i = (be H1 - P H2 + al H3)/B: (Q2/d) z'_1 - (Q1/d) z'_2 = B (Q1Q2/d)(S1 - S2) (mod U),
 *   |.| < (Q2 P1 + Q1 P2) b^e / d; if that bound <= B: the left side is 0 and b^e | (Q1Q2/d)(S1 - S2).
 *   Mutant: the conclusion under the bound <= bB. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef uint64_t u64;
static i128 gcdi(i128 a, i128 b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { i128 t = a % b; a = b; b = t; } return a; }
static i128 modi(i128 a, i128 m) { i128 r = a % m; return r < 0 ? r + m : r; }
static long be_, B_, U_; static i128 N_;
static long cntL[8], cntT[8];
static void L4(long *x, i128 *H) {
    i128 V = 1; for (int i = 0; i < 4; i++) for (int j = i + 1; j < 4; j++) V *= (x[j] - x[i]);
    i128 c[4], d = 0; for (int i = 0; i < 4; i++) { i128 pr = 1; for (int j = 0; j < 4; j++) if (j != i) pr *= (x[i] - x[j]); c[i] = V / pr; d = gcdi(d, c[i]); }
    i128 Mp = 0, z = 0; for (int i = 0; i < 4; i++) { c[i] /= d; if (c[i] > 0) Mp += c[i]; z += c[i] * H[i]; }
    cntL[0]++;
    if (modi(z - (i128)B_ * B_ * (V / d), N_) != 0) cntL[1]++;
    i128 az = z < 0 ? -z : z; if (!(az < Mp * U_)) cntL[2]++;
    i128 bp = 1; for (int i = 0; i < be_; i++) bp *= (U_ / B_ > 1 ? 1 : 1); /* placeholder */
    i128 be = U_ / B_; /* b^e */
    if (Mp * be <= B_) { cntL[3]++; if (z != 0 || (V / d) % be != 0) cntL[4]++; }
    else if (Mp * be <= (i128)B_ * (be > 1 ? be : 2)) { if (z != 0 || (V / d) % (be > 1 ? be : 2) != 0) cntL[5]++; }
    (void)bp;
}
static void TT(long *x, i128 *H, long *y2, i128 *H2) {
    long g1 = x[1] - x[0], g2 = x[2] - x[1], h = (long)gcdi(g1, g2), al = g1 / h, bt = g2 / h, P1 = al + bt;
    i128 Q1 = (i128)h * h * al * bt * P1, S1 = (i128)x[0] + x[1] + x[2];
    i128 z1 = (i128)bt * H[0] - (i128)P1 * H[1] + (i128)al * H[2];
    long f1 = y2[1] - y2[0], f2 = y2[2] - y2[1], k = (long)gcdi(f1, f2), al2 = f1 / k, bt2 = f2 / k, P2 = al2 + bt2;
    i128 Q2 = (i128)k * k * al2 * bt2 * P2, S2 = (i128)y2[0] + y2[1] + y2[2];
    i128 z2 = (i128)bt2 * H2[0] - (i128)P2 * H2[1] + (i128)al2 * H2[2];
    cntT[0]++;
    if (z1 % B_ || z2 % B_) { cntT[1]++; return; }
    i128 zp1 = z1 / B_, zp2 = z2 / B_, d = gcdi(Q1, Q2);
    i128 lhs = (Q2 / d) * zp1 - (Q1 / d) * zp2;
    i128 rhs = (i128)B_ * ((Q1 / d) * Q2) % U_ * modi(S1 - S2, U_) % U_;
    if (modi(lhs - rhs, U_) != 0) cntT[2]++;
    i128 be = U_ / B_;
    i128 bound = (Q2 * P1 + Q1 * P2) * be / d; /* exact: d | Q1, Q2 */
    i128 al_ = lhs < 0 ? -lhs : lhs; if (!(al_ * d < (Q2 * P1 + Q1 * P2) * be)) cntT[3]++;
    if (bound <= B_) { cntT[4]++; if (lhs != 0 || modi((Q1 / d) * Q2 * (S1 - S2), be) != 0) cntT[5]++; }
    else if (bound <= (i128)B_ * (be > 1 ? be : 2)) { if (lhs != 0 || modi((Q1 / d) * Q2 * (S1 - S2), be > 1 ? be : 2) != 0) cntT[6]++; }
}
int main(int argc, char **argv) {
    long b = atol(argv[1]), s = atol(argv[2]), e = atol(argv[3]); int cap = atoi(argv[4]);
    long B = 1; for (int i = 0; i < s; i++) B *= b; long U = B; for (int i = 0; i < e; i++) U *= b; int L = 2 * s + e;
    u128 BL = 1; for (int i = 0; i < L; i++) BL *= b; u128 BLS = BL * B;
    be_ = e; B_ = B; U_ = U; N_ = (i128)B * U;
    long x0 = U / b, nx = U - x0;
    long *W = malloc(sizeof(long) * nx); i128 *Hx = malloc(sizeof(i128) * nx); long *ord = malloc(sizeof(long) * nx);
    for (long y = 0; y < B; y++) {
        for (long i = 0; i < nx; i++) { u128 n = (u128)(x0 + i) * B + y; u128 c = (n * n % BLS) * n % BLS; W[i] = (long)(c / BL); Hx[i] = ((i128)c - (i128)((u128)y * y * y)) / B; }
        /* group by window: counting via sort of indices by W (stable by index) */
        for (long i = 0; i < nx; i++) ord[i] = i;
        /* simple bucket: windows < B */
        long *head = malloc(sizeof(long) * B), *next = malloc(sizeof(long) * nx);
        for (long v = 0; v < B; v++) head[v] = -1;
        for (long i = nx - 1; i >= 0; i--) { next[i] = head[W[i]]; head[W[i]] = i; }
        long grp[4096];
        for (long v = 0; v < B; v++) {
            long m = 0; for (long i = head[v]; i >= 0 && m < 4096; i = next[i]) grp[m++] = i;
            long mm = (cap && m > cap) ? cap : m;
            long xs[4]; i128 hs[4];
            for (long a = 0; a < mm; a++) for (long bb = a + 1; bb < mm; bb++) for (long c = bb + 1; c < mm; c++) for (long d = c + 1; d < mm; d++) {
                long id[4] = {grp[a], grp[bb], grp[c], grp[d]};
                for (int q = 0; q < 4; q++) { xs[q] = x0 + id[q]; hs[q] = Hx[id[q]]; }
                L4(xs, hs);
            }
            long mt = m < 12 ? m : 12;
            for (long a = 0; a < mt; a++) for (long bb = a + 1; bb < mt; bb++) for (long c = bb + 1; c < mt; c++)
                for (long a2 = 0; a2 < mt; a2++) for (long b2 = a2 + 1; b2 < mt; b2++) for (long c2 = b2 + 1; c2 < mt; c2++) {
                    if (a == a2 && bb == b2 && c == c2) continue;
                    long t1[3] = {x0 + grp[a], x0 + grp[bb], x0 + grp[c]}, t2[3] = {x0 + grp[a2], x0 + grp[b2], x0 + grp[c2]};
                    i128 h1[3] = {Hx[grp[a]], Hx[grp[bb]], Hx[grp[c]]}, h2[3] = {Hx[grp[a2]], Hx[grp[b2]], Hx[grp[c2]]};
                    TT(t1, h1, t2, h2);
                }
        }
        free(head); free(next);
    }
    printf("b=%ld s=%ld e=%ld cap=%d: L4 4-sets %ld: congruence failures %ld, bound failures %ld; with M+ b^e <= B: %ld, failures %ld | mutant (M+ b^e <= b B, b^e -> max(b^e, 2)) fails %ld\n",
           b, s, e, cap, cntL[0], cntL[1], cntL[2], cntL[3], cntL[4], cntL[5]);
    printf("  TT pairs of triples %ld: B does not divide z %ld, congruence failures %ld, bound failures %ld; with bound <= B: %ld, failures %ld | mutant (bound <= bB) fails %ld\n",
           cntT[0], cntT[1], cntT[2], cntT[3], cntT[4], cntT[5], cntT[6]);
    return 0;
}
