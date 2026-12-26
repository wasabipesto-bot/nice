/* Referee B, PR 162: exact T_d(b) for d = 1..L by depth-first search over root digits.
   T_d = #{v mod b^d : the d low digits of v^2 and of v^3 are 2d distinct values}.
   Digit i of v^2 = (sum_{j+k=i} v_j v_k + carry) mod b; of v^3 likewise with triple sums. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static int b, L;
static int64_t v[64];
static unsigned long long T[64];
static void rec(int i, long long csq, long long ccu, unsigned long long used) {
  /* digits v[0..i-1] fixed; carries into position i: csq, ccu; i >= 1 */
  long long Rs = csq, Rc = ccu;
  for (int j = 1; j < i; j++) Rs += v[j] * v[i - j];
  for (int j = 0; j < i; j++) for (int k = 0; j + k <= i; k++) {
    int l = i - j - k; if (l >= i || j >= i || k >= i) continue;
    if (j == 0 && k == 0 && l == i) continue;
    Rc += v[j] * v[k] * v[l];
  }
  /* terms containing v_i: square 2 v0 vi (i>=1), cube 3 v0^2 vi (i>=1); the loops above excluded indices == i */
  long long as = 2 * v[0], ac = 3 * v[0] * v[0];
  for (int t = 0; t < b; t++) {
    long long s = as * t + Rs, c = ac * t + Rc;
    int ds = (int)(s % b), dc = (int)(c % b);
    if (ds == dc) continue;
    if ((used >> ds) & 1ULL) continue;
    if ((used >> dc) & 1ULL) continue;
    T[i + 1]++;
    if (i + 1 < L) { v[i] = t; rec(i + 1, s / b, c / b, used | (1ULL << ds) | (1ULL << dc)); }
  }
}
int main(int argc, char **argv) {
  b = atoi(argv[1]); L = atoi(argv[2]);
  if (L > b / 2) L = b / 2;
  for (int u = 0; u < b; u++) {
    long long s = (long long)u * u, c = (long long)u * u * u;
    int ds = (int)(s % b), dc = (int)(c % b);
    if (ds == dc) continue;
    T[1]++;
    if (L > 1) { v[0] = u; rec(1, s / b, c / b, (1ULL << ds) | (1ULL << dc)); }
  }
  printf("b=%d", b);
  for (int d = 1; d <= L; d++) printf(" %llu", T[d]);
  printf("\n");
  return 0;
}
