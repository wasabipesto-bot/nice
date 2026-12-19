/* Referee C (pr104): exact ends J(x), K(x) of [C12] from the digit forms of XII5 Lemma 1.
   Own code. Input lines "m x [label...]" on stdin, output "m x J K label".
   Digits: low square k (XII5 Lemma 1(a)), high square j>=1 (1(b)), cube labels Z(k) = floor(b{F(k)/m}),
   F(k)/m = X C(k,2)/m + X k/m^2 + X/m^3; low cube digit j = Z(-j-1), high cube digit j>=1 = Z(j-1). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static uint32_t *stamp = NULL; static u64 stamp_size = 0; static uint32_t cur = 0;
static void newset(u64 b) {
  if (b + 1 > stamp_size) { free(stamp); stamp_size = b + 1; stamp = calloc(stamp_size, 4); cur = 0;
    if (!stamp) { fprintf(stderr, "alloc\n"); exit(1); } }
  cur++; if (cur == 0) { memset(stamp, 0, stamp_size * 4); cur = 1; }
}
static int addv(u64 v) { if (stamp[v] == cur) return 0; stamp[v] = cur; return 1; }

static u64 M, B; static u128 M2, M3; static u64 Xm1; static u128 Xm2, X;
static u64 S, Q2; /* x^2 = Q2*m + S */

static u64 modm(i128 a, u64 m) { i128 r = a % (i128)m; if (r < 0) r += m; return (u64)r; }
/* cube label Z(k) */
static u64 Z(i64 k) {
  i128 kk = k;
  i128 c = kk * (kk - 1) / 2;            /* C(k,2) >= 0 */
  u64 cm = modm(c, M);
  u128 km2; { i128 r = kk % (i128)M2; if (r < 0) r += (i128)M2; km2 = (u128)r; }
  u128 t1 = (Xm2 * km2) % M2;            /* < 1e18 * 1e18 = 1e36 fits */
  u128 t2 = ((u128)Xm1 * cm) % M;
  u128 N = (X % M3 + (u128)M * t1 + M2 * t2) % M3;
  return (u64)(((u128)B * N) / M3);
}
static u64 lowsq(i64 k, u64 x2) {
  if (k == 0) return (u64)(x2 % B);
  u64 Nk = modm((i128)(k + 1) * S - (i128)Q2 - 1, M);
  u64 y = Nk + (Nk >= S ? 1 : 0);
  if (k == 1 && x2 % B == 0) y = (Nk + (Nk >= S ? 1 : 0) + 1) % B;
  return y;
}
static u64 highsq(i64 j) {
  u64 N = modm((i128)Q2 + (i128)(j - 1) * S, M);
  return N + ((u128)N + S >= M ? 1 : 0);
}
int main(void) {
  char line[4096];
  while (fgets(line, sizeof line, stdin)) {
    u64 m, x; int off = 0;
    if (sscanf(line, "%lu %lu %n", &m, &x, &off) < 2) continue;
    char *lab = line + off; size_t ln = strlen(lab); if (ln && lab[ln-1] == '\n') lab[ln-1] = 0;
    M = m; B = m + 1; M2 = (u128)m * m; M3 = M2 * m;
    X = (u128)x * x * x; Xm1 = (u64)(X % m); Xm2 = X % M2;
    u64 x2 = x * x; /* m < 2^32 assumed */
    S = x2 % m; Q2 = x2 / m;
    i64 L = (i64)((B + 4) / 5);
    /* low end */
    newset(B); i64 J = 0;
    for (i64 v = 1; v <= L - 1; v++) {
      if (!addv(lowsq(v - 1, x2))) break;
      if (!addv(Z(-(v - 1) - 1))) break;
      J = v;
    }
    /* high end: leading zeros */
    i64 z2 = 0; while (highsq(z2 + 1) == 0 && z2 < 10) z2++;
    i64 z3 = 0; while (Z(z3) == 0 && z3 < 10) z3++;   /* high cube digit j = Z(j-1) */
    newset(B); i64 K = 0; int ok = 1;
    for (i64 u = 1; u <= L - 1 && ok; u++) {
      i64 js = u - 3, jc = u - 4;
      if (js >= z2 + 1) { if (!addv(highsq(js))) ok = 0; }
      if (ok && jc >= z3 + 1) { if (!addv(Z(jc - 1))) ok = 0; }
      if (ok) K = u;
    }
    if (K < 7) K = 7;
    printf("%lu %lu %ld %ld %s\n", m, x, (long)J, (long)K, lab);
    fflush(stdout);
  }
  return 0;
}
