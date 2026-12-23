/* Referee's independent exterior-pattern counter (P15 referee).
   Definitions taken from the pinned Lean file (Basic.lean): word(n) = Nat.digits b (n^2) ++ Nat.digits b (n^3),
   lengthRoots: n < b^((b-2)/5+1) and len(n^2)+len(n^3) = b; DigitSumOK: digit sum of the word = b(b-1)/2 mod (b-1).
   Exterior = word positions outside [S2+L, S2+2L), L = (b+3)/5 (cube indices L..2L-1 are the middle).
   Mode "full": every n of the length band is visited and A_b membership is decided by the digit sum (Lean definition);
     the congruence n^2(n+1) = b(b-1)/2 mod (b-1) is also evaluated and any disagreement is counted (should be 0).
   Mode "cong": only n with n^2(n+1) congruent are visited (fast path, used for b = 32).
   Output on A_b: |A_b|, X_r (r = 0,1,2: exactly r labels twice in the exterior, others at most once),
     T0 = sum over X_0 of #{(a,c), a!=c : 2a+1, 2c absent from exterior},
     T1 = #{(root, R, A)} with R = {2a}, A = {2a+1, 2c} or R = {2c+1}, A = {2c, 2a+1}, a != c, root in X^R, A absent,
     T2 = #{(root, a, c)} with R = {2a, 2c+1}, A = {2a+1, 2c}, a != c, root in X^R, A absent,
     Q0, Q1 from the whole word, and Q1 split by the number of labels with count 2 in the exterior.
   usage: extref b full|cong */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 U;
static int B;
static int digits(U x, int *d) { int k = 0; while (x > 0) { d[k++] = (int)(x % (U)B); x /= (U)B; } return k; }
static int ndig(U x) { int k = 0; while (x > 0) { k++; x /= (U)B; } return k; }
static int tot(unsigned long long n) { U v = n; return ndig(v * v) + ndig(v * v * v); }
int main(int argc, char **argv) {
  if (argc < 3) return 1;
  B = atoi(argv[1]); int full = strcmp(argv[2], "full") == 0;
  int L = (B + 3) / 5; int e = (B - 2) / 5 + 1;
  U cap = 1; for (int i = 0; i < e; i++) cap *= (U)B;
  if (cap > (U)~0ULL) { fprintf(stderr, "cap too large\n"); return 1; }
  unsigned long long CAP = (unsigned long long)cap;
  /* first n with tot >= B, first n with tot > B (tot is nondecreasing in n) */
  unsigned long long a = 0, z = CAP;
  while (a < z) { unsigned long long mid = a + (z - a) / 2; if (tot(mid) >= B) z = mid; else a = mid + 1; }
  unsigned long long start = a; z = CAP;
  while (a < z) { unsigned long long mid = a + (z - a) / 2; if (tot(mid) > B) z = mid; else a = mid + 1; }
  unsigned long long stop = a;
  long long nA = 0, nI = 0, X[3] = {0, 0, 0}, T0 = 0, T1 = 0, T2 = 0, Q0 = 0, Q1 = 0, Q1r[5] = {0}, disagree = 0;
  unsigned long long M = B - 1, tgt = ((unsigned long long)B * (B - 1) / 2) % M;
  int w[160], ce[64], cw[64]; int m = B / 2;
  for (unsigned long long n = start; n < stop; n++) {
    unsigned long long r = n % M; int cong = ((r * r % M) * ((r + 1) % M)) % M == tgt;
    if (!full && !cong) continue;
    U v = n; int k2 = digits(v * v, w); int k3 = digits(v * v * v, w + k2);
    if (k2 + k3 != B) continue;
    nI++;
    int inA;
    if (full) { unsigned long long s = 0; for (int i = 0; i < B; i++) s += w[i]; inA = (s % M) == tgt; if (inA != cong) disagree++; }
    else inA = 1;
    if (!inA) continue;
    nA++;
    memset(ce, 0, sizeof ce); memset(cw, 0, sizeof cw);
    for (int i = 0; i < B; i++) { cw[w[i]]++; if (i < k2 + L || i >= k2 + 2 * L) ce[w[i]]++; }
    int twice = 0, over = 0, tw[64]; for (int x = 0; x < B; x++) { if (ce[x] == 2) tw[twice++] = x; if (ce[x] > 2) over = 1; }
    int rr = (over || twice > 2) ? -1 : twice;
    if (rr >= 0) X[rr]++;
    if (B % 2 == 0) {
      if (rr == 0) { for (int p = 0; p < m; p++) for (int q = 0; q < m; q++) if (p != q && ce[2*p+1] == 0 && ce[2*q] == 0) T0++; }
      if (rr == 1) { int x = tw[0];
        if (x % 2 == 0) { int p = x / 2; if (ce[2*p+1] == 0) for (int q = 0; q < m; q++) if (q != p && ce[2*q] == 0) T1++; }
        else { int q = x / 2; if (ce[2*q] == 0) for (int p = 0; p < m; p++) if (p != q && ce[2*p+1] == 0) T1++; } }
      if (rr == 2) { for (int p = 0; p < m; p++) for (int q = 0; q < m; q++) if (p != q && ce[2*p] == 2 && ce[2*q+1] == 2 && ce[2*p+1] == 0 && ce[2*q] == 0) T2++; }
      int bal = 1, ev = 0, od = 0;
      for (int p = 0; p < m; p++) { if (cw[2*p] + cw[2*p+1] != 2) { bal = 0; break; } if (cw[2*p] == 2) ev++; if (cw[2*p+1] == 2) od++; }
      if (bal && ev == 0 && od == 0) Q0++;
      if (bal && ev == 1 && od == 1) { Q1++; int c2 = 0; for (int x = 0; x < B; x++) c2 += ce[x] == 2; Q1r[c2]++; }
    }
  }
  printf("b=%d L=%d band=[%llu,%llu) visited=%lld nA=%lld X=%lld,%lld,%lld T0=%lld T1=%lld T2=%lld Q0=%lld Q1=%lld Q1byr=%lld,%lld,%lld disagree=%lld mode=%s\n",
         B, L, start, stop, nI, nA, X[0], X[1], X[2], T0, T1, T2, Q0, Q1, Q1r[0], Q1r[1], Q1r[2], disagree, argv[2]);
  return 0;
}
