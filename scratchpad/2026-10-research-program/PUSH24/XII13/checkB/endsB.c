/* Referee B: exact ends J(x), K(x) for base b = 3M + 1 (definitions of [C12]).
   High end: long division of x^2/m^2 and x^3/m^3 in base b, remainders kept as base-m digit pairs/triples (exact).
   Low end: square digits by [X5.1] (digits 0, 1 from x^2 (1 + 2b) mod b^2), cube digits by [N] (D(-j-1)).
   Usage: endsB M listed | endsB M all THR | endsB M every   (every: print J K of every digit; for small M)
   listed: candidates = 3|x with |centred(q0*3x'^3 mod M)| <= 6 for some q0 <= 5, and 3!|x with
           |centred(q0*(x^3 mod m) mod m)| <= 160 for some q0 in {1,2,4,5}; prints "x J K".
   all: prints "x J K" for every digit 1..m-1 (M !| x) with max(J,K) >= THR; and a summary line. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned long long u64; typedef long long i64; typedef unsigned __int128 u128; typedef __int128 i128;

static u64 M, m, b, L;
static unsigned char *bits; static u64 *touched; static u64 ntouched;
static inline int seen_add(u64 v) { /* returns 1 if v already present */
  if (bits[v >> 3] & (1u << (v & 7))) return 1;
  bits[v >> 3] |= (1u << (v & 7)); touched[ntouched++] = v; return 0; }
static void clear_seen(void) { for (u64 i = 0; i < ntouched; i++) bits[touched[i] >> 3] = 0; ntouched = 0; }

/* high end: K(x) */
static u64 Kexact(u64 x) {
  u64 x2 = x * x;                         /* < m^2 < 2^64 for m < 2^32 */
  /* square remainder r = x2 mod m^2 as (r1, r0) base m */
  u64 s1 = x2 / m, s0 = x2 % m;
  /* cube x^3 mod m^3 as base-m triple */
  u128 X = (u128)x2 * x;
  u64 c0 = (u64)(X % m); u128 Xq = X / m; u64 c1 = (u64)(Xq % m); u64 c2 = (u64)((Xq / m) % m);
  /* generate digits lazily */
  /* r*b = r*m + r with r = s1 m + s0:  = s1 m^2 + (s1 + s0) m + s0; digit = s1 + floor(((s1+s0) m + s0)/m^2) = s1 + (s1+s0 >= m)
     new remainder = ((s1 + s0) mod m) m + s0 */
  #define CUSTEP(dig) do { /* r = c2 m^2 + c1 m + c0; r*b = c2 m^3 + (c1+c2) m^2 + (c0+c1) m + c0 */ \
      u64 t1 = c0 + c1, k1 = t1 >= m; t1 -= k1 ? m : 0; \
      u64 t2 = c1 + c2 + k1, k2 = t2 / m; t2 -= k2 * m; \
      dig = c2 + k2; c2 = t2; c1 = t1; /* c0 unchanged */ } while (0)
  /* first digits to find z2, z3 */
  u64 sq[8], cu[8];
  for (int j = 1; j <= 6; j++) { u64 d; { u64 hi = s1 + s0; u64 car = hi / m; d = s1 + car; s1 = hi % m; } sq[j] = d;
                                 u64 e; CUSTEP(e); cu[j] = e; }
  int z2 = 0; while (z2 < 6 && sq[z2 + 1] == 0) z2++;
  int z3 = 0; while (z3 < 6 && cu[z3 + 1] == 0) z3++;
  if (z2 > 1 || z3 > 2) { fprintf(stderr, "z2/z3 unexpected x=%llu\n", x); }
  /* u runs; square digits z2+1..u-3, cube digits z3+1..u-4 */
  u64 sqi = 0, cui = 0; /* number of digits generated so far beyond the buffer */
  u64 K = 0; u64 u;
  int collided = 0;
  for (u = 4; u <= L - 1; u++) {
    /* add square digit u-3 and cube digit u-4 */
    u64 js = u - 3, jc = u - 4; u64 d;
    if (js >= (u64)z2 + 1) {
      if (js <= 6) d = sq[js]; else { u64 hi = s1 + s0; u64 car = hi / m; d = s1 + car; s1 = hi % m; }
      if (seen_add(d)) { collided = 1; break; }
    } else if (js > 6) { u64 hi = s1 + s0; u64 car = hi / m; d = s1 + car; s1 = hi % m; }
    if (jc >= 1) {
      if (jc <= 6) d = cu[jc]; else { CUSTEP(d); }
      if (jc >= (u64)z3 + 1) { if (seen_add(d)) { collided = 1; break; } }
    }
  }
  clear_seen();
  K = collided ? u - 1 : L - 1;
  if (K < 7) K = 7;
  return K;
}

