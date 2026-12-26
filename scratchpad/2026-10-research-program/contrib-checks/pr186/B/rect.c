/* PR 186 referee B: rectangles with equal windows, from the definition only.
   W(x,y) = floor((xB+y)^3 / (b B^2)) mod B, rows x in [xlo, bB), columns y in [0, B).
   A rectangle X x Y: W(.,y) constant on X for every y in Y.
   Computes, exactly:
     M1 = largest class of one column (max m with n = 1),
     A2 = largest number of common columns of two rows (max n with m = 2),
     the exact maximum of m*n over rectangles with m >= 2, n >= 2 (DFS over closed rectangles, pruned by
       |C| * maxagree(C) <= best, seeded at 2*A2),
     an exact upper bound on max m*n over ALL rectangles: max(B, M1, best).
   Also, separately, the best m*n found in each range among visited closed rectangles and the n = 1 classes:
     covered-m (m <= 100H), covered-n (n >= 11H), uncovered (m > 100H, n < 11H); H^6 = b B^3 (exact tests).
   Threshold: violation iff (m n)^3 > K^3 b B^3 with K = 1000 (or a mutant K given as argument).
   Usage: rect b B xlo [K]       (xlo = B for the power case, 0 for the general form of `windows`) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static long b, B, xlo, R; static long K = 1000;
static uint32_t *W;            /* W[y*R + i], x = xlo + i */
static uint16_t *AG;           /* pair agreements, triangular */
static int A2;
static long best = 0, bm = 0, bn = 0, bx = -1, by = -1;
static long rbest[3], rm[3], rn[3];
static inline size_t tri(long i, long j) { return (size_t)j * (j - 1) / 2 + i; }
static inline int agree(long i, long j) { return i < j ? AG[tri(i, j)] : AG[tri(j, i)]; }
static u128 R6;                /* b B^3 */
static int range_of(long m, long n) { /* 0 covered-m, 1 covered-n, 2 uncovered */
  u128 m6 = 1, n6 = 1; for (int k = 0; k < 6; k++) { m6 *= (u128)m; n6 *= (u128)n; }
  u128 c100 = (u128)1000000000000ULL; /* 100^6 */
  if (m6 <= c100 * R6) return 0;
  if ((u128)1771561 * R6 <= n6) return 1;   /* 11^6 */
  return 2;
}
static int violates(long m, long n, long Kc) {
  u128 p = (u128)m * n; u128 p3 = p * p * p; u128 k3 = (u128)Kc * Kc * Kc;
  return p3 > k3 * R6;
}
static void note(long m, long n, long x0, long y0) {
  int r = range_of(m, n);
  if (m * n > rbest[r]) { rbest[r] = m * n; rm[r] = m; rn[r] = n; }
  (void)x0; (void)y0;
}
static long closureY(const long *X, long m, long *fy) {
  long n = 0; *fy = -1;
  for (long y = 0; y < B; y++) {
    uint32_t v = W[y * R + X[0]]; long k;
    for (k = 1; k < m; k++) if (W[y * R + X[k]] != v) break;
    if (k == m) { if (*fy < 0) *fy = y; n++; }
  }
  return n;
}
static int maxA(const long *X, long m) {
  int r = 0;
  for (long i = 0; i < m; i++) for (long j = i + 1; j < m; j++) { int a = agree(X[i], X[j]); if (a > r) r = a; }
  return r;
}
static long nodes = 0;
static int cmpv_y; static int cmpv(const void *a, const void *c) {
  uint32_t va = W[cmpv_y * R + *(const long *)a], vc = W[cmpv_y * R + *(const long *)c];
  return va < vc ? -1 : va > vc;
}
static void dfs(long *X, long m, long ymin) {
  nodes++;
  if (m < 2) return;
  int ma = maxA(X, m);
  long fy; long n = closureY(X, m, &fy);
  if (n >= 2) { note(m, n, X[0], fy); if (m * n > best) { best = m * n; bm = m; bn = n; bx = X[0] + xlo; by = fy; } }
  if ((long)m * ma <= best) return;
  long *buf = malloc(sizeof(long) * m);
  for (long y = ymin + 1; y < B; y++) {
    uint32_t v0 = W[y * R + X[0]]; long k;
    for (k = 1; k < m; k++) if (W[y * R + X[k]] != v0) break;
    if (k == m) continue;
    memcpy(buf, X, sizeof(long) * m);
    cmpv_y = (int)y; qsort(buf, m, sizeof(long), cmpv);
    long i = 0;
    while (i < m) {
      long j = i; uint32_t v = W[y * R + buf[i]];
      while (j < m && W[y * R + buf[j]] == v) j++;
      long c = j - i;
      if (c >= 2 && c < m) {
        int mc = maxA(buf + i, c);
        if (c * mc > best) { long *sub = malloc(sizeof(long) * c); memcpy(sub, buf + i, sizeof(long) * c); dfs(sub, c, y); free(sub); }
      }
      i = j;
    }
  }
  free(buf);
}
int main(int argc, char **argv) {
  if (argc < 4) { fprintf(stderr, "usage\n"); return 1; }
  b = atol(argv[1]); B = atol(argv[2]); xlo = atol(argv[3]); if (argc > 4) K = atol(argv[4]);
  R = b * B - xlo; R6 = (u128)b * B * B * B;
  W = malloc(sizeof(uint32_t) * (size_t)R * B);
  u128 D = (u128)b * B * B;
  for (long y = 0; y < B; y++) for (long i = 0; i < R; i++) {
    u128 nn = (u128)(xlo + i) * B + y; u128 c = nn * nn * nn;
    W[y * R + i] = (uint32_t)((c / D) % (u128)B);
  }
  /* M1 and pair agreements */
  long M1 = 0, M1y = -1; long *cnt = calloc(B, sizeof(long)); long *idx = malloc(sizeof(long) * R);
  long *start = malloc(sizeof(long) * (B + 1));
  AG = calloc((size_t)R * (R - 1) / 2 + 1, sizeof(uint16_t));
  for (long y = 0; y < B; y++) {
    memset(cnt, 0, sizeof(long) * B);
    for (long i = 0; i < R; i++) cnt[W[y * R + i]]++;
    start[0] = 0; for (long v = 0; v < B; v++) { start[v + 1] = start[v] + cnt[v]; if (cnt[v] > M1) { M1 = cnt[v]; M1y = y; } }
    long *pos = malloc(sizeof(long) * B); memcpy(pos, start, sizeof(long) * B);
    for (long i = 0; i < R; i++) idx[pos[W[y * R + i]]++] = i;
    free(pos);
    for (long v = 0; v < B; v++) for (long a = start[v]; a < start[v + 1]; a++) for (long c = a + 1; c < start[v + 1]; c++) {
      long i = idx[a], j = idx[c]; size_t t = i < j ? tri(i, j) : tri(j, i); AG[t]++;
    }
  }
  A2 = 0; long ax = -1, au = -1;
  for (long j = 1; j < R; j++) for (long i = 0; i < j; i++) if (AG[tri(i, j)] > A2) { A2 = AG[tri(i, j)]; ax = i; au = j; }
  /* n = 1 classes: note each column's largest class; m = 1: n = B */
  note(M1, 1, -1, M1y); note(1, B, -1, -1);
  if (A2 >= 1) note(2, A2, ax, -1);
  best = 2L * A2; bm = 2; bn = A2;
  /* DFS from each column's classes */
  for (long y = 0; y < B; y++) {
    memset(cnt, 0, sizeof(long) * B);
    for (long i = 0; i < R; i++) cnt[W[y * R + i]]++;
    start[0] = 0; for (long v = 0; v < B; v++) start[v + 1] = start[v] + cnt[v];
    long *pos = malloc(sizeof(long) * B); memcpy(pos, start, sizeof(long) * B);
    for (long i = 0; i < R; i++) idx[pos[W[y * R + i]]++] = i;
    free(pos);
    for (long v = 0; v < B; v++) {
      long c = start[v + 1] - start[v];
      if (c < 2) continue;
      if (c * (long)A2 <= best) continue;
      long *sub = malloc(sizeof(long) * c); memcpy(sub, idx + start[v], sizeof(long) * c);
      if (c * maxA(sub, c) > best) dfs(sub, c, y);
      free(sub);
    }
  }
  double h = pow((double)b, 1.0 / 3) * (double)B;
  long ub = best; if (M1 > ub) ub = M1; if (B > ub) ub = B;
  printf("b=%ld B=%ld xlo=%ld rows=%ld K=%ld | M1=%ld (y=%ld) A2=%d (x=%ld,u=%ld) | exact max mn (m,n>=2)=%ld (%ldx%ld, x0=%ld, y0=%ld) ratio=%.4f | "
         "exact max over all rectangles <= %ld ratio=%.4f | nodes=%ld\n",
         b, B, xlo, R, K, M1, M1y, A2, ax + xlo, au + xlo, best, bm, bn, bx, by, best / h, ub, ub / h, nodes);
  const char *nm[3] = {"covered-m(m<=100H)", "covered-n(n>=11H)", "uncovered"};
  for (int r = 0; r < 3; r++)
    printf("   range %-20s best found mn=%ld (%ldx%ld) ratio=%.4f violates(K)=%d\n", nm[r], rbest[r], rm[r], rn[r], rbest[r] / h,
           rbest[r] ? violates(rm[r], rn[r], K) : 0);
  printf("   VERDICT K=%ld: %s\n", K, violates(ub, 1, K) ? "upper bound exceeds K b^(1/3) B (look at the ranges)" : "no rectangle violates (exact)");
  return 0;
}
