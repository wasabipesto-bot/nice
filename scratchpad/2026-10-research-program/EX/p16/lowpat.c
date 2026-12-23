/* lowpat.c -- P16: pattern ratios for the LOW block (paper Section 3 setting).
 * n uniform modulo b^D. At each depth i = 1..D the low i digits of n^2 and n^3
 * (2i digits) depend only on n mod b^i, so one pass over n < b^D gives the
 * uniform law at every depth (each residue mod b^i is hit b^(D-i) times).
 * For a single prescribed label x (R = {x}, A = empty) and state s in {0,1,2}:
 *   p[i][x][s] = #{n : count of x in the 2i digits is s, all other labels at most once}
 * Model: P_i^s = C(2i,s) (b-1)_(2i-s) / b^(2i).
 * Output per depth: max_x and aggregate ratios rho = p/(b^D P), and the
 * posterior prediction sum_{s'} Hyp(s'; 2i, s, 2) rho_1^{x,s'} (Lemma T with H = 1,
 * exact steps) against the actual rho_i^{x,s}.
 * Usage: ./lowpat b D        (requires b^D < 2^32)
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>

int main(int argc, char **argv) {
    if (argc < 3) { fprintf(stderr, "usage: lowpat b D\n"); return 1; }
    int b = atoi(argv[1]), D = atoi(argv[2]);
    uint64_t BD = 1; for (int i = 0; i < D; i++) BD *= (uint64_t)b;
    if (BD >= (1ULL << 32) || D > 12 || b > 256) { fprintf(stderr, "too large\n"); return 1; }
    static uint64_t p[13][256][3];
    for (uint64_t n = 0; n < BD; n++) {
        uint64_t s = (n * n) % BD, c = (((n * n) % BD) * n) % BD;
        int cnt[256] = {0};
        int dupl = -1, bad = 0;
        uint64_t ss = s, cc = c;
        for (int i = 1; i <= D; i++) {
            int ds = (int)(ss % b), dc = (int)(cc % b); ss /= b; cc /= b;
            int ls[2] = {ds, dc};
            for (int t = 0; t < 2; t++) {
                int y = ls[t];
                cnt[y]++;
                if (cnt[y] == 2) { if (dupl >= 0) bad = 1; else dupl = y; }
                if (cnt[y] >= 3) bad = 1;
            }
            if (bad) break;
            if (dupl < 0) {
                for (int x = 0; x < b; x++) p[i][x][cnt[x]]++;
            } else {
                p[i][dupl][2]++;
            }
        }
    }
    /* model */
    double P[13][3];
    for (int i = 1; i <= D; i++) {
        for (int st = 0; st < 3; st++) {
            int m = 2 * i;
            double comb = (st == 0) ? 1 : (st == 1 ? m : m * (m - 1) / 2.0);
            double ff = 1; for (int t = 0; t < m - st; t++) ff *= (double)(b - 1 - t) / b;
            P[i][st] = (m - st <= b - 1) ? comb * ff / pow((double)b, st) : 0;
        }
    }
    printf("b=%d D=%d  (n uniform mod b^D = %llu)\n", b, D, (unsigned long long)BD);
    printf("depth state | model P      | rho_max_x  rho_aggr  rho_min_x | pred_max  max|rho-pred|\n");
    for (int i = 1; i <= D; i++) {
        for (int st = 0; st < 3; st++) {
            if (P[i][st] <= 0) continue;
            double mx = 0, mn = 1e300, sum = 0, pmax = 0, dev = 0;
            for (int x = 0; x < b; x++) {
                double r = (double)p[i][x][st] / ((double)BD * P[i][st]);
                if (r > mx) mx = r; if (r < mn) mn = r; sum += r;
                /* posterior prediction from depth 1: s' ~ Hyp(2i, st, 2) */
                double pr = 0; int m = 2 * i;
                for (int s1 = 0; s1 <= 2 && s1 <= st; s1++) {
                    /* Hyp: C(st,s1) C(m-st, 2-s1) / C(m,2) */
                    double num = (s1 == 0 ? 1 : (s1 == 1 ? st : (st == 2 ? 1 : 0)));
                    int rest = m - st, need = 2 - s1;
                    double num2 = (need == 0 ? 1 : (need == 1 ? rest : rest * (rest - 1) / 2.0));
                    double w = num * num2 / (m * (m - 1) / 2.0);
                    if (w > 0 && P[1][s1] > 0) pr += w * (double)p[1][x][s1] / ((double)BD * P[1][s1]);
                }
                if (pr > pmax) pmax = pr;
                if (fabs(r - pr) > dev) dev = fabs(r - pr);
            }
            printf("%5d %5d | %.6e | %9.4f %9.4f %9.4f | %8.4f %10.4f\n", i, st, P[i][st], mx, sum / b, mn, pmax, dev);
        }
    }
    return 0;
}
