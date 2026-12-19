/* PR 106 referee B, items (2) and (4).
   For m = G*P: (a) every x in [1, m) with Q x^3 = +-T (mod g m), by brute force over ALL x
   (finite differences of x^3 mod g m), split by gcd(x^2, m); (b) for each digit with gcd = g,
   the exact ends J(x), K(x) from the definitions of [C12] (XII2 §0):
   low  = b-adic digits of x^2/m^2 and -x^3/m^3, J = largest v <= L-1 with 2v distinct values;
   high = digits after the point of (x/m)^2, (x/m)^3 by long division, K = largest u <= L-1 with
          square digits z2+1..u-3 and cube digits z3+1..u-4 distinct, at least 7.
   usage: big G P [P ...]    output: one line per digit */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 I;
typedef long long L;
typedef unsigned long long U;

static U *bits; static L nbits;
#define LOGCAP (1L << 22)
static L logv[LOGCAP]; static L nlog = 0; static int overflow = 1;
static inline int test_set(L v) { U w = bits[v >> 6], msk = 1ULL << (v & 63); if (w & msk) return 1; bits[v >> 6] = w | msk;
  if (nlog < LOGCAP) logv[nlog++] = v; else overflow = 1; return 0; }
static void clear_bits(void) { if (overflow) memset(bits, 0, sizeof(U) * ((nbits >> 6) + 1));
  else for (L i = 0; i < nlog; i++) bits[logv[i] >> 6] = 0;
  nlog = 0; overflow = 0; }
static L gcdl(L a, L b) { while (b) { L t = a % b; a = b; b = t; } return a < 0 ? -a : a; }
static L inv_mod(L a, L n) { L r0 = n, r1 = ((a % n) + n) % n, s0 = 0, s1 = 1;
  while (r1) { L q = r0 / r1, t = r0 - q*r1; r0 = r1; r1 = t; t = s0 - q*s1; s0 = s1; s1 = t; }
  if (r0 != 1) return -1; return ((s0 % n) + n) % n; }

/* J from the definition */
static L endJ(L m, L x) {
  L b = m + 1, Lc = (b + 4) / 5;
  /* square: N/D with D = m^2 = b^2 - 2b + 1 = 1 mod b; |N| <= m^2 fits int64.
     d = N mod b; N' = (N - d D)/b = (N - d)/b - d (b - 2). */
  L Ns = x * x;
  /* cube: -x^3/m^3, D = m^3 = -1 mod b; d = (-N) mod b; N' = (N - d D)/b = (N + d)/b - d (b^2 - 3b + 3). */
  I Nc = -(I)x * x * x; I c3 = (I)b * b - 3 * (I)b + 3;
  clear_bits();
  for (L v = 1; v <= Lc - 1; v++) {
    L ds = Ns % b; if (ds < 0) ds += b;
    Ns = (Ns - ds) / b - ds * (b - 2);
    L dc = (L)((-Nc) % b); if (dc < 0) dc += b;
    Nc = (Nc + dc) / b - (I)dc * c3;
    if (ds == dc) return v - 1;
    if (test_set(ds)) return v - 1;
    if (test_set(dc)) return v - 1;
  }
  return Lc - 1;
}

