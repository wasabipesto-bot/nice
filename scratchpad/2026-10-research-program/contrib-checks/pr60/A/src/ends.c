/* PR 60 referee A: all-digit ends J(x), K(x) at a base b = m + 1 from the definitions of [C12]
   (XII2 section 0), by modular long division (no digit formula of the contribution).
   Usage: ends m [all]   (m <= 2,000,000 so that 2 m^3 < 2^64)
   Low end: digits 0.. of the b-adic numbers x^2/m^2 = 1 - (m^2-x^2)/m^2 and -x^3/m^3.
     Digit k of -R/Q (0<R<Q, gcd(Q,b)=1) is floor(b * (R b^{-(k+1)} mod Q) / Q).
   High end: digits j>=1 after the point of (x/m)^2, (x/m)^3: floor(b * (x^e b^{j-1} mod m^e) / m^e).
   J = largest v <= L-1 with low v digits of both (2v values) distinct.
   K = largest u <= L-1 with square digits z2+1..u-3 and cube digits z3+1..u-4 distinct, K >= 7.
*/
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef uint64_t u64;
static u64 m, b, m2, m3;
/* r*m mod m^e, for 0<=r<m^e : m*(r mod m^{e-1}) */
static inline u64 mulm_mod(u64 r, u64 me_1) { return m * (r % me_1); }
/* floor(b*r/Q) for Q = m^e, r < Q: r = q*m^{e-1} + rem; b*r/Q = q + (q*m^{e-1} + (m+1)*rem)/Q */
static inline u64 digit(u64 r, u64 Q, u64 me_1) {
  u64 q = r / me_1, rem = r % me_1;
  return q + (q * me_1 + (m + 1) * rem) / Q;
}
/* r * b^{-1} mod Q where Q = m^e: b^{-1} = 1 - m + m^2 - ... ; do it as solving r' with r' b = r mod Q:
   r' = r - m r + m^2 r - ... ; we iterate: r' = r - m*r' (fixed point, e steps) */
static inline u64 divb(u64 r, u64 Q, u64 me_1, int e) {
  u64 rp = r;
  for (int t = 0; t < e; t++) {
    u64 mr = mulm_mod(rp, me_1);          /* m * rp mod Q */
    rp = (r + Q - mr) % Q;                 /* r - m*rp */
  }
  return rp;
}
static inline u64 mulb(u64 r, u64 Q, u64 me_1) { u64 v = r + mulm_mod(r, me_1); return v % Q; }

static uint32_t *stamp;
static uint32_t cur;

int main(int argc, char **argv) {
  m = strtoull(argv[1], 0, 10);
  u64 thr = argc > 2 ? strtoull(argv[2],0,10) : (u64)-1;
  b = m + 1; m2 = m * m; m3 = m2 * m;
  if (m > 2000000) { fprintf(stderr, "m too large\n"); return 1; }
  u64 L = (b + 4) / 5;
  u64 E = (888 * m + 9999) / 10000;
  stamp = calloc(b + 1, sizeof(uint32_t));
  cur = 0;
  /* verify divb: divb(r)*b == r mod Q */
  for (u64 r = 1; r < 50; r++) {
    u64 a2 = divb(r * 7919 % m2, m2, m, 2), a3 = divb(r * 104729 % m3, m3, m2, 3);
    if (mulb(a2, m2, m) != r * 7919 % m2 || mulb(a3, m3, m2) != r * 104729 % m3) { fprintf(stderr, "divb fail\n"); return 2; }
  }
  u64 nlong = 0;
  for (u64 x = 1; x < m; x++) {
    /* ---- low end ---- */
    cur++;
    if (cur == 0) { memset(stamp, 0, (b + 1) * sizeof(uint32_t)); cur = 1; }
    u64 rs = divb(m2 - x * x, m2, m, 2);     /* (m^2-x^2) b^{-1} */
    u64 rc = divb(x * x % m3 * x % m3, m3, m2, 3);  /* x^3 < m^3 */
    u64 carry = 1, J = 0;
    while (J < L - 1) {
      u64 ds = digit(rs, m2, m) + carry;
      if (ds == b) { ds = 0; carry = 1; } else carry = 0;
      u64 dc = digit(rc, m3, m2);
      if (ds == dc || stamp[ds] == cur || stamp[dc] == cur) break;
      stamp[ds] = cur; stamp[dc] = cur;
      J++;
      rs = divb(rs, m2, m, 2); rc = divb(rc, m3, m2, 3);
    }
    /* ---- high end ---- */
    cur++;
    if (cur == 0) { memset(stamp, 0, (b + 1) * sizeof(uint32_t)); cur = 1; }
    /* square digits j>=1: r_1 = x^2 mod m^2 */
    u64 s1 = x * x % m2, c1 = x * x % m3 * x % m3;
    /* leading zeros */
    u64 z2 = 0, z3 = 0, t;
    t = s1; while (digit(t, m2, m) == 0) { z2++; t = mulb(t, m2, m); }
    t = c1; while (digit(t, m3, m2) == 0) { z3++; t = mulb(t, m3, m2); }
    /* square position z2+1 has residue t2; cube position z3+1 residue t3 */
    u64 r2 = s1, r3 = c1;
    for (u64 j = 1; j < z2 + 1; j++) r2 = mulb(r2, m2, m);
    for (u64 j = 1; j < z3 + 1; j++) r3 = mulb(r3, m3, m2);
    u64 nexts = z2 + 1, nextc = z3 + 1; /* next positions to add */
    u64 K = 0; int coll = 0;
    for (u64 u = 1; u <= L - 1; u++) {
      /* need square positions up to u-3, cube up to u-4 */
      while (!coll && u >= 3 && nexts <= u - 3) {
        u64 d = digit(r2, m2, m);
        if (stamp[d] == cur) coll = 1; else stamp[d] = cur;
        r2 = mulb(r2, m2, m); nexts++;
      }
      while (!coll && u >= 4 && nextc <= u - 4) {
        u64 d = digit(r3, m3, m2);
        if (stamp[d] == cur) coll = 1; else stamp[d] = cur;
        r3 = mulb(r3, m3, m2); nextc++;
      }
      if (coll) break;
      K = u;
    }
    if (K < 7) K = 7;
    if (K > L - 1) K = L - 1;
    int islong = (J >= E || K >= E);
    if (islong || J >= thr || K >= thr) {
      printf("x %llu J %llu K %llu z2 %llu z3 %llu%s\n", (unsigned long long)x, (unsigned long long)J,
             (unsigned long long)K, (unsigned long long)z2, (unsigned long long)z3, islong ? " LONG" : "");
      nlong += islong;
    }
  }
  printf("done m %llu E %llu L %llu nlong %llu\n", (unsigned long long)m, (unsigned long long)E,
         (unsigned long long)L, (unsigned long long)nlong);
  return 0;
}
