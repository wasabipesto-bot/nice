/* PR 168 referee B: exact maximum of m*n over (W*) rectangles at e = 1, from the definition.
   w(x,y) = floor((xB+y)^3 / (b B^2)) mod B, x in [B, bB), y in [0, B).
   (W*): for every y in Y, w(.,y) constant on X.  We want max m*n over rectangles with m >= 2, n >= 2.
   m = 2: max = 2*A2, A2 = max_{x<x'} #{y : w(x,y) = w(x',y)} (exact, by bucket counting per y).
   m >= 3: X lies in a class C (|C| >= 3) of a pair y<y' of Y; within C a depth-first search over closed
   sub-rectangles (|X| >= 3), pruned by |X| * maxA(X) <= best (n <= A(x,x') for every pair of X).
   Output per (b,s): M2 (largest pair class), A2, best product with m>=3, overall best, the witness, the
   ratio best/(b^(1/3) B), the bound 1000 b^(1/3) B and the verdict; a mutant line with constant c_mut.
   Usage: rect b s [mutant_c] */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static long b, s, B, M;           /* M = (b-1)B prefixes */
static uint32_t *W;               /* W[y*M + i], x = B + i */
static uint8_t *A8; static uint16_t *A16;  /* pair agreement counts, triangular (uint8 when B <= 255) */
static int A2;
static long best = 0, bm = 0, bn = 0, bx0 = -1, by0 = -1;
static inline size_t tri(long i, long j) { /* i < j */ return (size_t)j * (j - 1) / 2 + i; }
static inline int getA(size_t t) { return A8 ? A8[t] : A16[t]; }
static inline int agree(long i, long j) { return i < j ? getA(tri(i, j)) : getA(tri(j, i)); }

static long closureY(const long *X, long m, long *firsty) {
  long n = 0; *firsty = -1;
  for (long y = 0; y < B; y++) {
    uint32_t v = W[y * M + X[0]]; long k;
    for (k = 1; k < m; k++) if (W[y * M + X[k]] != v) break;
    if (k == m) { if (*firsty < 0) *firsty = y; n++; }
  }
  return n;
}
static int maxA(const long *X, long m) {
  int r = 0;
  for (long i = 0; i < m; i++) for (long j = i + 1; j < m; j++) { int a = agree(X[i], X[j]); if (a > r) r = a; }
  return r;
}
static long nodes = 0;
/* X is a class (|X| >= 3); explore it and its sub-classes obtained by splitting on y > ymin */
static void dfs(long *X, long m, long ymin) {
  nodes++;
  if (m < 3) return;
  if ((long)m * maxA(X, m) <= best) return;
  long fy; long n = closureY(X, m, &fy);
  if (n >= 2 && m * n > best) { best = m * n; bm = m; bn = n; bx0 = X[0] + B; by0 = fy; }
  /* split on each y > ymin on which X is not constant */
  long *buf = malloc(sizeof(long) * m);
  for (long y = ymin + 1; y < B; y++) {
    uint32_t v0 = W[y * M + X[0]]; long k;
    for (k = 1; k < m; k++) if (W[y * M + X[k]] != v0) break;
    if (k == m) continue;
    /* group by value: simple O(m^2) marking (classes here are small or rare) */
    char *done = calloc(m, 1);
    for (long i = 0; i < m; i++) {
      if (done[i]) continue;
      uint32_t v = W[y * M + X[i]]; long c = 0;
      for (long j = i; j < m; j++) if (!done[j] && W[y * M + X[j]] == v) { done[j] = 1; buf[c++] = X[j]; }
      if (c >= 3 && c * maxA(buf, c) > best) { long *sub = malloc(sizeof(long) * c); memcpy(sub, buf, sizeof(long) * c); dfs(sub, c, y); free(sub); }
    }
    free(done);
  }
  free(buf);
}

