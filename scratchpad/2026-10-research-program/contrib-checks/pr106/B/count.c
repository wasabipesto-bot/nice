/* PR 106 referee B, item (2): per family G, the primes P with 16e6 < G P < 1e9 and the number of
   roots of Q x^3 = T (mod P) (P = 2 mod 3: one root; P = 1 mod 3: three or none by Euler's criterion
   for cubes), to compare with the "primes" and "positive_roots" columns of expected.txt. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef long long L; typedef unsigned long long U;
static L pw(L a, L e, L p) { U r = 1, x = (U)(a % p); while (e) { if (e & 1) r = r * x % p; x = x * x % p; e >>= 1; } return (L)r; }
int main(void) {
  L lim = (1000000000LL - 1) / 3;
  unsigned char *c = calloc(lim / 2 + 1, 1); /* odd numbers only: index i -> 2i+1 */
  for (L i = 1; (2*i+1)*(2*i+1) <= lim; i++) if (!c[i]) { L p = 2*i+1; for (L j = p*p; j <= lim; j += 2*p) c[j/2] = 1; }
  L Gs[4] = {3, 4, 8, 9}, Qs[4] = {1, 1, 1, 4}, Ts[4] = {18, 24, 24, 27};
  for (int r = 0; r < 4; r++) {
    L G = Gs[r], Q = Qs[r], T = Ts[r], np = 0, roots = 0, first = 0, last = 0, n1 = 0, n2 = 0;
    for (L p = 3; p <= lim; p += 2) {
      if (c[p/2]) continue;
      L m = G * p; if (m <= 16000000 || m >= 1000000000) continue;
      np++; if (!first) first = p; last = p;
      L t = T % p * pw(Q, p - 2, p) % p;
      if (p % 3 == 2) { roots += 1; n2++; }
      else { n1++; if (pw(t, (p - 1) / 3, p) == 1) roots += 3; }
    }
    printf("G=%lld first=%lld last=%lld primes=%lld roots(+T)=%lld P=1mod3:%lld P=2mod3:%lld\n", G, first, last, np, roots, n1, n2);
  }
  return 0;
}
