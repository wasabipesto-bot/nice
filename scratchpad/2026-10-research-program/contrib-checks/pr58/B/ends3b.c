/* Referee B, PR 58. Exact ends J(x), K(x) of digits of base b = 3*2^i + 1 straight from the definitions of
   XII2 0 [C12]: low ends by the b-adic recurrence of c^2/m^2 and -c^3/m^3 (digit = A*Q^{-1} mod b, A <- (A - dQ)/b),
   high ends by long division of a^2/m^2, a^3/m^3 with the leading zeros z2, z3 removed and K >= 7.
   usage: ends3 i              (all digits 1..m-1)
          ends3 i - < digits   (digits from stdin)
   Prints every digit with an end >= E = ceil(.084 m) (and >= E2 = ceil(.116 m) is flagged), and maxima. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef __int128 i128;
typedef unsigned __int128 u128;
static int64_t m, b, L, E, E2;
static i128 Q2, Q3;
static uint32_t *seen; static uint32_t stamp;
#define HB 24
static uint64_t *hk; static uint32_t *hs; static int usehash;
static uint64_t *bits; static int usebits;
static inline int ins(int64_t v) {
  if (usebits) { uint64_t w = bits[v >> 6], mk = 1ULL << (v & 63); if (w & mk) return 1; bits[v >> 6] = w | mk; return 0; }
  if (!usehash) { if (seen[v] == stamp) return 1; seen[v] = stamp; return 0; }
  uint64_t h = ((uint64_t)v * 0x9E3779B97F4A7C15ULL) >> (64 - HB);
  while (hs[h] == stamp) { if (hk[h] == (uint64_t)v) return 1; h = (h + 1) & ((1ULL << HB) - 1); }
  hs[h] = stamp; hk[h] = (uint64_t)v; return 0;
}
static inline i128 fl(i128 a, i128 q) { i128 d = a / q; if ((a % q) && ((a < 0) != (q < 0))) d--; return d; }
static inline int64_t hid(i128 *A, i128 Q) { i128 X = *A * b; i128 d = X / Q; *A = X - d * Q; return (int64_t)d; }
static u128 binv;
/* low digit of A/Q in the b-adics, Q = m^2 (inverse +1 mod b) or m^3 (inverse -1 mod b) */
static inline int64_t lod(i128 *A, i128 Q, int sgn) {
  i128 r = (sgn > 0 ? *A : -*A) % b; if (r < 0) r += b;
  i128 t = *A - r * Q;
  *A = (i128)((u128)t * binv);
  return (int64_t)r;
}
static int64_t Jend(int64_t x) {
  i128 As = (i128)x * x, Ac = -(i128)x * x * x; stamp++; if (usebits) memset(bits, 0, ((b >> 6) + 1) * 8);
  for (int64_t v = 0; v < L - 1; v++) {
    int64_t s = lod(&As, Q2, 1), c = lod(&Ac, Q3, -1);
    if (s == c || ins(s) || ins(c)) return v;
  }
  return L - 1;
}
static int64_t Kend(int64_t x) {
  i128 As = (i128)x * x, Ac = As * x, Ts = As, Tc = Ac;
  int z2 = 0, z3 = 0;
  while (hid(&Ts, Q2) == 0) z2++;
  while (hid(&Tc, Q3) == 0) z3++;
  stamp++; if (usebits) memset(bits, 0, ((b >> 6) + 1) * 8);
  int64_t ns = 0, nc = 0;
  for (int64_t u = 1; u < L; u++) {
    if (u >= 4) { int64_t d = hid(&As, Q2); ns++; if (ns > z2 && ins(d)) return u - 1 < 7 ? 7 : u - 1; }
    if (u >= 5) { int64_t d = hid(&Ac, Q3); nc++; if (nc > z3 && ins(d)) return u - 1 < 7 ? 7 : u - 1; }
  }
  return L - 1;
}
int main(int argc, char **argv) {
  int i = atoi(argv[1]);
  m = 3LL << i; b = m + 1; L = (b + 4) / 5;
  E = (84 * m + 999) / 1000; E2 = (116 * m + 999) / 1000;
  Q2 = (i128)m * m; Q3 = Q2 * m;
  binv = b; for (int k = 0; k < 7; k++) binv *= 2 - (u128)b * binv;
  usehash = (m > 400000000LL); usebits = getenv("BITS") != 0; if (usebits) { usehash = 0; bits = malloc(((b >> 6) + 1) * 8); } else
  if (usehash) { hk = malloc(8ULL << HB); hs = calloc(1ULL << HB, 4); } else seen = calloc(b + 1, 4);
  printf("i %d m %lld L %lld E %lld E2 %lld\n", i, (long long)m, (long long)L, (long long)E, (long long)E2);
  int fromin = argc >= 3 && argv[2][0] == '-';
  int64_t mxJ = 0, mxK = 0, aJ = 0, aK = 0, n = 0, nl = 0; long long xin;
  for (int64_t x = 1; fromin ? (scanf("%lld", &xin) == 1) : (x <= m - 1); x++) {
    if (fromin) x = xin;
    int64_t J = Jend(x), K = Kend(x); n++;
    if (getenv("DUMP")) printf("D %lld %lld %lld\n", (long long)x, (long long)J, (long long)K);
    if (J > mxJ) { mxJ = J; aJ = x; } if (K > mxK) { mxK = K; aK = x; }
    if (J >= E || K >= E) { nl++; printf("LONG x %lld J %lld K %lld%s%s\n", (long long)x, (long long)J, (long long)K,
        J >= E2 ? " J>=E2" : "", K >= E2 ? " K>=E2" : ""); }
    if (fromin) x = 0;
  }
  printf("SUMMARY i %d digits %lld long %lld maxJ %lld at %lld (%.5f m) maxK %lld at %lld (%.5f m)\n", i, (long long)n, (long long)nl,
         (long long)mxJ, (long long)aJ, (double)mxJ / m, (long long)mxK, (long long)aK, (double)mxK / m);
  return 0;
}
