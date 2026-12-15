/* Referee C: k = 31 count |S0 u C0| and pre-carry repeats, direct formulas of Lemma 2.3 per r (no recurrences). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef __int128 i128;
static int64_t P;
static int64_t md(i128 x){ i128 m = x % P; if (m < 0) m += P; return (int64_t)m; }
static uint64_t *bm, *by;
static void setb(uint64_t *a, uint64_t v){ a[v>>6] |= 1ULL<<(v&63); }
static int testset(uint64_t *a, uint64_t v){ int t = (a[v>>6]>>(v&63))&1; a[v>>6] |= 1ULL<<(v&63); return t; }
int main(int argc, char **argv){
  if (argc < 8) return 1;
  P = atoll(argv[1]); int64_t E = atoll(argv[2]), h = atoll(argv[3]), d = atoll(argv[4]), M = atoll(argv[5]),
     J = atoll(argv[6]), T = atoll(argv[7]);
  size_t words = ((size_t)P + 64) / 64 + 1;
  bm = calloc(words, 8); by = calloc(words, 8);
  if (!bm || !by) { fprintf(stderr, "alloc\n"); return 1; }
  int64_t s0 = 0;
  for (int64_t r = 0; r <= E-8; r++){ setb(bm, 2*h+r); setb(bm, 2*d+E-r); s0 += 2; }
  i128 N = -3*(i128)J + 3*(i128)T + 3*(i128)h*E + (i128)E*(E-1)/2 + 6*(i128)h*d;
  int64_t rep = 0;
  for (int64_t r = 0; r < E-11; r++){
    int64_t y1 = md(3*(i128)J + 3*(i128)h*h + 3*(i128)h*r + (i128)r*(r-1)/2), z1 = 3*h + r;
    int64_t y2 = md(N - 1 + (i128)M*r - (i128)r*(r-1)), z2 = P + M - 2*r;
    int64_t s = r - E;
    int64_t y3 = md(3*(i128)d*d - 3*(i128)T - 3*(i128)d*s + (i128)s*(s-1)/2 - 1), z3 = P - E - 3*d + r;
    rep += testset(by, y1); rep += testset(by, y2); rep += testset(by, y3);
    setb(bm, y1 + (y1+z1 >= P)); setb(bm, y2 + (y2+z2 >= P)); setb(bm, y3 + (y3+z3 >= P));
  }
  uint64_t cnt = 0; for (size_t i = 0; i < words; i++) cnt += __builtin_popcountll(bm[i]);
  printf("p %lld E %lld |S0 entries| %lld clean count %llu  3b/4 %lld  ok %d  repeats %lld\n",
    (long long)P, (long long)E, (long long)s0, (unsigned long long)cnt, (long long)(3*((P+1)/4)), cnt*4 >= 3*(uint64_t)(P+1), (long long)rep);
  return 0;
}
