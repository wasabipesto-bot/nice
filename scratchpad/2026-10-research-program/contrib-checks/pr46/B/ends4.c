// Referee B, PR 46: exact ends J(x), K(x) (capped at E = ceil(m/10)) for every digit of base b = 2^e + 1.
// Own derivation (FIRST.md, CHECK-B.md §2):
//  -R/Q b-adic (0<R<Q, gcd(Q,b)=1): digit k = floor(b * [R*b^{-(k+1)} mod Q] / Q).
//  low cube:   R = x^3, Q = m^3, b^{-j} = 1 - j m + C(j+1,2) m^2 (mod m^3).
//  low square: x^2/m^2 = 1 + (-(m^2-x^2)/m^2): digits of -R/Q with R = m^2-x^2, Q = m^2, b^{-j} = 1 - j m (mod m^2),
//              then add 1 with carry through digits equal to m.
//  high: digit j>=1 after the point of A/Q is floor(b * [A*b^{j-1} mod Q] / Q), b^{j-1} = 1+(j-1)m (+C(j-1,2)m^2).
// Every digit of every x in [xlo, xhi) is examined (all residues of x mod 4, unless -skip4 is given).
// Output: per run, the number of x with J >= E and with K >= E (listed), the max J and max K below E, histogram.
// usage: ends2 e [xlo xhi] [skip4]
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;

static int e; static uint64_t m, b, E, L;
static uint64_t *bits; static uint64_t *touched; static size_t ntouch;

#define TCAP (1u << 22)
static int overflow;
static inline int seen_add(uint64_t v) { // returns 1 if v already present
  uint64_t w = v >> 6, msk = 1ULL << (v & 63);
  if (bits[w] & msk) return 1;
  bits[w] |= msk; if (ntouch < TCAP) touched[ntouch++] = w; else overflow = 1; return 0;
}
static inline void seen_clear(void) {
  if (overflow) { memset(bits, 0, ((b >> 6) + 2) * 8); overflow = 0; }
  else for (size_t i = 0; i < ntouch; i++) bits[touched[i]] = 0;
  ntouch = 0;
}

// low cube digit k >= 0
static inline uint64_t low_cube(u128 X, uint64_t k) {
  u128 M3 = ((u128)1 << (3 * e)) - 1;
  u128 j = k + 1;
  u128 inv = (1 - j * m + (j * (j + 1) / 2) * ((u128)m * m)) & M3; // wraps mod 2^128, then masked: fine
  u128 R = (X * inv) & M3;
  return (uint64_t)((R * b) >> (3 * e));
}
// digit k of -rho, rho = R2/m^2
static inline uint64_t negrho(u128 R2, uint64_t k) {
  u128 M2 = ((u128)1 << (2 * e)) - 1;
  u128 j = k + 1;
  u128 inv = (1 - j * m) & M2;
  u128 R = (R2 * inv) & M2;
  return (uint64_t)((R * b) >> (2 * e));
}
static inline uint64_t high_sq(u128 X2, uint64_t j) { // j >= 1
  u128 M2 = ((u128)1 << (2 * e)) - 1;
  u128 p = (1 + (u128)(j - 1) * m) & M2;
  u128 N = (X2 * p) & M2;
  return (uint64_t)((N * b) >> (2 * e));
}
static inline uint64_t high_cu(u128 X, uint64_t j) {
  u128 M3 = ((u128)1 << (3 * e)) - 1;
  u128 t = j - 1;
  u128 p = (1 + t * m + (t * (t - 1) / 2) * ((u128)m * m)) & M3;
  u128 N = (X * p) & M3;
  return (uint64_t)((N * b) >> (3 * e));
}

// J(x) capped at E (returns E if the first E low digit pairs are distinct)
static uint64_t Jcap(uint64_t x, uint64_t cap) {
  u128 M2 = ((u128)1 << (2 * e)) - 1, M3 = ((u128)1 << (3 * e)) - 1;
  u128 X = (u128)x * x * x, R2 = (u128)m * m - (u128)x * x;
  // R <- R * b^{-1}: mod 2^{2e} b^{-1} = 1 - m; mod 2^{3e} b^{-1} = 1 - m + m^2
  u128 Rs = (R2 - (R2 << e)) & M2;
  u128 Rc = (X - (X << e) + (X << (2 * e))) & M3;
  int carry = 1; uint64_t res = cap;
  for (uint64_t v = 0; v < cap; v++) {
    uint64_t s = (uint64_t)((Rs * b) >> (2 * e));
    if (carry) { s += 1; if (s == b) { s = 0; carry = 1; } else carry = 0; }
    uint64_t c = (uint64_t)((Rc * b) >> (3 * e));
    if (s == c || seen_add(s) || seen_add(c)) { res = v; break; }
    Rs = (Rs - (Rs << e)) & M2;
    Rc = (Rc - (Rc << e) + (Rc << (2 * e))) & M3;
  }
  seen_clear();
  return res;
}
// K(x) capped at E (returns E if the forced digits for u = E are distinct); K >= 7 convention applied
static uint64_t Kcap(uint64_t x, uint64_t cap, int *z2o, int *z3o) {
  u128 M2 = ((u128)1 << (2 * e)) - 1, M3 = ((u128)1 << (3 * e)) - 1;
  u128 X = (u128)x * x * x, X2 = (u128)x * x;
  int z2 = 0; while (high_sq(X2, z2 + 1) == 0) z2++;
  int z3 = 0; while (high_cu(X, z3 + 1) == 0) z3++;
  *z2o = z2; *z3o = z3;
  // Ns = phase numerator of square digit j (starts at j = 1: X2), Nc likewise; N <- N*b
  u128 Ns = X2 & M2, Nc = X & M3; uint64_t js = 1, jc = 1;
  uint64_t res = cap;
  for (uint64_t u = 1; u <= cap; u++) {
    int col = 0;
    if ((int64_t)u - 3 >= 1) { // square digit j = u-3
      uint64_t d = (uint64_t)((Ns * b) >> (2 * e));
      if ((int64_t)u - 3 >= z2 + 1) col |= seen_add(d);
      Ns = (Ns + (Ns << e)) & M2; js++;
    }
    if (!col && (int64_t)u - 4 >= 1) {
      uint64_t d = (uint64_t)((Nc * b) >> (3 * e));
      if ((int64_t)u - 4 >= z3 + 1) col |= seen_add(d);
      Nc = (Nc + (Nc << e)) & M3; jc++;
    }
    if (col) { res = u - 1; break; }
  }
  seen_clear();
  if (res < 7) res = 7;
  return res;
}

