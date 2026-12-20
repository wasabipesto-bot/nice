/* PR 124 referee B: numerical test of lemmaC (XII15 Lemma C).
   Quantity: |sum_{|k|<T} (T-|k|)/T^2 e(theta*C(z+k,2) + beta*(z+k) + gamma)|,
   theta = a/r + n, gcd(a,r)=1.  Bound rho(T,r) = sqrt(r)/T (T<=r), 1/sqrt(r)+r*sqrt(r)/(4T^2) (T>r).
   beta: random values and the maximum over beta (FFT grid of 16T+ points, then golden refinement of the
   best grid points); the reported value is always recomputed directly from the formula as stated.
   Usage: tent RMIN RMAX MODE SEED   (MODE 0: all coprime a, T = 1..TMULT*r; MODE 1: selected a and T) */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>

static unsigned long long rs; static long zmax=1000;
static unsigned long long nxt(void){ unsigned long long z=(rs+=0x9E3779B97F4A7C15ULL);
  z=(z^(z>>30))*0xBF58476D1CE4E5B9ULL; z=(z^(z>>27))*0x94D049BB133111EBULL; return z^(z>>31); }
static double urand(void){ return (nxt()>>11)*(1.0/9007199254740992.0); }
static long irand(long lo,long hi){ return lo+(long)(nxt()%(unsigned long long)(hi-lo+1)); }
static long gcdl(long a,long b){ if(a<0)a=-a; if(b<0)b=-b; while(b){long t=a%b;a=b;b=t;} return a; }
static const double TAU=6.283185307179586476925286766559;

static double rho(long T,long r){ double R=(double)r; return T<=r ? sqrt(R)/T : 1/sqrt(R)+R*sqrt(R)/(4.0*T*(double)T); }
static double sharp(long T,long r){ long q=T/r,s=T%r; double E=(double)q*T+(double)s*(q+1); return E*sqrt((double)r)/((double)T*T); }

/* direct evaluation of the stated quantity */
static double direct(long r,long a,long n,long T,long z,double beta,double gamma){
  double complex S=0; double th=(double)a/(double)r+(double)n;
  for(long k=1-T;k<=T-1;k++){ long x=z+k; double C=(double)x*(double)(x-1)/2.0;  /* exact in double */
    double ph=th*C+beta*(double)x+gamma; ph-=floor(ph);
    S+=((double)(T-labs(k))/((double)T*T))*cexp(I*TAU*ph); }
  return cabs(S);
}
/* the same quantity with the large parts reduced exactly in integers: theta*C = a*C/r + n*C, n*C an integer
   (C = x(x-1)/2 is an integer), a*C mod r computed exactly; beta*x = frac(beta)*x mod 1 */
static double direct_exact(long r,long a,long n,long T,long z,double beta,double gamma){
  (void)n; double complex S=0; double fb=beta-floor(beta);
  for(long k=1-T;k<=T-1;k++){ long x=z+k; __int128 C=(__int128)x*(x-1)/2; __int128 m=((__int128)a*C)%r; if(m<0)m+=r;
    double ph=(double)m/(double)r; double bx=fb*(double)(zmax>1000000? k : x); bx-=floor(bx); /* large z: common factor e(beta z) dropped */ ph+=bx+gamma; ph-=floor(ph);
    S+=((double)(T-labs(k))/((double)T*T))*cexp(I*TAU*ph); }
  return cabs(S);
}

static void fft(double complex *A,int M){ /* A[m] <- sum_j A[j] e(jm/M) */
  for(int i=1,j=0;i<M;i++){ int b=M>>1; for(;j&b;b>>=1) j^=b; j^=b; if(i<j){double complex t=A[i];A[i]=A[j];A[j]=t;} }
  for(int len=2;len<=M;len<<=1){ double complex w=cexp(I*TAU/len);
    for(int i=0;i<M;i+=len){ double complex u=1; for(int j=0;j<len/2;j++){ double complex x=A[i+j], y=A[i+j+len/2]*u;
      A[i+j]=x+y; A[i+j+len/2]=x-y; u*=w; } } }
}

static double complex *buf; static double complex *cc; static int bufM=0;
static long gT;
static double evalc(double beta){ double complex S=0; for(long j=0;j<2*gT-1;j++) S+=cc[j]*cexp(I*TAU*beta*(double)j); return cabs(S); }

/* maximum over beta: returns the beta found */
static double argmax_beta(long r,long a,long n,long T,long z){
  int M=1; while(M<16*(2*T-1)) M<<=1; if(M<64) M=64;
  if(M>bufM){ free(buf); free(cc); buf=malloc(sizeof(double complex)*M); cc=malloc(sizeof(double complex)*M); bufM=M; }
  double th=(double)a/(double)r+(double)n; gT=T;
  for(long k=1-T;k<=T-1;k++){ long x=z+k; __int128 C=(__int128)x*(x-1)/2; __int128 mm=((__int128)a*C)%r; if(mm<0)mm+=r; double ph=(double)mm/(double)r; (void)th;
    cc[k+T-1]=((double)(T-labs(k))/((double)T*T))*cexp(I*TAU*ph); }
  memset(buf,0,sizeof(double complex)*M); for(long j=0;j<2*T-1;j++) buf[j]=cc[j];
  fft(buf,M);
  /* best 6 grid points (local maxima) */
  int best[6]; double bv[6]; for(int i=0;i<6;i++){best[i]=0;bv[i]=-1;}
  for(int m=0;m<M;m++){ double v=cabs(buf[m]); double vl=cabs(buf[(m+M-1)%M]), vr=cabs(buf[(m+1)%M]);
    if(v>=vl&&v>=vr){ int w=0; for(int i=1;i<6;i++) if(bv[i]<bv[w]) w=i; if(v>bv[w]){bv[w]=v;best[w]=m;} } }
  double bb=0,bval=-1;
  for(int i=0;i<6;i++){ if(bv[i]<0) continue;
    double lo=(best[i]-1.0)/M, hi=(best[i]+1.0)/M, g=0.6180339887498949;
    double x1=hi-g*(hi-lo), x2=lo+g*(hi-lo), f1=evalc(x1), f2=evalc(x2);
    for(int it=0;it<60;it++){ if(f1<f2){lo=x1;x1=x2;f1=f2;x2=lo+g*(hi-lo);f2=evalc(x2);} else {hi=x2;x2=x1;f2=f1;x1=hi-g*(hi-lo);f1=evalc(x1);} }
    double xm=(lo+hi)/2, fm=evalc(xm); if(fm>bval){bval=fm;bb=xm;} }
  return bb;
}

