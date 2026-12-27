/* Referee B, PR 188, section 3 refinement: in a cell of V consecutive integers, with f(z)=a z^2+be z+ga,
   S = {z: ||f(z)|| < eps}, R = sqrt(2 eps/a), hypotheses eps<1/2, V*eps<=1, eps*R<=1/24:
   claim  |S| - (max points of S in two closed intervals of length R) <= 2 + 2^(2/3) V a^(1/3) + 18 V eps.
   usage: refine seed trials mode   (mode 0 random, 1 rational-slope adversarial, 2 hill-climb)
   Mutants: one interval only; budget 2^(2/3)Va^(1/3)+8V eps (no slope term); intervals of length R/4. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef long double LD;
static unsigned long long rs; static double U(){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return (rs>>11)*(1.0/9007199254740992.0); }
static long *S; static long *cov;
typedef struct { long nS; long c2, c1, c2q; double budget, budget8; } Res;
static long cover2(long nS, LD R, long *c1out){ /* best two closed intervals of length R */
  long j=0; for(long i=0;i<nS;i++){ while(j<nS && S[j]-S[i] <= R) j++; cov[i]=j-i; }
  long best1=0; for(long i=0;i<nS;i++) if(cov[i]>best1) best1=cov[i]; *c1out=best1;
  /* suffix max */
  long *suf=malloc(sizeof(long)*(nS+1)); suf[nS]=0; for(long i=nS-1;i>=0;i--) suf[i]= cov[i]>suf[i+1]?cov[i]:suf[i+1];
  long best=0; j=0; for(long i=0;i<nS;i++){ while(j<nS && S[j]-S[i] <= R) j++; long v=cov[i]+suf[j]; if(v>best) best=v; }
  free(suf); return best; }
static Res eval(LD a, LD be, LD ga, LD eps, long V){ Res r; long n=0;
  for(long z=0; z<V; z++){ LD f=a*(LD)z*(LD)z + be*(LD)z + ga; LD fr=f-floorl(f); LD d= fr<0.5L?fr:1.0L-fr; if(d<eps) S[n++]=z; }
  r.nS=n; LD R=sqrtl(2*eps/a); long c1; r.c2=cover2(n,R,&c1); r.c1=c1; long dummy; r.c2q=cover2(n,R/4,&dummy);
  r.budget=2+cbrt(4.0)*V*cbrt((double)a)+18.0*V*(double)eps; r.budget8=2+cbrt(4.0)*V*cbrt((double)a)+8.0*V*(double)eps; return r; }
int main(int argc,char**argv){
  rs=88172645463325252ULL ^ (unsigned long long)atol(argv[1]); long trials=atol(argv[2]); int mode=atoi(argv[3]);
  S=malloc(sizeof(long)*2000001); cov=malloc(sizeof(long)*2000001);
  double worst=-1e9, worstm1=-1e9, worstm2=-1e9, worstm3=-1e9; long fail=0,f1=0,f2=0,f3=0; long multi=0;
  for(long t=0;t<trials;t++){
    LD a=powl(10,-7+5*U()); LD epsmax=cbrtl(a/2)*powl(1.0L/24,2.0L/3); if(epsmax>0.49L) epsmax=0.49L;
    LD eps=epsmax*powl(10,-2*U()); if(eps<1e-6L) eps=1e-6L;
    long V=(long)floorl(1/eps); if(V>2000000) V=2000000; if(mode>0 && U()<0.5) V=(long)(V*(0.2+0.8*U()));
    if(V<3) V=3; LD be=U(), ga=U();
    if(mode>=1){ /* slope passes p/v at a chosen point; parabola tangent-ish to the lattice line */
      int v=1+(int)(U()*6); int p=(int)(U()*v); long z1=(long)(U()*V); be=(LD)p/v-2*a*z1; ga=-(a*z1*z1+be*z1) + (LD)(int)(U()*v)/v + (U()-0.5)*eps; }
    if(mode==3){ /* two consecutive reciprocal slopes 1/(q+1), 1/q at V/4 and 3V/4; eps at its cap */
      int q=2+(int)(U()*40); V=100+(long)(U()*200000); a=1.0L/(2.0L*q*(q+1)*(V/2.0L));
      LD em=cbrtl(a/2)*powl(1.0L/24,2.0L/3); eps= em < 1.0L/V ? em : 1.0L/V; if(eps>0.49L) eps=0.49L;
      be=1.0L/(q+1)-2*a*(V/4.0L); ga=U(); }
    if(eps*sqrtl(2*eps/a) > 1.0L/24 || V*eps>1.0L) continue;
    Res r=eval(a,be,ga,eps,V);
    if(mode>=2){ /* hill-climb on be, ga to maximise excess */
      for(int it=0; it<60; it++){ LD be2=(mode==3)?be:be+(U()-0.5)*a*V*0.1, ga2=ga+(U()-0.5)*eps*2; Res r2=eval(a,be2,ga2,eps,V);
        if((r2.nS-r2.c2)-r2.budget > (r.nS-r.c2)-r.budget){ r=r2; be=be2; ga=ga2; } } }
    double ex=(r.nS-r.c2)-r.budget; if(ex>worst) worst=ex; if(ex>1e-9){ fail++; if(fail<=5) printf("FAIL a=%Lg eps=%Lg V=%ld be=%.17Lg ga=%.17Lg |S|=%ld cover2=%ld budget=%.3f\n",a,eps,V,be,ga,r.nS,r.c2,r.budget); }
    double e1=(r.nS-r.c1)-r.budget; if(e1>worstm1) worstm1=e1; if(e1>1e-9) f1++;
    double e2=(r.nS-r.c2)-r.budget8; if(e2>worstm2) worstm2=e2; if(e2>1e-9) f2++;
    double e3=(r.nS-r.c2q)-r.budget; if(e3>worstm3) worstm3=e3; if(e3>1e-9) f3++;
    if(r.nS-r.c1>0) multi++;
  }
  printf("seed=%s trials=%ld mode=%d claim_fail=%ld max_excess=%.3f | mutants: one-interval fail=%ld (max %.3f), no-slope-term fail=%ld (max %.3f), length R/4 fail=%ld (max %.3f) | cells with points outside one interval=%ld\n",
    argv[1],trials,mode,fail,worst,f1,worstm1,f2,worstm2,f3,worstm3,multi);
  return 0; }
