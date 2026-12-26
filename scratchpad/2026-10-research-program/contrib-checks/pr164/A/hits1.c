/* PR 164 referee A: level-one single-hit averages over ALL parents u in [0,b) (no truncation, dead included).
   For word X: g = gcd(2u,b), carry A = floor(u^2/b) mod b; for Y: g = gcd(3u^2,b), carry B = floor(u^3/b) mod b.
   Old letters d2 = u^2 mod b, d3 = u^3 mod b. Hit count of a fixed old letter d = g * [carry = d mod g].
   Prints b, avg(X->d2), avg(X->d3), avg(Y->d2), avg(Y->d3), and the same four restricted to g <= Gcut (arg). */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128; typedef unsigned long long u64;
static u64 gcd(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
  u64 Gcut = atoll(argv[1]);
  for (int k = 2; k < argc; k++) {
    u64 b = atoll(argv[k]); double s[4] = {0}, st[4] = {0}, px = 0, py = 0;
    for (u64 u = 0; u < b; u++) {
      u128 U = u; u64 d2 = (u64)((U*U) % b), d3 = (u64)((U*U*U) % b);
      u64 A = (u64)((U*U / b) % b), B = (u64)((U*U*U / b) % b);
      u64 gx = gcd((2*u) % b, b), gy = gcd((u64)((3*U*U) % b), b);
      if (gx == 0) gx = b; if (gy == 0) gy = b;
      u64 h[4]; h[0] = ((A % gx) == (d2 % gx)) ? gx : 0; h[1] = ((A % gx) == (d3 % gx)) ? gx : 0;
      h[2] = ((B % gy) == (d2 % gy)) ? gy : 0; h[3] = ((B % gy) == (d3 % gy)) ? gy : 0;
      px += gx <= Gcut; py += gy <= Gcut;
      for (int j = 0; j < 4; j++) { s[j] += h[j]; if ((j < 2 ? gx : gy) <= Gcut) st[j] += h[j]; }
    }
    printf("%llu  all: %.5f %.5f %.5f %.5f  trunc<=%llu: %.5f %.5f %.5f %.5f  Pr(gx<=G)=%.5f Pr(gy<=G)=%.5f\n", b, s[0]/b, s[1]/b, s[2]/b, s[3]/b,
           Gcut, st[0]/b, st[1]/b, st[2]/b, st[3]/b, px/b, py/b);
  }
  return 0;
}
