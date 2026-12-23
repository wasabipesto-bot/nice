/* ol.c -- exact test of the four-fold window-average lemma (EX/Q-SQUARES.md section 5, "open lemma").
 * LHS = | sum_{1<=r<R} sum_{1<=|s|<S} (1-r/R)(1-|s|/S) E_{n in [b^(L-1),b^L)} G(n) conj G(n+r) conj G(n+s b^mu) G(n+r+s b^mu) |
 *       / sum (1-r/R)(1-|s|/S),   G(m) = F( floor(m^2/b^mu) mod b^w ),  R=b^rho, S=b^sigma.
 * By the exact box identity (V3) this is the lemma's left side (window values X, X+Y, X+Z, X+Y+Z+2rs).
 * RHS0 = max over cyclic intervals J of Z/b^w with |J| = b^kappa of sum_{h in J} |F^(h)|^2, F^(h) = b^-w sum_y F(y)e(-hy/b^w).
 * Prints ratio = LHS / RHS0 (no b^C factor).
 * usage: ol b L rho sigma kappa mode seed iters
 *   mode 1: g_i(d)=e(d^2/b) at all window positions        mode 2: flat on low part [0,w-kappa), 1 on top kappa
 *   mode 3: flat on low part, random phases on top kappa   mode 4: random phases everywhere
 *   mode 5: F(y)=e(y/b^w * beta), beta = 0.5 (character-like)   mode 6: flat low part, top digits e(1[d=b-1]/2)
 *   mode 7: NOT a digit product: F(y)=e(y^2/b^w) (reference only)
 *   mode 8: flat on positions < w-kappa except one free (random) position at the bottom of the window
 *   iters>0: hill climbing on all digit-function values (digit-product modes only) maximising LHS/RHS0,
 *            starting from the mode's F; prints the best ratio found.
 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>

typedef double complex cplx;
static long ipow(long b, int e){ long r=1; while(e-->0) r*=b; return r; }
static const double TAU = 6.283185307179586;

static int b,L,rho,sig,kap,mu,lam,w; static long Q,R,S,N0,N1,bmu;
static cplx *gfun;   /* w*b digit functions */
static cplx *Ftab;   /* Q values */
static cplx *Gtab; static long mlo, mhi;
static int general=0;

