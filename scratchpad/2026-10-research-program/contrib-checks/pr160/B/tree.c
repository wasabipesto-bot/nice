/* PR 160 referee B: exact T_d at b = 2q, and (optionally) the histogram of letter sets per depth,
   from which |V_d(A)| for every forbidden set A is a subset sum. Own code.
   usage: tree b maxd masks(0/1)
   Child rule (d >= 1): digit d of (v + b^d s)^2 = (digit d of v^2 + 2 u s) mod b, cube: + 3u^2 s, u = v mod b. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
static int B, D, MASKS;
static u64 pw[24], cnt[24];
static uint32_t *hist[24];

static void rec(u64 v, int d, u64 mask) {
  cnt[d]++;
  if (MASKS) hist[d][mask]++;
  if (d == D) return;
  u64 m = pw[d + 1];
  u64 sq = (u64)(((u128)v * v) % m), cu = (u64)(((u128)sq * v) % m);
  u64 c2 = sq / pw[d], c3 = cu / pw[d], u = v % B;
  u64 a2 = (2 * u) % B, a3 = (3 * u * u) % B;
  for (u64 s = 0; s < (u64)B; s++) {
    u64 x = (c2 + a2 * s) % B, y = (c3 + a3 * s) % B;
    if (x == y || ((mask >> x) & 1) || ((mask >> y) & 1)) continue;
    rec(v + pw[d] * s, d + 1, mask | (1ULL << x) | (1ULL << y));
  }
}

int main(int argc, char **argv) {
  B = atoi(argv[1]); D = atoi(argv[2]); MASKS = atoi(argv[3]);
  int q = B / 2;
  pw[0] = 1; for (int i = 1; i < 24; i++) pw[i] = pw[i - 1] * B;
  u64 full = (1ULL << B) - 1;
  if (MASKS) for (int d = 1; d <= D; d++) { hist[d] = calloc(1ULL << B, 4); if (!hist[d]) return 1; }
  for (u64 s = 0; s < (u64)B; s++) {
    u64 x = (s * s) % B, y = (s * s * s) % B;
    if (x != y) rec(s, 1, (1ULL << x) | (1ULL << y));
  }
  double c = (double)(B - 4) / (B - 1);
  for (int d = 1; d <= D; d++) {
    /* M_d = (b)_{2d} / b^d in long double */
    long double M = 1; for (int i = 0; i < 2 * d; i++) M *= (long double)(B - i) / B; M *= powl(B, d);
    long double r = cnt[d] / M;
    printf("b=%d d=%d T=%llu M=%.6Lf rho=%.6Lf b*(rho-1)=%.4Lf b*(rho-c)=%.4Lf\n", B, d, cnt[d], M, r,
           B * (r - 1), B * (r - (long double)c));
  }
  if (!MASKS) return 0;
  for (int d = 1; d <= D; d++) {
    uint32_t *f = hist[d];
    for (int i = 0; i < B; i++) for (u64 m = 0; m <= full; m++) if ((m >> i) & 1) f[m] += f[m ^ (1ULL << i)];
    /* for each size a of A (|A| + d <= q): max and min of rho_d(A) over A */
    for (int a = 0; a + d <= q; a++) {
      int K = B - a;
      long double p = 1; for (int i = 0; i < 2 * d; i++) p *= (long double)(K - i) / B;
      long double den = p * powl(B, d), mx = -1, mn = 1e300L; u64 amx = 0, amn = 0, nA = 0;
      for (u64 C = 0; C <= full; C++) {
        if (__builtin_popcountll(C) != K) continue;
        nA++;
        long double r = f[C] / den;
        if (r > mx) { mx = r; amx = full ^ C; }
        if (r < mn) { mn = r; amn = full ^ C; }
      }
      printf("b=%d d=%d |A|=%d sets=%llu max_rho=%.5Lf (A=%llx) min_rho=%.5Lf (A=%llx)\n", B, d, a, nA, mx, amx, mn, amn);
    }
  }
  return 0;
}
