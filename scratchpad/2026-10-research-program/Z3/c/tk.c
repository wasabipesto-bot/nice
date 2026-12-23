/* T_k(b) = #{r mod b^k : the low k digits of r^2 and of r^3 are 2k distinct values}.
   Usage: tk b K   -> prints T_k for k = 1..K (exact, by depth-first search on the digit tree).
   r mod b^(k+1) = x + t*b^k extends a surviving x mod b^k; digits < k of r^2, r^3 depend on r mod b^k only. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
static int b, K; static u128 BK, pw[64]; static unsigned long long cnt[64];
static void dfs(int k, u128 x, unsigned long long used) {
  cnt[k]++;
  if (k == K) return;
  for (int t = 0; t < b; t++) {
    u128 y = x + (u128)t * pw[k];
    u128 sq = (y * y) % BK, cu = (sq * y) % BK;
    int ds = (int)((sq / pw[k]) % b), dc = (int)((cu / pw[k]) % b);
    if (ds == dc) continue;
    if ((used >> ds) & 1ULL) continue;
    if ((used >> dc) & 1ULL) continue;
    dfs(k + 1, y, used | (1ULL << ds) | (1ULL << dc));
  }
}
int main(int argc, char **argv) {
  b = atoi(argv[1]); K = atoi(argv[2]);
  if (b < 2 || b > 63 || 2 * K > b) return 1;
  pw[0] = 1; for (int i = 1; i <= K; i++) pw[i] = pw[i - 1] * b;
  BK = pw[K];
  dfs(0, 0, 0);
  for (int k = 1; k <= K; k++) printf("%d %d %llu\n", b, k, cnt[k]);
  return 0;
}
