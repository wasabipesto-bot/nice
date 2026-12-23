/* Referee checks for Q-CUBES.md, items 4 and 7 (independent of EX/q2/checks.py).
   For a base b: find I_b (n with digit lengths of n^2 and n^3 summing to b) by scanning
   [b^(L-1), b^L), check it is an interval and |I_b| >= b^(L-1)/2; define A_b by the
   congruence n^2(n+1) == b(b-1)/2 mod b-1; then on A_b:
   (R)  check sum of all digits of n^2 and n^3 == b(b-1)/2 mod (b-1) for every n;
   (D)  decoupling with a FLAT psi: psi(z) = e(c z^2/b + z/(b-1)) at a middle cube position p,
        T = prod_{j != p} e(d_j/(b-1)) over all digits of n^2 and n^3:
        print |E[psi(z_p) T]|, |mean psi|*|E T|, and |mean_d e(c d^2/b)|;
   (Q)  pure products prod_{i in S} e(c_i d_{L+i}(n^3)^2/b) for all S subsets of [0,L) with
        |S| = 1..L (c_i = 1) and with random unit c_i: print max |E| per |S| and |mu|;
   (U)  per residue class mod b-1 in A_b: E e(z_p^2/b) per class, max deviation from the Gauss mean.
   Usage: ./digits b            (b <= 29 recommended; uses unsigned __int128) */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>

typedef unsigned __int128 u128;
static int ndig(u128 x, int b, int *d) { int k = 0; while (x) { d[k++] = (int)(x % b); x /= b; } return k; }
static double complex ee(double x) { return cexp(2.0 * M_PI * I * x); }

