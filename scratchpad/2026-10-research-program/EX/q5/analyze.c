/* Q5 maximiser analysis: for a dumped factor set (opt's BEST dump) on a data file:
     - the value V of the full product, and V_j with the factor at position j reset to 1 (drop = V - V_j);
     - per position: 1 - |mean f_j|, best linear-character fit max_t |mean_d f_j(d) e(-t d/b)| (t = 0..b-1),
       best quadratic fit max_{c != 0, t} |mean_d f_j(d) e(-(c d^2 + t d)/b)|.
   usage: analyze data.bin dump.txt */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
typedef double complex cplx;
int main(int argc, char **argv) {
  FILE *f = fopen(argv[1], "rb"); int h[5]; if (fread(h, sizeof h, 1, f) != 1) return 1;
  int B = h[0], L = h[1], L2 = h[2]; long M = h[4];
  unsigned char *col = malloc((size_t)M * B); if (fread(col, 1, (size_t)M * B, f) != (size_t)M * B) return 1; fclose(f);
  static cplx g[300][64]; FILE *d = fopen(argv[2], "r"); int a1, a2, a3, a4; long a5;
  if (fscanf(d, "%d %d %d %d %ld", &a1, &a2, &a3, &a4, &a5) != 5) return 1;
  int j, dd; double re, im; while (fscanf(d, "%d %d %lf %lf", &j, &dd, &re, &im) == 4) g[j][dd] = re + I * im; fclose(d);
  cplx *P = malloc(sizeof(cplx) * M);
  for (long n = 0; n < M; n++) { cplx p = 1; for (int k = 0; k < B; k++) p *= g[k][col[(size_t)k * M + n]]; P[n] = p; }
  cplx tot = 0; for (long n = 0; n < M; n++) tot += P[n]; double V = cabs(tot) / M;
  printf("b=%d L=%d M=%ld V=%.6e\n", B, L, M, V);
  printf("pos kind idx  V_without   drop      1-|mean|  linfit(t)    quadfit(c,t)\n");
  for (int k = 0; k < B; k++) {
    int triv = 1; for (int x = 0; x < B; x++) if (cabs(g[k][x] - 1) > 1e-12) triv = 0;
    if (triv) continue;
    cplx t2 = 0; const unsigned char *c = col + (size_t)k * M;
    for (long n = 0; n < M; n++) t2 += P[n] * conj(g[k][c[n]]); /* |g| = 1 */
    cplx m = 0; for (int x = 0; x < B; x++) m += g[k][x];
    double lf = 0; int lt = 0; for (int t = 0; t < B; t++) { cplx s = 0; for (int x = 0; x < B; x++) s += g[k][x] * cexp(-2 * M_PI * I * (double)(t * x % B) / B); if (cabs(s) / B > lf) { lf = cabs(s) / B; lt = t; } }
    double qf = 0; int qc = 0, qt = 0; for (int cc = 1; cc < B; cc++) for (int t = 0; t < B; t++) { cplx s = 0;
      for (int x = 0; x < B; x++) s += g[k][x] * cexp(-2 * M_PI * I * (double)(((long)cc * x * x + (long)t * x) % B) / B);
      if (cabs(s) / B > qf) { qf = cabs(s) / B; qc = cc; qt = t; } }
    int cube = k >= L2; int idx = cube ? k - L2 : k;
    printf("%3d %s %3d  %.4e  %+.3e  %.3f   %.3f(%d)   %.3f(%d,%d)\n", k, cube ? (idx >= L && idx < 2 * L ? "mid" : "cub") : "sq ",
           idx, cabs(t2) / M, V - cabs(t2) / M, 1 - cabs(m) / B, lf, lt, qf, qc, qt);
  }
  return 0;
}