int main(int argc, char **argv) {
  b = atol(argv[1]); s = atol(argv[2]); double cmut = argc > 3 ? atof(argv[3]) : 0;
  B = 1; for (int i = 0; i < s; i++) B *= b;
  M = (b - 1) * B;
  W = malloc(sizeof(uint32_t) * (size_t)M * B);
  u128 N = (u128)b * B * B, NB = N * B;
  for (long y = 0; y < B; y++) for (long i = 0; i < M; i++) {
    u128 n = (u128)(B + i) * B + y; u128 c = n * n * n % NB; W[y * M + i] = (uint32_t)(c / N);
  }
  /* agreement counts */
  if (B <= 255) A8 = calloc((size_t)M * (M - 1) / 2 + 1, 1); else A16 = calloc((size_t)M * (M - 1) / 2 + 1, 2);
  if (!A8 && !A16) { printf("alloc fail\n"); return 1; }
  long *cnt = calloc(B + 1, sizeof(long)), *ord = malloc(sizeof(long) * M), *pos = malloc(sizeof(long) * (B + 1));
  for (long y = 0; y < B; y++) {
    memset(cnt, 0, sizeof(long) * (B + 1));
    for (long i = 0; i < M; i++) cnt[W[y * M + i] + 1]++;
    for (long v = 0; v < B; v++) cnt[v + 1] += cnt[v];
    memcpy(pos, cnt, sizeof(long) * (B + 1));
    for (long i = 0; i < M; i++) ord[pos[W[y * M + i]]++] = i;   /* increasing i within bucket */
    for (long v = 0; v < B; v++)
      for (long p = cnt[v]; p < cnt[v + 1]; p++) for (long q = p + 1; q < cnt[v + 1]; q++) {
        size_t t = tri(ord[p], ord[q]); if (A8) A8[t]++; else A16[t]++; }
  }
  A2 = 0; long ax = -1, ax2 = -1;
  for (long j = 1; j < M; j++) for (long i = 0; i < j; i++) { int a = getA(tri(i, j)); if (a > A2) { A2 = a; ax = i; ax2 = j; } }
  if (A2 >= 2) { best = 2L * A2; bm = 2; bn = A2; bx0 = ax + B; by0 = ax2 + B; }
  long best2 = best;
  /* pair classes */
  long K = B * B; int *pc = calloc(K, sizeof(int)); long *head = malloc(sizeof(long) * K); long M2 = 0;
  for (long k = 0; k < K; k++) head[k] = -1;
  long *nxt = malloc(sizeof(long) * M), *mem = malloc(sizeof(long) * M), *keys = malloc(sizeof(long) * M);
  for (long y = 0; y < B; y++) for (long y2 = y + 1; y2 < B; y2++) {
    long big = 0;
    for (long i = M - 1; i >= 0; i--) { long k = (long)W[y * M + i] * B + W[y2 * M + i]; keys[i] = k; nxt[i] = head[k]; head[k] = i; if (++pc[k] >= 3) big = 1; if (pc[k] > M2) M2 = pc[k]; }
    if (big) for (long i = 0; i < M; i++) {
      long k = keys[i]; if (pc[k] < 3 || head[k] != i) continue;
      long c = 0; for (long j = head[k]; j >= 0; j = nxt[j]) mem[c++] = j;
      if (c * maxA(mem, c) > best) dfs(mem, c, y2);
    }
    for (long i = 0; i < M; i++) { pc[keys[i]] = 0; head[keys[i]] = -1; }
  }
  long *off = NULL;
  (void)off;
  double r = (double)best / (cbrt((double)b) * B), bound = 1000.0 * cbrt((double)b) * B;
  printf("b=%ld s=%ld B=%ld M2=%ld A2=%d best_m2=%ld best=%ld (m=%ld n=%ld x0=%ld y0/x1=%ld) ratio=%.4f bound=%.0f %s nodes=%ld\n",
         b, s, B, M2, A2, best2, best, bm, bn, bx0, by0, r, bound, best <= bound ? "OK" : "VIOLATED", nodes);
  if (cmut > 0) { double bm2 = cmut * cbrt((double)b) * B; printf("  mutant c=%.4f bound=%.2f %s\n", cmut, bm2, best <= bm2 ? "OK" : "VIOLATED"); }
  return 0;
}