/* statistics per category */
#define NC 10
static const char *cname[NC]={"all","T<=r","T>r","T=r","T=r+1","r=1","r even","a<0","beta random","beta adversarial"};
static double cmax[NC], cmaxs[NC]; static long ccount[NC]; static char cwho[NC][160];

static void record(int c,double ratio,double rs_,long r,long a,long n,long T,long z,double beta){
  ccount[c]++; if(rs_>cmaxs[c]) cmaxs[c]=rs_;
  if(ratio>cmax[c]){ cmax[c]=ratio; snprintf(cwho[c],160,"r=%ld a=%ld n=%ld T=%ld z=%ld beta=%.12f",r,a,n,T,z,beta); }
}

static double maxdiff=0;
static void one(long r,long a,long n,long T){
  long z=irand(-zmax,zmax); if(nxt()%5==0) z=irand(-3,3);
  for(int pass=0;pass<4;pass++){
    double beta, gamma=urand();
    int adv = (pass==0);
    if(adv){ beta=argmax_beta(r,a,n,T,z); beta+= (double)irand(-2,2); }
    else beta = (pass==1)? urand() : (pass==2? urand()*20-10 : (double)irand(0,r-1)/r + urand()*1e-3);
    double v=direct_exact(r,a,n,T,z,beta,gamma);
    double v0= zmax<=1000000 ? direct(r,a,n,T,z,beta,gamma) : v;
    if(fabs(v-v0)>maxdiff) maxdiff=fabs(v-v0);
    if(v0/rho(T,r)>1+1e-8){ printf("NAIVE-ABOVE ratio=%.12f r=%ld a=%ld n=%ld T=%ld z=%ld beta=%.15f\n",v0/rho(T,r),r,a,n,T,z,beta); fflush(stdout); }
    double ratio=v/rho(T,r), rs_=v/sharp(T,r);
    if(ratio>1+1e-11){ printf("VIOLATION ratio=%.12f r=%ld a=%ld n=%ld T=%ld z=%ld beta=%.15f gamma=%.6f\n",ratio,r,a,n,T,z,beta,gamma); fflush(stdout); }
    record(0,ratio,rs_,r,a,n,T,z,beta);
    record(T<=r?1:2,ratio,rs_,r,a,n,T,z,beta);
    if(T==r) record(3,ratio,rs_,r,a,n,T,z,beta);
    if(T==r+1) record(4,ratio,rs_,r,a,n,T,z,beta);
    if(r==1) record(5,ratio,rs_,r,a,n,T,z,beta);
    if(r%2==0) record(6,ratio,rs_,r,a,n,T,z,beta);
    if(a<0) record(7,ratio,rs_,r,a,n,T,z,beta);
    record(adv?9:8,ratio,rs_,r,a,n,T,z,beta);
  }
}

static long rep(long a,long r){ /* random representative of a mod r, sometimes negative */
  long t=irand(-3,3); return a + t*r; }

int main(int argc,char**argv){
  long rmin=atol(argv[1]), rmax=atol(argv[2]); int mode=atoi(argv[3]); rs=strtoull(argv[4],0,10);
  long tmult = argc>5 ? atol(argv[5]) : 6; if(argc>6) zmax=atol(argv[6]);
  for(long r=rmin;r<=rmax;r++){
    long as[64]; int na=0;
    if(mode==0){ for(long a=0;a<r && na<64;a++) if(gcdl(a,r)==1) as[na++]=rep(a,r); }
    else { as[na++]=1; if(r>1){ as[na++]=-1; as[na++]=r-1; }
      for(int i=0;i<3;i++){ long a; do a=irand(-5*r,5*r); while(gcdl(a,r)!=1); as[na++]=a; } }
    for(int ia=0;ia<na;ia++){ long a=as[ia]; if(gcdl(a,r)!=1) continue;
      long n=irand(-3,3);
      if(mode==0){ for(long T=1;T<=tmult*r;T++) one(r,a,n,T); }
      else { long Ts[32]; int nt=0; long cand[]={1,2,(long)sqrt((double)r),r/2,r-1,r,r+1,r+2,r+r/2,2*r-1,2*r,2*r+1,3*r,3*r+r/2,4*r};
        for(int i=0;i<15;i++) if(cand[i]>=1) Ts[nt++]=cand[i];
        for(int i=0;i<6;i++) Ts[nt++]=irand(1,5*r);
        for(int i=0;i<nt;i++) one(r,a,n,Ts[i]); }
    }
  }
  printf("range r=%ld..%ld mode=%d  max |naive - exactly reduced| = %.3e\n",rmin,rmax,mode,maxdiff);
  for(int c=0;c<NC;c++) printf("%-18s cases=%8ld  max true/rho=%.12f (excess %+.2e)  max true/sharp=%.12f  at %s\n",cname[c],ccount[c],cmax[c],cmax[c]-1,cmaxs[c],cwho[c]);
  return 0;
}
