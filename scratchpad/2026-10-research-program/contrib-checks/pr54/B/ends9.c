/* Referee B, PR 54: exact ends J(x), K(x) for every digit x of base b = m + 1 (m given), straight from the
   definitions (XII2 §0 [C12]) by exact recurrences, early exit at the first repeat.
   Low: b-adic digits of x^2/m^2 (m^2 == 1 mod b) and of -x^3/m^3 (m^3 == -1 mod b).
   High: real digits after the point of x^2/m^2 and x^3/m^3; K = largest u <= L-1 with square positions
   z2+1..u-3 and cube positions z3+1..u-4 pairwise distinct; K >= 7 by convention.
   usage: ends9 m  -> prints "x J K" for 1 <= x <= m-1 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
static u64 m, b, L;
static u64 *stamp; static u64 gen = 0;

static int addv(u64 d) { if (stamp[d] == gen) return 1; stamp[d] = gen; return 0; }

static u64 Jx(u64 x) {
  i128 A2 = (i128)x * x, A3 = -(i128)x * x * x;
  i128 M2 = (i128)m * m, M3 = (i128)m * m * m;
  gen++;
  for (u64 v = 0; v < L - 1; v++) {
    i128 r = A2 % (i128)b; if (r < 0) r += b; u64 d2 = (u64)r;
    A2 = (A2 - (i128)d2 * M2) / (i128)b;
    r = (-A3) % (i128)b; if (r < 0) r += b; u64 d3 = (u64)r;
    A3 = (A3 - (i128)d3 * M3) / (i128)b;   /* d3 = A3*(m^3)^-1 = -A3 mod b */
    if (d2 == d3 || addv(d2) || addv(d3)) return v;
  }
  return L - 1;
}

static u64 Kx(u64 x) {
  u128 M2 = (u128)m * m, M3 = (u128)m * m * m;
  u128 r2 = (u128)x * x, r3 = (u128)x * x * x;
  /* sq[j], cu[j] = digit j (1-based) after the point; generate on demand */
  static u64 *sq = 0, *cu = 0; if (!sq) { sq = malloc(8 * (L + 8)); cu = malloc(8 * (L + 8)); }
  u64 have = 0;
#define NEED(j) while (have < (j)) { have++; r2 *= b; sq[have] = (u64)(r2 / M2); r2 %= M2; r3 *= b; cu[have] = (u64)(r3 / M3); r3 %= M3; }
  u64 z2 = 0; for (;;) { NEED(z2 + 1); if (sq[z2 + 1]) break; z2++; }
  u64 z3 = 0; for (;;) { NEED(z3 + 1); if (cu[z3 + 1]) break; z3++; }
  gen++;
  u64 best = 0;
  for (u64 u = 1; u < L; u++) {
    /* window at u: square positions z2+1..u-3, cube z3+1..u-4; new at u: sq u-3, cu u-4 */
    int bad = 0;
    NEED(u);
    if (u >= 3 + z2 + 1) { if (addv(sq[u - 3])) bad = 1; }
    if (!bad && u >= 4 + z3 + 1) { if (addv(cu[u - 4])) bad = 1; }
    if (bad) break;
    best = u;
  }
  return best < 7 ? 7 : best;
}

int main(int argc, char **argv) {
  m = strtoull(argv[1], 0, 10); b = m + 1; L = (b + 4) / 5;
  stamp = calloc(b + 1, 8);
  u64 lo = argc > 2 ? strtoull(argv[2], 0, 10) : 1, hi = argc > 3 ? strtoull(argv[3], 0, 10) : m;
  for (u64 x = lo; x < hi; x++) printf("%llu %llu %llu\n", (unsigned long long)x, (unsigned long long)Jx(x), (unsigned long long)Kx(x));
  return 0;
}
