/* Referee B, PR 178: exact twisted averages over A_b (and classes mod b-1) of
   e(P(n) + (1/b) sum_{j in S} c_j d_{L+j}(n^3)^2), P real of degree <= 3,
   and conditional L1 norms for free digit factors.  Own code from the definitions:
   L = ceil(b/5), I_b = {n : len(n^2)+len(n^3) = b}, A_b = {n in I_b : n^2(n+1) = b(b-1)/2 mod b-1}.
   Usage: tw b mode seed     mode 0 = pure averages only (streaming), 1 = full search. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
static int b, L;
static int len_b(u128 x){int l=0; while(x){x/=b;l++;} return l;}
static u128 pw(int e){u128 r=1; while(e--) r*=b; return r;}
static uint64_t rng=88172645463325252ULL;
static uint64_t xr(void){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
static long nA; static uint64_t *Nn; static uint8_t *D2,*D3; static int len2,len3; static int *cls;
static double *ph_re,*ph_im; /* the digit phase for the current config */
/* twist: rational part (q, r3,r2,r1) with q < 2^63, plus dyadic part d/2^128 */
typedef struct { uint64_t q, r3, r2, r1; u128 d3, d2, d1; } Tw;
static u128 *N3, *N2; /* n^3, n^2 exactly */
static double twphase(const Tw *t, long i){
  double ph=0;
  if(t->q>1){ u128 q=t->q, n=Nn[i]%q; u128 n2=(n*n)%q, n3=(n2*n)%q;
    u128 s=((u128)t->r3%q*n3)%q; s=(s+((u128)t->r2%q*n2)%q)%q; s=(s+((u128)t->r1%q*n)%q)%q;
    ph=(double)(uint64_t)s/(double)t->q; }
  u128 s=t->d3*N3[i]+t->d2*N2[i]+t->d1*(u128)Nn[i];
  ph+= (double)(uint64_t)(s>>64)/18446744073709551616.0;
  return ph;
}
static double tw_avg(const Tw *t, double *maxcls){
  double re=0,im=0; static double cr[64],ci[64]; static long cn[64];
  if(maxcls){memset(cr,0,sizeof cr);memset(ci,0,sizeof ci);memset(cn,0,sizeof cn);}
  for(long i=0;i<nA;i++){ double p=2*M_PI*twphase(t,i), c=cos(p), s=sin(p);
    double a=ph_re[i]*c-ph_im[i]*s, bb=ph_re[i]*s+ph_im[i]*c; re+=a; im+=bb;
    if(maxcls){cr[cls[i]]+=a;ci[cls[i]]+=bb;cn[cls[i]]++;} }
  if(maxcls){ double m=0; for(int r=0;r<64;r++) if(cn[r]){double v=hypot(cr[r],ci[r])/cn[r]; if(v>m)m=v;} *maxcls=m; }
  return hypot(re,im)/nA;
}
static void set_phase(const int *c){ /* c[j] for j in [0,L); 0 = no phase; c[0]==-1: i.i.d. random control */
  if(c[0]==-1){ for(long i=0;i<nA;i++){ int s=xr()%b; ph_re[i]=cos(2*M_PI*s/b); ph_im[i]=sin(2*M_PI*s/b);} return; }
  for(long i=0;i<nA;i++){ long s=0; for(int j=0;j<L;j++) if(c[j]){int d=D3[i*len3+L+j]; s+=(long)c[j]*d*d;}
    s%=b; if(s<0)s+=b; ph_re[i]=cos(2*M_PI*s/b); ph_im[i]=sin(2*M_PI*s/b);} }
static int gcd(int a,int c){while(c){int t=a%c;a=c;c=t;}return a;}
static double Fsup(int c){ /* sup over real beta of |mean_d e(c d^2/b - beta d)|, grid of 4096 b points */
  double m=0; for(int k=0;k<4096;k++){double be=(double)k/4096; double re=0,im=0;
    for(int d=0;d<b;d++){double p=2*M_PI*((double)((long)c*d*d%b)/b-be*d); re+=cos(p); im+=sin(p);} double v=hypot(re,im)/b; if(v>m)m=v;} return m; }
