/* PR 122 referee B: law of D (distinct digits of n^2 and n^3, base b) on the roots of combined length b,
   unconditional and given balanced part totals, per residue class mod b-1.
   usage: denum b [samples]   (samples = 0: exhaustive)
   output: header lines, then for each class c: "H<k> c  h[0..b]" for k = 0 (all), 2 (two-part [0,floor(b/2))),
   3 (three parts [0,floor(b/3)), [floor(b/3), floor(2b/3)), rest). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;

static int B;
static u64 BK; static int KCH; /* b^KCH < 2^62 */

static int len128(u128 x) { int l = 0; while (x) { x /= B; l++; } return l; }
static int lenc(u128 n) { return len128(n * n) + len128(n * n * n); }

/* append digits of x to buf (any order), return count */
static int digs(u128 x, int *buf) {
  int c = 0;
  while (x >= (u128)BK) {
    u64 lo = (u64)(x % BK); x /= BK;
    for (int i = 0; i < KCH; i++) { buf[c++] = (int)(lo % B); lo /= B; }
  }
  u64 t = (u64)x;
  while (t) { buf[c++] = (int)(t % B); t /= B; }
  return c;
}

static u64 rng_s[2] = {0x9E3779B97F4A7C15ULL, 0xD1B54A32D192ED03ULL};
static u64 rnd(void) { /* xorshift128+ */
  u64 s1 = rng_s[0], s0 = rng_s[1]; rng_s[0] = s0; s1 ^= s1 << 23;
  rng_s[1] = s1 ^ s0 ^ (s1 >> 17) ^ (s0 >> 26); return rng_s[1] + s0;
}

int main(int argc, char **argv) {
  B = atoi(argv[1]); long long S = argc > 2 ? atoll(argv[2]) : 0;
  BK = 1; KCH = 0; while (BK < (1ULL << 62) / B) { BK *= B; KCH++; }
  int l = (B + 3) / 5;
  u128 lo0 = 1; for (int i = 0; i < l - 1; i++) lo0 *= B;
  u128 hi0 = lo0 * B;
  /* first n with lenc >= B, first n with lenc >= B+1 (monotone) */
  u128 a = lo0, z = hi0; /* find first n in [lo0,hi0] with lenc(n) >= B */
  while (a < z) { u128 m = a + (z - a) / 2; if (lenc(m) >= B) z = m; else a = m + 1; }
  u128 lo = a;
  a = lo0; z = hi0;
  while (a < z) { u128 m = a + (z - a) / 2; if (lenc(m) >= B + 1) z = m; else a = m + 1; }
  u128 hi = a;
  if (lenc(lo) != B) { printf("EMPTY b=%d\n", B); return 0; }
  u64 cnt = (u64)(hi - lo);
  printf("b %d l %d lo %llu hi %llu count %llu samples %lld\n", B, l, (unsigned long long)lo,
         (unsigned long long)hi, (unsigned long long)cnt, S);
  int M = B - 1;
  u64 *H = calloc((size_t)3 * M * (B + 1), sizeof(u64));
  int h2 = B / 2, t1 = B / 3, t2 = (2 * B) / 3;
  int m3a = t1, m3b = t2 - t1, m3c = B - t2;
  int buf[256];
  u64 total = S ? (u64)S : cnt;
  for (u64 it = 0; it < total; it++) {
    u128 n = S ? lo + (u128)(rnd() % cnt) : lo + it;
    u128 n2 = n * n, n3 = n2 * n;
    int c = digs(n2, buf); c += digs(n3, buf + c);
    if (c != B) { fprintf(stderr, "len error\n"); return 1; }
    u64 seen = 0; int lowc = 0, p1 = 0, p2 = 0;
    for (int i = 0; i < c; i++) {
      int d = buf[i]; seen |= 1ULL << d;
      lowc += d < h2; p1 += d < t1; p2 += (d >= t1 && d < t2);
    }
    int D = __builtin_popcountll(seen);
    int cls = (int)(n % M);
    H[(0 * M + cls) * (B + 1) + D]++;
    if (lowc == h2) H[(1 * M + cls) * (B + 1) + D]++;
    if (p1 == m3a && p2 == m3b) H[(2 * M + cls) * (B + 1) + D]++;
  }
  (void)m3c;
  const int tag[3] = {0, 2, 3};
  for (int k = 0; k < 3; k++)
    for (int cl = 0; cl < M; cl++) {
      printf("H%d %d", tag[k], cl);
      for (int d = 0; d <= B; d++) printf(" %llu", (unsigned long long)H[(k * M + cl) * (B + 1) + d]);
      printf("\n");
    }
  return 0;
}
