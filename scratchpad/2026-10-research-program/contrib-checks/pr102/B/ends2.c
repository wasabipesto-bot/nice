/* Referee B, PR 102: exact ends J(x), K(x) from the definitions of [C12] (XII15 §1),
   by long division (high) and b-adic division (low), 128-bit integers.
   input lines: m x [tag...]; output: m x J K L tag...
   J: largest v <= L-1 with the low v digits of x^2/m^2 and -x^3/m^3 (b-adic) 2v distinct values.
   K: largest u <= L-1 with square digits z2+1..u-3 and cube digits z3+1..u-4 of (x/m)^2,(x/m)^3 distinct;
      K >= 7 by convention. L = ceil(b/5), b = m+1. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 i128;
typedef unsigned __int128 u128;
static uint64_t *bits; static uint64_t *touched; static size_t nt;
static int testset(uint64_t v){ uint64_t w=v>>6, msk=1ULL<<(v&63); if(bits[w]&msk) return 1; if(!bits[w]) touched[nt++]=w; bits[w]|=msk; return 0; }
static void clearall(void){ for(size_t i=0;i<nt;i++) bits[touched[i]]=0; nt=0; }


static inline u128 udivq(u128 n, u128 dv){ /* floor(n/dv), q < 2^62 */
  double qd=(double)n/(double)dv; u128 q=(u128)(qd<0?0:qd);
  while(q*dv>n) q--; while((q+1)*dv<=n) q++; return q; }
static inline i128 sfloordiv(i128 n, int64_t dv){ /* floor(n/dv), dv>0 */
  i128 q=(i128)((double)n/(double)dv); i128 r=n-q*dv;
  for(int it=0; it<4 && (r>((i128)1<<62) || r< -((i128)1<<62)); it++){ q+=(i128)((double)r/(double)dv); r=n-q*dv; }
  int64_t r64=(int64_t)r; int64_t c=r64/dv; q+=c; r64-=c*dv; if(r64<0){ q-=1; r64+=dv; }
  if(n-q*dv!=(i128)r64 || r64<0 || r64>=dv){ fprintf(stderr,"div fail\n"); exit(2);} return q; }
static inline i128 sdiv_exact(i128 n, int64_t dv){ i128 q=sfloordiv(n,dv); if(n-q*dv!=0){fprintf(stderr,"sdiv fail\n");exit(2);} return q; }
static inline int64_t smod(i128 n, int64_t dv){ return (int64_t)(n-sfloordiv(n,dv)*dv); }
static int64_t endJ(int64_t m, int64_t x, int64_t cap){
  i128 b=m+1, m2=(i128)m*m, m3=m2*m;
  i128 ps=(i128)x*x, pc=-(i128)x*x*x;  /* x^2/m^2 = ps/m2 ; -x^3/m^3 = pc/m3 */
  int64_t v=0;
  while(v<cap){
    i128 ds=smod(ps,(int64_t)b);           /* m^2 = 1 mod b */
    ps=sdiv_exact(ps-ds*m2,(int64_t)b);
    i128 dc=smod(-pc,(int64_t)b);        /* m^3 = -1 mod b */
    pc=sdiv_exact(pc-dc*m3,(int64_t)b);
    if(ds==dc) break;
    if(testset((uint64_t)ds)) break;
    if(testset((uint64_t)dc)) break;
    v++;
  }
  clearall(); return v;
}
static int64_t endK(int64_t m, int64_t x, int64_t cap){
  u128 b=m+1, m2=(u128)m*m, m3=m2*m;
  u128 rs=(u128)x*x, rc=(u128)x*x*x;
  /* precompute leading zeros */
  int z2=0,z3=0;
  { u128 r=rs; for(int i=0;i<8;i++){ u128 dd=(b*r)/m2; r=(b*r)%m2; if(dd==0) z2++; else break; } }
  { u128 r=rc; for(int i=0;i<8;i++){ u128 dd=(b*r)/m3; r=(b*r)%m3; if(dd==0) z3++; else break; } }
  /* digits index j>=1 */
  int64_t js=0, jc=0; /* last generated index */
  int64_t u, K=0;
  for(u=1; u<=cap; u++){
    int bad=0;
    /* square digit u-3 */
    int64_t is=u-3, ic=u-4;
    uint64_t dsq=0, dcu=0; int hs=0, hc=0;
    if(is>=1){ u128 nn=b*rs; u128 dd=udivq(nn,m2); rs=nn-dd*m2; js++; if(is>=z2+1){ dsq=(uint64_t)dd; hs=1; } }
    if(ic>=1){ u128 nn=b*rc; u128 dd=udivq(nn,m3); rc=nn-dd*m3; jc++; if(ic>=z3+1){ dcu=(uint64_t)dd; hc=1; } }
    if(hs && hc && dsq==dcu) bad=1;
    if(!bad && hs && testset(dsq)) bad=1;
    if(!bad && hc && testset(dcu)) bad=1;
    if(bad) break;
    K=u;
  }
  clearall();
  if(K<7) K=7; if(K>cap) K=cap; return K;
}
int main(int argc,char**argv){
  int64_t maxb = argc>1? atoll(argv[1]) : 1000000001LL;
  size_t nw=(size_t)(maxb/64+2);
  bits=calloc(nw,8); touched=malloc(nw*8);
  if(!bits||!touched){fprintf(stderr,"alloc\n");return 1;}
  char line[512];
  while(fgets(line,sizeof line,stdin)){
    long long m,x; int off=0;
    if(sscanf(line,"%lld %lld%n",&m,&x,&off)<2) continue;
    if(m+1>maxb){fprintf(stderr,"m too big\n");return 1;}
    char *rest=line+off; size_t n=strlen(rest); while(n&&(rest[n-1]=='\n'||rest[n-1]=='\r')) rest[--n]=0;
    int64_t b=m+1, L=(b+4)/5, cap=L-1;
    int64_t J=endJ(m,x,cap), K=endK(m,x,cap);
    printf("%lld %lld %lld %lld %lld%s\n",m,x,(long long)J,(long long)K,(long long)L,rest);
    fflush(stdout);
  }
  return 0;
}