static Tw best; static double bestv; static char bestlab[64];
static void consider(const Tw *t,const char *lab){ double v=tw_avg(t,0); if(v>bestv){bestv=v;best=*t;snprintf(bestlab,64,"%s",lab);} }
static void search(const char *name, const int *c){
  set_phase(c); Tw z; memset(&z,0,sizeof z); double mc; double pure=tw_avg(&z,&mc);
  double model=1; if(c[0]!=-1) for(int j=0;j<L;j++) if(c[j]) model*=Fsup(((c[j]%b)+b)%b);
  bestv=pure; best=z; snprintf(bestlab,64,"none");
  /* (a) matched cube frequencies h/b^(2L), |h| <= H (all, or a sample) */
  u128 M=pw(2*L); long H=(long)pw(L); double EV=5e9/(double)nA; if(EV>1e7) EV=1e7; long budget=(long)(0.4*EV); if(budget>300000) budget=300000; int full=(2*H+1)<=budget;
  long cnt= full? 2*H+1 : budget;
  for(long t=0;t<cnt;t++){ long h= full? t-H : (long)(xr()%(2*H+1))-H; Tw w; memset(&w,0,sizeof w);
    if(M<((u128)1<<63)){ w.q=(uint64_t)M; w.r3=(uint64_t)(h<0? (i128)M+h : (i128)h); consider(&w,full?"matched-all":"matched-sample"); } }
  /* (a2) matched at lower and higher levels: h/b^(L+j+1), h < b^2, j in [0,L) ; square digits h/b^(j+1) */
  for(int j=0;j<=2*L;j++){ u128 Mj=pw(L+j+1); if(Mj>=((u128)1<<63)) break; long hh=(long)b*b; if((u128)hh>Mj) hh=(long)Mj; if(hh>0.1*EV/(2*L+1)) hh=(long)(0.1*EV/(2*L+1))+2;
    for(long h=1;h<hh;h++){ Tw w; memset(&w,0,sizeof w); w.q=(uint64_t)Mj; w.r3=h; consider(&w,"matched-level"); } }
  /* (b) rationals: all (r3,r2,r1) mod q for small q and the sieve-related moduli */
  int qs[]={2,3,4,5,6,7,8,9,10,12, b-1, b, b+1, 2*b, b*b}; int nq=sizeof qs/sizeof qs[0];
  for(int k=0;k<nq;k++){ long q=qs[k]; long q3=q*q*q; long lim = q3*(long)nA>3e9? (long)(3e9/nA) : q3; { long cap2=(long)(0.3*EV/nq)+1; if(cap2>200000) cap2=200000; if(lim>cap2) lim=cap2; }
    for(long t=0;t<lim;t++){ long r= lim==q3? t : (long)(xr()%q3); Tw w; memset(&w,0,sizeof w); w.q=q; w.r3=r%q; w.r2=(r/q)%q; w.r1=r/q/q; consider(&w,"rational"); } }
  /* (c) random reals (dyadic 2^-128) */
  long nr=(long)(0.1*EV); if(nr>20000) nr=20000; if(nr<500) nr=500; for(long t=0;t<nr;t++){ Tw w; memset(&w,0,sizeof w); w.d3=((u128)xr()<<64)|xr(); w.d2=((u128)xr()<<64)|xr(); w.d1=((u128)xr()<<64)|xr(); consider(&w,"random"); }
  /* (d) near-rationals: best rational/matched + small dyadic offsets, then coordinate ascent */
  double nmax=(double)Nn[nA-1];
  for(int round=0;round<3;round++) for(int e=1;e<=3;e++) for(int tt=8;tt>=-12;tt--){
    double sc=ldexp(1.0,tt)/pow(nmax,e); /* step in alpha_e */
    if(sc<ldexp(1.0,-126) || sc>=1) continue; u128 st=(u128)ldexp(sc,128); if(!st) continue;
    for(int sg=-1;sg<=1;sg+=2){ Tw w=best; u128 *dp= e==3? &w.d3 : e==2? &w.d2 : &w.d1; *dp = sg>0? *dp+st : *dp-st;
      double v=tw_avg(&w,0); if(v>bestv){bestv=v;best=w; if(!strstr(bestlab,"+asc")) strncat(bestlab,"+asc",63-strlen(bestlab));} } }
  double bc; tw_avg(&best,&bc);
  printf("b=%d L=%d |A|=%ld %-10s pure=%.4g pure_maxclass=%.4g | best_twist=%.4g (%s) best_maxclass=%.4g | model_prodF=%.3g |A|^-1/2=%.3g\n",
    b,L,nA,name,pure,mc,bestv,bestlab,bc,model,1/sqrt((double)nA)); fflush(stdout);
}
static void freef(const char *name,const int *c,int u){ /* conditional L1 given u free positions (square+cube, outside S) */
  set_phase(c); int P=len2+len3; double best1=0; int bp=-1,bq=-1; static double ar[1<<16],ai[1<<16];
  for(int p=0;p<P;p++){ if(p>=len2 && p-len2>=L && p-len2<2*L && c[p-len2-L]) continue;
    for(int q=(u==2?p+1:P);q<(u==2?P:P+1);q++){ if(u==2 && q>=len2 && q-len2>=L && q-len2<2*L && c[q-len2-L]) continue;
      int cells=(u==2?b*b:b); memset(ar,0,cells*sizeof(double)); memset(ai,0,cells*sizeof(double));
      for(long i=0;i<nA;i++){ int dp= p<len2? D2[i*len2+p] : D3[i*len3+p-len2]; int k=dp;
        if(u==2){int dq= q<len2? D2[i*len2+q] : D3[i*len3+q-len2]; k=dp*b+dq;} ar[k]+=ph_re[i]; ai[k]+=ph_im[i]; }
      double s=0; for(int k=0;k<cells;k++) s+=hypot(ar[k],ai[k]); s/=nA; if(s>best1){best1=s;bp=p;bq=q;} } }
  Tw z; memset(&z,0,sizeof z); double pure=tw_avg(&z,0);
  printf("b=%d L=%d |A|=%ld %-10s free u=%d: max L1=%.4g at pos %s%d%s%d (pure %.4g; ratio %.3g; b^(u/2)=%.3g)\n",b,L,nA,name,u,best1,
    bp<len2?"sq":"cu",bp<len2?bp:bp-len2,u==2?(bq<len2?",sq":",cu"):"",u==2?(bq<len2?bq:bq-len2):-1,pure,best1/pure,pow(b,u/2.0)); fflush(stdout);
}
int main(int argc,char**argv){
  b=atoi(argv[1]); int mode=atoi(argv[2]); rng^=(uint64_t)atoll(argv[3])*0x9E3779B97F4A7C15ULL; L=(b+4)/5;
  if(b%5==1||b%4==3){printf("b=%d not admissible\n",b);return 0;}
  u128 lo=pw(L-1), hi=pw(L); /* I_b inside [b^(L-1), b^L) */
  u128 a=lo, z=hi; while(a<z){u128 m=a+(z-a)/2; if(len_b(m*m)+len_b(m*m*m)>=b) z=m; else a=m+1;} u128 s0=a;
  a=s0; z=hi; while(a<z){u128 m=a+(z-a)/2; if(len_b(m*m)+len_b(m*m*m)>b) z=m; else a=m+1;} u128 s1=a;
  if(s0>=s1){printf("b=%d I_b empty\n",b);return 0;}
  len2=len_b(s0*s0); len3=len_b(s0*s0*s0); if(len_b((s1-1)*(s1-1))!=len2||len_b((s1-1)*(s1-1)*(s1-1))!=len3){printf("lengths vary!\n");return 1;}
  int m=b-1; long tgt=((long)b*(b-1)/2)%m; int sol[64],ns=0; for(int r=0;r<m;r++) if(((long)r*r%m*(r+1))%m==tgt) sol[ns++]=r;
  long cap=(long)((s1-s0)/m+2)*ns;
  if(mode==0){ /* streaming pure averages, three configs */
    double re[3]={0},im[3]={0}; long cntA=0;
    for(u128 n=s0;n<s1;n++){ int r=(int)(n%m); int ok=0; for(int t=0;t<ns;t++) if(sol[t]==r) ok=1; if(!ok){ continue;}
      u128 x=n*n*n; int dg[64]; for(int i=0;i<len3;i++){dg[i]=(int)(x%b); x/=b;} cntA++;
      long s[3]={0,0,0}; for(int j=0;j<L;j++){int d=dg[L+j]; if(j>=1&&j<=L-1) s[0]+=(long)d*d; s[1]+=(long)d*d; if(j>=1&&j<=L-1) s[2]+=(long)((j*7919)%(b-1)+1)*d*d;}
      for(int k=0;k<3;k++){double p=2*M_PI*(double)(s[k]%b)/b; re[k]+=cos(p); im[k]+=sin(p);} }
    printf("b=%d L=%d |I|=%llu |A|=%ld classes=%d len2=%d len3=%d pure: interior,c=1 %.4g | full,c=1 %.4g | interior,c=j-dep %.4g | |A|^-1/2 %.3g\n",
      b,L,(unsigned long long)(s1-s0),cntA,ns,len2,len3,hypot(re[0],im[0])/cntA,hypot(re[1],im[1])/cntA,hypot(re[2],im[2])/cntA,1/sqrt((double)cntA));
    return 0; }
  Nn=malloc(cap*8); N3=malloc(cap*16); N2=malloc(cap*16); D2=malloc(cap*len2); D3=malloc(cap*len3); cls=malloc(cap*sizeof(int));
  ph_re=malloc(cap*8); ph_im=malloc(cap*8); nA=0;
  for(u128 n=s0;n<s1;n++){ int r=(int)(n%m); int ci=-1; for(int t=0;t<ns;t++) if(sol[t]==r) ci=t; if(ci<0) continue;
    Nn[nA]=(uint64_t)n; N2[nA]=n*n; N3[nA]=n*n*n; cls[nA]=ci; u128 x=n*n; for(int i=0;i<len2;i++){D2[nA*len2+i]=(uint8_t)(x%b);x/=b;}
    x=n*n*n; for(int i=0;i<len3;i++){D3[nA*len3+i]=(uint8_t)(x%b);x/=b;} nA++; }
  int c[64];
  for(int j=0;j<L;j++) c[j]=(j>=1&&j<=L-1); search("int,c=1",c);
  for(int j=0;j<L;j++){ int v; do v=1+xr()%(b-1); while(gcd(v,b)!=1); c[j]=(j>=1&&j<=L-1)?v:0; } search("int,c=rnd",c);
  for(int j=0;j<L;j++) c[j]=1; search("full,c=1",c);
  /* adversarial units: maximise the pure average over all unit vectors on the interior (if few) */
  { int units[64],nu=0; for(int v=1;v<b;v++) if(gcd(v,b)==1) units[nu++]=v; int k=L-1; double tot=pow(nu,k);
    if(tot*nA<2e9 && k>0){ double bv=-1; int bc[64]; long T=(long)tot; for(long t=0;t<T;t++){ long x=t; c[0]=0; for(int j=1;j<L;j++){c[j]=units[x%nu]; x/=nu;}
        set_phase(c); Tw zz; memset(&zz,0,sizeof zz); double v=tw_avg(&zz,0); if(v>bv){bv=v; memcpy(bc,c,sizeof c);} }
      memcpy(c,bc,sizeof c); search("int,c=adv",c); } }
  c[0]=-1; search("CONTROL",c); freef("CONTROL",c,1); freef("CONTROL",c,2);
  for(int j=0;j<L;j++) c[j]=(j>=1&&j<=L-1); freef("int,c=1",c,1); freef("int,c=1",c,2);
  for(int j=0;j<L;j++) c[j]=1; freef("full,c=1",c,1); freef("full,c=1",c,2);
  return 0;
}
