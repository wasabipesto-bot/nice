/* Complete lists of conjecture 4 at small bases: exact counts.
 *
 * For base b: L = (b+3)/5, s = L/2, B = b^s, U = b^(L-s); X = all x in [U/b, U),
 * Y = all y in [0, B).  With n = x*B + y the program counts
 *   nA   = #{n in A_b}                       (length interval and residue mod b-1)
 *   Q    = #{(x,y): n in A_b and forcedDigits has no repeat}
 *   Zlow[w] = #{pairs counted in Q whose LOWEST w window digits avoid the forced digits}
 *   Ztop[w] = the same for the HIGHEST w window digits
 *   Z    = Zlow[s] = Ztop[s] = length of joinOutput for the complete lists.
 * Definitions as in pinned.py (transcribed from the pinned Lean text); all
 * arithmetic exact in unsigned 128-bit integers (the program refuses a base
 * for which b^(3L) does not fit).
 * Usage: count_small b_from b_to   (one line per base on stdout, flushed)
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <time.h>

typedef unsigned __int128 u128;
typedef uint64_t u64;

static int b, L, s, e;
static u128 Bp, Up, bL;

static int ndig(u128 v) { int k = 0; while (v) { v /= (u128)b; k++; } return k; }
static int digs(u128 v, int *d) { int k = 0; while (v) { d[k++] = (int)(v % (u128)b); v /= (u128)b; } return k; }
static u128 ipow(int base, int ex) { u128 r = 1; for (int i = 0; i < ex; i++) r *= (u128)base; return r; }
static int lensum(u128 n) { return ndig(n * n) + ndig(n * n * n); }
static u128 first_ge(int target) {
    u128 lo = 0, hi = bL;
    while (lo < hi) { u128 mid = (lo + hi) / 2; if (lensum(mid) >= target) hi = mid; else lo = mid + 1; }
    return lo;
}
/* common leading digits of u and v, at most k; appended to out; returns count */
static int common_top(u128 u, u128 v, int k, int *out) {
    int du[140], dv[140];
    int lu = digs(u, du), lv = digs(v, dv);
    if (lu != lv) return 0;
    int c = 0;
    for (int i = lu - 1; i >= 0 && c < k; i--) { if (du[i] != dv[i]) break; out[c++] = du[i]; }
    return c;
}
/* list -> mask; returns 0 if a repeat occurs */
static int to_mask(const int *d, int k, u64 *m) {
    u64 r = 0;
    for (int i = 0; i < k; i++) { u64 bit = (u64)1 << d[i]; if (r & bit) return 0; r |= bit; }
    *m = r; return 1;
}
static void pr(u128 v) { char buf[50]; int k = 0; if (!v) { printf("0"); return; }
    while (v) { buf[k++] = '0' + (int)(v % 10); v /= 10; } while (k) putchar(buf[--k]); }

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: %s b_from b_to\n", argv[0]); return 2; }
    int b0 = atoi(argv[1]), b1 = atoi(argv[2]);
    for (b = b0; b <= b1; b++) {
        clock_t t0 = clock();
        L = (b + 3) / 5; s = L / 2; e = L - 2 * s;
        if (b > 64 || 3.0 * L * log2((double)b) >= 127.9) { printf("b=%d skipped (128-bit range)\n", b); continue; }
        Bp = ipow(b, s); Up = ipow(b, L - s); bL = ipow(b, L);
        int m = b - 1;
        int tgt = (int)(((long)b * (b - 1) / 2) % m);
        char *okres = calloc(m, 1);
        for (int r = 0; r < m; r++) { long v = ((long)r * r + (long)r * r * r) % m; okres[r] = (v == tgt); }
        u128 nlo = first_ge(b), nhi = first_ge(b + 1);
        /* nA */
        u128 lo = nlo > bL / (u128)b ? nlo : bL / (u128)b, nA = 0;
        if (nhi > lo) for (int r = 0; r < m; r++) if (okres[r]) {
            /* count n in [lo, nhi) with n % m == r */
            u128 first = lo + (u128)((r + m - (int)(lo % (u128)m)) % m);
            if (first < nhi) nA += (nhi - 1 - first) / (u128)m + 1;
        }
        /* suffixes */
        u64 nY = (u64)Bp;
        u64 *ybyres_cnt = calloc(m, sizeof(u64));
        u64 *ymask = malloc(nY * sizeof(u64)); char *yalive = malloc(nY);
        u64 aliveY = 0;
        for (u64 y = 0; y < nY; y++) {
            int d[80]; u128 y2 = (u128)y * y, y3 = y2 * y;
            for (int i = 0; i < s; i++) { d[i] = (int)(y2 % (u128)b); y2 /= (u128)b; }
            for (int i = 0; i < s; i++) { d[s + i] = (int)(y3 % (u128)b); y3 /= (u128)b; }
            yalive[y] = (char)to_mask(d, 2 * s, &ymask[y]);
            if (yalive[y]) { aliveY++; ybyres_cnt[y % m]++; }
        }
        u64 **yl = malloc(m * sizeof(u64 *)), **ym = malloc(m * sizeof(u64 *));
        for (int r = 0; r < m; r++) { yl[r] = malloc((ybyres_cnt[r] + 1) * sizeof(u64)); ym[r] = malloc((ybyres_cnt[r] + 1) * sizeof(u64)); ybyres_cnt[r] = 0; }
        for (u64 y = 0; y < nY; y++) if (yalive[y]) { int r = (int)(y % m); yl[r][ybyres_cnt[r]] = y; ym[r][ybyres_cnt[r]++] = ymask[y]; }
        /* prefixes */
        u128 aliveX = 0, Q = 0, Z = 0;
        u128 Zlow[40] = {0}, Ztop[40] = {0};
        for (u128 x = Up / (u128)b; x < Up; x++) {
            int d[80]; u128 u = x * Bp, v = x * Bp + Bp - 1;
            int c = common_top(u * u, v * v, s, d);
            c += common_top(u * u * u, v * v * v, s, d + c);
            u64 hx;
            if (!to_mask(d, c, &hx)) continue;
            aliveX++;
            int rx = (int)(x % (u128)m);
            for (int r = 0; r < m; r++) {
                if (!okres[(rx + r) % m]) continue;
                u64 cnt = ybyres_cnt[r]; const u64 *Yl = yl[r], *Ym = ym[r];
                for (u64 i = 0; i < cnt; i++) {
                    if (hx & Ym[i]) continue;
                    u128 n = x * Bp + Yl[i];
                    if (n < nlo || n >= nhi) continue;
                    Q++;
                    u64 F = hx | Ym[i];
                    u128 W = (n * n * n / bL) % Bp;
                    int wd[40];
                    for (int j = 0; j < s; j++) { wd[j] = (int)(W % (u128)b); W /= (u128)b; }
                    int j = 0;
                    while (j < s && !((F >> wd[j]) & 1)) { j++; Zlow[j]++; }
                    if (j == s) Z++;
                    j = 0;
                    while (j < s && !((F >> wd[s - 1 - j]) & 1)) { j++; Ztop[j]++; }
                }
            }
        }
        printf("b=%d L=%d s=%d e=%d X=", b, L, s, e); pr(Up - Up / (u128)b);
        printf(" Y="); pr(Bp); printf(" aliveX="); pr(aliveX); printf(" aliveY=%llu nA=", (unsigned long long)aliveY); pr(nA);
        printf(" Q="); pr(Q);
        printf(" Zlow="); for (int j = 1; j <= s; j++) { pr(Zlow[j]); putchar(j < s ? ',' : ' '); }
        printf("Ztop="); for (int j = 1; j <= s; j++) { pr(Ztop[j]); putchar(j < s ? ',' : ' '); }
        printf("Z="); pr(Z);
        printf(" sec=%.1f\n", (double)(clock() - t0) / CLOCKS_PER_SEC);
        fflush(stdout);
        for (int r = 0; r < m; r++) { free(yl[r]); free(ym[r]); }
        free(yl); free(ym); free(ymask); free(yalive); free(ybyres_cnt); free(okres);
    }
    return 0;
}
