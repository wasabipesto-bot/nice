/* PR 110 referee B: separation event on every n in I_b, truth vs "same boundary, uniform interior" model.
   Usage: sep b
   For each n in I_b (len(n^2)+len(n^3) = b), ordinary base-b digits.
   Middle = cube positions L..2L-1; exterior = all other positions of both words.
   Averaged over all L-subsets M of labels (uniformly):
     truth(n) = Pr_M[Mid(n) subset M, Ext(n) cap M empty] = C(b-|Ext u Mid|, L-|Mid|)/C(b,L)  (if disjoint)
     model_k(n) = Pr_M[Kept_k(n) cap M empty] * (L/b)^L * ((b-L)/b)^{#exterior positions not kept}
   where Kept_k = the low k digits and top k digits of each word (all exterior), k = 0,1,2,3.
   model_0 is the independent-letter model. Accumulated per residue class r = n mod (b-1). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int B, L;
static long double binom[70][70];
static int digs(u128 v, int *d) { int n = 0; while (v) { d[n++] = (int)(v % (u128)B); v /= (u128)B; } return n; }
static int digs64(uint64_t v, int *d) { int n = 0; while (v) { d[n++] = (int)(v % (uint64_t)B); v /= (uint64_t)B; } return n; }
static int pc(uint64_t x) { return __builtin_popcountll(x); }
#define KMAX 4
int main(int argc, char **argv) {
  B = atoi(argv[1]); L = (B + 3) / 5; int Q = B - 1;
  for (int i = 0; i < 70; i++) { binom[i][0] = 1; for (int j = 1; j <= i; j++) binom[i][j] = binom[i-1][j-1] + (j <= i-1 ? binom[i-1][j] : 0); }
  u128 lo = 1, hi; for (int i = 0; i < L - 1; i++) lo *= B; hi = lo * B;
  long double *tr = calloc(Q, sizeof(long double)), *md[KMAX]; for (int k = 0; k < KMAX; k++) md[k] = calloc(Q, sizeof(long double));
  long long *cnt = calloc(Q, sizeof(long long));
  long double pL = 1; for (int i = 0; i < L; i++) pL *= (long double)L / B;
  long double qx[80]; qx[0] = 1; for (int i = 1; i < 80; i++) qx[i] = qx[i-1] * (long double)(B - L) / B;
  long double CbL = binom[B][L];
  int d2[80], d3[80];
  long long nI = 0, nsep = 0;
  /* small-b powers fit: n < b^L <= 32^7 = 2^35, n^3 < 2^105 */
  u128 pw[80]; pw[0] = 1; for (int i = 1; i < 80; i++) pw[i] = pw[i-1] * B; /* overflow beyond need is harmless: only small i used */
  /* len(n^2)+len(n^3) is nondecreasing in n: I_b is an interval [a1, a2) */
  #define LS(n) ({ u128 _s=(n)*(n), _c=_s*(n); int _a=0,_b=0; while(pw[_a]<=_s)_a++; while(pw[_b]<=_c)_b++; _a+_b; })
  u128 a1, a2, x, y;
  x = lo; y = hi; while (x < y) { u128 m = x + (y - x) / 2; if (LS(m) >= B) y = m; else x = m + 1; } a1 = x;
  x = lo; y = hi; while (x < y) { u128 m = x + (y - x) / 2; if (LS(m) >= B + 1) y = m; else x = m + 1; } a2 = x;
  fprintf(stderr, "I_b = [%llu, %llu)\n", (unsigned long long)a1, (unsigned long long)a2);
  for (u128 n = a1; n < a2; n++) {
    u128 s = n * n, c = s * n;
    int w2 = 0, w3 = 0;
    /* lengths */
    while (w2 < 79 && pw[w2] <= s) w2++;
    while (w3 < 79 && pw[w3] <= c) w3++;
    if (w2 + w3 != B) {
      /* skip ahead: lengths are monotone in n; nothing clever, just continue */
      continue;
    }
    nI++;
    digs(s, d2); digs(c, d3);
    uint64_t ext = 0, mid = 0; int next = 0;
    for (int i = 0; i < w2; i++) ext |= 1ULL << d2[i];
    for (int i = 0; i < w3; i++) { if (i >= L && i < 2 * L) mid |= 1ULL << d3[i]; else ext |= 1ULL << d3[i]; }
    next = w2 + w3 - L;
    int r = (int)(n % (u128)Q);
    cnt[r]++;
    if (!(ext & mid)) { int u = pc(ext | mid), m = pc(mid); tr[r] += binom[B - u][L - m] / CbL; nsep++; }
    for (int k = 0; k < KMAX; k++) {
      uint64_t kept = 0; int nk = 0;
      for (int i = 0; i < k && i < w2; i++) { kept |= 1ULL << d2[i]; kept |= 1ULL << d2[w2 - 1 - i]; }
      for (int i = 0; i < k && i < w3; i++) { kept |= 1ULL << d3[i]; kept |= 1ULL << d3[w3 - 1 - i]; }
      nk = 4 * k; /* positions kept (all exterior: k <= L and w3 - k >= 2L checked below) */
      if (k > L || w3 - k < 2 * L) { md[k][r] = -1e300L; continue; }
      md[k][r] += binom[B - pc(kept)][L] / CbL * pL * qx[next - nk];
    }
  }
  printf("b=%d L=%d Q=%d |I_b|=%lld n_with_Mid_cap_Ext_empty=%lld\n", B, L, Q, nI, nsep);
  long double T = 0, Mk[KMAX] = {0};
  for (int r = 0; r < Q; r++) { T += tr[r]; for (int k = 0; k < KMAX; k++) Mk[k] += md[k][r]; }
  printf("ALL: truth=%.6Le", T);
  for (int k = 0; k < KMAX; k++) printf("  model%d=%.6Le ratio%d=%.4Lf", k, Mk[k], k, T / Mk[k]);
  printf("\n");
  for (int r = 0; r < Q; r++) {
    if (!cnt[r]) continue;
    printf("r=%2d cnt=%lld truth=%.5Le", r, cnt[r], tr[r]);
    for (int k = 0; k < KMAX; k++) printf(" R%d=%.4Lf", k, tr[r] / md[k][r]);
    printf("\n");
  }
  return 0;
}
