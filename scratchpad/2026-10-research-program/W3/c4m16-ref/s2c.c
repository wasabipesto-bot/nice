/* Theorem S2' at every column pair: largest joint window class against the bound.
   Window w(x,y) = floor(n^3/(p B^2)) mod B, n = xB + y, x in [B, pB), y in [0,B). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128;
static long gcdl(long a,long b){while(b){long t=a%b;a=b;b=t;}return a;}
int main(int argc,char**argv){
  long p=atol(argv[1]); int s=atoi(argv[2]);
  long B=1; for(int i=0;i<s;i++) B*=p;
  long N=(p-1)*B; u128 D=(u128)p*B*B;
  unsigned short *W=malloc(sizeof(unsigned short)*(size_t)B*N);
  for(long y=0;y<B;y++) for(long i=0;i<N;i++){ u128 n=(u128)(B+i)*B+y; u128 c=n*n*n; W[(size_t)y*N+i]=(unsigned short)((c/D)%B); }
  double gam = (p==2)?1+sqrt(2.0):1+1/sqrt((double)p);
  double g = (p==2)?2:1;
  double Cb = 24.36*sqrt(g)*p/(p-1.0);
  double sq=sqrt((double)p*B);
  long *ord=malloc(sizeof(long)*N), *start=malloc(sizeof(long)*(B+1)), *cnt=calloc(B,sizeof(long)), *pos=malloc(sizeof(long)*(B+1));
  long *touched=malloc(sizeof(long)*N);
  long pairs=0,fail=0,failA0=0,failB0=0,failMA=0,failMB=0, maxcls=0, maxcls_d=0;
  double maxr=0,maxra=0,maxrb=0; long argr_d=0, argr_c=0;
  for(long y=0;y<B;y++){
    unsigned short *Wy=W+(size_t)y*N;
    memset(start,0,sizeof(long)*(B+1));
    for(long i=0;i<N;i++) start[Wy[i]+1]++;
    for(long v=0;v<B;v++) start[v+1]+=start[v];
    memcpy(pos,start,sizeof(long)*(B+1));
    for(long i=0;i<N;i++) ord[pos[Wy[i]]++]=i;
    for(long y2=y+1;y2<B;y2++){
      unsigned short *W2=W+(size_t)y2*N; long best=0;
      for(long v=0;v<B;v++){ long a=start[v],b=start[v+1]; if(b-a<=best) continue; long nt=0;
        for(long j=a;j<b;j++){ long w2=W2[ord[j]]; if(cnt[w2]==0) touched[nt++]=w2; long c=++cnt[w2]; if(c>best) best=c; }
        for(long t=0;t<nt;t++) cnt[touched[t]]=0; }
      long d=y2-y; long q=p*B/gcdl(3*d,p*B);
      double main_=gam*N/sqrt((double)q);
      double bound=3.085*main_+Cb*sq+6.169*p;
      pairs++;
      if(best>bound) fail++;
      if(best>Cb*sq+6.169*p) failA0++;          /* C_a = 0 */
      if(best>3.085*main_+6.169*p) failB0++;     /* C_b = 0 */
      if(best>main_/2) failMA++;                 /* main term alone, gamma N/(2 sqrt q) */
      if(best>sq/2) failMB++;                    /* second term alone, sqrt(pB)/2 */
      double r=best/bound; if(r>maxr){maxr=r;argr_d=d;argr_c=best;}
      if(best/main_>maxra) maxra=best/main_;
      if(best/sq>maxrb) maxrb=best/sq;
      if(best>maxcls){maxcls=best;maxcls_d=d;}
    }
  }
  printf("set (%ld,%d) B=%ld N=%ld pairs=%ld fail=%ld maxratio=%.5f (delta=%ld class=%ld) maxclass=%ld (delta=%ld)\n",p,s,B,N,pairs,fail,maxr,argr_d,argr_c,maxcls,maxcls_d);
  printf("  needed alone: class*sqrt(q)/(gamma N) max=%.4f ; class/sqrt(pB) max=%.4f\n",maxra,maxrb);
  printf("  mutants: Ca=0 fails %ld ; Cb=0 fails %ld ; gammaN/(2sqrt q) alone fails %ld ; sqrt(pB)/2 alone fails %ld\n",failA0,failB0,failMA,failMB);
  return 0;
}
