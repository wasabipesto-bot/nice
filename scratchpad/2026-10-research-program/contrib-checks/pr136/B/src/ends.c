/* PR 136 referee B: the two ends J(x), K(x) of F12S/Defs.lean, computed from the definitions.
   b = m+1, digits of x^2/m^2 and x^3/m^3 (high: fracDig; low: b-adic digits of x^2 m^-2 and -x^3 m^-3).
   Random access: with q = m^p and r = a*b^k mod q, D_p(a,k) = floor(b*r/q); (1+m)^k = 1 + k m + C(k,2) m^2 mod m^3.
     high square index j >= 1 : D_2(x^2, j-1)        high cube index j >= 1 : D_3(x^3, j-1)
     low  y index t >= 1      : D_2(m^2-x^2, -t-1)   low z index t >= 0     : D_3(x^3, -t-1)
     low  y index 0           : x^2 mod b (exact; the formula is off by the +1 of x^2/m^2 = 1 + (x^2-m^2)/m^2)
   (derivation in CHECK-B.md; validated against the definitions by valid.py on the first 400 indices)
   Input lines: i x [a k c j]   (certificate optional)
   Output: exhaustive first repeat of each end up to the cap, and the certificate repeat checked with these digits.
   Mode "dump": i x n -> prints the first n digits of the four sequences. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static u64 m, b;
static u64 s0, s1;            /* x^2 = s0 + s1 m */
static u64 n0, n1;            /* m^2 - x^2 = n0 + n1 m */
static u64 c0, c1, c2;        /* x^3 = c0 + c1 m + c2 m^2 */
static u64 x2modb;

static u64 modm(i128 v) { i128 r = v % (i128)m; if (r < 0) r += m; return (u64)r; }

static u64 D2(u64 a0, u64 a1, i64 k) {
  u64 K1 = modm(k);
  u64 r1 = (u64)(((u128)a0 * K1 + a1) % m), r0 = a0;
  u128 T = (u128)(r0 + r1) * m + r0, MM = (u128)m * m;
  return r1 + (T >= MM ? 1 : 0);
}
static u64 D3(u64 a0, u64 a1, u64 a2, i64 k) {
  /* k m mod m^3 needs k mod m^2 = K1 + K1h m (a first version reduced k mod m: wrong for k < 0, caught by valid.py) */
  i128 MM2 = (i128)m * m; i128 kr = (i128)k % MM2; if (kr < 0) kr += MM2;
  u64 K1 = (u64)(kr % m), K1h = (u64)(kr / m);
  i128 kk = (i128)k * (k - 1) / 2;
  u64 K2 = modm(kk);
  u128 t1 = (u128)a0 * K1 + a1;
  u64 r1 = (u64)(t1 % m); u128 cy = t1 / m;
  u128 t2 = (u128)a1 * K1 + (u128)a0 * K1h + (u128)a0 * K2 + a2 + cy;
  u64 r2 = (u64)(t2 % m), r0 = a0;
  u128 S = (u128)r1 + r2;
  int e;
  if (S >= m) e = 1;
  else { u128 w = m - S; if (w >= 3) e = 0; else { u128 L = (u128)(r0 + r1) * m + r0, R = w * (u128)m * m; e = (L >= R); } }
  return r2 + e;
}
static u64 H2(i64 j) { return D2(s0, s1, j - 1); }
static u64 H3(i64 j) { return D3(c0, c1, c2, j - 1); }
static u64 Y(i64 t) { return t == 0 ? x2modb : D2(n0, n1, -t - 1); }
static u64 Zl(i64 t) { return D3(c0, c1, c2, -t - 1); }

/* hash set */
#define HB 24
#define HS (1u << HB)
static u64 *tab; static u64 *pos;
static void hclear(void) { memset(tab, 0, sizeof(u64) * HS); }
/* insert value v (tag = position code); returns previous code+1 if present, else 0 */
static u64 hins(u64 v, u64 code) {
  u64 h = (v * 0x9E3779B97F4A7C15ULL) >> (64 - HB);
  while (tab[h]) { if (tab[h] == v + 1) return pos[h] + 1; h = (h + 1) & (HS - 1); }
  tab[h] = v + 1; pos[h] = code; return 0;
}

