/* PR 108 referee B: candidate digits at one prime P (m = 8P), by brute force over all x (no root extraction).
 * even x = 2y: tag "E Q t" for every 1 <= Q <= 15 with |Q y^3 mod 8P|_centred <= 40 (smallest such Q)
 * odd x:  tag "O q tau" for odd q <= 15 with |q x^3 mod 4P|_c <= 310, or "M 1 tau" with |x^3 mod m|_c <= 310
 * also every x in K8 (tag K) and a sample of nsamp digits on a fixed stride (tag R).
 * usage: gen P nsamp > list ;  output: x tag Q t
 * family mode: gen P -1 : count the instances of the ten rows of PR108 §3.2 by brute force (y in [1,4P), P∤y),
 *   requiring gcd(Q, A) = 1 with QY = 8PA + t; prints counts per (Q, t) and per sign.
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcdu(u64 a, u64 c) { while (c) { u64 t = a % c; a = c; c = t; } return a; }
int main(int argc, char **argv) {
  u64 P = strtoull(argv[1], 0, 10); long ns = strtol(argv[2], 0, 10);
  u64 m = 8 * P, P8 = 8 * P, P4 = 4 * P, M4 = 4 * m;
  if (ns < 0) {
    static const int rows[10][3] = { {2,10,1},{2,14,1},{2,8,0},{4,4,1},{4,12,1},{4,8,0},{6,2,1},{6,10,1},{6,14,1},{6,8,0} };
    long cnt[10][2] = {{0}}; long s4 = 0, other = 0;
    for (u64 y = 1; y < 4 * P; y++) {
      if (y % P == 0) continue;
      u128 Y = (u128)y * y * y;
      for (int r = 0; r < 10; r++) {
        int Q = rows[r][0], t0 = rows[r][1];
        if ((int)(y & 1) != rows[r][2]) continue;
        u64 c = (u64)(((u128)Q * Y) % P8);
        for (int sg = 0; sg < 2; sg++) {
          i64 t = sg ? -t0 : t0;
          if (c != (u64)((i64)P8 + t) % P8) continue;
          i128 A = ((i128)((u128)Q * Y) - t) / (i128)P8;
          if (gcdu((u64)(A % Q), Q) != 1) continue;
          u64 x = 2 * y; u64 s = (u64)(((u128)x * x) % m);
          if (s == 4) { s4++; printf("s4 y=%llu Q=%d t=%lld\n", (unsigned long long)y, Q, (long long)t); continue; }
          cnt[r][sg]++;
        }
      }
    }
    long tot = 0;
    for (int r = 0; r < 10; r++) { printf("row Q=%d t0=%d +:%ld -:%ld\n", rows[r][0], rows[r][1], cnt[r][0], cnt[r][1]); tot += cnt[r][0] + cnt[r][1]; }
    printf("total %ld (s=4 excluded: %ld)\n", tot, s4);
    return 0;
  }
  u64 stride = ns > 0 ? m / (u64)ns : 0;
  for (u64 x = 1; x < m; x++) {
    u64 X4 = (u64)(((u128)x * x % M4) * x % M4);
    u64 g = gcdu((u64)(((u128)x * x) % m), m);
    int isK8 = (g == 4) && (X4 == 8 || X4 == 24 || X4 == M4 - 8 || X4 == M4 - 24);
    if (isK8) { printf("%llu K 0 0\n", (unsigned long long)x); continue; }
    int done = 0;
    if ((x & 1) == 0) {
      u64 y = x / 2; u64 c = (u64)(((u128)y * y % P8) * y % P8);
      for (u64 Q = 1; Q <= 15 && !done; Q++) {
        u64 v = (Q * c) % P8; i64 t = v > P8 / 2 ? (i64)v - (i64)P8 : (i64)v;
        if (t != 0 && t >= -40 && t <= 40) { printf("%llu E %llu %lld\n", (unsigned long long)x, (unsigned long long)Q, (long long)t); done = 1; }
      }
    } else {
      u64 Xm = X4 % m; i64 tm = Xm > m / 2 ? (i64)Xm - (i64)m : (i64)Xm;
      if (tm >= -310 && tm <= 310) { printf("%llu M 1 %lld\n", (unsigned long long)x, (long long)tm); done = 1; }
      u64 X4P = X4 % P4;
      for (u64 q = 1; q <= 15 && !done; q += 2) {
        u64 v = (u64)(((u128)q * X4P) % P4); i64 t = v > P4 / 2 ? (i64)v - (i64)P4 : (i64)v;
        if (t >= -310 && t <= 310) { printf("%llu O %llu %lld\n", (unsigned long long)x, (unsigned long long)q, (long long)t); done = 1; }
      }
    }
    if (!done && stride && x % stride == 0) printf("%llu R 0 0\n", (unsigned long long)x);
  }
  return 0;
}
