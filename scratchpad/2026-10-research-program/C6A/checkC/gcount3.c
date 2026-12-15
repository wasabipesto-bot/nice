/* Referee C: exact G for the C6A root from the digit formula of Lemma 3.2, digit = floor(b x / p^e),
   x = W_t b^r mod p^e. Mode 1 (conv): W_t from a direct convolution A^3, A^2 mod p^3 (independent of Lemma 2.2),
   compared with the closed form. Mode 0: W_t from the closed forms of Lemmas 2.2/2.3.
   Also checks the margin 1 - frac(bx/p^3) >= 1/(6p) at every used cube position (square: >= (p-1)/p^2).
   usage: gcount paramfile mode */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static u64 P;
typedef struct { u64 l[3]; } r3;
static r3 norm3(u128 c0, u128 c1, u128 c2) {
    r3 r; c1 += c0 / P; r.l[0] = (u64)(c0 % P); c2 += c1 / P; r.l[1] = (u64)(c1 % P); r.l[2] = (u64)(c2 % P); return r;
}
static r3 mul3(r3 x, r3 y) {
    u128 c0 = (u128)x.l[0] * y.l[0];
    u128 c1 = (u128)x.l[0] * y.l[1] + (u128)x.l[1] * y.l[0];
    u128 c2 = (u128)x.l[0] * y.l[2] + (u128)x.l[1] * y.l[1] + (u128)x.l[2] * y.l[0];
    return norm3(c0, c1, c2);
}
static r3 add3(r3 x, r3 y) { return norm3((u128)x.l[0] + y.l[0], (u128)x.l[1] + y.l[1], (u128)x.l[2] + y.l[2]); }
static int eq3(r3 x, r3 y) { return x.l[0] == y.l[0] && x.l[1] == y.l[1] && x.l[2] == y.l[2]; }
static inline void setb(u64 *bm, u64 v) { bm[v >> 6] |= 1ULL << (v & 63); }
int main(int argc, char **argv) {
    FILE *f = fopen(argv[1], "r"); int mode = atoi(argv[2]); int part = argc > 3 ? atoi(argv[3]) : -1; const char *bmf = argc > 4 ? argv[4] : 0;
    long long k, p, m, s, E, rho, rho2, a, d, c, v0, v1c, v2, h2, st, y10;
    if (fscanf(f, "%lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld", &k, &p, &m, &s, &E,
               &rho, &rho2, &a, &d, &c, &v0, &v1c, &v2, &h2, &st, &y10) != 16) return 1;
    P = (u64)p;
    r3 *W = malloc(sizeof(r3) * (3 * s + 1));
    u64 (*Wq)[2] = malloc(sizeof(u64[2]) * (2 * s + 1));
    /* closed forms */
    long long U[3][2] = {{1, v0}, {p - 2, v1c}, {1, v2}}; long long w0[3] = {a, d, c}; long long lam[3] = {-2, 1, 1};
    for (long long t = 0; t < 3 * s; t++) {
        long long aa = t / s, i = t % s;
        long long w = ((w0[aa] + lam[aa] * (i % p)) % p + p) % p;
        r3 x; x.l[0] = U[aa][0]; x.l[1] = U[aa][1]; x.l[2] = w; W[t] = x;
    }
    for (long long t = 0; t < 2 * s; t++) {
        long long hh = t / s, i = t % s;
        if (hh == 0) { Wq[t][0] = 1; Wq[t][1] = (u64)(((u128)h2 + (u128)i * st) % P); }
        else { Wq[t][0] = p - 1; Wq[t][1] = (u64)((((u128)y10 + P - ((u128)i * st) % P)) % P); }
    }
    if (mode == 1) {
        r3 *A = malloc(sizeof(r3) * (s + 1));
        for (long long i = 0; i <= s; i++) if (fscanf(f, "%lu %lu %lu", &A[i].l[0], &A[i].l[1], &A[i].l[2]) != 3) return 2;
        r3 *A2 = malloc(sizeof(r3) * (2 * s + 1)), *A3 = malloc(sizeof(r3) * (3 * s + 1));
        for (long long n = 0; n <= 2 * s; n++) {
            u128 c0 = 0, c1 = 0, c2 = 0;
            long long lo = n - s > 0 ? n - s : 0, hi = n < s ? n : s;
            for (long long i = lo; i <= hi; i++) {
                r3 x = A[i], y = A[n - i];
                c0 += (u128)x.l[0] * y.l[0]; c1 += (u128)x.l[0] * y.l[1] + (u128)x.l[1] * y.l[0];
                c2 += (u128)x.l[0] * y.l[2] + (u128)x.l[1] * y.l[1] + (u128)x.l[2] * y.l[0];
            }
            A2[n] = norm3(c0, c1, c2);
        }
        for (long long n = 0; n <= 3 * s; n++) {
            u128 c0 = 0, c1 = 0, c2 = 0;
            long long lo = n - s > 0 ? n - s : 0, hi = n < 2 * s ? n : 2 * s;
            for (long long i = lo; i <= hi; i++) {
                r3 x = A2[i], y = A[n - i];
                c0 += (u128)x.l[0] * y.l[0]; c1 += (u128)x.l[0] * y.l[1] + (u128)x.l[1] * y.l[0];
                c2 += (u128)x.l[0] * y.l[2] + (u128)x.l[1] * y.l[1] + (u128)x.l[2] * y.l[0];
            }
            A3[n] = norm3(c0, c1, c2);
        }
        /* B = b^m mod p^3 = (1+p)^m */
        r3 b1 = {{1, 1, 0}}, B = {{1, 0, 0}};
        for (long long i = 0; i < m; i++) B = mul3(B, b1);
        r3 w = {{0, 0, 0}}; long long bad = 0;
        for (long long t = 0; t <= 3 * s; t++) {
            w = add3(mul3(B, w), A3[t]);
            if (t < 3 * s) { if (!eq3(w, W[t])) bad++; W[t] = w; }
            else if (w.l[0] || w.l[1] || w.l[2]) printf("W_3s != 0\n");
        }
        r3 wq = {{0, 0, 0}}; long long badq = 0;
        for (long long t = 0; t < 2 * s; t++) {
            r3 a2 = A2[t]; a2.l[2] = 0;
            wq = mul3(B, wq); wq.l[2] = 0; wq = add3(wq, a2); wq.l[2] = 0;
            if (wq.l[0] != Wq[t][0] || wq.l[1] != Wq[t][1]) badq++;
            Wq[t][0] = wq.l[0]; Wq[t][1] = wq.l[1];
        }
        printf("conv mode: Lemma 2.2 mismatches %lld, Lemma 2.3 mismatches %lld\n", bad, badq);
    }
    char *ex[3]; char *ey[2];
    for (int a3 = 0; a3 < 3; a3++) { ex[a3] = calloc(m, 1); for (long long r = m - 9; r < m; r++) ex[a3][r] = 1; }
    for (long long dd = 0; dd < 9; dd++) {
        long long r1 = (((m - 1 - rho - dd) % m) + m) % m, r2 = (((m - 1 - rho2 - dd) % m) + m) % m;
        ex[0][r1] = ex[1][r1] = 1; ex[0][r2] = 1;
    }
    for (int hh = 0; hh < 2; hh++) { ey[hh] = calloc(m, 1); for (long long r = m - 6; r < m; r++) ey[hh][r] = 1; }
    for (long long dd = 0; dd < 6; dd++) ey[0][(((m - 1 - rho - dd) % m) + m) % m] = 1;
    u64 words = (P >> 6) + 2;
    u64 *Cb = calloc(words, 8), *Sb = calloc(words, 8);
    if (!Cb || !Sb) { printf("alloc\n"); return 3; }
    u128 p2 = (u128)P * P, p3 = p2 * P;
    long long NC = 0, NS = 0, marg_bad = 0, marg2_bad = 0; double minm = 1e30;
    if (part >= 1) { FILE *g = fopen(bmf, "rb"); if (!g || fread(Cb, 8, words, g) != words) { printf("bm read\n"); return 4; } fclose(g); }
    for (long long t = (part == 1 ? 2 * s : 0); t < (part == 0 ? 2 * s : part == 2 ? 0 : 3 * s); t++) {
        int aa = t / s; r3 x = W[t];
        for (long long r = 0; r < m; r++) {
            if (!ex[aa][r]) {
                u128 num = (u128)x.l[0] + ((u128)x.l[0] + x.l[1]) * P + ((u128)x.l[1] + x.l[2]) * p2;
                u64 dig = x.l[2] + (u64)(num / p3);
                u128 rem = num % p3;
                u128 gap = p3 - rem; /* (1-frac) * p^3 */
                if (6 * gap < p2) marg_bad++;
                double mm = (double)gap / (double)p2; if (mm < minm) minm = mm;
                setb(Cb, dig); NC++;
            }
            x = norm3(x.l[0], (u128)x.l[1] + x.l[0], (u128)x.l[2] + x.l[1]);
        }
    }
    if (part == 0 || part == 1) { FILE *g = fopen(bmf, "wb"); fwrite(Cb, 8, words, g); fclose(g);
        printf("part%d NC=%lld cube margin violations %lld min %.4f\n", part, NC, marg_bad, minm); return 0; }
    for (long long t = 0; t < 2 * s; t++) {
        int hh = t / s; u64 x0 = Wq[t][0], x1 = Wq[t][1];
        for (long long r = 0; r < m; r++) {
            if (!ey[hh][r] && !(hh == 1 && x1 == 0)) {
                u128 num = (u128)x0 + ((u128)x0 + x1) * P;
                u64 dig = x1 + (u64)(num / p2);
                u128 gap = p2 - num % p2;
                if (gap < (u128)(P - 1)) marg2_bad++;
                setb(Sb, dig); NS++;
            }
            u128 c1 = (u128)x1 + x0; x0 = x0; x1 = (u64)(c1 % P); /* x*b = x0 + (x0+x1)p mod p^2 */
        }
    }
    u64 nC = 0, nS = 0, nI = 0, nU = 0;
    for (u64 i = 0; i < words; i++) {
        nC += __builtin_popcountll(Cb[i]); nS += __builtin_popcountll(Sb[i]);
        nI += __builtin_popcountll(Cb[i] & Sb[i]); nU += __builtin_popcountll(Cb[i] | Sb[i]);
    }
    u64 b = P + 1;
    printf("k=%lld NS=%lld NC=%lld |S|=%lu |C|=%lu |S&C|=%lu G=%lu G/b=%.6f 4G>=3b:%d  cube margin violations %lld (min gap/p^2 %.4f), square %lld\n",
           k, NS, NC, nS, nC, nI, nU, (double)nU / b, 4 * (u128)nU >= 3 * (u128)b, marg_bad, minm, marg2_bad);
    return 0;
}
