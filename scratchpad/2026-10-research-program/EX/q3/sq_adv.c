/* sq_adv.c -- adversarial test of "Lemma Q for squares" at small bases (line EX, assignment Q3).
 *
 * Objective: V = | mean_{n in [b^(L-1), b^L)} prod_{j<2L} g_j(d_j(n^2)) |
 *   g_j(d) = e(c d^2 / b)            for j in S (flat positions, fixed)
 *   g_j    = free unimodular factor  for j in the free set (mode)
 *   g_j    = 1                       otherwise.
 * Free factors are optimised by alternating maximisation (exact coordinate ascent: given the others,
 * the optimal g_j(d) is the conjugate phase of the conditional sum A_j(d); the value becomes sum_d |A_j(d)|).
 * mode: 0 none, 1 all non-S positions, 2 top only (positions >= L+1), 3 bottom only (positions <= L),
 *       4 both sides but a neutral band (free at positions < L/2 and >= L+1+L/2) [not used by default].
 * data: 0 the true digits of n^2; 1 noise control (i.i.d. uniform digits, same shape).
 * Output: best V over restarts; also the brute-force recomputation of the final value (validation).
 *
 * usage: sq_adv b L data mode restarts seed s1 [s2 ...]   (S positions as absolute digit positions of n^2; c = 1)
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <stdint.h>
#include <string.h>

static uint64_t rs;
static uint64_t rnd(void){ rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return rs; }
static double urand(void){ return (rnd() >> 11) * (1.0/9007199254740992.0); }

int main(int argc, char **argv){
  if(argc < 8){ fprintf(stderr,"usage\n"); return 1; }
  int b = atoi(argv[1]), L = atoi(argv[2]), data = atoi(argv[3]), mode = atoi(argv[4]);
  int restarts = atoi(argv[5]); rs = strtoull(argv[6],0,10) * 2654435761ULL + 12345;
  int ns = argc - 7; int S[64]; for(int i=0;i<ns;i++) S[i] = atoi(argv[7+i]);
  int D = 2*L;
  long long lo = 1, hi; for(int i=0;i<L-1;i++) lo *= b; hi = lo*b;
  long long N = hi - lo;
  uint8_t *dg = malloc((size_t)N*D);
  for(long long n=lo;n<hi;n++){
    unsigned __int128 sq = (unsigned __int128)n*n;
    for(int j=0;j<D;j++){
      int d = (int)(sq % b); sq /= b;
      if(data==1) d = (int)(rnd() % b);
      dg[(size_t)(n-lo)*D + j] = (uint8_t)d;
    }
  }
  int isS[128]={0}, isFree[128]={0};
  for(int i=0;i<ns;i++) isS[S[i]] = 1;
  for(int j=0;j<D;j++){ if(isS[j]) continue;
    if(mode==1) isFree[j]=1;
    if(mode==2 && j>=L+1) isFree[j]=1;
    if(mode==3 && j<=L) isFree[j]=1;
    if(mode==4 && (j < L/2 || j >= L+1+L/2)) isFree[j]=1; }
  double complex g[128][256];
  double complex *pr = malloc(sizeof(double complex)*N);
  double best = 0; double bestcheck = 0;
  for(int rr=0; rr<restarts; rr++){
    for(int j=0;j<D;j++) for(int d=0;d<b;d++){
      if(isS[j]) g[j][d] = cexp(2*M_PI*I*fmod((double)d*d, b)/b);
      else if(isFree[j]) g[j][d] = (rr==0)? 1 : cexp(2*M_PI*I*urand()); /* restart 0 starts from the trivial point */
      else g[j][d] = 1; }
    for(long long n=0;n<N;n++){ double complex p=1; for(int j=0;j<D;j++) p *= g[j][dg[(size_t)n*D+j]]; pr[n]=p; }
    double val = 0, prev = -1;
    for(int sweep=0; sweep<300; sweep++){
      for(int j=0;j<D;j++){ if(!isFree[j]) continue;
        double complex A[256]; for(int d=0;d<b;d++) A[d]=0;
        for(long long n=0;n<N;n++){ int d = dg[(size_t)n*D+j]; A[d] += pr[n]*conj(g[j][d]); }
        double complex ng[256]; val = 0;
        for(int d=0;d<b;d++){ double a = cabs(A[d]); val += a; ng[d] = (a>0)? conj(A[d])/a : g[j][d]; }
        double complex ratio[256]; for(int d=0;d<b;d++){ ratio[d] = ng[d]*conj(g[j][d]); g[j][d]=ng[d]; }
        for(long long n=0;n<N;n++) pr[n] *= ratio[dg[(size_t)n*D+j]];
      }
      if(val <= prev*(1+1e-10)) break; prev = val;
    }
    /* brute-force recomputation from the factors (validation of the incremental bookkeeping) */
    double complex tot = 0;
    for(long long n=0;n<N;n++){ double complex p=1; for(int j=0;j<D;j++) p *= g[j][dg[(size_t)n*D+j]]; tot += p; }
    double v = cabs(tot)/N;
    if(v > best){ best = v; bestcheck = val/N; }
  }
  printf("b=%d L=%d data=%s mode=%d |S|=%d N=%lld best=%.6f incr=%.6f model=%.6f\n", b, L, data?"noise":"squares", mode, ns, N, best, bestcheck, pow(b,-0.5*ns));
  return 0;
}