/* K from the definition */
static L endK(L m, L x) {
  L b = m + 1, Lc = (b + 4) / 5;
  U m2 = (U)m * m; I m3 = (I)m2 * m;
  U rs = (U)x * x; I rc = (I)x * x * x;
  /* digit j: r <- r*b; d = r / D; r = r mod D */
  L sq[8], cu[8];
  for (int j = 1; j <= 4; j++) { I t = (I)rs * b; sq[j] = (L)(t / m2); rs = (U)(t % m2); }
  for (int j = 1; j <= 4; j++) { I t = rc * b; cu[j] = (L)(t / m3); rc = t % m3; }
  int z2 = 0; while (z2 < 4 && sq[z2 + 1] == 0) z2++;
  int z3 = 0; while (z3 < 4 && cu[z3 + 1] == 0) z3++;
  if (z2 > 1 || z3 > 2) { fprintf(stderr, "zeros m=%lld x=%lld\n", m, x); exit(2); }
  clear_bits();
  L K = 0, js = 1, jc = 1; /* next digit index to insert */
  for (L u = 1; u <= Lc - 1; u++) {
    while (js <= u - 3) {
      L d; if (js <= 4) d = sq[js]; else { I t = (I)rs * b; d = (L)(t / m2); rs = (U)(t % m2); }
      if (js >= z2 + 1 && test_set(d)) goto done;
      js++;
    }
    while (jc <= u - 4) {
      L d; if (jc <= 4) d = cu[jc]; else { I t = rc * b; d = (L)(t / m3); rc = t % m3; }
      if (jc >= z3 + 1 && test_set(d)) goto done;
      jc++;
    }
    K = u;
  }
done:
  return K < 7 ? 7 : K;
}

int main(int argc, char **argv) {
  L G = atol(argv[1]);
  L g = (G == 8) ? 4 : G, Q = (G == 9) ? 4 : 1, T = (G == 9) ? 27 : 6 * g;
  nbits = 1000000002LL; bits = malloc(sizeof(U) * ((nbits >> 6) + 1));
  if (G == 0) { /* self-test against small.c: all x in bases argv[2]..argv[3] */
    unsigned long long hsum = 0; L sumJ = 0, sumK = 0;
    for (L bb = atol(argv[2]); bb <= atol(argv[3]); bb++) for (L x = 1; x < bb - 1; x++) {
      L J = endJ(bb - 1, x), K = endK(bb - 1, x); sumJ += J; sumK += K; hsum = hsum * 1000003ULL + (unsigned long long)(J * 7919 + K); }
    printf("checksum sumJ=%lld sumK=%lld hash=%llu\n", sumJ, sumK, hsum); return 0; }
  for (int a = 2; a < argc; a++) {
    L P = atol(argv[a]); L m = G * P, b = m + 1, E = (m + 9) / 10;
    U n = (U)g * m;
    L qi = inv_mod(Q, (L)n); if (qi < 0) { printf("Q not invertible\n"); return 1; }
    U tp = (U)((I)T * qi % n), tn = n - tp;
    /* x^3 mod n by finite differences: c = x^3, d1 = 3x^2+3x+1, d2 = 6x+6 */
    U c = 1 % n, d1 = 7 % n, d2 = 12 % n;
    L hits = 0, digits = 0, offg = 0;
    L xs[64]; int sg[64];
    for (L x = 1; x < m; x++) {
      if (c == tp || c == tn) {
        L s = (L)((I)x * x % m);
        /* exact recheck of the relation in 128 bits */
        I X = (I)x * x * x, w = (I)Q * X - (c == tp ? T : -T);
        if (w % (I)n != 0) { printf("FD error m=%lld x=%lld\n", m, x); return 1; }
        hits++;
        if (gcdl(s, m) == g) { if (digits < 64) { xs[digits] = x; sg[digits] = (c == tp) ? 1 : -1; } digits++; }
        else offg++;
      }
      c += d1; if (c >= n) c -= n;
      d1 += d2; if (d1 >= n) d1 -= n;
      d2 += 6; if (d2 >= n) d2 -= n;
    }
    printf("BASE G=%lld P=%lld Pmod3=%lld m=%lld E=%lld relation_hits=%lld digits=%lld other_gcd=%lld\n",
           G, P, P % 3, m, E, hits, digits, offg);
    fflush(stdout);
    for (L i = 0; i < digits && i < 64; i++) {
      L J = endJ(m, xs[i]), K = endK(m, xs[i]);
      printf("DIGIT G=%lld P=%lld m=%lld x=%lld sign=%d J=%lld K=%lld J/m=%.6f K/m=%.6f long=%d\n",
             G, P, m, xs[i], sg[i], J, K, (double)J / m, (double)K / m, (J >= E || K >= E));
      fflush(stdout);
    }
  }
  return 0;
}