static int lead0(u128 p, int pw) { /* lead0 b p q, q = m^pw, capped at 2 */
  /* q <= b p ? 0 : q <= b^2 p ? 1 : 2 ; compare via long double-free exact: use u128 where safe */
  /* for pw = 2: q = m^2 < 2^92, b*p < 2^46 * 2^92: compare q/b <= p  <=> ceil(q/b) <= p */
  u128 q;
  if (pw == 2) q = (u128)m * m;
  else { /* m^3 may exceed 2^128 for m > 2^42.6; compare p >= q / b^k by division on limbs */
    /* p = x^3; q <= b p  <=> m^3 <= b x^3 ; use ratio test with long double as guard then exact via x vs m */
    q = 0; }
  if (pw == 2) {
    u128 qb = (q + b - 1) / b; if (qb <= p) return 0;
    u128 qbb = (qb + b - 1) / b; if (qbb <= p) return 1; return 2;
  } else {
    /* m^3 <= b x^3 : compare (m^3 / b) with x^3 using exact limb arithmetic in base m */
    /* x^3 = c0 + c1 m + c2 m^2. b*x^3 = x^3 m + x^3 = c0 + (c0+c1) m + (c1+c2) m^2 + c2 m^3 */
    /* >= m^3 iff c2 >= 1 or ((c1+c2) m^2 + (c0+c1) m + c0 >= m^3) */
    int z0;
    { u128 S = (u128)c1 + c2; if (c2 >= 1) z0 = 0; else if (S >= m) z0 = 0;
      else { u128 w = m - S; if (w >= 3) z0 = 1; else { u128 L = (u128)(c0 + c1) * m + c0, R = w * (u128)m * m; z0 = !(L >= R); } } }
    if (!z0) return 0;
    /* b^2 x^3 >= m^3 ? b^2 = 1 + 2m + m^2: b^2 x^3 >= x^3 m^2 >= m^3 iff x^3 >= m, else check exactly */
    u128 X3small = (u128)c0 + (u128)c1 * m; /* c2 = 0 here */
    /* m^3 = (m+1)^2 (m-2) + 3m + 2 with 0 < (3m+2)/(m+1)^2 < 1, so m^3 <= b^2 X  iff  X >= m - 1 */
    return X3small >= m - 1 ? 1 : 2;
  }
}