int main(int argc, char **argv) {
  e = atoi(argv[1]); m = 1ULL << e; b = m + 1; E = (m + 9) / 10; L = (b + 4) / 5;
  if (argc >= 3 && !strcmp(argv[2], "list")) {
    bits = calloc((b >> 6) + 2, 8); touched = malloc(sizeof(uint64_t) * TCAP);
    for (int i = 3; i < argc; i++) {
      uint64_t x = strtoull(argv[i], 0, 10); int z2, z3;
      uint64_t j = Jcap(x, E), k = Kcap(x, E, &z2, &z3);
      printf("e=%d E=%llu x=%llu J=%llu (%.5f m)%s K=%llu (%.5f m)%s\n", e, (unsigned long long)E, (unsigned long long)x,
             (unsigned long long)j, (double)j / m, j >= E ? " LONG" : "", (unsigned long long)k, (double)k / m, k >= E ? " LONG" : "");
    }
    return 0;
  }
  if (argc >= 3 && !strcmp(argv[2], "sample")) {
    bits = calloc((b >> 6) + 2, 8); touched = malloc(sizeof(uint64_t) * TCAP);
    uint64_t N = strtoull(argv[3], 0, 10), st = strtoull(argv[4], 0, 10), mxJ = 0, mxK = 0, nl = 0, cnt = 0;
    while (cnt < N) {
      st = st * 6364136223846793005ULL + 1442695040888963407ULL;
      uint64_t x = (st >> 11) & (m - 1); if (x == 0 || (x & 3) == 0) continue;
      int z2, z3; uint64_t j = Jcap(x, E), k = Kcap(x, E, &z2, &z3); cnt++;
      if (j >= E || k >= E) { nl++; printf("LONG x=%llu\n", (unsigned long long)x); }
      if (j > mxJ) mxJ = j; if (k > mxK) mxK = k;
    }
    printf("SAMPLE e=%d n=%llu long=%llu maxJ=%llu (%.6f m) maxK=%llu (%.6f m)\n", e, (unsigned long long)N,
           (unsigned long long)nl, (unsigned long long)mxJ, (double)mxJ / m, (unsigned long long)mxK, (double)mxK / m);
    return 0;
  }
  uint64_t xlo = 1, xhi = m; int skip4 = 0;
  if (argc >= 4) { xlo = strtoull(argv[2], 0, 10); xhi = strtoull(argv[3], 0, 10); }
  if (argc >= 5) skip4 = atoi(argv[4]);
  int full = (argc >= 6); // print J K for every x (validation mode), cap = L-1
  bits = calloc((b >> 6) + 2, 8); touched = malloc(sizeof(uint64_t) * TCAP);
  uint64_t cap = full ? L - 1 : E;
  uint64_t nJ = 0, nK = 0, maxJ = 0, maxK = 0, axJ = 0, axK = 0, n = 0, z2c[4] = {0}, z3c[4] = {0};
  for (uint64_t x = xlo; x < xhi; x++) {
    if (skip4 && (x & 3) == 0) continue;
    int z2, z3;
    uint64_t j = Jcap(x, cap), k = Kcap(x, cap, &z2, &z3);
    n++; z2c[z2 & 3]++; z3c[z3 & 3]++;
    if (full) { printf("%llu %llu %llu\n", (unsigned long long)x, (unsigned long long)j, (unsigned long long)k); continue; }
    if (j >= E) { nJ++; printf("LONG J e=%d x=%llu x%%4=%llu\n", e, (unsigned long long)x, (unsigned long long)(x & 3)); }
    else if (j > maxJ) { maxJ = j; axJ = x; }
    if (k >= E) { nK++; printf("LONG K e=%d x=%llu x%%4=%llu\n", e, (unsigned long long)x, (unsigned long long)(x & 3)); }
    else if (k > maxK) { maxK = k; axK = x; }
  }
  if (!full)
    printf("SUMMARY e=%d m=%llu E=%llu x in [%llu,%llu) skip4=%d digits=%llu longJ=%llu longK=%llu "
           "maxJ<E=%llu (x=%llu, %.5f m) maxK<E=%llu (x=%llu, %.5f m) z2:%llu/%llu z3:%llu/%llu/%llu\n",
           e, (unsigned long long)m, (unsigned long long)E, (unsigned long long)xlo, (unsigned long long)xhi, skip4,
           (unsigned long long)n, (unsigned long long)nJ, (unsigned long long)nK, (unsigned long long)maxJ,
           (unsigned long long)axJ, (double)maxJ / m, (unsigned long long)maxK, (unsigned long long)axK,
           (double)maxK / m, (unsigned long long)z2c[0], (unsigned long long)z2c[1], (unsigned long long)z3c[0],
           (unsigned long long)z3c[1], (unsigned long long)z3c[2]);
  return 0;
}
