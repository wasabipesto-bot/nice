/* PR 106 referee B, item (1): digits from the definitions ([C12], XII2 §0) in small bases,
   against the label formulas of NOTES §2, and the witness implication.
   usage: small BMIN BMAX */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef __int128 I;
typedef long long L;
static L emod(I a, I n){ I r = a % n; if (r < 0) r += n; return (L)r; }

int main(int argc, char **argv){
  L bmin = atol(argv[1]), bmax = atol(argv[2]);
  L nx = 0, fsq_lo = 0, fsq_hi = 0, fcu_lo = 0, fcu_hi = 0;      /* formula mismatches */
  L viol_lo = 0, viol_hi = 0;                                      /* equality inside window of E <= end */
  L long_lo = 0, long_hi = 0, long_wit = 0, nonlong = 0, nonlong_wit = 0;
  unsigned long long hsum = 0; L sumJ = 0, sumK = 0;
  L wide1 = 0, wide2 = 0, wide3 = 0;
  L k_conv = 0, z2one = 0, z3two = 0, carry1 = 0;
  int *seen = calloc(bmax + 2, sizeof(int)); int stamp = 0;
  L *slo = malloc(sizeof(L)*bmax), *clo = malloc(sizeof(L)*bmax), *shi = malloc(sizeof(L)*(bmax+2)), *chi = malloc(sizeof(L)*(bmax+2));
  L *Fs = malloc(sizeof(L)*bmax), *Fc = malloc(sizeof(L)*bmax), *Hs = malloc(sizeof(L)*(bmax+2)), *Hc = malloc(sizeof(L)*(bmax+2));
  for (L b = bmin; b <= bmax; b++) {
    L m = b - 1, Lc = (b + 4) / 5, E = (m + 9) / 10;
    I m2 = (I)m*m, m3 = m2*m;
    for (L x = 1; x < m; x++) {
      nx++;
      I X = (I)x*x*x;
      /* low digits from the definition: b-adic expansion of x^2/m^2 and -x^3/m^3 */
      I N = (I)x*x;
      for (L k = 0; k < Lc; k++) { L d = emod(N, b); /* m^2 = 1 mod b */
        I t = N - (I)d*m2; if (t % b) { printf("div fail\n"); return 1; } N = t / b; slo[k] = d; }
      N = -X;
      for (L k = 0; k < Lc; k++) { L d = emod(-N, b); /* m^3 = -1 mod b */
        I t = N - (I)d*m3; if (t % b) { printf("div fail c\n"); return 1; } N = t / b; clo[k] = d; }
      /* high digits by long division, index j = 1, 2, ... after the point */
      I r = (I)x*x; for (L j = 1; j <= Lc + 1; j++) { r *= b; shi[j] = (L)(r / m2); r %= m2; }
      r = X;        for (L j = 1; j <= Lc + 1; j++) { r *= b; chi[j] = (L)(r / m3); r %= m3; }
      int z2 = 0; while (z2 < Lc && shi[z2+1] == 0) z2++;
      int z3 = 0; while (z3 < Lc && chi[z3+1] == 0) z3++;
      if (z2 > 1 || z3 > 2) { printf("leading zeros b=%lld x=%lld z2=%d z3=%d\n", b, x, z2, z3); }
      z2one += (z2 == 1); z3two += (z3 == 2);
      /* J */
      L J = 0; stamp++;
      for (L v = 1; v <= Lc - 1; v++) {
        L a = slo[v-1], c = clo[v-1];
        if (a == c || seen[a] == stamp || seen[c] == stamp) break;
        seen[a] = seen[c] = stamp; J = v;
      }
      /* K: largest u <= Lc-1 with square z2+1..u-3 and cube z3+1..u-4 distinct (monotone in u) */
      L K = 0; stamp++;
      { L u; int ok = 1; L sp = z2 + 1, cp = z3 + 1; /* next positions to insert */
        for (u = 1; u <= Lc - 1; u++) {
          while (sp <= u - 3) { L a = shi[sp]; if (seen[a] == stamp) { ok = 0; break; } seen[a] = stamp; sp++; }
          if (!ok) break;
          while (cp <= u - 4) { L c = chi[cp]; if (seen[c] == stamp) { ok = 0; break; } seen[c] = stamp; cp++; }
          if (!ok) break;
          K = u;
        }
        if (K < 7) { K = 7; k_conv++; }
      }
      sumJ += J; sumK += K; hsum = hsum * 1000003ULL + (unsigned long long)(J * 7919 + K);
      /* NOTES §2 formulas */
      L s = (L)((I)x*x % m), B = (L)((I)x*x / m);
      if (((I)x*x) % b == 0) carry1++;
      for (L p = 2; p < Lc; p++) {
        L n = emod((I)(p+1)*s - B - 1, m); Fs[p] = n + (n >= s);
        if (Fs[p] != slo[p]) fsq_lo++;
      }
      for (L p = 2; p <= Lc; p++) {
        L n = emod((I)B + (I)(p-1)*s, m); Hs[p] = n + (n >= m - s);
        if (Hs[p] != shi[p]) fsq_hi++;
      }
      for (L j = 0; j < Lc; j++) { L k = -j - 1;  /* low cube position j <-> k = -j-1 */
        I c2 = (I)k*(k-1)/2; I num = emod(emod(X % m * emod(c2, m), m) * m2 + emod(X * k, m2) * m + X, m3);
        Fc[j] = (L)((I)b * num / m3); if (Fc[j] != clo[j]) fcu_lo++; }
      for (L k = 1; k <= Lc - 1; k++) { /* high cube digit j = k+1 */
        I c2 = (I)k*(k-1)/2; I num = emod(emod(X % m * emod(c2, m), m) * m2 + emod(X * k, m2) * m + X, m3);
        Hc[k] = (L)((I)b * num / m3); if (Hc[k] != chi[k+1]) fcu_hi++; }
      /* witness test with formula labels: an equality inside the window of E means end < E.
         For any E with 8 <= E <= end the window of E is inside the window of end, so it suffices to test E = end. */
      int wl = 0, wh = 0;
      if (J >= 8) for (L p = 2; p <= J - 3 && !wl; p++) for (L j = 0; j <= J - 1; j++) if (Fs[p] == Fc[j]) { wl = 1; break; }
      if (K >= 8) for (L p = 2; p <= K - 3 && !wh; p++) for (L k = 2; k <= K - 5; k++) if (Hs[p] == Hc[k]) { wh = 1; break; }
      viol_lo += wl; viol_hi += wh;
      { /* sensitivity: windows one position wider must produce violations */
        int a1 = 0, a2 = 0, a3 = 0;
        if (J >= 8 && J < Lc) for (L p = 2; p <= J - 3 && !a1; p++) if (Fs[p] == clo[J]) a1 = 1;          /* low cube position J */
        if (K >= 8 && K + 1 < Lc) { for (L k = 2; k <= K - 5 && !a2; k++) if (Hs[K-2] == Hc[k]) a2 = 1;   /* high square K-2 */
                                    for (L p = 2; p <= K - 3 && !a3; p++) if (Hs[p] == Hc[K-4]) a3 = 1; } /* high cube digit K-3 */
        wide1 += a1; wide2 += a2; wide3 += a3; }
      /* at E = ceil(m/10): long ends, and whether a witness for E exists */
      if (E >= 8) {
        int wle = 0, whe = 0;
        for (L p = 2; p <= E - 3 && p < Lc && !wle; p++) for (L j = 0; j <= E - 1 && j < Lc; j++) if (Fs[p] == Fc[j]) { wle = 1; break; }
        for (L p = 2; p <= E - 3 && p <= Lc && !whe; p++) for (L k = 2; k <= E - 5 && k <= Lc - 1; k++) if (Hs[p] == Hc[k]) { whe = 1; break; }
        if (J >= E) { long_lo++; if (wle) long_wit++; }
        if (K >= E) { long_hi++; if (whe) long_wit++; }
        if (J < E && K < E) { nonlong++; if (wle && whe) nonlong_wit++; }
      }
    }
  }
  printf("bases %lld..%lld digits %lld\n", bmin, bmax, nx);
  printf("formula mismatches: low square %lld high square %lld low cube %lld high cube %lld\n", fsq_lo, fsq_hi, fcu_lo, fcu_hi);
  printf("equality inside window of E<=end (E>=8): low %lld high %lld\n", viol_lo, viol_hi);
  printf("E=ceil(m/10): long low %lld long high %lld, long ends with a witness %lld; short digits %lld with witnesses at both ends %lld\n",
         long_lo, long_hi, long_wit, nonlong, nonlong_wit);
  printf("z2=1: %lld  z3=2: %lld  b|x^2 (carry at 1): %lld  K raised to 7: %lld\n", z2one, z3two, carry1, k_conv);
  printf("one wider (low cube pos J / high square K-2 / high cube digit K-3): %lld %lld %lld\n", wide1, wide2, wide3);
  printf("checksum sumJ=%lld sumK=%lld hash=%llu\n", sumJ, sumK, hsum);
  return 0;
}
