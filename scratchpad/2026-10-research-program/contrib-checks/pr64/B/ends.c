/* PR64 referee B: exact ends J(x), K(x) of class (4;2;16) digits, from the definitions of [C12] (XII2 sec. 0).
   Square/cube digits by long division (high) and b-adic division (low), no digit formulas.
   Class: 4 | m, M = m/4, x = 2y, gcd(y, M) = 1, y^3 == M + eps (mod 2M)  <=>  x^3 = 2mA + 8eps, A odd, gcd(x^2,m)=4.
   Usage: ends sweep M1 M2        (all m = 4M, M1 <= M <= M2)
          ends one m [m ...]      (single moduli, m <= 4e9)
   Output per digit: m x eps J K (J - m/16)/sqrt(m) (K - m/16)/sqrt(m)                                      */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;

static unsigned char *bm; static u64 bmsize = 0;
static u64 *used; static u64 nused, capused;
static void bm_need(u64 m) {
  u64 bytes = m / 8 + 2;
  if (bytes > bmsize) { free(bm); bm = calloc(bytes, 1); bmsize = bytes; if (!bm) { fprintf(stderr, "oom\n"); exit(1);} }
}
static void bm_clear(void) { for (u64 i = 0; i < nused; i++) bm[used[i] >> 3] = 0; nused = 0; }
static int bm_add(u64 v) { /* returns 1 on collision */
  if (bm[v >> 3] & (1u << (v & 7))) return 1;
  bm[v >> 3] |= (unsigned char)(1u << (v & 7));
  if (nused == capused) { capused = capused ? 2 * capused : 1 << 20; used = realloc(used, capused * 8); }
  used[nused++] = v; return 0;
}

/* J: low v digits (index 0..v-1) of x^2/m^2 and -x^3/m^3 b-adic: 2v distinct values; largest v <= L-1 */
static u64 endJ(u64 m, u64 x) {
  u64 b = m + 1, L = (b + 4) / 5;
  i128 m2 = (i128)m * m, m3 = m2 * m, X2 = (i128)x * x, X3 = X2 * x;
  i128 rs = X2, rc = -X3, B = (i128)b;
  u64 v = 0; bm_clear();
  while (v < L - 1) {
    i128 ds = rs % B; if (ds < 0) ds += B;          /* m^2 == 1 mod b */
    rs = (rs - ds * m2) / B;
    i128 dc = (-rc) % B; if (dc < 0) dc += B;       /* m^3 == -1 mod b */
    rc = (rc - dc * m3) / B;
    if (bm_add((u64)ds)) break;
    if (bm_add((u64)dc)) break;
    v++;
  }
  return v;
}

/* K: forced digits z2+1..u-3 of (x/m)^2 and z3+1..u-4 of (x/m)^3 distinct; largest u <= L-1, K >= 7 */
static u64 endK(u64 m, u64 x) {
  u64 b = m + 1, L = (b + 4) / 5;
  u128 m2 = (u128)m * m, m3 = m2 * m;
  u128 rs = (u128)x * x, rc = rs * x;
  /* leading zeros */
  u64 z2 = 0, z3 = 0; int seen2 = 0, seen3 = 0;
  u64 is = 0, ic = 0;  /* number of digits produced so far */
  bm_clear();
  u64 u = 0, K = 0;
  /* digit streams: we produce square digit index j (1-based) on demand */
  for (u = 1; u <= L - 1; u++) {
    int coll = 0;
    if (u >= 3) { /* square digit index u-3 if >= z2+1 */
      u64 j = u - 3;
      while (is < j) { rs *= b; u64 d = (u64)(rs / m2); rs %= m2; is++;
        if (!seen2) { if (d == 0) z2++; else seen2 = 1; }
        if (seen2 && is >= z2 + 1 && is == j) { if (bm_add(d)) coll = 1; }
      }
    }
    if (u >= 4) {
      u64 j = u - 4;
      while (ic < j) { rc *= b; u64 d = (u64)(rc / m3); rc %= m3; ic++;
        if (!seen3) { if (d == 0) z3++; else seen3 = 1; }
        if (seen3 && ic >= z3 + 1 && ic == j) { if (bm_add(d)) coll = 1; }
      }
    }
    if (coll) break;
    K = u;
  }
  if (K < 7) K = 7;
  return K;
}

static u64 mulmod(u64 a, u64 b, u64 n) { if (n < (1ULL<<32)) return a * b % n; return (u64)((u128)a * b % n); }

static void do_m(u64 m, int verbose, double *worst) {
  u64 M = m / 4, n2 = 2 * M;
  bm_need(m + 1);
  for (u64 y = 1; y < n2; y++) {
    u64 c = mulmod(mulmod(y, y, n2), y, n2);
    int eps = 0;
    if (c == (M + 1) % n2) eps = 1; else if (c == (M + n2 - 1) % n2) eps = -1; else continue;
    u64 a = y, bb = M; while (bb) { u64 t = a % bb; a = bb; bb = t; } if (a != 1) continue;
    u64 x = 2 * y;
    u64 J = endJ(m, x), K = endK(m, x);
    double sq = sqrt((double)m), dj = (J - m / 16.0) / sq, dk = (K - m / 16.0) / sq;
    if (verbose) printf("%llu %llu %d %llu %llu %.4f %.4f\n", (unsigned long long)m, (unsigned long long)x, eps,
                        (unsigned long long)J, (unsigned long long)K, dj, dk);
    if (dj > worst[0]) worst[0] = dj; if (dk > worst[0]) worst[0] = dk;
    double rj = (double)J / m, rk = (double)K / m; if (rj > worst[1]) worst[1] = rj; if (rk > worst[1]) worst[1] = rk;
  }
}

int main(int argc, char **argv) {
  if (argc < 3) return 1;
  double worst[2] = {-1e9, 0};
  if (!strcmp(argv[1], "sweep")) {
    u64 M1 = strtoull(argv[2], 0, 10), M2 = strtoull(argv[3], 0, 10);
    for (u64 M = M1; M <= M2; M++) do_m(4 * M, 1, worst);
  } else {
    for (int i = 2; i < argc; i++) { do_m(strtoull(argv[i], 0, 10), 1, worst); fflush(stdout); }
  }
  printf("# worst (end - m/16)/sqrt(m) = %.4f ; worst end/m = %.6f\n", worst[0], worst[1]);
  return 0;
}