/* low end: J(x) */
static u64 Jexact(u64 x) {
  u64 x2 = x * x; u64 q2 = x2 / m, s = x2 % m;
  /* digits 0,1 of b-adic x^2/m^2: x^2 (1 + 2b) mod b^2 */
  u128 A = ((u128)x2 * (1 + 2 * (u128)b)) % ((u128)b * b);
  u64 sqd0 = (u64)(A % b), sqd1 = (u64)(A / b);
  /* cube: X = x^3, F(k) = X C(k,2) + X k/m + X/m^2; D(k) = floor(b {F(k)/m});
     G(k) := F(k) m^2 mod m^3 = (X C(k,2) mod m) m^2 + (X k mod m^2) m + (X mod m^3); D = floor(b G / m^3). */
  u128 X = (u128)x2 * x;
  u64 Xm = (u64)(X % m); u128 mm = (u128)m * m; u64 Xm2 = (u64)(X % mm);
  u64 X0 = (u64)(X % m), X1 = (u64)((X / m) % m), X2 = (u64)((X / mm) % m);
  /* k = -1, -2, ...; C(k,2) = k(k-1)/2: C(-1,2) = 1, C(k-1,2) = C(k,2) - (k-1) => going down: C(k-1,2) = C(k,2) + (1 - k) */
  i64 k = -1; u64 Cm = 1 % m;                    /* C(-1,2) mod m */
  u64 Xk = (u64)((mm - (Xm2 % mm)) % mm);        /* X*(-1) mod m^2 */
  u64 v; int coll = 0;
  u64 p;
  for (v = 1; v <= L - 1; v++) {
    p = v - 1;
    u64 sd;
    if (p == 0) sd = sqd0; else if (p == 1) sd = sqd1;
    else { u64 N = (u64)(((u128)(p + 1) * s + (m - (q2 + 1) % m)) % m); sd = N + (N >= s); }
    /* cube digit p = D(-p-1): k = -p-1 */
    /* G = (Xm*Cm mod m) m^2 + Xk m + X (base m), with Xk < m^2 as (h, l) */
    u64 g2 = (u64)(((u128)Xm * Cm) % m);
    u64 h = Xk / m, l = Xk % m;
    /* sum digits: position0: X0; position1: l + X1; position2: g2 + h + X2 (+carries); mod m^3 */
    u64 t0 = X0; u64 t1 = l + X1; u64 k1 = t1 / m; t1 %= m; u64 t2 = (g2 + h + X2 + k1) % m;
    /* D = floor(b G / m^3): G b = G m + G: digit = t2 + carry from ((t1 + t2) m^2 + (t0 + t1) m + t0) */
    u64 a1 = t0 + t1, c1 = a1 / m; u64 a2 = t1 + t2 + c1, c2 = a2 / m;
    u64 cd = t2 + c2;
    if (sd == cd) { coll = 1; }
    else { if (seen_add(sd)) coll = 1; else if (seen_add(cd)) coll = 1; }
    if (coll) break;
    /* advance k -> k-1 */
    { /* C(k-1,2) = C(k,2) + (1-k) = C(k,2) + |k| + 1 */
      u64 inc = (u64)((-k) + 1) % m; Cm = (Cm + inc) % m;
      Xk = (Xk + (mm - Xm2 % mm)) % mm; k--; }
  }
  clear_seen();
  return coll ? v - 1 : L - 1;
}

static i64 centred(u64 a, u64 n) { return a > n / 2 ? (i64)a - (i64)n : (i64)a; }

int main(int argc, char **argv) {
  M = strtoull(argv[1], 0, 10); m = 3 * M; b = m + 1; L = (b + 4) / 5;
  const char *mode = argv[2];
  bits = calloc(b / 8 + 2, 1); touched = malloc(sizeof(u64) * (2 * L + 16));
  if (!strcmp(mode, "every")) {
    for (u64 x = 1; x < m; x++) { if (x % M == 0) continue; printf("%llu %llu %llu\n", x, Jexact(x), Kexact(x)); }
    return 0;
  }
  if (!strcmp(mode, "listed")) {
    u64 ncand = 0;
    for (u64 x = 1; x < m; x++) {
      if (x % M == 0) continue;
      int cand = 0;
      if (x % 3 == 0) {
        u64 xp = x / 3; u64 y = (u64)((u128)3 * xp % M * xp % M * xp % M);
        for (u64 q = 1; q <= 5 && !cand; q++) { i64 t = centred(q * y % M, M); if (t >= -6 && t <= 6) cand = 1; }
      } else {
        u64 X0 = (u64)((u128)x * x % m * x % m);
        u64 qs[4] = {1, 2, 4, 5};
        for (int i = 0; i < 4 && !cand; i++) { i64 t = centred((u64)((u128)qs[i] * X0 % m), m); if (t >= -160 && t <= 160) cand = 1; }
      }
      if (!cand) continue;
      ncand++;
      printf("%llu %llu %llu\n", x, Jexact(x), Kexact(x));
    }
    fprintf(stderr, "M=%llu candidates %llu\n", M, ncand);
    return 0;
  }
  if (!strcmp(mode, "all")) {
    u64 thr = strtoull(argv[3], 0, 10); u64 n = 0, maxe = 0;
    for (u64 x = 1; x < m; x++) {
      if (x % M == 0) continue;
      u64 J = Jexact(x), K = Kexact(x); n++;
      if (J > maxe) maxe = J; if (K > maxe) maxe = K;
      if (J >= thr || K >= thr) printf("%llu %llu %llu\n", x, J, K);
    }
    printf("# M=%llu digits %llu max_end %llu\n", M, n, maxe);
    return 0;
  }
  return 1;
}
