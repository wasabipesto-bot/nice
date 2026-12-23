/* Depth-first search for a tail-nice residue mod b^K, K=(b-1)/2, b prime:
   r mod b^K such that the K low base-b digits of r^2 and of r^3 (2K digits) are all distinct.
   Usage: tsearch b_lo b_hi seed nodelimit [nmod cls]  (only every nmod-th prime of the range, class cls)
   Output per prime: "W b nodes seconds d0,d1,...,d_{K-1}" (digits of r, little-endian) or
   "F b nodes seconds" on giving up (node limit) or exhausting the tree ("X"). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static int b, K;
static int *rd;            /* digits of r */
static int *sq, *cu;       /* [depth][K] digit arrays of r^2, r^3 mod b^K */
static unsigned char *used;
static long long nodes, limit;
static unsigned long long rng;
static int r0;
static long long sq0, cu0;  /* 2*r0 mod b, 3*r0^2 mod b */

static unsigned long long xr(void){ rng ^= rng<<13; rng ^= rng>>7; rng ^= rng<<17; return rng; }

/* add s * (digit array src[0..n-1]) shifted by sh into dst (mod b^K) */
static void addmul(int *dst, const int *src, int n, long long s, int sh){
  long long c = 0; int i;
  for (i = 0; i + sh < K; i++){
    long long v = dst[i+sh] + c + (i < n ? s * src[i] : 0);
    dst[i+sh] = (int)(v % b); c = v / b;
    if (i >= n && c == 0) break;
  }
}
static void addsmall(int *dst, long long s, int sh){
  long long c = s; int i;
  for (i = sh; i < K && c; i++){ long long v = dst[i] + c; dst[i] = (int)(v % b); c = v / b; }
}

static int cnt_adm(const int *S, const int *C, int j){
  if (j >= K) return 1;
  int A = S[j], Cc = C[j], n = 0;
  for (int t = 0; t < b; t++){ int x = (int)((A + sq0*t) % b), y = (int)((Cc + cu0*t) % b); if (x != y && !used[x] && !used[y]) n++; }
  return n;
}
static int *scratchS, *scratchC;
static int dfs(int j){
  if (j == K) return 1;
  if (++nodes > limit) return -1;
  int *S = sq + (long)j*K, *C = cu + (long)j*K;
  int A = S[j], Cc = C[j];
  int ts[4096], sc[4096], n = 0;
  int off = (int)(xr() % b);
  for (int u = 0; u < b; u++){
    int t = (u + off) % b;
    int x = (int)((A + sq0 * t) % b), y = (int)((Cc + cu0 * t) % b);
    if (x == y || used[x] || used[y]) continue;
    int *S2 = scratchS, *C2 = scratchC;
    memcpy(S2, S, K*sizeof(int)); memcpy(C2, C, K*sizeof(int));
    if (t){ addmul(S2, rd, j, 2LL*t, j); if (2*j < K) addsmall(S2, (long long)t*t, 2*j);
      addmul(C2, S, K, 3LL*t, j); if (2*j < K) addmul(C2, rd, j, 3LL*t*t, 2*j); if (3*j < K) addsmall(C2, (long long)t*t*t, 3*j); }
    used[x] = used[y] = 1; sc[n] = cnt_adm(S2, C2, j+1); used[x] = used[y] = 0;
    if (sc[n] == 0) continue;
    ts[n++] = t;
  }
  for (int i = 1; i < n; i++){ int a = ts[i], c = sc[i], k = i; while (k > 0 && sc[k-1] < c){ ts[k] = ts[k-1]; sc[k] = sc[k-1]; k--; } ts[k] = a; sc[k] = c; }
  for (int i = 0; i < n; i++){
    int t = ts[i];
    int x = (int)((A + sq0 * t) % b), y = (int)((Cc + cu0 * t) % b);
    int *S2 = sq + (long)(j+1)*K, *C2 = cu + (long)(j+1)*K;
    memcpy(S2, S, K*sizeof(int)); memcpy(C2, C, K*sizeof(int));
    if (t){ addmul(S2, rd, j, 2LL*t, j); if (2*j < K) addsmall(S2, (long long)t*t, 2*j);
      addmul(C2, S, K, 3LL*t, j); if (2*j < K) addmul(C2, rd, j, 3LL*t*t, 2*j); if (3*j < K) addsmall(C2, (long long)t*t*t, 3*j); }
    rd[j] = t; used[x] = used[y] = 1;
    int res = dfs(j+1);
    if (res) return res;
    used[x] = used[y] = 0;
  }
  return 0;
}

static int isprime(int n){ if (n < 2) return 0; for (int d = 2; d*d <= n; d++) if (n % d == 0) return 0; return 1; }

int main(int argc, char **argv){
  int lo = atoi(argv[1]), hi = atoi(argv[2]);
  unsigned long long seed = strtoull(argv[3], 0, 10);
  limit = atoll(argv[4]);
  int nmod = argc > 6 ? atoi(argv[5]) : 1, cls = argc > 6 ? atoi(argv[6]) : 0, pidx = 0;
  for (b = lo; b <= hi; b++){
    if (!isprime(b) || b < 5) continue;
    if ((pidx++) % nmod != cls) continue;
    K = (b-1)/2;
    rd = calloc(K, sizeof(int)); sq = calloc((long)(K+1)*K, sizeof(int)); cu = calloc((long)(K+1)*K, sizeof(int));
    used = calloc(b, 1); scratchS = calloc(K, sizeof(int)); scratchC = calloc(K, sizeof(int));
    rng = seed * 0x9E3779B97F4A7C15ULL + b; if (!rng) rng = 1;
    nodes = 0; clock_t c0 = clock(); int res = 0;
    int start = (int)(xr() % (b-1));
    for (int v = 0; v < b-1 && res == 0; v++){
      r0 = 1 + (start + v) % (b-1);
      int x = (int)((long long)r0*r0 % b), y = (int)((long long)r0*r0 % b * r0 % b);
      if (x == y) continue;
      sq0 = 2LL*r0 % b; cu0 = 3LL*r0 % b * r0 % b;
      memset(used, 0, b); used[x] = used[y] = 1;
      memset(sq, 0, (long)(K+1)*K*sizeof(int)); memset(cu, 0, (long)(K+1)*K*sizeof(int));
      rd[0] = r0;
      addsmall(sq + K, (long long)r0*r0, 0); addsmall(cu + K, (long long)r0*r0*r0, 0);
      res = dfs(1);
    }
    double sec = (double)(clock()-c0)/CLOCKS_PER_SEC;
    if (res == 1){
      printf("W %d %lld %.2f ", b, nodes, sec);
      for (int i = 0; i < K; i++) printf(i ? ",%d" : "%d", rd[i]);
      printf("\n");
    } else printf("%s %d %lld %.2f\n", res < 0 ? "F" : "X", b, nodes, sec);
    fflush(stdout);
    free(rd); free(sq); free(cu); free(used);
  }
  return 0;
}
