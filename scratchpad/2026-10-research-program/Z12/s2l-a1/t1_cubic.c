/* S2L-A1 test T1: Lemma C (complete cubic sums modulo a prime power).
   For M = p^k: S(A,C,E) = (1/M) sum_{m mod M} e((A m^3 + C m^2 + E m)/M).
   Claim (i):  if A, C are not both divisible by p, then |S| <= 2.2 * M^(-1/4).
   Claim (ii): if p | A, p | C and p does not divide E, then S = 0.
   Exhaustive over A, C, E mod M. Prints max |S| M^(1/4) over case (i) with an argmax, and max |S| over case (ii).
   Usage: t1_cubic p kmax. Exact integer phases; double precision sums. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
int main(int argc, char **argv) {
  if (argc < 3) return 1;
  long p = atol(argv[1]); int kmax = atoi(argv[2]);
  for (int k = 1; k <= kmax; k++) {
    long M = 1; for (int i = 0; i < k; i++) M *= p;
    double *cs = malloc(M * sizeof(double)), *sn = malloc(M * sizeof(double));
    long *m2 = malloc(M * sizeof(long)), *m3 = malloc(M * sizeof(long));
    for (long r = 0; r < M; r++) { cs[r] = cos(2*M_PI*r/M); sn[r] = sin(2*M_PI*r/M); m2[r] = r*r % M; m3[r] = m2[r]*r % M; }
    double best = 0, zero = 0; long bA = 0, bC = 0, bE = 0;
    for (long A = 0; A < M; A++) for (long C = 0; C < M; C++) {
      int unit = (A % p != 0) || (C % p != 0);
      for (long E = 0; E < M; E++) {
        if (!unit && E % p == 0) continue;
        double re = 0, im = 0;
        for (long m = 0; m < M; m++) { long r = (A*m3[m] + C*m2[m] + E*m) % M; re += cs[r]; im += sn[r]; }
        double s = sqrt(re*re + im*im) / M;
        if (unit) { double t = s * pow((double)M, 0.25); if (t > best + 1e-12) { best = t; bA = A; bC = C; bE = E; } }
        else if (s > zero) zero = s;
      }
    }
    printf("p %ld k %d M %ld  case(i) max |S| M^(1/4) = %.6f at (A,C,E)=(%ld,%ld,%ld)  %s   case(ii) max |S| = %.2e  %s\n",
           p, k, M, best, bA, bC, bE, best <= 2.2 ? "OK" : "VIOLATED", zero, zero < 1e-9 ? "OK" : "VIOLATED");
    fflush(stdout);
    free(cs); free(sn); free(m2); free(m3);
  }
  return 0;
}
