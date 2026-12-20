/* PR 132 referee B: exact J and K (F12S.JGe / F12S.KGe, by first collision) for every x in [1, m)
   with x^3 = +-8 (mod 2m), base b = m + 1.  Usage: ends m [m ...]
   Output per m: m, number of x (per sign), max J, max K, E = ceil(m/10), and a line for every x with
   J >= E or K >= E (a long end).  Own code; nothing copied from the contribution. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;

static uint8_t *bits; static u64 *touched; static u64 ntouched, cap;
static int seen_insert(u64 v) { /* returns 1 if v already present */
  if (bits[v >> 3] & (1u << (v & 7))) return 1;
  bits[v >> 3] |= (1u << (v & 7)); touched[ntouched++] = v; return 0;
}
static void seen_clear(void) { for (u64 i = 0; i < ntouched; i++) bits[touched[i] >> 3] = 0; ntouched = 0; }

static int lead0(u128 b, u128 p, u128 q) { if (q <= b * p) return 0; if (q <= b * b * p) return 1; return 2; }

/* J: largest v <= Lm1 such that the 2v low b-adic digits of x^2/m^2 and -x^3/m^3 are distinct */
static u64 J_of(u64 m, u64 x, u64 Lm1) {
  i128 b = (i128)m + 1, q2 = (i128)m * m, q3 = q2 * m;
  i128 ry = (i128)x * x, rz = -((i128)x * x * x);
  u64 v;
  for (v = 0; v < Lm1; v++) {
    /* digit v of y: ry * (m^2)^{-1} = ry mod b (m^2 = 1 mod b) */
    i128 dy = ry % b; if (dy < 0) dy += b;
    i128 dz = (-rz) % b; if (dz < 0) dz += b;  /* (m^3)^{-1} = -1 mod b */
    if (seen_insert((u64)dy)) break;
    if (seen_insert((u64)dz)) break;
    ry = (ry - dy * q2) / b; rz = (rz - dz * q3) / b;
  }
  seen_clear();
  return v; /* LowOK holds for v, fails for v+1 (or v = Lm1 cap) */
}

/* K: largest u <= Lm1 with HighOK: square digits j in [s2, u-3], cube digits j in [s3, u-4] distinct */
static u64 K_of(u64 m, u64 x, u64 Lm1) {
  u128 b = (u128)m + 1, q2 = (u128)m * m, q3 = q2 * m;
  u128 p2 = (u128)x * x, p3 = p2 * x;
  u64 s2 = lead0(b, p2, q2) + 1, s3 = lead0(b, p3, q3) + 1;
  u128 r2 = p2, r3 = p3; u64 j2 = 0, j3 = 0; /* digits produced so far */
  u64 u, K = Lm1;
  for (u = 1; u <= Lm1; u++) {
    /* HighOK(u) adds square digit j = u-3 and cube digit j = u-4 */
    if (u >= 3 + 1 && u - 3 >= 1) { /* produce square digit j = u-3 */
      u64 j = u - 3; while (j2 < j) { r2 *= b; u128 d = r2 / q2; r2 %= q2; j2++;
        if (j2 == j && j >= s2) { if (seen_insert((u64)d)) { K = u - 1; goto done; } } }
    }
    if (u >= 5) { u64 j = u - 4; while (j3 < j) { r3 *= b; u128 d = r3 / q3; r3 %= q3; j3++;
        if (j3 == j && j >= s3) { if (seen_insert((u64)d)) { K = u - 1; goto done; } } } }
  }
done:
  seen_clear();
  return K;
}

int main(int argc, char **argv) {
  if (argc > 2 && !strcmp(argv[1], "-x")) { /* validation: ends -x m x1 x2 ... */
    u64 m = strtoull(argv[2], 0, 10), b = m + 1, L = (b + 4) / 5;
    bits = calloc(b / 8 + 2, 1); touched = malloc((2 * L + 16) * sizeof(u64)); ntouched = 0;
    for (int a = 3; a < argc; a++) { u64 x = strtoull(argv[a], 0, 10);
      printf("m=%llu x=%llu J=%llu K=%llu\n", (unsigned long long)m, (unsigned long long)x,
        (unsigned long long)J_of(m, x, L - 1), (unsigned long long)K_of(m, x, L - 1)); }
    return 0;
  }
  for (int a = 1; a < argc; a++) {
    u64 m = strtoull(argv[a], 0, 10);
    u64 b = m + 1, L = (b + 4) / 5, Lm1 = L - 1, E = (m + 9) / 10, M2 = 2 * m;
    bits = calloc(b / 8 + 2, 1); cap = 2 * Lm1 + 16; touched = malloc(cap * sizeof(u64)); ntouched = 0;
    u64 cnt[2] = {0, 0}, maxJ = 0, maxK = 0, xJ = 0, xK = 0, nlong = 0;
    for (u64 x = 1; x < m; x++) {
      u64 c = (u64)(((u128)x * x % M2) * x % M2);
      int s = (c == 8 % M2) ? 0 : (c == (M2 - 8) % M2) ? 1 : -1;
      if (s < 0) continue;
      cnt[s]++;
      u64 J = J_of(m, x, Lm1), K = K_of(m, x, Lm1);
      if (J > maxJ) { maxJ = J; xJ = x; }
      if (K > maxK) { maxK = K; xK = x; }
      if (J >= E || K >= E) { nlong++; printf("LONG m=%llu x=%llu sign=%c J=%llu K=%llu E=%llu\n",
          (unsigned long long)m, (unsigned long long)x, s ? '-' : '+', (unsigned long long)J,
          (unsigned long long)K, (unsigned long long)E); }
    }
    printf("m=%llu roots(+8)=%llu roots(-8)=%llu maxJ=%llu (x=%llu) maxK=%llu (x=%llu) E=%llu long=%llu\n",
      (unsigned long long)m, (unsigned long long)cnt[0], (unsigned long long)cnt[1],
      (unsigned long long)maxJ, (unsigned long long)xJ, (unsigned long long)maxK, (unsigned long long)xK,
      (unsigned long long)E, (unsigned long long)nlong);
    fflush(stdout);
    free(bits); free(touched);
  }
  return 0;
}