static void buildF(void){
  if(general) return;
  for(long y=0;y<Q;y++){ cplx v=1; long t=y; for(int i=0;i<w;i++){ v*=gfun[i*b+(t%b)]; t/=b; } Ftab[y]=v; }
}
static void buildG(void){
  for(long m=mlo;m<mhi;m++){ unsigned long long mm=(unsigned long long)(m<0?-m:m); unsigned long long sq=mm*mm;
    unsigned long long x=(sq/(unsigned long long)bmu)%(unsigned long long)Q; Gtab[m-mlo]=Ftab[x]; }
}
static double lhs(void){
  cplx tot=0; double wt=0;
  for(long r=1;r<R;r++){ double wr=1.0-(double)r/R;
    for(long s=-(S-1);s<S;s++){ if(s==0) continue; double ws=1.0-(double)labs(s)/S; long sh=s*bmu;
      cplx acc=0;
      for(long n=N0;n<N1;n++){ cplx a=Gtab[n-mlo]*conj(Gtab[n+r-mlo]); cplx c=conj(Gtab[n+sh-mlo])*Gtab[n+r+sh-mlo]; acc+=a*c; }
      tot+=wr*ws*acc/(double)(N1-N0); wt+=wr*ws; } }
  return cabs(tot)/wt;
}
static double rhs(void){
  /* F^ via digit structure when product, else naive DFT */
  long H=ipow(b,kap); double *P=malloc(sizeof(double)*Q);
  if(!general){
    cplx *gh=malloc(sizeof(cplx)*w*b); /* not used: compute directly per h */
    for(long h=0;h<Q;h++){ cplx v=1; for(int i=0;i<w;i++){ /* position i sees frequency h/b^(w-i) */
        double fr=(double)(h % ipow(b,w-i))/(double)ipow(b,w-i); cplx m=0;
        for(int d=0;d<b;d++) m+=gfun[i*b+d]*cexp(-I*TAU*fr*d); v*=m/(double)b; }
      P[h]=creal(v*conj(v)); }
    free(gh);
  } else {
    for(long h=0;h<Q;h++){ cplx v=0; for(long y=0;y<Q;y++) v+=Ftab[y]*cexp(-I*TAU*(double)((h*y)%Q)/Q); v/=Q; P[h]=creal(v*conj(v)); }
  }
  double cur=0,best; for(long j=0;j<H;j++) cur+=P[j%Q]; best=cur;
  for(long st=1;st<Q;st++){ cur+=P[(st+H-1)%Q]-P[st-1]; if(cur>best) best=cur; }
  free(P); return best;
}
static double urand(void){ return rand()/(RAND_MAX+1.0); }
int main(int argc,char**argv){
  if(argc<9){ fprintf(stderr,"usage\n"); return 1; }
  b=atoi(argv[1]);L=atoi(argv[2]);rho=atoi(argv[3]);sig=atoi(argv[4]);kap=atoi(argv[5]);
  int mode=atoi(argv[6]); srand(atoi(argv[7])); long iters=atol(argv[8]);
  mu=L-sig; lam=L+rho+1+kap; w=lam-mu; Q=ipow(b,w); R=ipow(b,rho); S=ipow(b,sig); bmu=ipow(b,mu);
  N0=ipow(b,L-1); N1=ipow(b,L);
  if(mu<0){ fprintf(stderr,"mu<0\n"); return 1; }
  mlo=-(S*bmu); mhi=N1+R+S*bmu+1;
  gfun=malloc(sizeof(cplx)*w*b); Ftab=malloc(sizeof(cplx)*Q); Gtab=malloc(sizeof(cplx)*(mhi-mlo));
  for(int i=0;i<w;i++) for(int d=0;d<b;d++){
    cplx flat=cexp(I*TAU*(double)(d*d%b)/b), v=flat;
    switch(mode){
      case 1: v=flat; break;
      case 2: v=(i<w-kap)?flat:1; break;
      case 3: v=(i<w-kap)?flat:cexp(I*TAU*urand()); break;
      case 4: v=cexp(I*TAU*urand()); break;
      case 5: v=cexp(I*TAU*0.5*(double)d*(double)ipow(b,i)/(double)Q); break;
      case 6: v=(i<w-kap)?flat:((d==b-1)?-1:1); break;
      case 7: v=1; break;
      case 8: v=(i<w-kap && i!=0)?flat:cexp(I*TAU*urand()); break;
    }
    gfun[i*b+d]=v; }
  if(mode==7){ general=1; for(long y=0;y<Q;y++){ double ph=(double)((y*y)%Q)/Q; Ftab[y]=cexp(I*TAU*ph);} }
  buildF(); buildG();
  double l=lhs(), r=rhs();
  printf("b=%d L=%d rho=%d sigma=%d kappa=%d w=%d mode=%d: LHS=%.6e RHS0=%.6e ratio=%.4f\n",b,L,rho,sig,kap,w,mode,l,r,l/r);
  if(iters>0 && !general){
    double best=l/r; cplx *save=malloc(sizeof(cplx)*w*b);
    for(long it=0;it<iters;it++){
      memcpy(save,gfun,sizeof(cplx)*w*b);
      int k=1+(int)(urand()*3);
      for(int t=0;t<k;t++){ int i=(int)(urand()*w), d=(int)(urand()*b);
        double step=(urand()<0.5)?0.05:0.5; gfun[i*b+d]*=cexp(I*TAU*step*(urand()-0.5)); }
      buildF(); buildG(); double l2=lhs(), r2=rhs();
      if(l2/r2>best){ best=l2/r2; l=l2; r=r2; } else memcpy(gfun,save,sizeof(cplx)*w*b);
    }
    printf("  search %ld iters: best ratio=%.4f (LHS=%.4e RHS0=%.4e)\n",iters,best,l,r);
    printf("  digit functions (phase/2pi):\n");
    for(int i=0;i<w;i++){ printf("   pos %d:",i); for(int d=0;d<b;d++) printf(" %.3f",carg(gfun[i*b+d])/TAU); printf("\n"); }
  }
  return 0;
}
