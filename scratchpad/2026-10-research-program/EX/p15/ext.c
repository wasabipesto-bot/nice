/* Exterior label patterns on the legal band, base b <= 64 (128-bit).
   Exterior = all digits of n^2, cube digits 0..L-1 and >= 2L (L = (b+3)/5).
   For each n with len(n^2)+len(n^3) = b, on I_b and on A_b (digit-sum class):
     X0 = all exterior labels distinct; X1 = exactly one label twice, others <= 1; X2 = exactly two labels twice, others <= 1.
   Even b, on A_b: S2 = #{X2 with doubled {2a, 2c+1}, a != c, 2a+1 and 2c absent from the exterior},
     S1 = sum over X1 roots with doubled x whose partner x^1 is absent of #{pairs i != pair(x): label 2i + (x&1) absent},
     S0 = sum over X0 roots of #{(a,c), a != c : 2a+1 absent, 2c absent},
     Qr[r] = level-one roots (pair-balanced, one even- and one odd-doubled pair) by the number r of labels twice in the exterior.
   usage: ext b [A]  (with a second argument, only n in A_b are visited: the I_b fields then count A_b) */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
static int b, sh = -1, L;
static int len(u128 x) { int k = 0; while (x) { x = (sh > 0) ? (x >> sh) : x / b; k++; } return k; }
static int dig(u128 x, int *d) { int k = 0; while (x) { d[k++] = (sh > 0) ? (int)(x & (b - 1)) : (int)(x % b); x = (sh > 0) ? (x >> sh) : x / b; } return k; }
int main(int argc, char **argv) {
  b = atoi(argv[1]); for (int s = 1; s < 7; s++) if ((1 << s) == b) sh = s;
  L = (b + 3) / 5; int rb = (b - 2) / 5 + 1; unsigned long long top = 1; for (int i = 0; i < rb; i++) top *= b;
  unsigned long long target = ((unsigned long long)b * (b - 1) / 2) % (b - 1);
  unsigned long long lo = 1, hi = top;
  while (lo < hi) { unsigned long long mid = lo + (hi - lo) / 2; u128 n = mid; if (len(n*n) + len(n*n*n) >= b) hi = mid; else lo = mid + 1; }
  unsigned long long hend; { unsigned long long l2 = lo, h2 = top; while (l2 < h2) { unsigned long long mid = l2 + (h2 - l2) / 2; u128 n = mid; if (len(n*n) + len(n*n*n) > b) h2 = mid; else l2 = mid + 1; } hend = l2; }
  int aonly = argc > 2;
  long long cI[3] = {0}, cA[3] = {0}, nI = 0, nA = 0, S0 = 0, S1 = 0, S2 = 0, Qr[5] = {0};
  int d2[64], d3[64], ce[64], cw[64];
  for (unsigned long long n0 = lo; n0 < hend; n0++) {
    if (aonly) { unsigned long long q = n0 % (b - 1); if (((q * q % (b - 1)) * ((n0 + 1) % (b - 1))) % (b - 1) != target) continue; }
    u128 n = n0, n2 = n * n, n3 = n2 * n;
    int k2 = dig(n2, d2), k3 = dig(n3, d3);
    if (k2 + k3 > b) break;
    if (k2 + k3 != b) continue;
    int inA = ((((unsigned long long)(n0 % (b - 1)) * (n0 % (b - 1)) % (b - 1)) * ((n0 + 1) % (b - 1))) % (b - 1)) == target;
    nI++; if (inA) nA++;
    for (int i = 0; i < b; i++) { ce[i] = 0; cw[i] = 0; }
    for (int i = 0; i < k2; i++) ce[d2[i]]++;
    for (int i = 0; i < k3; i++) { cw[d3[i]]++; if (i < L || i >= 2 * L) ce[d3[i]]++; }
    for (int i = 0; i < b; i++) cw[i] += 0;
    for (int i = 0; i < k2; i++) cw[d2[i]]++;
    int bad = 0, nd = 0, dl[3];
    for (int i = 0; i < b; i++) { if (ce[i] > 2) bad = 1; else if (ce[i] == 2) { if (nd < 2) dl[nd] = i; nd++; } }
    int r = (bad || nd > 2) ? -1 : nd;
    if (r >= 0) { cI[r]++; if (inA) cA[r]++; }
    if (!inA || (b & 1)) continue;
    int m = b / 2;
    if (r == 2) { int x = dl[0], y = dl[1];
      if ((x & 1) != (y & 1) && (x >> 1) != (y >> 1)) { int e = (x & 1) ? y : x, o = (x & 1) ? x : y; if (ce[e + 1] == 0 && ce[o - 1] == 0) S2++; } }
    if (r == 1) { int x = dl[0]; if (ce[x ^ 1] == 0) { long long w = 0; for (int i = 0; i < m; i++) if (i != (x >> 1) && ce[2 * i + (x & 1)] == 0) w++; S1 += w; } }
    if (r == 0) { long long od = 0, ev = 0, both = 0; for (int i = 0; i < m; i++) { int a1 = ce[2*i+1] == 0, c0 = ce[2*i] == 0; od += a1; ev += c0; both += a1 && c0; } S0 += od * ev - both; }
    /* level-one check on the full word */
    int ok = 1, evn = 0, odn = 0;
    for (int i = 0; i < m; i++) { if (cw[2*i] + cw[2*i+1] != 2) { ok = 0; break; } evn += cw[2*i] == 2; odn += cw[2*i+1] == 2; }
    if (ok && evn == 1 && odn == 1) { int rr = 0; for (int i = 0; i < b; i++) rr += ce[i] == 2; Qr[rr]++; }
  }
  printf("b=%d L=%d nI=%lld X0..2_I=%lld %lld %lld nA=%lld X0..2_A=%lld %lld %lld", b, L, nI, cI[0], cI[1], cI[2], nA, cA[0], cA[1], cA[2]);
  if (!(b & 1)) printf(" S0=%lld S1=%lld S2=%lld Q1byr=%lld %lld %lld", S0, S1, S2, Qr[0], Qr[1], Qr[2]);
  printf("\n"); return 0; }
