/* Theorem M'' conditions with per-base constants (K = 1000), in logarithms; pinned list to 3000. */
#include <stdio.h>
#include <math.h>
typedef long double LD;
static int omega(long b,int*isp){ int w=0; long t=b; for(long p=2;p*p<=t;p++) if(t%p==0){w++; while(t%p==0) t/=p;} if(t>1) w++; *isp=0; {long t2=b; int c=0; for(long p=2;p*p<=t2;p++) while(t2%p==0){t2/=p;c++;} if(t2>1)c++; *isp=(c==1);} return w; }
static LD lse(LD a,LD b){ LD m=a>b?a:b; return m+logl(expl(a-m)+expl(b-m)); }
static LD mx(LD a,LD b){return a>b?a:b;} static LD mn(LD a,LD b){return a<b?a:b;}
static LD gam_(long b){ LD g=1; long t=b; for(long p=2;p<=t;p++) if(t%p==0){ g*=1+1/sqrtl((LD)p); while(t%p==0) t/=p; } if(b%2==0) g*=sqrtl(2.0L); return g; }
static int covered(long b, LD s){
  LD lb=logl((LD)b), lB=s*lb, lK=logl(1000.0L); LD g=gam_(b); LD th=(b%3==0)?3:1; LD t=6.17L*g*(b-1)/b; LD c=th*t*t, lc=logl(c);
  LD Cb=24.36L*sqrtl((b%2==0)?2.0L:1.0L)*b/(b-1);
  if(lB < logl(171.0L)+lb) return 0;
  if(3*lK < logl(10376.0L)+lc) return 0;
  LD caps[7]={ 1.5L*lK+0.5L*(lb+lB)-logl(36.0L), lK+lb/3+0.6L*lB-logl(52.55L), lK+lb/3+lB-logl(369.0L),
     lK+2*lB/3-logl(214.7L), lK+lb/21+4*lB/7-logl(354.6L), lK+lb/3+lB-logl(4*(8.0L*b/3+2)), lK+lB-lb/6-logl(1111.6L) };
  LD MSX=caps[0]; for(int i=1;i<7;i++) MSX=mn(MSX,caps[i]);
  LD m0=logl(2.0L)+lse(logl(Cb)+0.5L*(lb+lB), logl(6.169L)+lb);
  LD lo=mx(m0,logl(12.0L));
  lo=mx(lo, logl(3.205e9L)+3*lc+4*lb/3-5*lK); lo=mx(lo, logl(9.885e6L)+2*lc+2*lb-3*lK);
  lo=mx(lo, (logl(7.074e17L)+6*lc+17*lb/3+2*lB-7*lK)/5); lo=mx(lo, logl(1111.6L)+lc+7*lb/6-lK);
  LD T0=mx(m0, (logl(4.0L/3)+2*lc+3*lb+3*lB)/4);
  LD h2=lK+lb/3+lB-logl(393.0L), h3=lK+lb/3+lB-logl(4*(8.0L*b/3+2));
  if(lo>MSX) return 0; if(h2<T0||h3<T0) return 0;
  /* top range: m <= S2'' with q > b/3, per base; n>=3: 2m + (12(b-1)c)^(1/3) B ; n = 2: 2m */
  LD mB = 3.085L*g*(b-1)*sqrtl(3.0L)/sqrtl((LD)b) + Cb*expl(0.5L*(lb-lB)) + 6.169L*expl(lb-lB);
  LD top = 2*mB + cbrtl(12.0L*(b-1)*c);
  if(top > 1000*cbrtl((LD)b)) return 0;
  return 1;
}
int main(void){
  LD l=14*logl(36.95L); printf("14 ln 36.95 = %.6Lf ; 36.95^14 = %.6Le\n",l,expl(l));
  long list[]={4,6,8,9,10,12,15,21,25,36,49,100,121};
  for(int k=0;k<13;k++){ long b=list[k]; LD lb=logl((LD)b); long smax=(long)(5000/lb)-1; int in=0,nint=0; long a=0,first=-1;
    printf("b=%4ld :",b);
    for(long s=2;s<=smax;s++){ int c=covered(b,(LD)s); if(c&&first<0) first=s; if(c&&!in){in=1;a=s;} if(!c&&in){in=0;printf(" %ld..%ld",a,s-1);nint++;} }
    if(in){printf(" %ld..>=%ld",a,smax);nint++;}
    long s0=2; while(s0*lb < 50.535L+19.0L/3*lb) s0++;
    int ok=1; for(long s=s0;s<=smax;s++) if(!covered(b,(LD)s)) ok=0;
    printf(" ; intervals %d ; s0 proved %ld ; first %ld ; s>=s0 covered %s\n",nint,s0,first,ok?"yes":"NO"); }
  long comp=0,w2=0,w3=0,prov=0,scan=0,minprov=0; printf("pinned composite e=1 s>=2, w<=2, not proved:");
  for(long b=4;b<=3000;b++){ int isp; int w=omega(b,&isp); int prime=(w==1&&isp); if(prime) continue;
    long L=(b+3)/5,s=L/2,e=L-2*s; if(e!=1||s<2) continue; comp++; if(w>=3){w3++; continue;} w2++;
    LD lb=logl((LD)b); int pr=((LD)s*lb >= 50.535L+19.0L/3*lb); int sc=covered(b,(LD)s);
    if(pr){prov++; if(!minprov) minprov=b;} if(sc) scan++; if(!pr) printf(" %ld%s",b,sc?"(scan)":""); if(pr&&!sc) printf(" [PROVED-NOT-SCAN %ld]",b); }
  printf("\ncomposite pinned %ld ; w<=2 %ld ; w>=3 %ld ; proved %ld (from %ld) ; scan %ld\n",comp,w2,w3,prov,minprov,scan);
  long bad=0,cnt=0; LD mg=1e9; long am=0;
  for(long b=168;b<=2000000;b++){ long L=(b+3)/5,s=L/2,e=L-2*s; if(e!=1) continue; cnt++; LD need=19.0L/3+50.535L/logl((LD)b); if(s-need<mg){mg=s-need;am=b;} if(s<need) bad++; }
  printf("pinned e=1, 168<=b<=2e6 (any omega): %ld bases, failures %ld, least margin %.4Lf at %ld\n",cnt,bad,mg,am);
  return 0; }
