/* Adversarial search against Theorem D of Q-CUBES-TWOSIDED.md.
   D = E_n w(n) E_{x uniform} F1(x) conj F2(x+Y) conj F3(x+Z) F4(x+Y+Z+C)  (common translation, exact),
   computed through the carry automaton of v + sigma_k (v uniform on Z/M) for every theta-piece.
   Corner 1 carries a fixed flat block (quadratic digit phases e(d^2/b) on the h digits p..p+h-1 of the window);
   every other digit function at every corner (4*Wn - h unimodular functions) and the weight w(n) are free and
   chosen by exact coordinate ascent (D is linear in each digit function once w is fixed; w = conj phase of G(n)).
   Afterwards the proof's chain is evaluated on the optimiser:
     |D| <= T_mid = 4 sum_xi c*(xi) E|K_xi(a)|  <=  4(2+ln H) Gamma^(1/2) max_xi (E_a|K_xi|^2)^(1/2)
         <= 4(2+ln H) Gamma^(1/2) ||A1^||_inf .
   Usage: t3_adv b L D r S p h sweeps restarts seed
   Build: cc -O2 -o t3_adv t3_adv.c -lm                                                                       */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>
typedef __int128 i128; typedef long long ll; typedef double complex cx;
static ll ipow(ll b,int e){ ll r=1; while(e-->0) r*=b; return r; }
static unsigned long long rs=88172645463325252ULL;
static double urand(void){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return (rs>>11)*(1.0/9007199254740992.0); }

int b, Wn; ll X; int Ne;           /* elements = (n, theta-piece) */
unsigned char *sig;                /* Ne x 3 x Wn digits of sigma_2..4 */
double *wt; int *nid;              /* weight of element, index of n */
cx *phi;                           /* 4 x Wn x b */
#define PHI(k,j,d) phi[((k)*Wn+(j))*b+(d)]
int fixedj0, fixedh;

static void step(const unsigned char *sg, int j, const cx *a, cx *out){   /* out[s'] += a[s] T_j(s->s') */
  for(int s=0;s<8;s++){ if(a[s]==0) continue;
    for(int v=0;v<b;v++){
      int k2=(s>>2)&1,k3=(s>>1)&1,k4=s&1;
      int t2=v+sg[0*Wn+j]+k2, t3=v+sg[1*Wn+j]+k3, t4=v+sg[2*Wn+j]+k4;
      int d2=t2%b,d3=t3%b,d4=t4%b, s2=((t2>=b)<<2)|((t3>=b)<<1)|(t4>=b);
      cx f=PHI(0,j,v)*conj(PHI(1,j,d2))*conj(PHI(2,j,d3))*PHI(3,j,d4)/b;
      out[s2]+=a[s]*f; } }
}
static void corr_all(cx *G){   /* G[n] = sum over pieces wt * Corr */
  memset(G,0,sizeof(cx)*X);
  for(int e=0;e<Ne;e++){ cx a[8]={0},o[8]; a[0]=1; const unsigned char *sg=sig+(size_t)e*3*Wn;
    for(int j=0;j<Wn;j++){ memset(o,0,sizeof o); step(sg,j,a,o); memcpy(a,o,sizeof a); }
    cx c=0; for(int s=0;s<8;s++) c+=a[s]; G[nid[e]]+=wt[e]*c; }
}
static double objective(cx *G){ double t=0; for(ll n=0;n<X;n++) t+=cabs(G[n]); return t/X; }

