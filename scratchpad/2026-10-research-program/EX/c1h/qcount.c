/* Q_j(b) for (n^2, n^3) by the Lean definitions: n with len(n^2)+len(n^3)=b,
   n^2+n^3 == b(b-1)/2 mod (b-1), pair-balanced, evenDoubled==oddDoubled==j.
   usage: qcount b   (b <= 64; 128-bit arithmetic; n < b^rootBound) */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
static int b, sh = -1;
static int digs(u128 x, int *c) { int k = 0;
  if (sh > 0) { while (x) { c[(int)(x & (b - 1))]++; x >>= sh; k++; } }
  else { while (x) { c[(int)(x % b)]++; x /= b; k++; } }
  return k; }
static int len(u128 x) { int k = 0; while (x) { x = (sh > 0) ? (x >> sh) : x / b; k++; } return k; }
int main(int argc, char **argv) {
  b = atoi(argv[1]); for (int s = 1; s < 7; s++) if ((1 << s) == b) sh = s;
  int rb = (b - 2) / 5 + 1; unsigned long long top = 1; for (int i = 0; i < rb; i++) top *= b;
  unsigned long long target = ((unsigned long long)b * (b - 1) / 2) % (b - 1);
  /* find the band: lengths are nondecreasing in n, so binary-search first n with total >= b */
  unsigned long long lo = 1, hi = top;
  while (lo < hi) { unsigned long long mid = lo + (hi - lo) / 2; u128 n = mid;
    if (len(n * n) + len(n * n * n) >= b) hi = mid; else lo = mid + 1; }
  long long nA = 0, Q[64] = {0}, cand = 0; int c[64];
  for (unsigned long long n0 = lo; n0 < top; n0++) {
    u128 n = n0, n2 = n * n, n3 = n2 * n;
    int r = (int)(n0 % (b - 1)); unsigned long long rr = ((unsigned long long)r * r % (b - 1) * (r + 1)) % (b - 1);
    if (rr != target) { if (len(n2) + len(n3) > b) break; continue; }
    for (int i = 0; i < b; i++) c[i] = 0;
    int t = digs(n2, c) + digs(n3, c);
    if (t > b) break;
    if (t != b) continue;
    nA++;
    int ok = 1, ev = 0, od = 0;
    for (int i = 0; i < b / 2; i++) { if (c[2*i] + c[2*i+1] != 2) { ok = 0; break; } ev += (c[2*i] == 2); od += (c[2*i+1] == 2); }
    if (ok && ev == od) { Q[ev]++; printf("root n=%llu level=%d\n", n0, ev); }
  }
  printf("b=%d band_start=%llu |A_b|=%lld", b, lo, nA);
  for (int j = 0; j < 64; j++) if (Q[j]) printf(" Q%d=%lld", j, Q[j]);
  printf("\n"); return 0; }
