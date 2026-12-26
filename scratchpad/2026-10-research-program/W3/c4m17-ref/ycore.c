/* For every pair of prefixes x < x', Y = the columns where the two windows agree (the column set of the closed
   rectangle through x, x'). For |Y| >= 2: uncapped least valuations m_p, Gall = prod p^m_p, Gmin = min over pairs of
   gcd_b(d) (the graph-lemma core: Gmin == Gall); capped: min over pairs of gcd(3d, bB) against prod p^min(m_p+[p=3], v_p(bB));
   pairs where a cap binds. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
static long gcdl(long a,long b){while(b){long t=a%b;a=b;b=t;}return a;}
long b,B,N; long pr[8]; int np=0, vb[8];
static int vp(long d,long p){int v=0; while(d%p==0){d/=p;v++;} return v;}
static long pw(long p,int e){long r=1; while(e-->0) r*=p; return r;}
int main(int argc,char**argv){
  b=atol(argv[1]); int s=atoi(argv[2]); B=1; for(int i=0;i<s;i++) B*=b; N=(b-1)*B;
  { long t=b; for(long p=2;p<=t;p++) if(t%p==0){ pr[np++]=p; while(t%p==0) t/=p; } }
  for(int i=0;i<np;i++) vb[i]=vp(b*B,pr[i]);
  int th3=(b%3==0);
  unsigned short *W=malloc(sizeof(unsigned short)*(size_t)N*B); u128 D=(u128)b*B*B;
  for(long i=0;i<N;i++) for(long y=0;y<B;y++){ u128 n=(u128)(B+i)*B+y; W[(size_t)i*B+y]=(unsigned short)(((n*n*n)/D)%B); }
  long *Y=malloc(sizeof(long)*B);
  long npairs=0, ny=0, coreFail=0, capFail=0, ycap=0, colpairs=0, colcap=0, skipped=0, maxY=0;
  for(long i=0;i<N;i++) for(long j=i+1;j<N;j++){
    unsigned short *a=W+(size_t)i*B, *c=W+(size_t)j*B; int k=0;
    for(long y=0;y<B;y++) if(a[y]==c[y]) Y[k++]=y;
    npairs++; if(k<2) continue; if(k>3000){skipped++; continue;} ny++; if(k>maxY) maxY=k;
    int m[8]; for(int t=0;t<np;t++) m[t]=1000;
    long gmin=-1, tmin=-1; int ycp=0;
    for(int u=0;u<k;u++) for(int v=u+1;v<k;v++){ long d=Y[v]-Y[u]; long gb=1; int cb=0;
      for(int t=0;t<np;t++){ int e=vp(d,pr[t]); if(e<m[t]) m[t]=e; gb*=pw(pr[t],e); if(e+(pr[t]==3)>vb[t]) cb=1; }
      long gt=gcdl(3*d,b*B); if(gmin<0||gb<gmin) gmin=gb; if(tmin<0||gt<tmin) tmin=gt; colpairs++; if(cb){colcap++;ycp=1;} }
    long gall=1, gcap=1; int capy=0;
    for(int t=0;t<np;t++){ gall*=pw(pr[t],m[t]); int e=m[t]+(pr[t]==3); if(e>vb[t]){e=vb[t];capy=1;} gcap*=pw(pr[t],e); }
    (void)th3; if(gmin!=gall) coreFail++; if(tmin!=gcap) capFail++; if(capy) ycap++; (void)ycp;
  }
  printf("ycore (%ld,%d) B=%ld N=%ld prefix pairs %ld ; Y with |Y|>=2: %ld (largest |Y| %ld, skipped >3000: %ld)\n",b,s,B,N,npairs,ny,maxY,skipped);
  printf("   uncapped core Gmin==Gall fails %ld ; capped core fails %ld ; Ys whose least valuation exceeds a cap %ld ; column pairs %ld, of which a cap binds %ld\n",coreFail,capFail,ycap,colpairs,colcap);
  return 0;
}
