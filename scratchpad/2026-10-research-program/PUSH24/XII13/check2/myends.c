/* myends.c -- independent checker (XII-13 check2): exact ends J(x), K(x) from the definitions of [C12].
 *   J(x): largest v <= L-1 such that the low v digits of the b-adic x^2/m^2 and -x^3/m^3 are 2v distinct values.
 *   K(x): largest u <= L-1 such that digits z2+1..u-3 after the point of (x/m)^2 and z3+1..u-4 of (x/m)^3 are
 *         distinct (z2, z3 = numbers of leading zero digits); K >= 7 by convention.
 * Arithmetic: residues modulo m^2, m^3 kept as base-m digit vectors (A + B m + C m^2), all 64-bit:
 *   high: r <- b r mod m^k, digit = floor(b r / m^k);  low: b-adic digit d = R Q^{-1} mod b, R <- (R - d Q)/b,
 *   kept as r = R mod Q (R = r or r - Q for the square, R = -r for the cube), r <- r b^{-1} mod Q.
 * Input lines: "M x [tag]" (b = 3M+1) ; output "M x J K L E U tag".   cc -O2 -o myends myends.c
 * Mode "b": input "b x" for any b (testing).
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef uint64_t u64; typedef int64_t i64;
static u64 *bits; static u64 nbits_words; static u64 *touch; static u64 ntouch, captouch = 4000000; static int overflow;
static inline int testset(u64 v) { u64 w = v >> 6, msk = 1ULL << (v & 63); if (bits[w] & msk) return 1; bits[w] |= msk;
  if (ntouch < captouch) touch[ntouch++] = w; else overflow = 1; return 0; }
static void clearbits(void) { if (overflow) memset(bits, 0, nbits_words * 8); else for (u64 i = 0; i < ntouch; i++) bits[touch[i]] = 0; ntouch = 0; overflow = 0; }
static inline u64 modb(i64 v, u64 b) { i64 r = v % (i64)b; if (r < 0) r += b; return (u64)r; }

/* J */
static u64 Jend(u64 b, u64 x, u64 cap) {
  u64 m = b - 1;
  /* square: r = x^2 = A + B m */
  unsigned __int128 x2 = (unsigned __int128)x * x, x3 = x2 * x;
  u64 sA = (u64)(x2 % m), sB = (u64)(x2 / m); int neg = 0;
  u64 cA = (u64)(x3 % m), cB = (u64)((x3 / m) % m), cC = (u64)(x3 / ((unsigned __int128)m * m));
  u64 v;
  for (v = 1; v <= cap; v++) {
    /* digit v-1 of each */
    u64 ds = modb((i64)sA - (i64)sB - (neg ? 1 : 0), b);
    u64 dc = modb((i64)cA - (i64)cB + (i64)cC, b);
    if (ds) neg = 1;
    /* advance r <- r * b^{-1} */
    { u64 nB = (sB >= sA) ? sB - sA : sB + m - sA; sB = nB; }
    { int br = cB < cA; u64 nB = br ? cB + m - cA : cB - cA;
      i64 t = (i64)cC - (i64)nB - br; t %= (i64)m; if (t < 0) t += m; cB = nB; cC = (u64)t; }
    if (testset(ds)) break;
    if (testset(dc)) break;
  }
  clearbits();
  return v - 1; /* largest v with distinct; if loop ran to cap+1, v-1 = cap */
}

static u64 Kend(u64 b, u64 x, u64 cap) {
  u64 m = b - 1;
  unsigned __int128 x2 = (unsigned __int128)x * x, x3 = x2 * x;
  u64 sA = (u64)(x2 % m), sB = (u64)(x2 / m);
  u64 cA = (u64)(x3 % m), cB = (u64)((x3 / m) % m), cC = (u64)(x3 / ((unsigned __int128)m * m));
  /* generate digits on demand */
  #define SQNEXT(d) do { u64 t1 = sA + sB; int c1 = t1 >= m; u64 nB = t1 - (c1 ? m : 0); d = sB + c1; sB = nB; } while (0)
  #define CUNEXT(d) do { u64 t1 = cA + cB; int c1 = t1 >= m; u64 nB = t1 - (c1 ? m : 0); u64 t2 = cB + cC + c1; int c2 = t2 >= m; u64 nC = t2 - (c2 ? m : 0); d = cC + c2; cB = nB; cC = nC; } while (0)
  /* leading zeros */
  u64 sq[16], cu[16]; for (int i = 1; i <= 8; i++) { u64 d; SQNEXT(d); sq[i] = d; } for (int i = 1; i <= 8; i++) { u64 d; CUNEXT(d); cu[i] = d; }
  int z2 = 0; while (z2 < 8 && sq[z2 + 1] == 0) z2++;
  int z3 = 0; while (z3 < 8 && cu[z3 + 1] == 0) z3++;
  /* stream: square digit index si (next to add), cube digit index ci; sq buffer holds 1..8 */
  u64 sidx = 8, cidx = 8; /* digits generated so far */
  u64 u, Kres = 0; int bad7 = 0;
  /* add forced digits for u = 7: squares z2+1..4, cubes z3+1..3 */
  for (int i = z2 + 1; i <= 4; i++) if (testset(sq[i])) bad7 = 1;
  for (int i = z3 + 1; i <= 3; i++) if (testset(cu[i])) bad7 = 1;
  if (bad7) { clearbits(); return 7; }
  for (u = 8; u <= cap; u++) {
    u64 js = u - 3, jc = u - 4, ds, dc;
    if (js <= 8) ds = sq[js]; else { SQNEXT(ds); sidx++; }
    if (jc <= 8) dc = cu[jc]; else { CUNEXT(dc); cidx++; }
    int hit = 0;
    if (js >= (u64)z2 + 1 && testset(ds)) hit = 1;
    if (!hit && jc >= (u64)z3 + 1 && testset(dc)) hit = 1;
    if (hit) break;
  }
  clearbits();
  Kres = u - 1; if (Kres < 7) Kres = 7; if (Kres > cap) Kres = cap;
  return Kres;
}

int main(int argc, char **argv) {
  int bmode = argc > 1 && !strcmp(argv[1], "b");
  char line[512];
  u64 curb = 0;
  touch = malloc(captouch * 8);
  while (fgets(line, sizeof line, stdin)) {
    unsigned long long M, x; char tag[256] = "";
    if (sscanf(line, "%llu %llu %255s", &M, &x, tag) < 2) continue;
    u64 b = bmode ? M : 3 * M + 1, m = b - 1;
    if (b != curb) { free(bits); nbits_words = b / 64 + 2; bits = calloc(nbits_words, 8); curb = b; }
    u64 L = (b + 4) / 5, E = (7 * m + 99) / 100, U = (13 * m + 99) / 100;
    u64 J = Jend(b, x, L - 1), K = Kend(b, x, L - 1);
    printf("%llu %llu %llu %llu %llu %llu %llu %s\n", M, x, (unsigned long long)J, (unsigned long long)K,
           (unsigned long long)L, (unsigned long long)E, (unsigned long long)U, tag);
    fflush(stdout);
  }
  return 0;
}