int main(int argc, char **argv) {
  int b = atoi(argv[1]);
  int L = (b + 4) / 5;
  u128 lo = 1, hi;
  for (int i = 0; i < L - 1; i++) lo *= b;
  hi = lo * b;
  int d2[200], d3[200];
  long long Istart = -1, Iend = -1, Icount = 0; int contiguous = 1;
  for (u128 n = lo; n < hi; n++) {
    int k2 = ndig(n * n, b, d2), k3 = ndig(n * n * n, b, d3);
    if (k2 + k3 == b) {
      if (Istart < 0) Istart = (long long)n;
      else if ((long long)n != Iend + 1) contiguous = 0;
      Iend = (long long)n; Icount++;
    }
  }
  printf("b=%d L=%d |I_b|=%lld contiguous=%d b^(L-1)/2=%.0f ok=%d\n", b, L, Icount, contiguous,
         (double)lo / 2, (double)Icount >= (double)lo / 2);
  if (Icount == 0) return 0;
  long long target = ((long long)b * (b - 1) / 2) % (b - 1);
  /* collect A_b middle cube digits and class */
  long long cap = Icount; int *Z = malloc(sizeof(int) * cap * L); int *cls = malloc(sizeof(int) * cap);
  double complex *Tval = malloc(sizeof(double complex) * cap); /* prod over ALL digits e(d/(b-1)) */
  long long N = 0, viol = 0;
  for (long long n = Istart; n <= Iend; n++) {
    u128 nn = (u128)n;
    long long r = (long long)((nn * nn % (b - 1)) * ((nn + 1) % (b - 1)) % (b - 1));
    if (r != target) continue;
    int k2 = ndig(nn * nn, b, d2), k3 = ndig(nn * nn * nn, b, d3);
    long long s = 0; for (int j = 0; j < k2; j++) s += d2[j]; for (int j = 0; j < k3; j++) s += d3[j];
    if (s % (b - 1) != target) viol++;
    for (int i = 0; i < L; i++) Z[N * L + i] = (L + i < k3) ? d3[L + i] : 0;
    cls[N] = (int)(n % (b - 1));
    Tval[N] = ee((double)(s % (b - 1)) / (b - 1));
    N++;
  }
  printf("  |A_b|=%lld  (R) violations=%lld  prod e(d/(b-1)) should be (-1)^b=%d\n", N, viol, (b % 2) ? -1 : 1);
  /* check the product value directly */
  double maxdev = 0; for (long long t = 0; t < N; t++) { double dv = cabs(Tval[t] - ((b % 2) ? -1.0 : 1.0)); if (dv > maxdev) maxdev = dv; }
  printf("  max |prod - (-1)^b| = %.2e\n", maxdev);
  /* Gauss mean */
  double complex g = 0; for (int dd = 0; dd < b; dd++) g += ee((double)dd * dd / b); g /= b;
  /* (D) decoupling with flat psi, every middle position p, c = 1 */
  double complex mpsi = 0; for (int dd = 0; dd < b; dd++) mpsi += ee((double)dd * dd / b + (double)dd / (b - 1)); mpsi /= b;
  double Fpsi = 0; for (int t = 0; t < 4000; t++) { double beta = t / 4000.0; double complex s = 0;
    for (int dd = 0; dd < b; dd++) s += ee((double)dd * dd / b + (double)dd / (b - 1) + beta * dd); if (cabs(s) / b > Fpsi) Fpsi = cabs(s) / b; }
  printf("  |gauss mean|*sqrt(b)=%.4f  F(psi)~%.4f (grid lower est.)  |mean psi|=%.4f\n", cabs(g) * sqrt(b), Fpsi, cabs(mpsi));
  for (int p = 0; p < L; p++) {
    double complex A = 0, ET = 0;
    for (long long t = 0; t < N; t++) {
      int z = Z[t * L + p];
      double complex T = Tval[t] * ee(-(double)z / (b - 1)); /* all digits except position L+p of n^3 */
      A += ee((double)z * z / b + (double)z / (b - 1)) * T;
      ET += T;
    }
    A /= N; ET /= N;
    printf("  (D) p=L+%d: |E psi*T|=%.4f  |mean psi|*|E T|=%.5f  diff=%.4f\n", p, cabs(A), cabs(mpsi) * cabs(ET), cabs(A - mpsi * ET));
  }
  /* (Q) pure products over all subsets S of [0,L), c_i = 1, and random units */
  srand(12345);
  for (int pass = 0; pass < 2; pass++) {
    double best[64] = {0}; double mu[64] = {0};
    int cc[64]; for (int i = 0; i < L; i++) { if (pass == 0) cc[i] = 1; else { do cc[i] = 1 + rand() % (b - 1); while (cc[i] % (b % 2 == 0 ? 2 : (b == 9 ? 3 : (b == 25 ? 5 : b))) == 0); } }
    for (int S = 1; S < (1 << L); S++) {
      int sz = __builtin_popcount(S); double complex A = 0;
      for (long long t = 0; t < N; t++) { double ph = 0; for (int i = 0; i < L; i++) if (S >> i & 1) { int z = Z[t * L + i]; ph += (double)((long long)cc[i] * z * z % b) / b; } A += ee(ph); }
      A /= N; if (cabs(A) > best[sz]) best[sz] = cabs(A);
      mu[sz] = pow(cabs(g), sz);
    }
    printf("  (Q) %s:", pass == 0 ? "c=1" : "random units");
    for (int s = 1; s <= L; s++) printf(" |S|=%d max|E|=%.4f (|mu|=%.4f);", s, best[s], mu[s]);
    printf("\n");
  }
  /* (U) class uniformity for position p = L/2 */
  int p = L / 2; double complex cs[64] = {0}; long long cn[64] = {0};
  for (long long t = 0; t < N; t++) { int z = Z[t * L + p]; cs[cls[t]] += ee((double)z * z / b); cn[cls[t]]++; }
  double dev = 0; int nc = 0; for (int c = 0; c < b - 1; c++) if (cn[c]) { nc++; double dv = cabs(cs[c] / cn[c] - g); if (dv > dev) dev = dv; }
  printf("  (U) %d classes in A_b; max_class |E_class e(z^2/b) - gauss mean| = %.4f (p=L+%d)\n", nc, dev, p);
  return 0;
}
