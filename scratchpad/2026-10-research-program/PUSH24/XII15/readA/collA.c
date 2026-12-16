/* Reading A: for one real base per class (h,a,Z,eps,N mod h^3), find the first square-cube collision of the end eps
   directly from the digit formulas (cube digit D(k) = floor(b{F(k)/m}), square digits from [X5.1](a),(b)), walking k
   outwards; report the largest |k|/sqrt(2m) and any class with no collision by k_max = sqrt(2m)+3w+1. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef __int128 I;
typedef long long L;
static L gcdl(L a, L b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { L t = a % b; a = b; b = t; } return a; }
static L inv(L a, L m) { L t = 0, nt = 1, r = m, nr = ((a % m) + m) % m; while (nr) { L q = r / nr, tmp; tmp = t - q * nt; t = nt; nt = tmp; tmp = r - q * nr; r = nr; nr = tmp; } if (r != 1) return -1; return (t % m + m) % m; }
static L modm(I v, L m) { I r = v % m; if (r < 0) r += m; return (L)r; }

int main(int argc, char **argv) {
  double target = atof(argv[1]); int stride = argc > 2 ? atoi(argv[2]) : 1;
  int hs[3] = {2, 3, 9}; long ncl = 0, nfail = 0, tested = 0; double worst = 0; L wm = 0, wx = 0; int we = 0;
  for (int hi = 0; hi < 3; hi++) {
    int h = hs[hi]; L h3 = (L)h * h * h; int w = 2 * h * h;
    for (int a = 1; a < h; a++) for (int Z = 1; Z >= -1; Z -= 2) for (L n = 0; n < h3; n++) {
      if (gcdl(((Z + a * n) % h + h) % h, h) != 1) continue;
      for (int eps = 1; eps >= -1; eps -= 2) {
        ncl++; if (ncl % stride) continue; tested++;
        L K = (L)(target / h / h3) + 1; L N = n + h3 * K; L m = h * N; L x = Z + a * N; L b = m + 1;
        I m2 = (I)m * m, m3 = m2 * m;
        I x2 = (I)x * x; L s = (L)(x2 % m); L q2 = (L)(x2 / m); I X = x2 * x;
        L si = inv(s, m); if (si < 0) { printf("non-unit?\n"); return 1; }
        L Xm = (L)(X % m); L Xm2 = (L)(X % m2);
        L E = (m + 9) / 10; double kmax = sqrt(2.0 * m) + 3 * w + 1;
        L found = 0;
        for (L step = 0; step < E; step++) {
          L k = eps == 1 ? 2 + step : -1 - step;
          if (eps == 1 && k > E - 5) break;
          if (eps == -1 && k < -E) break;
          /* Num = X*(C(k,2) m^2 + k m + 1) mod m^3 */
          L Ck = modm((I)k * (k - 1) / 2, m);
          I t1 = (I)modm((I)Xm * Ck, m) * m2;
          I km2 = ((I)k % m2 + m2) % m2;
          I t2 = (I)m * (L)(((I)Xm2 * (L)km2) % m2);
          I Num = (t1 + t2 + X % m3) % m3;
          L D = (L)((I)b * Num / m3);
          if (eps == 1) {
            if (D + s == m) continue;
            L l = D + s; if (l >= b) l -= b; if (l >= m) continue;
            L j = modm((I)modm((I)l - q2, m) * si, m);
            if (j < 2 || j > E - 3) continue;
            L Nn = modm((I)q2 + (I)(j - 1) * s, m); L y = Nn + (Nn + s >= m);
            if (y == D) { found = k; break; }
          } else {
            if (D == s) continue;
            L Nn = D > s ? D - 1 : D;
            L kp1 = modm((I)modm((I)Nn + q2 + 1, m) * si, m);
            L kap = kp1 - 1; if (kap < 0) kap += m;
            if (kap < 2 || kap > E - 3) continue;
            L N2 = modm((I)(kap + 1) * s - q2 - 1, m); L y = N2 + (N2 >= s);
            if (y == D) { found = k; break; }
          }
        }
        double r = found ? fabs((double)found) / sqrt(2.0 * m) : 1e9;
        if (!found || fabs((double)found) > kmax) { nfail++; printf("FAIL h=%d a=%d Z=%d n=%lld eps=%d m=%lld x=%lld found=%lld\n", h, a, Z, n, eps, m, x, found); }
        if (r > worst) { worst = r; wm = m; wx = x; we = eps; }
      }
    }
  }
  printf("classes %ld tested %ld failures %ld worst |k|/sqrt(2m) %.4f at m=%lld x=%lld eps=%d\n", ncl, tested, nfail, worst, wm, wx, we);
  return 0;
}
