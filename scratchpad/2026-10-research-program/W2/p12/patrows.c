/* Pattern-law rows of the moment LP (W2/p12).  For every partition lam of b (a count profile) and every partition mu
   of J, writes  r_mu(lam) = F_mu(lam) * b^J / ((b)_l(mu) * (b)_J)  (float64), i.e. the probability that a uniform
   ordered J-tuple of distinct positions has a fixed equality pattern of type mu, divided by its uniform-model value.
   F_mu(lam) = sum over ordered tuples of distinct labels of prod (c_{a_i})_{mu_i}; it is computed as
   prod_k m_k(mu)! times the coefficient of prod t_k^{m_k} in prod_a (1 + sum_k (c_a)_k t_k), truncated at weight J.
   Input table (from patdrv.py): S states (partitions of n <= J), weight[s], trans[s][k] (k = 1..J, -1 if too heavy);
   then T top states with their log-scale factor.
   Usage: patrows b table.txt out.bin   (also writes out.bin.prof: one line per profile: log model prob, parts)   */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>

static int b, J, S, T;
static int *weight, *trans, *topidx;
static double *topscale; /* multiply coefficient by exp(topscale) */
static double *dp, *nw;
static FILE *fo, *fp;
static int parts[512];
static long nprof = 0;

static double ff(int c, int k) { double r = 1; for (int i = 0; i < k; i++) r *= (c - i); return r; }

static void emit(int np) {
    memset(dp, 0, sizeof(double) * S);
    dp[0] = 1.0;
    for (int i = 0; i < np; i++) {
        int c = parts[i];
        memcpy(nw, dp, sizeof(double) * S);
        for (int s = 0; s < S; s++) {
            if (dp[s] == 0) continue;
            for (int k = 1; k <= c && k <= J - weight[s]; k++) {
                int t = trans[s * (J + 1) + k];
                if (t >= 0) nw[t] += dp[s] * ff(c, k);
            }
        }
        double *tmp = dp; dp = nw; nw = tmp;
    }
    double *row = malloc(sizeof(double) * T);
    for (int t = 0; t < T; t++) row[t] = dp[topidx[t]] * exp(topscale[t]);
    fwrite(row, sizeof(double), T, fo);
    free(row);
    /* log model probability: b!/prod c! * b!/((b-l)! prod mult!) / b^b */
    double lp = 2 * lgamma(b + 1.0) - lgamma(b - np + 1.0) - b * log((double)b);
    for (int i = 0; i < np; i++) lp -= lgamma(parts[i] + 1.0);
    int i = 0;
    while (i < np) { int j = i; while (j < np && parts[j] == parts[i]) j++; lp -= lgamma(j - i + 1.0); i = j; }
    fprintf(fp, "%.17g", lp);
    for (int q = 0; q < np; q++) fprintf(fp, " %d", parts[q]);
    fprintf(fp, "\n");
    nprof++;
}

static void gen(int rem, int maxp, int np) {
    if (rem == 0) { emit(np); return; }
    for (int k = (rem < maxp ? rem : maxp); k >= 1; k--) { parts[np] = k; gen(rem - k, k, np + 1); }
}

int main(int argc, char **argv) {
    b = atoi(argv[1]);
    FILE *ft = fopen(argv[2], "r");
    if (fscanf(ft, "%d %d", &J, &S) != 2) return 1;
    weight = malloc(sizeof(int) * S);
    trans = malloc(sizeof(int) * S * (J + 1));
    for (int s = 0; s < S; s++) {
        if (fscanf(ft, "%d", &weight[s]) != 1) return 1;
        trans[s * (J + 1)] = -1;
        for (int k = 1; k <= J; k++) if (fscanf(ft, "%d", &trans[s * (J + 1) + k]) != 1) return 1;
    }
    if (fscanf(ft, "%d", &T) != 1) return 1;
    topidx = malloc(sizeof(int) * T); topscale = malloc(sizeof(double) * T);
    for (int t = 0; t < T; t++) if (fscanf(ft, "%d %lf", &topidx[t], &topscale[t]) != 2) return 1;
    fclose(ft);
    dp = malloc(sizeof(double) * S); nw = malloc(sizeof(double) * S);
    fo = fopen(argv[3], "wb");
    char nm[1024]; snprintf(nm, sizeof nm, "%s.prof", argv[3]);
    fp = fopen(nm, "w");
    gen(b, b, 0);
    fclose(fo); fclose(fp);
    fprintf(stderr, "profiles %ld, rows %d\n", nprof, T);
    return 0;
}
