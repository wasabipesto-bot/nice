/* k1_rank.c FILE...: for each matrix file ("R C" then R rows of C integers) print the exact rank modulo
   p = 2^31 - 1 and the singular-value energy profile (from the Gram matrix of the smaller side, cyclic Jacobi):
   share of the Frobenius mass in the top singular value, and the number of singular values needed for
   50 %, 90 %, 99 % of the mass. The best rank-r approximation captures at most the top-r share, so no set of
   r characters of any group (each a rank-one product u(x) w(y)) captures more. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#define PR 2147483647LL
static long long pw(long long a, long long e) { long long r = 1; a %= PR; if (a < 0) a += PR;
  while (e) { if (e & 1) r = r * a % PR; a = a * a % PR; e >>= 1; } return r; }
static int cmpd(const void *a, const void *b) { double x = *(double *)a, y = *(double *)b; return x < y ? 1 : x > y ? -1 : 0; }
int main(int argc, char **argv) {
  for (int f = 1; f < argc; f++) {
    FILE *fh = fopen(argv[f], "r"); int R, C; if (!fh || fscanf(fh, "%d %d", &R, &C) != 2) { printf("%s read error\n", argv[f]); continue; }
    int *A = malloc(sizeof(int) * (size_t)R * C);
    for (long i = 0; i < (long)R * C; i++) if (fscanf(fh, "%d", &A[i]) != 1) { printf("short\n"); return 1; }
    fclose(fh);
    int tr = R > C; int m = tr ? C : R, n = tr ? R : C; /* work with m x n, m <= n: rows = smaller side */
    long long *M = malloc(sizeof(long long) * (size_t)m * n); double *D = malloc(sizeof(double) * (size_t)m * n);
    for (int i = 0; i < m; i++) for (int j = 0; j < n; j++) { int v = tr ? A[(long)j * C + i] : A[(long)i * C + j];
      M[(long)i * n + j] = ((v % PR) + PR) % PR; D[(long)i * n + j] = v; }
    /* exact rank mod p */
    int rank = 0; for (int col = 0; col < n && rank < m; col++) { int piv = -1;
      for (int i = rank; i < m; i++) if (M[(long)i * n + col]) { piv = i; break; }
      if (piv < 0) continue;
      if (piv != rank) for (int j = 0; j < n; j++) { long long t = M[(long)piv * n + j]; M[(long)piv * n + j] = M[(long)rank * n + j]; M[(long)rank * n + j] = t; }
      long long inv = pw(M[(long)rank * n + col], PR - 2);
      for (int i = rank + 1; i < m; i++) { long long fct = M[(long)i * n + col] * inv % PR; if (!fct) continue;
        for (int j = col; j < n; j++) { M[(long)i * n + j] = (M[(long)i * n + j] - fct * M[(long)rank * n + j]) % PR; if (M[(long)i * n + j] < 0) M[(long)i * n + j] += PR; } }
      rank++; }
    /* Gram m x m, Jacobi eigenvalues */
    double *G = calloc((size_t)m * m, sizeof(double));
    for (int i = 0; i < m; i++) for (int k = i; k < m; k++) { double s = 0; for (int j = 0; j < n; j++) s += D[(long)i * n + j] * D[(long)k * n + j]; G[i * m + k] = G[k * m + i] = s; }
    double tot = 0; for (int i = 0; i < m; i++) tot += G[i * m + i];
    for (int sweep = 0; sweep < 60; sweep++) { double off = 0;
      for (int p = 0; p < m; p++) for (int q = p + 1; q < m; q++) off += G[p * m + q] * G[p * m + q];
      if (off < 1e-22 * (tot * tot + 1e-300)) break;
      for (int p = 0; p < m; p++) for (int q = p + 1; q < m; q++) { double apq = G[p * m + q]; if (fabs(apq) < 1e-300) continue;
        double th = (G[q * m + q] - G[p * m + p]) / (2 * apq); double t = (th >= 0 ? 1 : -1) / (fabs(th) + sqrt(th * th + 1));
        double c = 1 / sqrt(t * t + 1), s = t * c;
        for (int k = 0; k < m; k++) { double gkp = G[k * m + p], gkq = G[k * m + q]; G[k * m + p] = c * gkp - s * gkq; G[k * m + q] = s * gkp + c * gkq; }
        for (int k = 0; k < m; k++) { double gpk = G[p * m + k], gqk = G[q * m + k]; G[p * m + k] = c * gpk - s * gqk; G[q * m + k] = s * gpk + c * gqk; } } }
    double *ev = malloc(sizeof(double) * m); for (int i = 0; i < m; i++) ev[i] = G[i * m + i] > 0 ? G[i * m + i] : 0;
    qsort(ev, m, sizeof(double), cmpd);
    int numr = 0; for (int i = 0; i < m; i++) if (ev[i] > 1e-9 * ev[0]) numr++;
    int r50 = -1, r90 = -1, r99 = -1; double acc = 0;
    for (int i = 0; i < m; i++) { acc += ev[i]; if (r50 < 0 && acc >= 0.5 * tot) r50 = i + 1; if (r90 < 0 && acc >= 0.9 * tot) r90 = i + 1; if (r99 < 0 && acc >= 0.99 * tot) r99 = i + 1; }
    const char *bn = strrchr(argv[f], '/'); bn = bn ? bn + 1 : argv[f];
    printf("%-22s R=%5d C=%5d min=%4d rank_p=%4d numrank=%4d top1=%.4f r50=%4d r90=%4d r99=%4d\n", bn, R, C, m, rank, numr,
           tot > 0 ? ev[0] / tot : 0, r50, r90, r99);
    fflush(stdout); free(A); free(M); free(D); free(G); free(ev);
  }
  return 0;
}
