/* PR 116 referee B: numerical tests of leading, quadratic_inverse, c10_3_eq3, linear_transfer.
   A = a/2^64, B = b/2^64 exactly (fixed point); phases A x^2 + B x mod 1 computed exactly in uint64
   (x < 2^32), ||2qA||, ||2qB|| exact integers / 2^64.  Tightest free parameters: M = n (= N), d = |S_n|/n
   for the three inverse statements; M = max(n, q), d = |S_n|/M for linear_transfer.
   usage: quad SEED TRIALS NMAX */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>

static uint64_t rs;
static uint64_t rnd(void){ uint64_t z=(rs+=0x9e3779b97f4a7c15ULL); z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;
  z=(z^(z>>27))*0x94d049bb133111ebULL; return z^(z>>31); }
static double U(void){ return (rnd()>>11)*0x1p-53; }
static double distfx(uint64_t t){ uint64_t u = t > (UINT64_MAX>>1) ? (uint64_t)(0-t) : t; return (double)u*0x1p-64; }
static uint64_t fx(double t){ t -= floor(t); if(t>=1.0) t=0; return (uint64_t)(t*0x1p64); } /* t in [0,1) */

#define QCAP 4096
static double dA[QCAP+1], dB[QCAP+1];

struct worst { double v; uint64_t a,b; long n,q; double S; int fam; };
static struct worst wL,wQ,wC,wT; static long nL,nQ,nC,nT; static double wBv=-1, wNu=-1; static long nNu; static int wNuF; static long wBn; static double wBS; static double binL[10],binQ[10]; static long binN[10];
static void upd(struct worst *w,double v,uint64_t a,uint64_t b,long n,long q,double S,int fam){
  if(v>w->v){w->v=v;w->a=a;w->b=b;w->n=n;w->q=q;w->S=S;w->fam=fam;} }

