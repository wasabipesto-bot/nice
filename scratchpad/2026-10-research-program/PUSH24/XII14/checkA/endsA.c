/* Referee A, XII-14: upper bounds on the ends J(x), K(x) from cube digits alone.
   D(k) = floor(b*N(k)/m^3), N(k) = (X*C(k,2)*m^2 + X*k*m + X) mod m^3  (= m^3 {F(k)/m}).
   J(x) <= Rlow := number of pairwise distinct values D(-1), D(-2), ... before the first repeat.
   K(x) <= z3 + 4 + Rhigh, z3 = number of leading k = 0,1,.. with D(k) = 0, Rhigh = distinct run from k = z3.
   Usage: endsA m mode [args]
     mode all             : every digit 1..m-1
     mode class qmax tmax nrand seed : digits with |centred(q x^3 mod m)| <= tmax for some q <= qmax, plus nrand random
     mode list x1 x2 ...  : given digits (prints D values for validation)
   Output: the max bound/m, and every digit whose bound is >= m/25. Runs are capped at m/5 + 10. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef __int128 i128;
static int64_t m, b; static u128 M3, M2; static uint32_t *stamp; static uint32_t cur = 0;

static u128 Nk(int64_t x, int64_t k) {
  i128 Xm = ((i128)x * x % m) * x % m;                 /* X mod m */
  i128 m2 = (i128)m * m;
  i128 Xm2 = ((i128)x * x % m2) * x % m2;              /* X mod m^2 */
  i128 X = (i128)x * x * x;                            /* < m^3 */
  i128 C = (i128)k * (k - 1) / 2;
  i128 t1 = (Xm * (((C % m) + m) % m)) % m;            /* X*C mod m */
  i128 t2 = (Xm2 * ((((i128)k % m2) + m2) % m2)) % m2; /* X*k mod m^2 */
  i128 M3s = (i128)M3;
  i128 N = (t1 * m2 + t2 * m + X) % M3s;
  return (u128)N;
}
static inline int64_t Dof(u128 N) { return (int64_t)(((u128)b * N) / M3); }

/* step function: Delta(k) = N(k+1)-N(k) = X*k*m^2 + X*m (mod m^3); Delta(k+1) = Delta(k) + Xm*m^2 */
static int64_t run(int64_t x, int64_t k0, int dir, int64_t cap) {
  u128 N = Nk(x, k0);
  i128 Xm = ((i128)x * x % m) * x % m; i128 m2 = (i128)m * m;
  i128 Xm2 = ((i128)x * x % m2) * x % m2;
  u128 DD = (u128)Xm * (u128)M2 % M3;                  /* Xm*m^2 < m^3 */
  /* Delta(k) for forward from k0, or Delta(k0-1) for backward */
  int64_t kd = (dir > 0) ? k0 : k0 - 1;
  i128 a = (Xm * ((((i128)kd % m) + m) % m)) % m;      /* X*kd mod m */
  u128 Del = ((u128)a * M2 + (u128)Xm2 * (u128)m) % M3;
  cur++; if (cur == 0) { for (int64_t i = 0; i <= m; i++) stamp[i] = 0; cur = 1; }
  int64_t cnt = 0;
  while (cnt < cap) {
    int64_t D = Dof(N);
    if (stamp[D] == cur) break;
    stamp[D] = cur; cnt++;
    if (dir > 0) { N += Del; if (N >= M3) N -= M3; Del += DD; if (Del >= M3) Del -= M3; }
    else { N = (N >= Del) ? N - Del : N + M3 - Del; Del = (Del >= DD) ? Del - DD : Del + M3 - DD; }
  }
  return cnt;
}

static double best = 0; static int64_t bestx = 0; static long nlong = 0, ndone = 0;
static void doit(int64_t x) {
  int64_t cap = m / 5 + 10;
  int64_t Jb = run(x, -1, -1, cap);
  int z3 = 0; while (z3 < 3 && Dof(Nk(x, z3)) == 0) z3++;
  int64_t Kb = z3 + 4 + run(x, z3, +1, cap);
  ndone++;
  double r = (double)(Jb > Kb ? Jb : Kb) / (double)m;
  if (r > best) { best = r; bestx = x; }
  if (25 * Jb >= m || 25 * Kb >= m) { nlong++; printf("long x=%lld Jb=%lld Kb=%lld z3=%d Jb/m=%.5f Kb/m=%.5f\n", (long long)x, (long long)Jb, (long long)Kb, z3, (double)Jb / m, (double)Kb / m); }
}

int main(int argc, char **argv) {
  m = atoll(argv[1]); b = m + 1; M2 = (u128)m * m; M3 = M2 * m;
  stamp = calloc(m + 2, sizeof(uint32_t));
  const char *mode = argv[2];
  if (mode[0] == 'l') {
    for (int i = 3; i < argc; i++) { int64_t x = atoll(argv[i]);
      printf("x=%lld D(-3..5):", (long long)x);
      for (int64_t k = -3; k <= 5; k++) printf(" %lld", (long long)Dof(Nk(x, k)));
      printf("  runlow=%lld runhigh0=%lld\n", (long long)run(x, -1, -1, m), (long long)run(x, 0, 1, m)); }
    return 0;
  }
  if (mode[0] == 'a') { for (int64_t x = 1; x < m; x++) doit(x); }
  else {
    int64_t qmax = atoll(argv[3]), tmax = atoll(argv[4]); long nrand = atol(argv[5]); srand(atoi(argv[6]));
    long ncls = 0; int64_t xlo = argc > 7 ? atoll(argv[7]) : 1, xhi = argc > 8 ? atoll(argv[8]) : m;
    for (int64_t x = xlo; x < xhi; x++) {
      int64_t X = (int64_t)(((i128)x * x % m) * x % m);
      for (int64_t q = 1; q <= qmax; q++) {
        int64_t t = (int64_t)((i128)q * X % m); if (t > m / 2) t -= m;
        if (t != 0 && t <= tmax && t >= -tmax) { ncls++; doit(x); break; }
      }
    }
    printf("class digits: %ld\n", ncls);
    for (long i = 0; i < nrand; i++) { int64_t x = 1 + (((int64_t)rand() << 31) ^ rand()) % (m - 1); doit(x); }
  }
  printf("m=%lld digits=%ld long(>=m/25)=%ld max bound/m=%.6f at x=%lld\n", (long long)m, ndone, nlong, best, (long long)bestx);
  return 0;
}
