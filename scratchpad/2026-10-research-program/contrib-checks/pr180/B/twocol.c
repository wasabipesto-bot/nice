/* Referee B, PR 180: exact two-column counts against the pre-summation forms of (2).
   For b, s, B = b^s, two columns y < y' in [0,B): m = the largest number of x in [B, bB) with both windows
   floor((xB+y)^3/(bB^2)) mod B fixed (any pair of target values). T = lcm(B/gcd(B,y), B/gcd(B,y')).
   Bounds tested:  P1 m <= 2 tau^2 3^omega (B + b + b T^2/B)        (first bound of (2), u^4 -> tau^2 3^omega)
                   P2 (s = 1, T^2 > b) m <= b + 3b^2/T^2 + 72 b tau  (rotation count)
   Mutants:        Q1 P1 without tau^2 3^omega;  Q2 P2 without 72 b tau.
   usage: twocol b s mode   (mode 0: all pairs; mode 1: y, y' multiples of b^(s-1); mode 2: every 7th y) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 u128;
static long long gcdl(long long a, long long c){ while(c){ long long t=a%c; a=c; c=t;} return a; }
int main(int argc, char **argv){
  long long b = atoll(argv[1]); int s = atoi(argv[2]); int mode = atoi(argv[3]);
  long long B = 1; for (int i = 0; i < s; i++) B *= b;
  long long n = b, tau = 1, om = 0;
  for (long long p = 2; p * p <= n; p++) if (n % p == 0) { int a = 0; while (n % p == 0) { n /= p; a++; } tau *= a + 1; om++; }
  if (n > 1) { tau *= 2; om++; }
  long long p3 = 1; for (int i = 0; i < om; i++) p3 *= 3;
  long long nx = (b - 1) * B;
  long long *w = malloc(sizeof(long long) * nx * 1);
  long long *wy = malloc(sizeof(long long) * nx);
  long long BB = B * B;
  int *cnt = calloc(BB, sizeof(int));
  long long *touched = malloc(sizeof(long long) * nx);
  u128 den = (u128)b * B * B;
  long long step = (mode == 1) ? B / b : (mode == 2 ? 7 : 1);
  long long pairs = 0, maxm = 0, v1 = 0, v2 = 0, q1 = 0, q2 = 0, n2 = 0;
  double r1 = 0, r2 = 0;
  for (long long y = 0; y < B; y += step) {
    for (long long i = 0; i < nx; i++) { u128 z = (u128)(B + i) * B + y; w[i] = (long long)((z * z * z / den) % B); }
    for (long long y2 = y + step; y2 < B; y2 += step) {
      long long nt = 0, m = 0;
      for (long long i = 0; i < nx; i++) {
        u128 z = (u128)(B + i) * B + y2; long long k = w[i] * B + (long long)((z * z * z / den) % B);
        if (cnt[k]++ == 0) touched[nt++] = k;
        if (cnt[k] > m) m = cnt[k];
      }
      for (long long t = 0; t < nt; t++) cnt[touched[t]] = 0;
      long long T1 = y ? B / gcdl(B, y) : 1, T2 = B / gcdl(B, y2);
      long long T = T1 / gcdl(T1, T2) * T2;
      double Tf = (double)T;
      double P1 = 2.0 * tau * tau * p3 * ((double)B + b + b * Tf * Tf / B);
      double Q1 = 2.0 * ((double)B + b + b * Tf * Tf / B);
      pairs++; if (m > maxm) maxm = m;
      if (m > P1) v1++; if (m > Q1) q1++;
      if (m / P1 > r1) r1 = m / P1;
      if (s == 1 && T * T > b) {
        double P2 = b + 3.0 * b * b / (Tf * Tf) + 72.0 * b * tau, Q2 = b + 3.0 * b * b / (Tf * Tf);
        n2++; if (m > P2) v2++; if (m > Q2) q2++; if (m / P2 > r2) r2 = m / P2;
      }
    }
  }
  printf("b=%lld s=%d mode=%d tau=%lld omega=%lld pairs=%lld max_m=%lld | P1 viol=%lld maxratio=%.4f | Q1 mutant fails=%lld"
         " | P2 pairs=%lld viol=%lld maxratio=%.4f | Q2 mutant fails=%lld\n",
         b, s, mode, tau, om, pairs, maxm, v1, r1, q1, n2, v2, r2, q2);
  return 0;
}