int main(int argc,char**argv){
  if(argc<11){ fprintf(stderr,"args\n"); return 1; }
  b=atoi(argv[1]); int L=atoi(argv[2]), D=atoi(argv[3]); ll r=atoll(argv[4]), S=atoll(argv[5]);
  int p=atoi(argv[6]), h=atoi(argv[7]), sweeps=atoi(argv[8]), restarts=atoi(argv[9]); rs ^= (unsigned long long)atoll(argv[10])*2654435761ULL;
  int mu=L-D-3, ell=2*L+4*D; Wn=ell-mu; fixedj0=p; fixedh=h;
  ll bmu=ipow(b,mu), u=S*bmu, N=ipow(b,L), M=ipow(b,Wn), H=ipow(b,h);
  ll n0=ipow(b,L-1), n1=N-r-(u>0?u:0); if(u<0) n0-=u; X=n1-n0;
  int maxe=4*X; sig=malloc((size_t)maxe*3*Wn); wt=malloc(sizeof(double)*maxe); nid=malloc(sizeof(int)*maxe);
  /* law of the block increments a (for Gamma and the chain) : for each element also store a-tuple */
  i128 Bp=(i128)bmu*ipow(b,p);
  int *aidx=malloc(sizeof(int)*maxe*4); double *awt=malloc(sizeof(double)*maxe*4); int na=0;
  Ne=0;
  for(ll n=n0;n<n1;n++){
    i128 nn=n,c3=nn*nn*nn; i128 E[3]={(nn+r)*(nn+r)*(nn+r)-c3,(nn+u)*(nn+u)*(nn+u)-c3,(nn+r+u)*(nn+r+u)*(nn+r+u)-c3};
    /* theta pieces for the words */
    i128 cuts[5]; int nc=0; cuts[nc++]=0; i128 q[3],rr[3];
    for(int k=0;k<3;k++){ q[k]=E[k]/bmu; rr[k]=E[k]%bmu; if(rr[k]<0){rr[k]+=bmu;q[k]--;} if(rr[k]) cuts[nc++]=bmu-rr[k]; }
    cuts[nc++]=bmu;
    for(int a=1;a<nc;a++) for(int c=a;c>0&&cuts[c]<cuts[c-1];c--){ i128 t=cuts[c];cuts[c]=cuts[c-1];cuts[c-1]=t; }
    for(int c=0;c+1<nc;c++){ i128 lo=cuts[c],hi=cuts[c+1]; if(hi<=lo) continue;
      unsigned char *sg=sig+(size_t)Ne*3*Wn;
      for(int k=0;k<3;k++){ i128 ck=q[k]+((rr[k] && lo>=bmu-rr[k])?1:0); ll v=(ll)(ck%M); if(v<0) v+=M;
        for(int j=0;j<Wn;j++){ sg[k*Wn+j]=v%b; v/=b; } }
      wt[Ne]=(double)(hi-lo)/(double)bmu; nid[Ne]=(int)(n-n0); Ne++; }
    /* zeta pieces for the block law */
    nc=0; cuts[nc++]=0; i128 qb[3],rb[3];
    for(int k=0;k<3;k++){ qb[k]=E[k]/Bp; rb[k]=E[k]%Bp; if(rb[k]<0){rb[k]+=Bp;qb[k]--;} if(rb[k]) cuts[nc++]=Bp-rb[k]; }
    cuts[nc++]=Bp;
    for(int a=1;a<nc;a++) for(int c=a;c>0&&cuts[c]<cuts[c-1];c--){ i128 t=cuts[c];cuts[c]=cuts[c-1];cuts[c-1]=t; }
    for(int c=0;c+1<nc;c++){ i128 lo=cuts[c],hi=cuts[c+1]; if(hi<=lo) continue;
      for(int k=0;k<3;k++){ i128 a=qb[k]+((rb[k]&&lo>=Bp-rb[k])?1:0); ll am=(ll)(a%H); if(am<0) am+=H; aidx[na*4+k]=(int)am; }
      awt[na]=(double)(hi-lo)/(double)Bp/(double)X; na++; }
  }
  double *pa=calloc((size_t)H*H*H,sizeof(double)); for(int i=0;i<na;i++) pa[((ll)aidx[i*4]*H+aidx[i*4+1])*H+aidx[i*4+2]]+=awt[i];
  double Gam=0; for(ll i=0;i<H*H*H;i++) Gam+=pa[i]*pa[i]; Gam*=(double)H*H*H;
  ll T=ipow(b,p+h);
  printf("b=%d L=%d D=%d mu=%d window=%d r=%lld S=%lld block p=%d h=%d (T=b^%d; I1=%d I2=%d I3=%d) X=%lld elements=%d Gamma=%.4f\n",
     b,L,D,mu,Wn,r,S,p,h,p+h,(T>=H*H),((i128)T*H<=N),((i128)H*H*H*H<=N),X,Ne,Gam);
  phi=malloc(sizeof(cx)*4*Wn*b);
  /* flat block: A1(t) = prod e(t_i^2/b) */
  cx *A1=malloc(sizeof(cx)*H); double A1hat=0;
  int mode = argc>12? atoi(argv[12]) : 1;
  for(ll t=0;t<H;t++){ cx v=1; ll tt=t; for(int i=0;i<h;i++){ int d=tt%b; tt/=b; if(mode) v*=cexp(2*M_PI*I*(double)d*d/b);} A1[t]=v; }
  for(ll xi=0;xi<H;xi++){ cx s=0; for(ll t=0;t<H;t++) s+=A1[t]*cexp(-2*M_PI*I*(double)xi*t/H); if(cabs(s)/H>A1hat) A1hat=cabs(s)/H; }
  cx *G=malloc(sizeof(cx)*X), *om=malloc(sizeof(cx)*X);
  cx *beta=malloc(sizeof(cx)*(size_t)Ne*(Wn+1)*8);
  double best=0; cx *bestphi=malloc(sizeof(cx)*4*Wn*b);
  for(int rep=0;rep<restarts;rep++){
    /* start 0: all ones; start 1: all ones and the block of corners 2,3,4 copies corner 1's block;
       start 2: as 1 plus small random phases; later starts: uniformly random phases */
    for(int k=0;k<4;k++) for(int j=0;j<Wn;j++) for(int d=0;d<b;d++)
      PHI(k,j,d)= rep==0||rep==1 ? 1 : (rep==2 ? cexp(2*M_PI*I*0.1*urand()) : cexp(2*M_PI*I*urand()));
    if(rep>=1 && rep<=2) for(int k=1;k<4;k++) for(int j=p;j<p+h;j++) for(int d=0;d<b;d++) PHI(k,j,d)*= mode? cexp(2*M_PI*I*(double)d*d/b) : 1;
    for(int j=p;j<p+h;j++) for(int d=0;d<b;d++) PHI(0,j,d)= mode? cexp(2*M_PI*I*(double)d*d/b) : 1;
    corr_all(G); double obj=objective(G);
    for(int sw=0;sw<sweeps;sw++){
      for(ll n=0;n<X;n++){ double m=cabs(G[n]); om[n]= m>0? conj(G[n])/m : 1; }
      /* backward vectors */
      for(int e=0;e<Ne;e++){ cx *be=beta+(size_t)e*(Wn+1)*8; const unsigned char *sg=sig+(size_t)e*3*Wn;
        for(int s=0;s<8;s++) be[Wn*8+s]=1;
        for(int j=Wn-1;j>=0;j--){ for(int s=0;s<8;s++){ cx acc=0;
            for(int v=0;v<b;v++){ int k2=(s>>2)&1,k3=(s>>1)&1,k4=s&1; int t2=v+sg[j]+k2,t3=v+sg[Wn+j]+k3,t4=v+sg[2*Wn+j]+k4;
              int s2=((t2>=b)<<2)|((t3>=b)<<1)|(t4>=b);
              acc+=PHI(0,j,v)*conj(PHI(1,j,t2%b))*conj(PHI(2,j,t3%b))*PHI(3,j,t4%b)/b*be[(j+1)*8+s2]; }
            be[j*8+s]=acc; } } }
      /* forward sweep with coordinate updates */
      cx (*al)[8]=malloc(sizeof(cx)*8*Ne); for(int e=0;e<Ne;e++){ memset(al[e],0,sizeof(cx)*8); al[e][0]=1; }
      for(int j=0;j<Wn;j++){
        for(int k=0;k<4;k++){ if(k==0 && j>=p && j<p+h) continue;
          cx c[64]={0};
          for(int e=0;e<Ne;e++){ const unsigned char *sg=sig+(size_t)e*3*Wn; cx *be=beta+(size_t)e*(Wn+1)*8; cx we=om[nid[e]]*wt[e];
            for(int s=0;s<8;s++){ if(al[e][s]==0) continue;
              for(int v=0;v<b;v++){ int k2=(s>>2)&1,k3=(s>>1)&1,k4=s&1; int t2=v+sg[j]+k2,t3=v+sg[Wn+j]+k3,t4=v+sg[2*Wn+j]+k4;
                int d[4]={v,t2%b,t3%b,t4%b}; int s2=((t2>=b)<<2)|((t3>=b)<<1)|(t4>=b);
                cx f[4]={PHI(0,j,d[0]),conj(PHI(1,j,d[1])),conj(PHI(2,j,d[2])),PHI(3,j,d[3])};
                cx rest=we*al[e][s]*be[(j+1)*8+s2]/b; for(int kk=0;kk<4;kk++) if(kk!=k) rest*=f[kk];
                c[d[k]]+=rest; } } }
          for(int dd=0;dd<b;dd++){ double m=cabs(c[dd]); if(m>0) PHI(k,j,dd)= (k==1||k==2)? c[dd]/m : conj(c[dd])/m; }
        }
        for(int e=0;e<Ne;e++){ cx o[8]={0}; step(sig+(size_t)e*3*Wn,j,al[e],o); memcpy(al[e],o,sizeof o); }
      }
      free(al);
      corr_all(G); obj=objective(G);
    }
    if(obj>best){ best=obj; memcpy(bestphi,phi,sizeof(cx)*4*Wn*b); }
    printf("  restart %d: |D| = %.6f\n",rep,obj); fflush(stdout);
  }
  memcpy(phi,bestphi,sizeof(cx)*4*Wn*b); corr_all(G);
  for(ll n=0;n<X;n++){ double m=cabs(G[n]); om[n]= m>0? conj(G[n])/m : 1; }
  /* the actual box B with the same weight, for illustration */
  cx Bsum=0; ll Mq=M;
  for(ll n=n0;n<n1;n++){ ll hk[4]={0,r,u,r+u}; cx pr=om[n-n0];
    for(int k=0;k<4;k++){ i128 m=(i128)(n+hk[k]); i128 xv=(m*m*m/bmu)%Mq; ll v=(ll)xv; cx f=1;
      for(int j=0;j<Wn;j++){ f*=PHI(k,j,v%b); v/=b; } pr*= (k==1||k==2)? conj(f): f; }
    Bsum+=pr; }
  double absB=cabs(Bsum)/X;
  if(argc>11 && atoi(argv[11])==1){   /* brute-force validation of the automaton: E_V over V mod b^ell */
    ll Q=ipow(b,ell); cx tot=0, aut=0;
    for(ll n=0;n<X;n++) aut+=om[n]*G[n];
    for(ll n=n0;n<n1;n++){ ll hk[4]={0,r,u,r+u}; cx sn=0;
      for(ll V=0;V<Q;V++){ cx pr=1;
        for(int k=0;k<4;k++){ i128 m=(i128)(n+hk[k]); ll v=(ll)(((m*m*m+V)/bmu)%M); cx f=1;
          for(int j=0;j<Wn;j++){ f*=PHI(k,j,v%b); v/=b; } pr*= (k==1||k==2)? conj(f): f; }
        sn+=pr; }
      tot+=om[n-n0]*sn/(double)Q; }
    printf("  validation: automaton D = %.12f%+.12fi, brute force over V mod b^ell = %.12f%+.12fi\n",
       creal(aut)/X,cimag(aut)/X,creal(tot)/X,cimag(tot)/X);
  }
  /* proof chain on the optimiser */
  cx *Ak[4]; for(int k=1;k<4;k++){ Ak[k]=malloc(sizeof(cx)*H);
    for(ll t=0;t<H;t++){ cx v=1; ll tt=t; for(int i=0;i<h;i++){ v*=PHI(k,p+i,tt%b); tt/=b; } Ak[k][t]=v; } }
  double Tmid=0, maxEK=0, maxEK2=0;
  /* Parseval form of E_a|K_xi(a)|^2 over independent uniform a: sum_s |A1^(-xi-s)|^2 g(s), g = |B2^|^2*|B3^|^2*|B4^|^2 */
  double *P1=malloc(sizeof(double)*H), *Pb[4], *g=calloc(H,sizeof(double)), *g2=calloc(H,sizeof(double));
  for(int k=0;k<4;k++){ Pb[k]=malloc(sizeof(double)*H);
    for(ll et=0;et<H;et++){ cx s=0; for(ll t=0;t<H;t++){ cx v= k==0? A1[t] : ((k==1||k==2)? conj(Ak[k][t]) : Ak[k][t]); s+=v*cexp(-2*M_PI*I*(double)et*t/H);} Pb[k][et]=cabs(s/H)*cabs(s/H); } }
  for(ll x=0;x<H;x++) for(ll y=0;y<H;y++) g2[(x+y)%H]+=Pb[1][x]*Pb[2][y];
  for(ll x=0;x<H;x++) for(ll y=0;y<H;y++) g[(x+y)%H]+=g2[x]*Pb[3][y];
  for(ll xi=0;xi<H;xi++){
    double cst = xi==0? 1.0 : fmin(1.0, 1.0/(2.0*H*fmin((double)xi/H,1.0-(double)xi/H)));
    double EK=0;
    for(int i=0;i<na;i++){ cx s=0; for(ll t=0;t<H;t++) s+=cexp(2*M_PI*I*(double)xi*t/H)*A1[t]*conj(Ak[1][(t+aidx[i*4])%H])*conj(Ak[2][(t+aidx[i*4+1])%H])*Ak[3][(t+aidx[i*4+2])%H];
      EK+=awt[i]*cabs(s)/H; }
    /* E_a |K_xi(a)|^2 over independent uniform a, by Parseval = sum |A1^(..)|^2 ... computed directly when H small */
    double EK2=0;
    for(ll s=0;s<H;s++){ ll idx=((-xi-s)%H+2*H)%H; EK2+=Pb[0][idx]*g[s]; }
    if(H<=9){ double bf=0; for(ll a2=0;a2<H;a2++) for(ll a3=0;a3<H;a3++) for(ll a4=0;a4<H;a4++){ cx s=0;
        for(ll t=0;t<H;t++) s+=cexp(2*M_PI*I*(double)xi*t/H)*A1[t]*conj(Ak[1][(t+a2)%H])*conj(Ak[2][(t+a3)%H])*Ak[3][(t+a4)%H];
        bf+=cabs(s/H)*cabs(s/H); } bf/=(double)H*H*H;
      if(fabs(bf-EK2)>1e-9) printf("  !! Parseval form mismatch xi=%lld: %g vs %g\n",xi,bf,EK2); }
    Tmid+=4*cst*EK; if(EK>maxEK) maxEK=EK; if(EK2>maxEK2) maxEK2=EK2;
  }
  double lnH=log((double)H);
  printf("RESULT b=%d L=%d p=%d h=%d: |D|max=%.6f  ||A1^||=%.5f  |D|/||A1^||=%.3f  Gamma=%.3f  |B_w|=%.4f\n",b,L,p,h,best,A1hat,best/A1hat,Gam,absB);
  printf("  chain: |D|/T_mid=%.4f   maxE|K|/(Gamma^.5 * max(E_a|K|^2)^.5)=%.4f   max(E_a|K|^2)^.5/||A1^||=%.4f   |D|/(4(2+lnH)Gamma^.5||A1^||)=%.5f\n",
     best/Tmid, maxEK/(sqrt(Gam)*sqrt(maxEK2)), sqrt(maxEK2)/A1hat, best/(4*(2+lnH)*sqrt(Gam)*A1hat));
  return 0;
}
