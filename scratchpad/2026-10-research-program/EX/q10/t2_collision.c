/* Collision statistic Gamma = H^3 * sum_a p(a)^2 of the block increments (Theorem D, Lemma I of
   Q-CUBES-TWOSIDED.md), the per-term bounds of Lemma G / Lemma 4 / geometric sums against the exact |W(j,k,l)|,
   and the summed bound E against the exact sum.  Exact integer arithmetic for the law p(a).
   Usage: t2_collision b L D r S h Nc     (mu = L-D-3, ell = 2L+4D, all block positions p printed)
   Build: cc -O2 -o t2_collision t2_collision.c -lm                                                     */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
typedef __int128 i128; typedef long long ll;
static ll ipow(ll b, int e){ ll r=1; while(e-->0) r*=b; return r; }
static ll gcdll(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ ll t=a%b; a=b; b=t;} return a; }
static double nrm(double x){ x -= floor(x); return x; }

int main(int argc, char **argv){
  if(argc<8){ fprintf(stderr,"args\n"); return 1; }
  ll b=atoll(argv[1]); int L=atoi(argv[2]), D=atoi(argv[3]); ll r=atoll(argv[4]), S=atoll(argv[5]);
  int h=atoi(argv[6]), Nc=atoi(argv[7]);
  int mu=L-D-3, ell=2*L+4*D, Wn=ell-mu; if(mu<0){ fprintf(stderr,"mu<0\n"); return 1; }
  ll bmu=ipow(b,mu), u=S*bmu, H=ipow(b,h), N=ipow(b,L);
  ll n0=ipow(b,L-1), n1=N-r-(u>0?u:0); if(u<0) n0-=u;     /* all four corners in [b^(L-1), b^L) */
  ll X=n1-n0; if(X<=0){ fprintf(stderr,"empty\n"); return 1; }
  printf("b=%lld L=%d D=%d mu=%d ell=%d window=%d r=%lld S=%lld h=%d H=%lld X=%lld  (N=%lld)\n",
         b,L,D,mu,ell,Wn,r,S,h,H,X,N);
  double *pa = calloc((size_t)(H*H*H), sizeof(double));
  for(int p=0; p+h<=Wn; p++){
    ll T=ipow(b,p+h); i128 Bp=(i128)bmu*ipow(b,p); i128 BT=(i128)bmu*T;
    for(ll i=0;i<H*H*H;i++) pa[i]=0;
    for(ll n=n0;n<n1;n++){
      i128 nn=n, c3=nn*nn*nn; i128 E[3];
      E[0]=(nn+r)*(nn+r)*(nn+r)-c3; E[1]=(nn+u)*(nn+u)*(nn+u)-c3; E[2]=(nn+r+u)*(nn+r+u)*(nn+r+u)-c3;
      i128 q[3], th[3]; i128 cuts[5]; int nc=0; cuts[nc++]=0;
      for(int k=0;k<3;k++){ i128 qq=E[k]/Bp, rr=E[k]%Bp; if(rr<0){ rr+=Bp; qq-=1; } q[k]=qq; th[k]= rr? Bp-rr : Bp+1;
        if(rr) cuts[nc++]=Bp-rr; }
      cuts[nc++]=Bp;
      for(int a=1;a<nc;a++) for(int c=a;c>0 && cuts[c]<cuts[c-1];c--){ i128 t=cuts[c]; cuts[c]=cuts[c-1]; cuts[c-1]=t; }
      for(int c=0;c+1<nc;c++){ i128 lo=cuts[c], hi=cuts[c+1]; if(hi<=lo) continue;
        ll idx=0; for(int k=0;k<3;k++){ i128 a=q[k]+(lo>=th[k]?1:0); ll am=(ll)(a%H); if(am<0) am+=H; idx=idx*H+am; }
        pa[idx]+= (double)(hi-lo)/(double)Bp/(double)X; }
    }
    double s2=0; for(ll i=0;i<H*H*H;i++) s2+=pa[i]*pa[i];
    double Gam=(double)H*H*H*s2;
    /* interior indicators (gamma = 0 version of (I1)-(I3)) */
    int I1 = (T >= H*H), I2 = ((i128)T*H <= N), I3 = ((i128)H*H*H*H <= N);
    /* exact W(j,k,l) for |j|,|k|,|l| <= Nc, and the bounds */
    double sumW=0, worstG=0, worst4=0, worstL=0; int cnt=0;
    double complex *ey=malloc(sizeof(double complex)*X), *ez=malloc(sizeof(double complex)*X), *ec=malloc(sizeof(double complex)*X);
    for(ll n=n0;n<n1;n++){ i128 nn=n, c3=nn*nn*nn;
      i128 Y=((nn+r)*(nn+r)*(nn+r)-c3)%BT, Z=((nn+u)*(nn+u)*(nn+u)-c3)%BT, C=((i128)6*nn*r*u+(i128)3*r*u*(r+u))%BT;
      if(Y<0)Y+=BT; if(Z<0)Z+=BT; if(C<0)C+=BT;
      double y=(double)Y/(double)BT, z=(double)Z/(double)BT, c=(double)C/(double)BT;
      ey[n-n0]=cexp(2*M_PI*I*y); ez[n-n0]=cexp(2*M_PI*I*z); ec[n-n0]=cexp(2*M_PI*I*c); }
    double sumBound=0; int G=2*Nc+1;
    double complex *Wa=calloc((size_t)G*G*G,sizeof(double complex));
    double complex *py=malloc(sizeof(double complex)*G), *pz=malloc(sizeof(double complex)*G), *pc=malloc(sizeof(double complex)*G);
    for(ll t=0;t<X;t++){
      py[Nc]=pz[Nc]=pc[Nc]=1;
      for(int a=1;a<=Nc;a++){ py[Nc+a]=py[Nc+a-1]*ey[t]; pz[Nc+a]=pz[Nc+a-1]*ez[t]; pc[Nc+a]=pc[Nc+a-1]*ec[t];
        py[Nc-a]=conj(py[Nc+a]); pz[Nc-a]=conj(pz[Nc+a]); pc[Nc-a]=conj(pc[Nc+a]); }
      for(int a=0;a<G;a++) for(int bb=0;bb<G;bb++){ double complex tmp=py[a]*pz[bb]; double complex *w=Wa+((size_t)a*G+bb)*G;
        for(int c=0;c<G;c++) w[c]+=tmp*pc[c]; }
    }
    free(py); free(pz); free(pc);
    for(int j=-Nc;j<=Nc;j++) for(int k=-Nc;k<=Nc;k++) for(int l=-Nc;l<=Nc;l++){
      if(!j && !k && !l) continue;
      double complex s=Wa[((size_t)(j+Nc)*G+(k+Nc))*G+(l+Nc)];
      double W=cabs(s)/X, W2=W*W; sumW+=W2; cnt++;
      double bound2;
      ll qk = k? T/gcdll(T, 3*k*S) : 1;
      if(j){ /* Lemma G */
        double a0=fabs(3.0*j*r/((double)bmu*T)), rho=2*a0*X, qq=(double)qk;
        double Bd = sqrt(2.0/qq)*(4*qq*rho+1)*(12+2.26/sqrt(a0)+5.1*qq*(1+log(qq)))/X;
        bound2=Bd*Bd; if(W>Bd*(1+1e-9)) printf("  !! Lemma G violated j=%d k=%d l=%d W=%g bound=%g\n",j,k,l,W,Bd);
        if(W/Bd>worstG) worstG=W/Bd;
      } else if(k){ /* Lemma 4 of Q-CUBES */
        double q2 = (double)(qk%2? qk: qk/2);
        bound2 = 5*(1+log(q2))*(1/q2+1.0/X+q2/((double)X*X));
        if(W2>bound2*(1+1e-9)) printf("  !! Lemma 4 violated k=%d l=%d\n",k,l);
        if(W2/bound2>worst4) worst4=W2/bound2;
      } else { /* geometric sum */
        double fr = fabs(6.0*l*r*S/(double)T); fr -= floor(fr); if(fr>0.5) fr=1-fr;
        double Bd = fr>0? fmin(1.0, 1.0/(2*X*fr)) : 1.0; bound2=Bd*Bd;
        if(W>Bd*(1+1e-9)) printf("  !! geometric bound violated l=%d\n",l);
        if(W/Bd>worstL) worstL=W/Bd;
      }
      sumBound+=bound2;
    }
    free(ey); free(ez); free(ec); free(Wa);
    printf("p=%2d T=b^%-2d I1=%d I2=%d I3=%d  Gamma=%9.4f   sum_{0<|.|<=%d}|W|^2=%10.4g  (sum of per-term bounds %10.4g)"
           "  worst W/bound: LemmaG %.3f  Lemma4(sq) %.3f  geom %.3f\n",
           p,p+h,I1,I2,I3,Gam,Nc,sumW,sumBound,worstG,worst4,worstL);
    fflush(stdout);
  }
  free(pa); return 0;
}
