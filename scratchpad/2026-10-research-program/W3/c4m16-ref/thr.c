/* Theorem M' conditions, exactly, in logarithms (long double); K = 1000.
   covered(p,s): B >= 171p, K^3 >= 10376 c'_p, lo' <= M_SX, and hi' >= T0' (entries 2 and 3 of hi' >= T0'). */
#include <stdio.h>
#include <math.h>
typedef long double LD;
static int isprime(long n){ if(n<2) return 0; for(long d=2;d*d<=n;d++) if(n%d==0) return 0; return 1; }
static LD lse(LD a, LD b){ LD m=a>b?a:b; return m+logl(expl(a-m)+expl(b-m)); }
static LD mx(LD a,LD b){return a>b?a:b;} static LD mn(LD a,LD b){return a<b?a:b;}
static LD cpr(long p){ LD gam = (p==2)?1+sqrtl(2.0L):1+1/sqrtl((LD)p);
  if(p==3) return (12.34L*gam)*(12.34L*gam)/3; LD t=6.17L*gam*(p-1)/p; return t*t; }
static int covered(long p, LD s){
  LD lp=logl((LD)p), lB=s*lp, lK=logl(1000.0L); LD c=cpr(p), lc=logl(c);
  if(lB < logl(171.0L)+lp) return 0;
  if(3*lK < logl(10376.0L)+lc) return 0;
  LD g=(p==2)?2:1; LD Cb=24.36L*sqrtl(g)*p/(p-1);
  /* M_SX, b = p */
  LD caps[7]={ 1.5L*lK+0.5L*(lp+lB)-logl(36.0L), lK+lp/3+0.6L*lB-logl(52.55L), lK+lp/3+lB-logl(369.0L),
     lK+2*lB/3-logl(214.7L), lK+lp/21+4*lB/7-logl(354.6L), lK+lp/3+lB-logl(4*(8.0L*p/3+2)), lK+lB-lp/6-logl(1111.6L) };
  LD MSX=caps[0]; for(int i=1;i<7;i++) MSX=mn(MSX,caps[i]);
  LD m0=logl(2.0L)+lse(logl(Cb)+0.5L*(lp+lB), logl(6.169L)+lp);
  LD lo=mx(m0,logl(12.0L));
  lo=mx(lo, logl(3.205e9L)+3*lc+4*lp/3-5*lK);
  lo=mx(lo, logl(9.885e6L)+2*lc+2*lp-3*lK);
  lo=mx(lo, (logl(7.074e17L)+6*lc+17*lp/3+2*lB-7*lK)/5);
  lo=mx(lo, logl(1111.6L)+lc+7*lp/6-lK);
  LD T0=mx(m0, (logl(4.0L/3)+2*lc+3*lp+3*lB)/4);
  LD h2=lK+lp/3+lB-logl(393.0L), h3=lK+lp/3+lB-logl(4*(8.0L*p/3+2));
  if(lo>MSX) return 0;
  if(h2<T0 || h3<T0) return 0;
  if(60+10.1L*cbrtl((LD)p) > 1000*cbrtl((LD)p)) return 0;
  return 1;
}
int main(void){
  LD l5327=14*logl(53.27L);
  printf("14 ln 53.27 = %.6Lf ; 53.27^14 = %.6Le\n", l5327, expl(l5327));
  printf("p : covered s (intervals, scan to ln(pB) <= 5000) ; s0 proved ; first covered ; proved s0 covered onward?\n");
  for(long p=2;p<=101;p++){ if(!isprime(p)) continue;
    LD lp=logl((LD)p); long smax=(long)(5000/lp)-1; int in=0; long a=0; int nint=0; long first=-1;
    printf("%3ld :",p);
    for(long s=2;s<=smax;s++){ int c=covered(p,(LD)s); if(c&&first<0) first=s;
      if(c&&!in){in=1;a=s;} if(!c&&in){in=0;printf(" %ld..%ld",a,s-1);nint++;} }
    if(in){printf(" %ld..>=%ld",a,smax);nint++;}
    long s0=(long)ceill(19.0L/3+l5327/lp);
    /* also check exactly: smallest s with s*lp >= l5327 + 19/3 lp */
    long s0x=2; while(s0x*lp < l5327+19.0L/3*lp) s0x++;
    int ok=1; for(long s=s0;s<=smax;s++) if(!covered(p,(LD)s)) ok=0;
    printf(" ; intervals %d ; s0 %ld (exact %ld) ; first %ld ; s>=s0 all covered: %s\n",nint,s0,s0x,first,ok?"yes":"NO");
  }
  printf("pinned prime bases, e = 1, s >= 2, b <= 3000:\n");
  long tot=0,prov=0,scan=0; long minprov=0, notlist[200]; int nn=0;
  for(long b=2;b<=3000;b++){ if(!isprime(b)) continue; long L=(b+3)/5, s=L/2, e=L-2*s; if(e!=1||s<2) continue; tot++;
    LD lp=logl((LD)b); int pr = ((LD)s*lp >= l5327+19.0L/3*lp); int sc=covered(b,(LD)s);
    if(pr){prov++; if(!minprov) minprov=b;} if(sc) scan++;
    if(pr && !sc) printf("  PROVED BUT NOT SCAN-COVERED: %ld\n",b);
    if(!pr) { printf("  not proved: b=%ld s=%ld scan=%d\n",b,s,sc); }
  }
  printf("total %ld, proved %ld (from %ld), scan %ld\n",tot,prov,minprov,scan);
  /* section 5: s_pinned >= 19/3 + 55.656/ln p for primes p >= 193 with e = 1, up to 10^6 */
  long bad=0, cnt=0; LD minmargin=1e9; long argm=0;
  for(long b=193;b<=1000000;b++){ long L=(b+3)/5, s=L/2, e=L-2*s; if(e!=1) continue; if(!isprime(b)) continue; cnt++;
    LD need=19.0L/3+l5327/logl((LD)b); LD mg=s-need; if(mg<minmargin){minmargin=mg;argm=b;} if(mg<0) bad++;
    if((LD)s < (b-6)/10.0L) bad++; }
  printf("section 5 check up to 1e6: %ld pinned primes with e=1, failures %ld, least margin s - need = %.4Lf at b=%ld\n",cnt,bad,minmargin,argm);
  return 0;
}
