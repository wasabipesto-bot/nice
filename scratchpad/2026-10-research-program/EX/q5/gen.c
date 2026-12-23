/* Q5 data generator: digits of (n^2, n^3) for roots n in A_b (or I_b).
   usage: gen b exh|samp M seed set out.bin
     exh : every n of the legal interval I_b in the set (M ignored)
     samp: M uniform samples (with replacement) of n in the set
     set : A (A_b: n^2(n+1) = b(b-1)/2 mod b-1) or I (all of I_b)
   Output: int32 header {b, L, len2, len3, M} then b columns of M bytes (column j = digit position j;
   j < len2: square digit j; j >= len2: cube digit j - len2). Digits computed by u128 square then a base-b
   digit-array multiplication by n (valid for n < 2^64, n^2 < 2^128: b <= 53 with L = ceil(b/5)). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
static int B, L;
/* digits of n^2 and n^3 into sq[], cu[]; returns lengths via pointers */
static void digits(uint64_t n, int *sq, int *l2, int *cu, int *l3) {
  u128 s = (u128)n * n; int k = 0;
  while (s) { sq[k++] = (int)(s % B); s /= B; }
  *l2 = k;
  u128 carry = 0; int m = 0;
  for (int i = 0; i < k; i++) { u128 t = (u128)sq[i] * n + carry; cu[m++] = (int)(t % B); carry = t / B; }
  while (carry) { cu[m++] = (int)(carry % B); carry /= B; }
  *l3 = m;
}
static int lensum(uint64_t n) { int sq[300], cu[300], a, c; digits(n, sq, &a, cu, &c); return a + c; }
static uint64_t sm;
static uint64_t rnd(void) { uint64_t z = (sm += 0x9e3779b97f4a7c15ULL); z = (z ^ (z >> 30)) * 0xbf58476d1ce4e5b9ULL;
  z = (z ^ (z >> 27)) * 0x94d049bb133111ebULL; return z ^ (z >> 31); }
static int inset(uint64_t n, char set) {
  if (set == 'I') return 1;
  uint64_t m = B - 1, r = n % m; uint64_t t = (uint64_t)B * (B - 1) / 2 % m;
  return (r * r % m) * ((r + 1) % m) % m == t;
}
int main(int argc, char **argv) {
  if (argc < 7) { fprintf(stderr, "usage\n"); return 1; }
  B = atoi(argv[1]); L = (B + 4) / 5; int exh = !strcmp(argv[2], "exh"); long M = atol(argv[3]);
  sm = strtoull(argv[4], 0, 10); char set = argv[5][0];
  uint64_t lo = 1; for (int i = 0; i < L - 1; i++) lo *= B; uint64_t top = lo * B; /* L-digit n: [lo, top) */
  /* I_b = {n : lensum(n) == B}; lensum nondecreasing: binary search first n with lensum >= B, first with > B */
  uint64_t a = lo, z = top; while (a < z) { uint64_t mid = a + (z - a) / 2; if (lensum(mid) >= B) z = mid; else a = mid + 1; }
  uint64_t I0 = a; z = top; while (a < z) { uint64_t mid = a + (z - a) / 2; if (lensum(mid) > B) z = mid; else a = mid + 1; }
  uint64_t I1 = a; /* I_b = [I0, I1) */
  if (I1 <= I0) { printf("b=%d: empty band\n", B); return 0; }
  int sq[300], cu[300], l2, l3; digits(I0, sq, &l2, cu, &l3); int L2 = l2, L3 = l3;
  long cnt = 0;
  if (exh) { for (uint64_t n = I0; n < I1; n++) if (inset(n, set)) cnt++; M = cnt; }
  fprintf(stderr, "b=%d L=%d I_b=[%llu,%llu) |I_b|=%llu len2=%d len3=%d set=%c M=%ld\n", B, L,
          (unsigned long long)I0, (unsigned long long)I1, (unsigned long long)(I1 - I0), L2, L3, set, M);
  unsigned char *col = malloc((size_t)M * B);
  long k = 0; uint64_t n = I0;
  while (k < M) {
    uint64_t x;
    if (exh) { while (!inset(n, set)) n++; x = n++; }
    else { do x = I0 + rnd() % (I1 - I0); while (!inset(x, set)); }
    digits(x, sq, &l2, cu, &l3);
    if (l2 != L2 || l3 != L3) { fprintf(stderr, "length not constant at %llu\n", (unsigned long long)x); return 2; }
    for (int j = 0; j < L2; j++) col[(size_t)j * M + k] = (unsigned char)sq[j];
    for (int j = 0; j < L3; j++) col[(size_t)(L2 + j) * M + k] = (unsigned char)cu[j];
    k++;
  }
  FILE *f = fopen(argv[6], "wb"); int h[5] = {B, L, L2, L3, (int)M}; fwrite(h, sizeof h, 1, f);
  fwrite(col, 1, (size_t)M * B, f); fclose(f);
  printf("b=%d L=%d |I_b|=%llu set=%c M=%ld len2=%d len3=%d\n", B, L, (unsigned long long)(I1 - I0), set, M, L2, L3);
  return 0;
}
