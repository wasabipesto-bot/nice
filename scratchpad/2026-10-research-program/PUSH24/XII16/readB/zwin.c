/* Reading B: exact cube digits Z(k) = floor(b*{F(k)/m}) for m <= 2,000,000 (m^3 < 2^63).
   usage: zwin m lo hi [dump]   ; x values on stdin, one per line.
   default output per x: x maxwin start runlow runhigh
     maxwin = longest window [k0,k0+n) inside [lo,hi] on which Z is injective (start = k0)
     runlow = number of distinct values Z(-1),Z(-2),... before the first repeat (capped by lo)
     runhigh = the same for Z(0),Z(1),...
   dump: writes "x lo hi" then hi-lo+1 values Z(k) as text lines (small ranges only). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64; typedef __int128 i128; typedef unsigned __int128 u128;
static u64 m, M3;
static u64 numat(u64 Xr, long long k) { /* X*(C(k,2) m^2 + k m + 1) mod m^3 */
  i128 c2 = (i128)k * (k - 1) / 2;
  i128 t = ((c2 % (i128)m) + m) % m;          /* C(k,2) mod m  (only m^2*(C mod m) matters) */
  i128 km = ((((i128)k % (i128)(m*m)) + (i128)(m*m)) % (i128)(m*m)) * m; /* k*m mod m^3 */
  u128 s = ((u128)t * m % M3) * m % M3;
  s = (s + (u128)(km % M3) + 1) % M3;
  return (u64)((u128)Xr * s % M3);
}
int main(int argc, char **argv) {
  m = strtoull(argv[1], 0, 10); long long lo = atoll(argv[2]), hi = atoll(argv[3]);
  int dump = argc > 4; M3 = m * m * m; u64 b = m + 1;
  long long n = hi - lo + 1;
  unsigned *Z = malloc(sizeof(unsigned) * n); long long *last = malloc(sizeof(long long) * (m + 1));
  long long x;
  while (scanf("%lld", &x) == 1) {
    u64 Xr = (u64)((u128)x * x % M3 * x % M3);
    u64 num = numat(Xr, lo);
    for (long long i = 0; i < n; i++) {
      long long k = lo + i;
      Z[i] = (unsigned)((u128)b * num / M3);
      /* num(k+1) = num(k) + X*(k m^2 + m) */
      u128 T = ((u128)((((k % (long long)m) + (long long)m) % (long long)m)) * m % M3 * m + m) % M3;
      num = (u64)(((u128)num + (u128)Xr * T % M3) % M3);
    }
    if (dump) { if (argv[4][0]=='b') { fwrite(Z, sizeof(unsigned), n, stdout); continue; } printf("%lld %lld %lld\n", x, lo, hi); for (long long i = 0; i < n; i++) printf("%u\n", Z[i]); continue; }
    for (u64 v = 0; v <= m; v++) last[v] = -1;
    long long best = 0, bstart = lo, st = 0;
    for (long long i = 0; i < n; i++) {
      unsigned v = Z[i];
      if (last[v] >= st) st = last[v] + 1;
      last[v] = i;
      if (i - st + 1 > best) { best = i - st + 1; bstart = lo + st; }
    }
    long long rl = 0, rh = 0;
    for (u64 v = 0; v <= m; v++) last[v] = -1;
    for (long long k = -1; k >= lo; k--) { unsigned v = Z[k - lo]; if (last[v] == 1) break; last[v] = 1; rl++; }
    for (u64 v = 0; v <= m; v++) last[v] = -1;
    for (long long k = 0; k <= hi; k++) { unsigned v = Z[k - lo]; if (last[v] == 1) break; last[v] = 1; rh++; }
    printf("%lld %lld %lld %lld %lld\n", x, best, bstart, rl, rh);
  }
  return 0;
}
