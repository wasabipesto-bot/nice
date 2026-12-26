/* PR 186 referee B: the finite steps of the proof guide on exact window data, with mutants that must fail.
   For every pair of rows x < u with at least 2 common columns (W(x,y) = W(u,y)), with q = bB, d = u - x,
   A = 3d, L = 3B(u^2 - x^2), C = B^2(u^3 - x^3), P(y) = A y^2 + L y + C:
   T1  strip: some integer z_y has |P(y) - qB z_y| <= q       (z_y = nearest integer; unique since B > 2)
       mutant T1m: 2|P - qBz| <= q                          (must fail somewhere)
       control: rows with DIFFERENT windows at y: how often the strip still holds (power of the test)
   Edges between common columns v < w: h = w - v, r = z_w - z_v, a = A(v+w) + L; edge test |qBr - ha| <= 2q.
   T2  determinant: edges e, f with 9h, 9k <= B, a <= c, 2hk(c - a) <= qB  =>  h t = k r (same rational slope)
       converse: h t = k r  =>  hk(c - a) <= 2q(h + k)
       mutants: T2m1 no gap restriction (9h, 9k <= B dropped); T2m2 2hk(c-a) <= 4qB; T2m3 converse with q(h+k)
   T3  consequence 1 on triples v < w < x' of common columns (9 gaps <= B): Same => A h k <= 2q;
       A delta^3 <= 2qB => Same; shorter edge A h^2 <= 2q when Same.   mutant T3m: A delta^3 <= 8qB => Same
   T4  consequence 2: edges e (gap j, slope a), f (slope c), a <= c, e Same f, all gaps*9 <= B: every edge g with
       a <= slope(g) <= c and 9 gap(g) <= B is Same e.   mutant T4m: g without the gap restriction.
   Usage: lemmas b B xlo [maxpairs] */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128;
