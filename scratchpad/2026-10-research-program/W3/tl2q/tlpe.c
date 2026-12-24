/* tlpe.c -- test of the parity-equidistribution condition (PE_{j,n}) of W3/TL-2Q.md, n = 1, 2, at b = 2q.
   For every node v of depth j (1 <= j <= K-2), letters U(v):
     g_n(U; c2, c3) = q^(-2n) * #{(X, Y) mod b^n : X = c2, Y = c3 (mod 2^n), the 2n base-b digits of X and Y
                      distinct and outside U}
     lifted value  gl = 2^(-n) * sum_{s mod 2^n} g_n(U; floor(N^2/b^j) mod 2^n, floor(N^3/b^j) mod 2^n), N = v + s b^j
     uniform value gu = 4^(-n) * sum_{c2, c3 mod 2^n} g_n(U; c2, c3)    (= (b-2j)_(2n)/b^(2n) for every v)
   Output per depth j and n: L j n unit|even count sum_gl sum_gu  (long double sums; a computed indicator only).
   Also T j count_unit count_even.  Usage: tlpe b K   (b = 2q <= 126, b^K < 2^63). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static int b, K, q;
static u64 MOD, pw[40];
static u64 cnt[40][2];
static long double SGL[40][3][2], SGU[40][3][2];
static inline u64 mulm(u64 x, u64 y) { return (u64)(((u128)x * y) % MOD); }

/* g_1 */
static long double g1(u128 used, int c2, int c3) {
    int f[2] = {0, 0};
    for (int d = 0; d < b; d++) if (!((used >> d) & 1)) f[d & 1]++;
    long double a = f[c2 & 1], bb = f[c3 & 1] - ((c2 & 1) == (c3 & 1));
    if (bb < 0) bb = 0;
    return a * bb / ((long double)q * q);
}
/* all 16 values of g_2 for one letter set */
static void g2all(u128 used, long double out[4][4]) {
    /* lists of valid X = x0 + b x1 (digits distinct, free) by X mod 4 */
    static int xs0[4][4096], xs1[4][4096]; int nx[4] = {0, 0, 0, 0};
    for (int x0 = 0; x0 < b; x0++) if (!((used >> x0) & 1))
        for (int x1 = 0; x1 < b; x1++) if (x1 != x0 && !((used >> x1) & 1)) {
            int c = (x0 + b * x1) & 3; xs0[c][nx[c]] = x0; xs1[c][nx[c]] = x1; nx[c]++;
        }
    for (int c2 = 0; c2 < 4; c2++) for (int c3 = 0; c3 < 4; c3++) {
        /* histograms of Y-class c3 */
        static long long H0[128], H1[128]; static char Ypair[128][128];
        for (int d = 0; d < b; d++) H0[d] = H1[d] = 0;
        for (int i = 0; i < nx[c3]; i++) { H0[xs0[c3][i]]++; H1[xs1[c3][i]]++; Ypair[xs0[c3][i]][xs1[c3][i]] = 1; }
        long long shared = 0;
        for (int i = 0; i < nx[c2]; i++) {
            int x0 = xs0[c2][i], x1 = xs1[c2][i];
            shared += H0[x0] + H1[x0] + H0[x1] + H1[x1];
            shared -= Ypair[x0][x1] + Ypair[x1][x0];
        }
        for (int i = 0; i < nx[c3]; i++) Ypair[xs0[c3][i]][xs1[c3][i]] = 0;
        long long good = (long long)nx[c2] * nx[c3] - shared;
        out[c2][c3] = (long double)good / ((long double)q * q * q * q);
    }
}

static void dfs(int j, u64 R, u64 R2, u64 R3, u128 used, int r0, int ev) {
    cnt[j][ev]++;
    if (j == K) return;
    if (j + 2 <= K) {
        /* classes of the lifts */
        u64 Y2 = R2 / pw[j], Y3 = R3 / pw[j];          /* floor(v^2/b^j) mod b^(K-j), likewise cube */
        long double t[4][4]; g2all(used, t);
        long double gu2 = 0, gl2 = 0, gu1 = 0, gl1 = 0;
        for (int a = 0; a < 4; a++) for (int c = 0; c < 4; c++) gu2 += t[a][c];
        gu2 /= 16;
        for (int a = 0; a < 2; a++) for (int c = 0; c < 2; c++) gu1 += g1(used, a, c);
        gu1 /= 4;
        u64 bj4 = pw[j] & 3, v = R & 3;
        for (int s = 0; s < 4; s++) {
            int c2 = (int)((Y2 + 2 * v * s + s * s * bj4) & 3);
            int c3 = (int)((Y3 + 3 * v * v * s + 3 * v * s * s * bj4 + (u64)s * s * s * ((pw[j] * pw[j]) & 3)) & 3);
            gl2 += t[c2][c3];
            if (s < 2) gl1 += g1(used, c2 & 1, c3 & 1);
        }
        gl2 /= 4; gl1 /= 2;
        SGL[j][1][ev] += gl1; SGU[j][1][ev] += gu1;
        SGL[j][2][ev] += gl2; SGU[j][2][ev] += gu2;
    }
    int c = (int)((R2 / pw[j]) % b), c3 = (int)((R3 / pw[j]) % b);
    int s2 = (2 * r0) % b, s3 = (int)((3ULL * r0 * r0) % b);
    int d2 = c, d3 = c3; u64 tb = 0;
    for (int t = 0; t < b; t++) {
        if (d2 != d3 && !((used >> d2) & 1) && !((used >> d3) & 1)) {
            u64 Rn = (R + tb) % MOD, Rn2 = mulm(Rn, Rn), Rn3 = mulm(Rn2, Rn);
            dfs(j + 1, Rn, Rn2, Rn3, used | ((u128)1 << d2) | ((u128)1 << d3), r0, ev);
        }
        d2 += s2; if (d2 >= b) d2 -= b;
        d3 += s3; if (d3 >= b) d3 -= b;
        tb = (tb + pw[j]) % MOD;
    }
}

int main(int argc, char **argv) {
    b = atoi(argv[1]); K = atoi(argv[2]); q = b / 2;
    pw[0] = 1; for (int i = 1; i <= K; i++) pw[i] = pw[i - 1] * b;
    MOD = pw[K];
    for (int r0 = 0; r0 < b; r0++) {
        int a2 = (r0 * r0) % b, a3 = (int)(((u64)r0 * r0 * r0) % b);
        if (a2 == a3) continue;
        u128 used = ((u128)1 << a2) | ((u128)1 << a3);
        u64 R = r0;
        dfs(1, R, mulm(R, R), mulm(mulm(R, R), R), used, r0, r0 % 2 == 0);
    }
    printf("# tlpe b=%d K=%d\n", b, K);
    for (int j = 1; j <= K; j++) printf("T %d %llu %llu\n", j, (unsigned long long)cnt[j][0], (unsigned long long)cnt[j][1]);
    for (int j = 1; j + 2 <= K; j++) for (int n = 1; n <= 2; n++) for (int e = 0; e < 2; e++)
        printf("L %d %d %s %llu %.15Le %.15Le\n", j, n, e ? "even" : "unit", (unsigned long long)cnt[j][e], SGL[j][n][e], SGU[j][n][e]);
    printf("END\n");
    return 0;
}