int main(int argc, char **argv) {
  long cap = 3000000;
  int dump = (argc > 1 && !strcmp(argv[1], "dump"));
  if (!dump && argc > 1) cap = atol(argv[1]);
  tab = malloc(sizeof(u64) * HS); pos = malloc(sizeof(u64) * HS);
  char line[512];
  while (fgets(line, sizeof line, stdin)) {
    int i; unsigned long long xx; long long a = 0, k = 0, c = 0, j = 0; long nd = 0;
    int nf = dump ? sscanf(line, "%d %llu %ld", &i, &xx, &nd) : sscanf(line, "%d %llu %lld %lld %lld %lld", &i, &xx, &a, &k, &c, &j);
    if (nf < 2) continue;
    m = 7ULL << i; b = m + 1; u64 x = xx;
    u128 X2 = (u128)x * x;
    s0 = (u64)(X2 % m); s1 = (u64)(X2 / m);
    u128 N2 = (u128)m * m - X2; n0 = (u64)(N2 % m); n1 = (u64)(N2 / m);
    u128 xc = ((u128)s0 * x); /* x^3 = x*(s0 + s1 m) = x s0 + x s1 m */
    { u128 lo = xc; u64 d0 = (u64)(lo % m); u128 carry = lo / m; u128 mid = (u128)s1 * x + carry;
      c0 = d0; c1 = (u64)(mid % m); c2 = (u64)(mid / m); }
    x2modb = (u64)(X2 % b);
    if (dump) {
      printf("DUMP %d %llu\n", i, xx);
      printf("H2"); for (long t = 1; t <= nd; t++) printf(" %llu", (unsigned long long)H2(t)); printf("\n");
      printf("H3"); for (long t = 1; t <= nd; t++) printf(" %llu", (unsigned long long)H3(t)); printf("\n");
      printf("Y");  for (long t = 0; t < nd; t++) printf(" %llu", (unsigned long long)Y(t)); printf("\n");
      printf("Z");  for (long t = 0; t < nd; t++) printf(" %llu", (unsigned long long)Zl(t)); printf("\n");
      printf("LEAD %d %d\n", lead0(X2, 2), lead0(0, 3));
      continue;
    }
    u64 L = (b + 4) / 5, bar = (m + 9) / 10;
    int z2 = lead0(X2, 2), z3 = lead0(0, 3);
    long N = cap; if ((u64)N > L) N = (long)L;
    /* K: at u add square index u-3 (if >= z2+1) and cube index u-4 (if >= z3+1); first failing u */
    hclear(); long uf = -1; char kdesc[160] = "none";
    for (long u = 1; u <= N; u++) {
      long js = u - 3, jc = u - 4; u64 hit;
      if (js >= z2 + 1) { if ((hit = hins(H2(js), (u64)js * 2))) { uf = u; snprintf(kdesc, sizeof kdesc, "sq%ld=%s%llu", js, (hit-1)&1 ? "cu" : "sq", (unsigned long long)((hit-1)>>1)); break; } }
      if (jc >= z3 + 1) { if ((hit = hins(H3(jc), (u64)jc * 2 + 1))) { uf = u; snprintf(kdesc, sizeof kdesc, "cu%ld=%s%llu", jc, (hit-1)&1 ? "cu" : "sq", (unsigned long long)((hit-1)>>1)); break; } }
    }
    /* J: at v add y_{v-1}, z_{v-1}; first failing v */
    hclear(); long vf = -1; char jdesc[160] = "none";
    for (long v = 1; v <= N; v++) {
      long t = v - 1; u64 hit;
      if ((hit = hins(Y(t), (u64)t * 2))) { vf = v; snprintf(jdesc, sizeof jdesc, "y%ld=%s%llu", t, (hit-1)&1 ? "z" : "y", (unsigned long long)((hit-1)>>1)); break; }
      if ((hit = hins(Zl(t), (u64)t * 2 + 1))) { vf = v; snprintf(jdesc, sizeof jdesc, "z%ld=%s%llu", t, (hit-1)&1 ? "z" : "y", (unsigned long long)((hit-1)>>1)); break; }
    }
    /* certificate, read with these digits: high (a,k): a>0 -> square idx a+1 vs cube idx k+1; a<0 -> cube idx -a+1 vs k+1.
       low (c,j): c>0 -> y idx c-1 vs z idx -j-1; c<0 -> z idx -c-1 vs z idx -j-1 */
    long ucert = -1, vcert = -1; int hok = 0, lok = 0;
    if (nf >= 6) {
      if (a > 0) { hok = (a + 1 >= z2 + 1) && (k + 1 >= z3 + 1) && H2(a + 1) == H3(k + 1); ucert = (a + 4 > k + 5) ? a + 4 : k + 5; }
      else if (a < 0) { hok = (-a + 1 >= z3 + 1) && (-a < k) && H3(-a + 1) == H3(k + 1); ucert = k + 5; }
      if (c > 0) { long ty = c - 1, tz = -j - 1; lok = ty >= 1 && tz >= 0 && Y(ty) == Zl(tz); vcert = (ty > tz ? ty : tz) + 1; }
      else if (c < 0) { long t1 = -c - 1, t2 = -j - 1; lok = t1 > t2 && t2 >= 0 && Zl(t1) == Zl(t2); vcert = t1 + 1; }
    }
    printf("i=%d x=%llu bar=%llu L=%llu z2=%d z3=%d cap=%ld | K: %s %s | J: %s %s | cert high ok=%d fails_at_u=%ld (<=bar:%d) low ok=%d fails_at_v=%ld (<=bar:%d)\n",
           i, xx, (unsigned long long)bar, (unsigned long long)L, z2, z3, N,
           uf > 0 ? "exact K=" : "no repeat up to cap;", uf > 0 ? (snprintf(line, 64, "%ld %s", uf - 1, kdesc), line) : "",
           vf > 0 ? "exact J=" : "no repeat up to cap;", vf > 0 ? (snprintf(line + 100, 64, "%ld %s", vf - 1, jdesc), line + 100) : "",
           hok, ucert, ucert > 0 && (u64)ucert <= bar, lok, vcert, vcert > 0 && (u64)vcert <= bar);
    fflush(stdout);
  }
  return 0;
}