int main(int argc,char**argv){
  rs=strtoull(argv[1],0,10); long trials=atol(argv[2]); long NMAX=atol(argv[3]);
  double *absS=malloc(sizeof(double)*(NMAX+1));
  wL.v=wQ.v=wC.v=wT.v=-1;
  for(long t=0;t<trials;t++){
    int fam=(int)(rnd()%8);
    long N=(long)exp(log(512.0)+U()*(log((double)NMAX)-log(512.0)));
    long q0=1+(long)(rnd()%40); long a0=(long)(rnd()%(2*q0)); long b0=(long)(rnd()%(2*q0));
    uint64_t a,b;
    if(fam==0){ /* A near a0/(2q0), B near b0/(2q0) */
      double c=(U()<.5?-1:1)*exp(log(1e-3)+U()*log(1e4)); double mu=(U()-.5)*6;
      a=fx((double)a0/(2*q0)) + fx(c/((double)N*N)); b=fx((double)b0/(2*q0))+fx(mu/N);
    } else if(fam==1){ /* exact dyadic A: ||2qA||=0 at q = 2^(j-1); B small or near dyadic */
      int j=1+(int)(rnd()%6); uint64_t k=rnd()%(1ULL<<j); a=k<<(64-j);
      b=fx(U()*3.0/N); if(U()<.5) b+= (rnd()%(1ULL<<j))<<(64-j);
    } else if(fam==2){ /* A = 0 or 1/2, B ~ u/N: geometric sum, linear term near sharp */
      a=(rnd()&1)?(1ULL<<63):0; b=fx((U()<.5?-1:1)*U()*2.0/N);
    } else if(fam==3){ /* A near a0/(2q0) with nu tuned to |nu| N^2 in [0.01,2], B random */
      double c=(U()<.5?-1:1)*(0.01+2*U()); a=fx((double)a0/(2*q0))+fx(c/((double)N*N)); b=rnd();
    } else if(fam==4){ /* A tiny, B tiny (both scales) */
      a=fx((U()-.5)*4.0/((double)N*N)); b=fx((U()-.5)*4.0/N);
    } else if(fam==5){ a=rnd(); b=rnd(); N = 512+(long)(rnd()%4096);
    } else if(fam==6){ /* stationary phase inside [0,N): A = nu in [1/N^2, 1/(48N)], B = -2 nu x0 */
      double nu=exp(log(1.0/((double)N*N))+U()*(log(1.0/(48.0*N))-log(1.0/((double)N*N)))); if(U()<.5) nu=-nu;
      double x0=U()*N; a=fx(nu); b=fx(-2*nu*x0);
    } else { /* larger denominators: A near a0/(2Q), Q up to 400, B near b0/(2Q) */
      long Q=1+(long)(rnd()%400); long aa=(long)(rnd()%(2*Q)), bb=(long)(rnd()%(2*Q));
      double c=(U()-.5)*2; double mu=(U()-.5)*4;
      a=fx((double)aa/(2*Q))+fx(c/((double)N*N)); b=fx((double)bb/(2*Q))+fx(mu/N); }
    if(N>NMAX) N=NMAX;
    /* prefix sums */
    double re=0,im=0;
    absS[0]=0;
    for(long x=0;x<N;x++){ uint64_t ux=(uint64_t)x; uint64_t ph=a*(ux*ux)+b*ux;
      double th=2*M_PI*((double)ph*0x1p-64); re+=cos(th); im+=sin(th); absS[x+1]=hypot(re,im); }
    for(long q=1;q<=QCAP;q++){ dA[q]=distfx(2*(uint64_t)q*a); dB[q]=distfx(2*(uint64_t)q*b); }
    long step = N/1500; if(step<1) step=1;
    for(long n=1;n<=N;n++){
      if(!(n%step==0 || n==N || n>N-200)) continue;
      double S=absS[n]; if(S<=0) continue;
      double S4=S*S*S*S, n3=(double)n*n*n;
      /* linear_transfer: any q with M = max(n,q); only q < S/2 can be nontrivial, but test all q <= QCAP, q<=S */
      for(long q=1;q<=QCAP && q<=S;q++){
        double M=(double)(n>q?n:q); double rhs=q/S+12*M*dA[q];
        if(rhs<0.5){ nT++; upd(&wT,dB[q]/rhs,a,b,n,q,S,fam); if(12*M*dA[q]>=q/S){nNu++; if(dB[q]/rhs>wNu){wNu=dB[q]/rhs;wNuF=fam;}}} }
      if(S4>=512*n3){
        double Qr=32.0*n*n/(S*S); long Q=(long)floor(Qr*(1+1e-12)); if(Q>QCAP) Q=QCAP; /* Q<=1.42 sqrt(n) */
        double bA=256.0*n*n/S4, bB=3104.0*n3/S4, bB12=4096.0*n3/S4;
        double mL=1e300,mQ=1e300,mC=1e300,mB=1e300;
        for(long q=1;q<=Q;q++){
          double rA=dA[q]/bA;
          if(q<=n && rA<mL) mL=rA;
          double r=fmax(rA,dB[q]/bB); if(r<mQ) mQ=r; if(rA<=1 && dB[q]/bB<mB) mB=dB[q]/bB;
          double r2=fmax(rA,dB[q]/bB12); if(r2<mC) mC=r2; }
        {int k=(int)(10*S/n); if(k>9)k=9; binN[k]++; if(mL>binL[k])binL[k]=mL; if(mQ>binQ[k])binQ[k]=mQ;} if(mB<1e300 && mB>wBv){wBv=mB;wBn=n;wBS=S;} nL++; nQ++; upd(&wL,mL,a,b,n,0,S,fam); upd(&wQ,mQ,a,b,n,0,S,fam);
        if(S4>=16384*n3){ nC++; upd(&wC,mC,a,b,n,0,S,fam); }
      }
    }
  }
  struct worst *W[4]={&wL,&wQ,&wC,&wT}; const char*nm[4]={"leading","quadratic_inverse","c10_3_eq3","linear_transfer"};
  long cnt[4]={nL,nQ,nC,nT};
  for(int i=0;i<4;i++) printf("%-18s cases %ld  max ratio %.6g  (fam %d, A=%.17g, B=%.17g, n=%ld, q=%ld, |S|=%.6f)\n",
    nm[i],cnt[i],W[i]->v,W[i]->fam,(double)W[i]->a*0x1p-64,(double)W[i]->b*0x1p-64,W[i]->n,W[i]->q,W[i]->S);
  for(int k=0;k<10;k++) printf("d in [%.1f,%.1f): cases %ld  max leading %.4g  max qinv %.4g\n",k/10.0,(k+1)/10.0,binN[k],binL[k],binQ[k]);
  printf("B-part of quadratic_inverse: max over cases of min over q meeting the A-bound of ||2qB||/(3104/(d^4M)) = %.4g (n=%ld, |S|=%.3f)\n",wBv,wBn,wBS);
  printf("linear_transfer, cases where 12M||2qA|| >= q/|S|: %ld, max ratio %.4g (fam %d)\n",nNu,wNu,wNuF);
  return 0;
}
