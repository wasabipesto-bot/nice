/* Q5 addition (after the decision rule was fixed): the fixed statistic Q_full of EX/Q-ROUTES.md Proposition T3.
   Q_full(c) = E_{n in A_b}[ 1_{X_D} * prod_{i<L} 1_D(z_i) e(c z_i^2 / b) ], summed over D (D = D(n) is determined by n):
   X  = the b - L exterior digits pairwise distinct, D(n) = the L labels unused by the exterior,
   Y  = every middle digit z_i (cube position L + i, 0 <= i < L) lies in D(n).
   Also reported (relaxations, same pass): U = unmasked full middle e(c sum z_i^2 / b) over all roots; Y' = middle digits
   avoid every exterior digit (no X required), with D(n) = complement of the exterior digit set.
   Model for a masked conditional average: z_i i.i.d. uniform on D(n) gives E[e(c sum z^2/b) | n] = rho_c(n)^L,
   rho_c(n) = mean_{a in D(n)} e(c a^2 / b); model value = |mean over the event of rho_c(n)^L|.
   usage: qfull data.bin   (data file from gen.c) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <complex.h>
typedef double complex cplx;
int main(int argc, char **argv) {
  FILE *f = fopen(argv[1], "rb"); int h[5]; if (fread(h, sizeof h, 1, f) != 1) return 1;
  int B = h[0], L = h[1], L2 = h[2], L3 = h[3]; long M = h[4];
  unsigned char *col = malloc((size_t)M * B); if (fread(col, 1, (size_t)M * B, f) != (size_t)M * B) return 1; fclose(f);
  long hU[64] = {0}, hY[64] = {0}, hXY[64] = {0}, nX = 0, nY = 0, nXY = 0;
  static cplx mY[64], mXY[64]; /* sums of rho_c(n)^L */
  cplx ec[64]; for (int r = 0; r < B; r++) ec[r] = cexp(2 * M_PI * I * r / B);
  for (long n = 0; n < M; n++) {
    uint64_t E = 0; int cntE = 0, dup = 0;
    for (int j = 0; j < B; j++) { int cube = j >= L2, cj = j - L2; if (cube && cj >= L && cj < 2 * L) continue;
      int d = col[(size_t)j * M + n]; if (E >> d & 1) dup = 1; else { E |= 1ULL << d; cntE++; } }
    int s = 0, inY = 1;
    for (int i = 0; i < L; i++) { int z = col[(size_t)(L2 + L + i) * M + n]; s = (s + z * z) % B; if (E >> z & 1) inY = 0; }
    hU[s]++; if (!dup) nX++;
    if (inY) { hY[s]++; nY++; if (!dup) { hXY[s]++; nXY++; }
      for (int c = 1; c < B; c++) { cplx r = 0; int k = 0; for (int a = 0; a < B; a++) if (!(E >> a & 1)) { r += ec[(long)c * a * a % B]; k++; }
        cplx p = cpow(r / k, L); mY[c] += p; if (!dup) mXY[c] += p; } }
  }
  printf("b=%d L=%d M=%ld  |X|=%ld  |Y'|=%ld  |X and Y| (Q_full support)=%ld\n", B, L, M, nX, nY, nXY);
  printf("  c  U=|mean_all e(c sum z^2/b)|  [model b^(-L/2)=%.3e, noise M^(-1/2)=%.3e]   Y'-cond  Y'-model   Q_full/|A_b|  XY-cond  XY-model\n",
         pow(B, -L / 2.0), 1 / sqrt((double)M));
  for (int c = 1; c < B; c++) {
    cplx u = 0, y = 0, xy = 0; for (int r = 0; r < B; r++) { cplx e = ec[(long)c * r % B]; u += hU[r] * e; y += hY[r] * e; xy += hXY[r] * e; }
    printf("%3d  %.3e   %s%.3e %.3e   %.3e  %s%.3e %.3e\n", c, cabs(u) / M, "", nY ? cabs(y) / nY : 0, nY ? cabs(mY[c]) / nY : 0,
           cabs(xy) / M, "", nXY ? cabs(xy) / nXY : 0, nXY ? cabs(mXY[c]) / nXY : 0);
  }
  return 0;
}