static long b, B, xlo, R;
static uint32_t *W;
static inline i128 iabs(i128 v) { return v < 0 ? -v : v; }
static i128 rnd(i128 P, i128 M) { /* nearest integer to P/M, M > 0 */
  i128 z = P / M; if (P % M != 0 && P < 0) z--; /* floor */
  if (2 * (P - z * M) > M) z++;
  return z;
}
typedef struct { i128 h, a, r; long v, w; } Edge;
static long cnt[32], fail[32];
#define CHK(k, cond) do { cnt[k]++; if (!(cond)) fail[k]++; } while (0)
int main(int argc, char **argv) {
  b = atol(argv[1]); B = atol(argv[2]); xlo = atol(argv[3]); long maxpairs = argc > 4 ? atol(argv[4]) : -1;
  R = b * B - xlo;
  W = malloc(sizeof(uint32_t) * (size_t)R * B);
  u128 D = (u128)b * B * B;
  for (long y = 0; y < B; y++) for (long i = 0; i < R; i++) {
    u128 nn = (u128)(xlo + i) * B + y; u128 c = nn * nn * nn; W[y * R + i] = (uint32_t)((c / D) % (u128)B);
  }
  /* agreement counts by buckets */
  uint16_t *AG = calloc((size_t)R * (R - 1) / 2 + 1, sizeof(uint16_t));
  long *cntv = calloc(B + 1, sizeof(long)), *start = malloc(sizeof(long) * (B + 1)), *idx = malloc(sizeof(long) * R), *pos = malloc(sizeof(long) * B);
  for (long y = 0; y < B; y++) {
    memset(cntv, 0, sizeof(long) * B);
    for (long i = 0; i < R; i++) cntv[W[y * R + i]]++;
    start[0] = 0; for (long v = 0; v < B; v++) start[v + 1] = start[v] + cntv[v];
    memcpy(pos, start, sizeof(long) * B);
    for (long i = 0; i < R; i++) idx[pos[W[y * R + i]]++] = i;
    for (long v = 0; v < B; v++) for (long a = start[v]; a < start[v + 1]; a++) for (long c = a + 1; c < start[v + 1]; c++) {
      long i = idx[a], j = idx[c]; if (i > j) { long t = i; i = j; j = t; }
      AG[(size_t)j * (j - 1) / 2 + i]++;
    }
  }
  i128 q = (i128)b * B, QB = q * B;
  long *Yc = malloc(sizeof(long) * B); i128 *Z = malloc(sizeof(i128) * B);
  Edge *E = malloc(sizeof(Edge) * (size_t)B * 64);
  long pairs = 0, ctl_tot = 0, ctl_hold = 0;
  for (long j = 1; j < R && (maxpairs < 0 || pairs < maxpairs); j++) for (long i = 0; i < j; i++) {
    if (AG[(size_t)j * (j - 1) / 2 + i] < 2) continue;
    pairs++;
    i128 x = xlo + i, u = xlo + j, d = u - x, A = 3 * d, Lc = 3 * (i128)B * (u * u - x * x), C = (i128)B * B * (u * u * u - x * x * x);
    long n = 0;
    for (long y = 0; y < B; y++) {
      i128 P = A * y * y + Lc * y + C; i128 z = rnd(P, QB); i128 e = iabs(P - QB * z);
      if (W[y * R + i] == W[y * R + j]) {
        Yc[n] = y; Z[n] = z; n++;
        CHK(0, e <= q); CHK(1, 2 * e <= q);
      } else if (ctl_tot < 50000000) { ctl_tot++; if (e <= q) ctl_hold++; }
    }
    /* edges: all pairs of common columns (cap) */
    long ne = 0;
    for (long a1 = 0; a1 < n; a1++) for (long a2 = a1 + 1; a2 < n && ne < B * 64; a2++) {
      Edge e; e.v = Yc[a1]; e.w = Yc[a2]; e.h = Yc[a2] - Yc[a1]; e.r = Z[a2] - Z[a1]; e.a = A * (Yc[a1] + Yc[a2]) + Lc;
      CHK(2, iabs(QB * e.r - e.h * e.a) <= 2 * q);
      E[ne++] = e;
    }
    for (long p1 = 0; p1 < ne && p1 < 400; p1++) for (long p2 = 0; p2 < ne && p2 < 400; p2++) {
      if (p1 == p2) continue;
      Edge e = E[p1], f = E[p2];
      if (e.a > f.a) continue;
      int same = e.h * f.r == f.h * e.r;
      int small = 9 * e.h <= B && 9 * f.h <= B;
      i128 lhs = 2 * e.h * f.h * (f.a - e.a);
      if (small && lhs <= QB) CHK(3, same);
      if (!small && lhs <= QB) CHK(4, same);              /* T2m1 */
      if (small && lhs > QB && lhs <= 4 * QB) CHK(5, same); /* T2m2 (only the new cases) */
      if (small && same) CHK(6, e.h * f.h * (f.a - e.a) <= 2 * q * (e.h + f.h));
      if (small && same) CHK(7, e.h * f.h * (f.a - e.a) <= q * (e.h + f.h)); /* T2m3 */
    }
    /* triples of common columns */
    long nt = n < 150 ? n : 150;
    for (long a1 = 0; a1 < nt; a1++) for (long a2 = a1 + 1; a2 < nt; a2++) for (long a3 = a2 + 1; a3 < nt; a3++) {
      i128 h = Yc[a2] - Yc[a1], k = Yc[a3] - Yc[a2], dl = h + k;
      i128 r = Z[a2] - Z[a1], t = Z[a3] - Z[a2];
      if (9 * h > B || 9 * k > B) continue;
      int same = h * t == k * r;
      if (same) { CHK(8, A * h * k <= 2 * q); i128 s = h < k ? h : k; CHK(9, A * s * s <= 2 * q); }
      if (A * dl * dl * dl <= 2 * QB) CHK(10, same);
      if (A * dl * dl * dl > 2 * QB && A * dl * dl * dl <= 8 * QB) CHK(11, same); /* T3m */
    }
    /* consequence 2 */
    long lim = ne < 120 ? ne : 120;
    for (long p1 = 0; p1 < lim; p1++) for (long p2 = 0; p2 < lim; p2++) {
      Edge e = E[p1], f = E[p2];
      if (p1 == p2 || e.a > f.a || 9 * e.h > B || 9 * f.h > B) continue;
      if (e.h * f.r != f.h * e.r) continue;
      for (long p3 = 0; p3 < lim; p3++) {
        Edge g = E[p3];
        if (g.a < e.a || g.a > f.a) continue;
        int same = e.h * g.r == g.h * e.r;
        if (9 * g.h <= B) CHK(12, same); else CHK(13, same); /* 13 = T4m */
      }
    }
  }
  const char *nm[14] = {"T1 strip |P-qBz|<=q", "T1m strip with q/2 [mutant]", "edge |qBr-ha|<=2q", "T2 determinant => same",
    "T2m1 no gap bound [mutant]", "T2m2 4qB [mutant]", "T2 converse", "T2m3 converse with q [mutant]", "T3 same => Ahk<=2q",
    "T3 shorter edge Ah^2<=2q", "T3 cube test => same", "T3m cube test 8qB [mutant]", "T4 intermediate => same", "T4m no gap bound [mutant]"};
  printf("b=%ld B=%ld xlo=%ld rows=%ld pairs(with>=2 common)=%ld control: strip holds at %ld of %ld non-common (x,u,y)\n", b, B, xlo, R, pairs, ctl_hold, ctl_tot);
  for (int k = 0; k < 14; k++) printf("   %-34s tested %10ld failures %ld\n", nm[k], cnt[k], fail[k]);
  return 0;
}
