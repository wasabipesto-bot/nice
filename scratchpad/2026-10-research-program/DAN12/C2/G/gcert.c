/* gcert.c: aggregate certificates of natural kinds on the real candidate sets of a small base.
 * See PLAN.md in this directory. Usage: gcert <base> <I|A> <do4: 0|1> <histfile>
 *
 * P = I_b = {n : len(n^2) + len(n^3) = b}, or A_b = {n in I_b : n^2 + n^3 = b(b-1)/2 mod (b-1)}.
 * Positions: 0..l2-1 = digits of n^2 from the units digit; l2..b-1 = digits of n^3 from the units digit.
 * X(n) = number of pairs of positions with equal digits (X = 0 iff n is nice).
 *
 * Output: |P|, the count of X = 0, the histogram of X (to histfile), pair collision counts, the Selberg-type
 * certificate with one free weight per pair of positions (ridge solve in double precision, value re-evaluated
 * directly as a sum of squares with compensated summation), junta minima for |J| = 2, 3, (4) and a greedy path.
 * All counts are exact integers. Requires b <= 32.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>

typedef unsigned __int128 u128;

static int ndig(u128 x, int b) { int k = 0; while (x) { x /= (u128)b; k++; } return k; }
static int tot(uint64_t n, int b) { u128 s = (u128)n * n; return ndig(s, b) + ndig(s * n, b); }

static int cholesky(double *a, int K) { /* in place, lower; returns 0 on success */
    for (int i = 0; i < K; i++) {
        for (int j = 0; j <= i; j++) {
            double s = a[(size_t)i * K + j];
            for (int k = 0; k < j; k++) s -= a[(size_t)i * K + k] * a[(size_t)j * K + k];
            if (i == j) { if (s <= 0) return 1; a[(size_t)i * K + i] = sqrt(s); }
            else a[(size_t)i * K + j] = s / a[(size_t)j * K + j];
        }
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 5) { fprintf(stderr, "usage: gcert base I|A do4 histfile\n"); return 2; }
    int b = atoi(argv[1]); int setA = argv[2][0] == 'A'; int do4 = atoi(argv[3]);
    if (b < 4 || b > 32) return 2;
    int L = (b + 3) / 5;
    uint64_t top = 1; for (int i = 0; i < L; i++) top *= (uint64_t)b; /* n < b^L */
    /* tot is non-decreasing: lo = first n with tot >= b, hi = last n with tot <= b */
    uint64_t lo, hi, x0 = 1, x1 = top;
    while (x0 < x1) { uint64_t m = x0 + (x1 - x0) / 2; if (tot(m, b) >= b) x1 = m; else x0 = m + 1; }
    lo = x0; x0 = 1; x1 = top;
    while (x0 < x1) { uint64_t m = x0 + (x1 - x0 + 1) / 2; if (tot(m, b) <= b) x0 = m; else x1 = m - 1; }
    hi = x0;
    if (lo > hi || tot(lo, b) != b) { printf("b=%d set=%s EMPTY (no n with total length b)\n", b, argv[2]); return 0; }
    u128 s = (u128)lo * lo; int l2 = ndig(s, b), l3 = ndig(s * lo, b);
    { u128 t = (u128)hi * hi; if (ndig(t, b) != l2 || ndig(t * hi, b) != l3) { printf("split changes\n"); return 3; } }
    uint64_t target = ((uint64_t)b * (b - 1) / 2) % (uint64_t)(b - 1);
    /* count the set */
    uint64_t N = 0;
    for (uint64_t n = lo; n <= hi; n++) {
        if (setA) { u128 q = (u128)n * n; q = q + q * n; if ((uint64_t)(q % (u128)(b - 1)) != target) continue; }
        N++;
    }
    printf("b=%d set=%s L=%d range=[%llu,%llu] |I_b|=%llu l2=%d l3=%d |P|=%llu\n", b, argv[2], L,
           (unsigned long long)lo, (unsigned long long)hi, (unsigned long long)(hi - lo + 1), l2, l3, (unsigned long long)N);
    if (N == 0) { printf("b=%d set=%s EMPTY\n", b, argv[2]); return 0; }
    uint8_t **D = malloc(sizeof(uint8_t *) * b);
    for (int p = 0; p < b; p++) { D[p] = malloc(N); if (!D[p]) return 4; }
    uint64_t i = 0;
    for (uint64_t n = lo; n <= hi; n++) {
        u128 q = (u128)n * n, c3 = q * n;
        if (setA && (uint64_t)((q + c3) % (u128)(b - 1)) != target) continue;
        uint64_t q64 = (uint64_t)q;
        for (int p = 0; p < l2; p++) { D[p][i] = (uint8_t)(q64 % b); q64 /= b; }
        for (int p = 0; p < l3; p++) { D[l2 + p][i] = (uint8_t)(c3 % (u128)b); c3 /= (u128)b; }
        i++;
    }
    int K = b * (b - 1) / 2;
    int *pp = malloc(sizeof(int) * K), *qq = malloc(sizeof(int) * K);
    { int k = 0; for (int p = 0; p < b; p++) for (int q = p + 1; q < b; q++) { pp[k] = p; qq[k] = q; k++; } }
    uint64_t *hist = calloc(K + 1, sizeof(uint64_t)), *cnt = calloc(K, sizeof(uint64_t));
    uint64_t *Q = calloc((size_t)K * K, sizeof(uint64_t));
    int *list = malloc(sizeof(int) * K);
    uint8_t row[32];
    double sumX = 0;
    for (uint64_t n = 0; n < N; n++) {
        for (int p = 0; p < b; p++) row[p] = D[p][n];
        int X = 0;
        for (int k = 0; k < K; k++) if (row[pp[k]] == row[qq[k]]) list[X++] = k;
        hist[X]++; sumX += X;
        for (int a = 0; a < X; a++) { cnt[list[a]]++; for (int c = a; c < X; c++) Q[(size_t)list[a] * K + list[c]]++; }
    }
    printf("b=%d set=%s nice(X=0)=%llu meanX=%.4f (model (b-1)/2=%.2f)\n", b, argv[2], (unsigned long long)hist[0], sumX / N, (b - 1) / 2.0);
    FILE *hf = fopen(argv[4], "w");
    for (int x = 0; x <= K; x++) if (hist[x]) fprintf(hf, "%d %llu\n", x, (unsigned long long)hist[x]);
    fclose(hf);
    /* largest pair collision rates */
    { int best = 0; for (int k = 1; k < K; k++) if (cnt[k] > cnt[best]) best = k;
      uint64_t mn = cnt[0]; for (int k = 1; k < K; k++) if (cnt[k] < mn) mn = cnt[k];
      printf("b=%d set=%s pair collisions: max=%llu at (%d,%d) rate=%.4f; min rate=%.4f; 1/b=%.4f\n", b, argv[2],
             (unsigned long long)cnt[best], pp[best], qq[best], (double)cnt[best] / N, (double)mn / N, 1.0 / b);
      printf("b=%d set=%s J2_min=%llu (ratio to |P|: %.4f; model (b-1)/b=%.4f)\n", b, argv[2],
             (unsigned long long)(N - cnt[best]), (double)(N - cnt[best]) / N, (b - 1.0) / b); }
    /* Selberg-type certificate with free pair weights: minimise sum_n (1 - lam . x_n)^2 */
    double tr = 0; for (int k = 0; k < K; k++) tr += (double)Q[(size_t)k * K + k];
    double ridges[2] = {1e-9, 1e-6};
    for (int r = 0; r < 2; r++) {
        double *A = malloc(sizeof(double) * (size_t)K * K), *lam = malloc(sizeof(double) * K);
        double eps = ridges[r] * tr / K; int tries = 0;
        for (;;) {
            for (int a = 0; a < K; a++) for (int c = 0; c < K; c++) {
                uint64_t v = a <= c ? Q[(size_t)a * K + c] : Q[(size_t)c * K + a];
                A[(size_t)a * K + c] = (double)v + (a == c ? eps : 0.0);
            }
            if (!cholesky(A, K)) break;
            eps *= 10; if (++tries > 12) { printf("cholesky failed\n"); return 5; }
        }
        for (int a = 0; a < K; a++) { double t = (double)cnt[a]; for (int k = 0; k < a; k++) t -= A[(size_t)a * K + k] * lam[k]; lam[a] = t / A[(size_t)a * K + a]; }
        for (int a = K - 1; a >= 0; a--) { double t = lam[a]; for (int k = a + 1; k < K; k++) t -= A[(size_t)k * K + a] * lam[k]; lam[a] = t / A[(size_t)a * K + a]; }
        double lc = 0; for (int a = 0; a < K; a++) lc += lam[a] * (double)cnt[a];
        /* direct re-evaluation with compensated summation */
        double sum = 0, comp = 0, lmin = lam[0], lmax = lam[0];
        for (int a = 0; a < K; a++) { if (lam[a] < lmin) lmin = lam[a]; if (lam[a] > lmax) lmax = lam[a]; }
        for (uint64_t n = 0; n < N; n++) {
            double t = 1.0;
            for (int k = 0; k < K; k++) if (D[pp[k]][n] == D[qq[k]][n]) t -= lam[k];
            double y = t * t - comp, u = sum + y; comp = (u - sum) - y; sum = u;
        }
        printf("b=%d set=%s V_pair (ridge %.0e, eps=%.3g): direct=%.6f  formula |P|-lam.c=%.6f  ratio to |P|=%.6f  model 2/(b+2)=%.6f  lam in [%.4g,%.4g]\n",
               b, argv[2], ridges[r], eps, sum, (double)N - lc, sum / N, 2.0 / (b + 2), lmin, lmax);
        free(A); free(lam);
    }
    /* juntas: exact minimum over triples and (optionally) quadruples */
    {
        uint64_t best = N; int bp = 0, bq = 0, br = 0;
        for (int p = 0; p < b; p++) for (int q = p + 1; q < b; q++) for (int r = q + 1; r < b; r++) {
            const uint8_t *a = D[p], *c = D[q], *e = D[r]; uint64_t m = 0;
            for (uint64_t n = 0; n < N; n++) m += (a[n] != c[n]) & (a[n] != e[n]) & (c[n] != e[n]);
            if (m < best) { best = m; bp = p; bq = q; br = r; }
        }
        printf("b=%d set=%s J3_min=%llu at (%d,%d,%d) ratio=%.4f model=%.4f\n", b, argv[2], (unsigned long long)best, bp, bq, br,
               (double)best / N, (b - 1.0) * (b - 2.0) / ((double)b * b));
    }
    if (do4) {
        uint64_t best = N; int bj[4] = {0, 0, 0, 0};
        for (int p = 0; p < b; p++) for (int q = p + 1; q < b; q++) for (int r = q + 1; r < b; r++) for (int t = r + 1; t < b; t++) {
            const uint8_t *a = D[p], *c = D[q], *e = D[r], *g = D[t]; uint64_t m = 0;
            for (uint64_t n = 0; n < N; n++)
                m += (a[n] != c[n]) & (a[n] != e[n]) & (a[n] != g[n]) & (c[n] != e[n]) & (c[n] != g[n]) & (e[n] != g[n]);
            if (m < best) { best = m; bj[0] = p; bj[1] = q; bj[2] = r; bj[3] = t; }
        }
        printf("b=%d set=%s J4_min=%llu at (%d,%d,%d,%d) ratio=%.4f model=%.4f\n", b, argv[2], (unsigned long long)best, bj[0], bj[1], bj[2], bj[3],
               (double)best / N, (b - 1.0) * (b - 2.0) * (b - 3.0) / ((double)b * b * b));
    }
    /* greedy junta path */
    {
        uint32_t *used = calloc(N, sizeof(uint32_t)); uint64_t *alive = malloc(sizeof(uint64_t) * N); uint64_t na = N;
        for (uint64_t n = 0; n < N; n++) alive[n] = n;
        char chosen[32]; memset(chosen, 0, sizeof chosen);
        printf("b=%d set=%s greedy junta path (d: position count):", b, argv[2]);
        int dg = -1;
        for (int d = 1; d <= b; d++) {
            uint64_t bestc = (uint64_t)-1; int bestp = -1;
            for (int p = 0; p < b; p++) if (!chosen[p]) {
                const uint8_t *a = D[p]; uint64_t m = 0;
                for (uint64_t j = 0; j < na; j++) { uint64_t n = alive[j]; m += !((used[n] >> a[n]) & 1u); }
                if (m < bestc) { bestc = m; bestp = p; }
            }
            chosen[bestp] = 1; const uint8_t *a = D[bestp]; uint64_t k = 0;
            for (uint64_t j = 0; j < na; j++) { uint64_t n = alive[j]; if (!((used[n] >> a[n]) & 1u)) { used[n] |= 1u << a[n]; alive[k++] = n; } }
            na = k;
            printf(" %d:%d:%llu", d, bestp, (unsigned long long)na);
            if (na == 0) { dg = d; break; }
        }
        printf("\nb=%d set=%s d_greedy=%d (d_greedy/b=%.3f)\n", b, argv[2], dg, (double)dg / b);
        free(used); free(alive);
    }
    return 0;
}
