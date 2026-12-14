/* hm.c -- check2: the frequency h = m (Lemma 18, Theorem B) on real digits.  Input "M x"; for both ends of x
 * (T = floor((E-5)/2), E = ceil(7m/100)) the Hann sums  S_a = sum_i phi_a(a_i) e(-h a_i/b),  S_b = sum_j phi_b(b_j) e(-h b_j/b)
 * at h = m, M, 2M, with a_i, b_j as in [X5.2]-[X5.5] (low: a_i = [(T+1+i)s - q2 - 1]_m; high: a_i = [q2 + (z2+T+i)s]_m;
 * b_j = [j s]_m), Z_a = S_a(0), Z_b = S_b(0).  Prints  M x end  |S_a(m)|/(T l_a/2m)  |S_b(m)|/(T l_b/2m)  |P(m)|  |Q(m)|
 * |P(M)||Q(M)|  |P(2M)||Q(2M)|  Z_a/(T l_a/2m)  Z_b/(T l_b/2m).      cc -O2 -o hm hm.c -lm  */
#include <stdio.h>
#include <stdint.h>
#include <math.h>
typedef uint64_t u64; typedef unsigned __int128 u128;
static void sums(u64 m, u64 a0, u64 s, u64 T, int which, double *out /* re,im for h=0,m,M,2M */) {
  u64 b = m + 1, th = (m + 1) / 2; double la = (m - 1) / 2.0, lb = (m + 1) / 2.0;
  for (int i = 0; i < 8; i++) out[i] = 0;
  u64 a = a0 % m; u64 hs[4] = {0, m, m / 3, 2 * (m / 3)};
  for (u64 i = 0; i < T; i++) {
    double w;
    if (which == 0) w = (a >= th) ? 0.5 * (1 - cos(2 * M_PI * (double)(a - th) / la)) : 0.0;
    else w = (a < th) ? 0.5 * (1 - cos(2 * M_PI * (double)a / lb)) : 0.0;
    if (w != 0) for (int k = 0; k < 4; k++) {
      u64 ph = (u64)(((u128)hs[k] * a) % b);
      double ang = -2 * M_PI * (double)ph / (double)b;
      out[2 * k] += w * cos(ang); out[2 * k + 1] += w * sin(ang);
    }
    a += s; if (a >= m) a -= m;
  }
}
int main(void) {
  unsigned long long M, x;
  while (scanf("%llu %llu", &M, &x) == 2) {
    u64 m = 3 * M, b = m + 1; u128 x2 = (u128)x * x; u64 q2 = (u64)(x2 / m), s = (u64)(x2 % m);
    u64 E = (7 * m + 99) / 100, T = (E - 5) / 2;
    /* z2: leading zeros of (x/m)^2 */
    int z2 = 0; { u128 r = x2; u128 Q = (u128)m * m; while (1) { r *= b; if (r / Q) break; z2++; r %= Q; } }
    double Bb[8]; sums(m, 0, s, T, 1, Bb);
    for (int end = 0; end < 2; end++) {
      u64 a0;
      if (end == 0) a0 = (u64)((((u128)(T + 1) * s) % m + 2 * m - (q2 % m) - 1) % m);
      else a0 = (u64)((q2 % m + ((u128)(z2 + T) * s) % m) % m);
      double A[8]; sums(m, a0, s, T, 0, A);
      double na = T * ((m - 1) / 2.0) / (2.0 * m), nb = T * ((m + 1) / 2.0) / (2.0 * m);
      double Sa = hypot(A[2], A[3]), Sb = hypot(Bb[2], Bb[3]);
      double P = Sa / A[0], Q = Sb / Bb[0];
      double PQ1 = hypot(A[4], A[5]) / A[0] * hypot(Bb[4], Bb[5]) / Bb[0];
      double PQ2 = hypot(A[6], A[7]) / A[0] * hypot(Bb[6], Bb[7]) / Bb[0];
      printf("%llu %llu %c %.6f %.6f %.6f %.6f %.3e %.3e %.6f %.6f\n", M, x, end ? 'H' : 'L', Sa / na, Sb / nb, P, Q, PQ1, PQ2, A[0] / na, Bb[0] / nb);
    }
  }
  return 0;
}
