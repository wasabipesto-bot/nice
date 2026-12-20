/* off of PR 98 §1, exact integer arithmetic with directed rounding.
   Input on stdin (one row):
     d M slo shi            (s bounds at scale 2^40: slo <= 2^40 s <= shi)
     64*64 lines: wlo whi   (i=1..64, j=1..64; bounds on 2^40 * 2 x_j Y / i^2)
     ntriples, then lines L N r
   For each triple and each unit u mod r (u=0 when r=1) sums over 1<=i<=64, 1<=|j|<=64, Lj != Ni
     W(i,j) * [ sqrt(|Lj-Ni| gcd(r,i+ju) / Z0) - s ]_+ ,  Z0 = M/d,
   lower and upper bounds, maxima over u. Output: L N r lo hi argmax_u_hi  (scale 2^80, decimal). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;

static u128 isqrt128(u128 n) { /* floor sqrt */
    u128 res = 0, bit = (u128)1 << 126;
    while (bit > n) bit >>= 2;
    while (bit) {
        if (n >= res + bit) { n -= res + bit; res = (res >> 1) + bit; }
        else res >>= 1;
        bit >>= 2;
    }
    return res;
}
static void pr128(u128 v, char *buf) {
    char t[64]; int k = 0;
    if (v == 0) { strcpy(buf, "0"); return; }
    while (v) { t[k++] = '0' + (int)(v % 10); v /= 10; }
    for (int q = 0; q < k; q++) buf[q] = t[k - 1 - q];
    buf[k] = 0;
}
static int gcdi(int a, int b) { while (b) { int t = a % b; a = b; b = t; } return a < 0 ? -a : a; }

#define KMAX 400000
static long long sqlo[KMAX], sqhi[KMAX];
static long long poslo[KMAX], poshi[KMAX];
static long long wlo[65][65], whi[65][65];
static int gt[400][400];

int main(void) {
    long long d, M, slo, shi;
    if (scanf("%lld %lld %lld %lld", &d, &M, &slo, &shi) != 4) return 1;
    for (int i = 1; i <= 64; i++)
        for (int j = 1; j <= 64; j++)
            if (scanf("%lld %lld", &wlo[i][j], &whi[i][j]) != 2) return 1;
    /* sqrt(K/Z0)*2^40 = sqrt(K d 2^80 / M) */
    for (long long K = 0; K < KMAX; K++) {
        u128 n = (u128)K * (u128)d << 80;
        u128 qf = n / (u128)M, qc = qf + ((n % (u128)M) ? 1 : 0);
        u128 f = isqrt128(qf);
        u128 c = isqrt128(qc); if (c * c < qc) c++;
        sqlo[K] = (long long)f; sqhi[K] = (long long)c;
        long long pl = sqlo[K] - shi, ph = sqhi[K] - slo;
        poslo[K] = pl > 0 ? pl : 0; poshi[K] = ph > 0 ? ph : 0;
    }
    for (int r = 1; r < 400; r++) for (int x = 0; x < r; x++) gt[r][x] = gcdi(r, x == 0 ? r : x);
    int nt; if (scanf("%d", &nt) != 1) return 1;
    for (int t = 0; t < nt; t++) {
        int L, N, r; if (scanf("%d %d %d", &L, &N, &r) != 3) return 1;
        u128 best_lo = 0, best_hi = 0; int arg = -1;
        for (int u = 0; u < r; u++) {
            if (r == 1) { if (u != 0) continue; }
            else if (gcdi(u, r) != 1) continue;
            u128 slo_ = 0, shi_ = 0;
            for (int i = 1; i <= 64; i++)
                for (int jj = -64; jj <= 64; jj++) {
                    if (jj == 0) continue;
                    int det = L * jj - N * i;
                    if (det == 0) continue;
                    if (det < 0) det = -det;
                    int x = (i + jj * u) % r; if (x < 0) x += r;
                    long long K = (long long)det * gt[r][x];
                    if (K >= KMAX) { fprintf(stderr, "K overflow\n"); return 2; }
                    int aj = jj < 0 ? -jj : jj;
                    slo_ += (u128)wlo[i][aj] * (u128)poslo[K];
                    shi_ += (u128)whi[i][aj] * (u128)poshi[K];
                }
            if (slo_ > best_lo) best_lo = slo_;
            if (shi_ > best_hi || arg < 0) { best_hi = shi_; arg = u; }
        }
        char b1[64], b2[64]; pr128(best_lo, b1); pr128(best_hi, b2);
        printf("%d %d %d %s %s %d\n", L, N, r, b1, b2, arg);
    }
    return 0;
}
