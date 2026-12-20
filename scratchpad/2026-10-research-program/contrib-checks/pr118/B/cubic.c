/* PR118 referee B: §3 and (8) tests.
 (i)  DS(L,xi) = sum_{1<=h,k<L} F_L(hk xi), F_L(t)=min(L,1/(2||t||)), xi = a/r + nu, gcd(a,r)=1, r<=L, L^2|nu|<1/2:
      per h: sum_{q nmid k} F <= 2(L+q)Lam ; multiples part total <= tau(r) Lam^2/(2|nu|)  (proof: tau Lam^2/|nu|), Lam=1+ln L
 (ii) actual cubic sums e(P(m)), P = xi m^3/6 + g2 m^2 + g1 m (exact rational parts): (4) with delta=|sum|/L, exact DS (L<=2048)
 (iii) chain: whole interval M, bisect keeping a child with delta_child>=delta_0 down to <2*L0; Dirichlet at the bottom with
      parameter Q0; going up, test lifting inequality delta0^4 <= 10/L + 16/L^3 [sum_h 2(L+q_h)Lam + tau(r)Lam^2/(2|nu|)]
      wherever L^2|nu|<1/2 (the hypothesis), and report L^3|nu| along the chain.
 (iv) (8): ||2qB|| <= q/(dM) + 12 M ||2qA|| for quadratic sums of length N<=M, all q<=min(M,300). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
typedef __int128 i128;
static unsigned long long rs=0x9E3779B97F4A7C15ULL; static unsigned long long rnd64(void){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return rs;}
static double rnd(void){ return (rnd64()>>11)*(1.0/9007199254740992.0);}
static long gcdl(long a,long b){ if(a<0)a=-a; if(b<0)b=-b; while(b){long t=a%b;a=b;b=t;} return a;}
static long tau(long n){ long c=0; for(long d=1;d*d<=n;d++) if(n%d==0) c+= (d*d==n)?1:2; return c;}
static double dist(double x){ x-=floor(x); return x<1-x?x:1-x;}
/* frac(n*xi) for xi=a/r+nu exactly-ish */
static double fx(long long n,long a,long r,double nu){ long long m = (long long)(((i128)n*a)%r); if(m<0)m+=r; return (double)m/r + n*nu; }
static double FL(double t,long L){ double d=dist(t); if(d*2*L<=1) return (double)L; return 1/(2*d);}
/* phase of P(m) with xi = A3/r + nu, gamma3 = xi/6 : A3 m^3/(6r) + nu m^3/6 + A2 m^2/s2 + A1 m/s1 */
typedef struct { long A3,r; double nu; long A2,s2,A1,s1; } Poly;
static double phase(const Poly*p,long long m){ i128 mm=m; long long t3 = (long long)((((mm*mm)%(6*(i128)p->r))*mm*p->A3)%(6*(i128)p->r));
  long long t2 = (long long)((((mm*mm)%p->s2)*p->A2)%p->s2); long long t1=(long long)((mm*p->A1)%p->s1);
  double nm = fmod(p->nu*(double)m*(double)m,6.0); double c3 = fmod(nm*(double)m/6.0,1.0);
  return (double)t3/(6.0*p->r) + c3 + (double)t2/p->s2 + (double)t1/p->s1; }
static double complex bsum(const Poly*p,long long x,long L){ double complex s=0; for(long m=0;m<L;m++) s+=cexp(2*M_PI*I*phase(p,x+m)); return s;}
int main(void){
  /* (i) */
  long Ls[]={64,200,509,1000,2000}; long rr[]={1,2,3,6,12,60,360,720,840,997,512,0}; double nus[]={0.49,-0.49,1e-3,-1e-3,1e-6,1e-9};
  double worst1=0,worst2=0,worstDS=0; long cnt=0; long w1L=0,w1r=0,w1h=0; double w1nu=0;
  for(int li=0;li<5;li++) for(int ri=0;ri<12;ri++) for(int ni=0;ni<6;ni++){ long L=Ls[li]; long r=rr[ri]; if(r==0) r=1+rnd64()%L; if(r>L) continue;
      long a; do{ a=rnd64()%r; }while(gcdl(a,r)!=1 && r>1); if(r==1)a=0;
      double nup = nus[ni]/((double)L*L); if(ni>=4) nup = nus[ni]; double Lam=1+log((double)L);
      if ((double)L*L*fabs(nup) >= 0.5) continue;   /* hypothesis on nu = r xi - a (proof's nu) */
      double nu = nup/r;                            /* xi = a/r + nu  (offset of xi itself) */
      double mult=0, DS=0, B1=0;
      for(long h=1;h<L;h++){ long g=gcdl(h,r), q=r/g; double p1=0; for(long k=1;k<L;k++){ double v=FL(fx((long long)h*k,a,r,nu),L); DS+=v; if(k%q) p1+=v; else mult+=v; }
        double b1=2.0*(L+q)*Lam; if(p1/b1>worst1){ worst1=p1/b1; w1L=L; w1r=r; w1h=h; w1nu=nu; } B1+=b1; }
      double b2 = tau(r)*Lam*Lam/(2*fabs(nup)); if(mult/b2>worst2) worst2=mult/b2; double B=B1+b2; if(DS/B>worstDS) worstDS=DS/B; cnt++; }
  printf("(i) worst per-h case L=%ld r=%ld h=%ld nu=%.3g\n",w1L,w1r,w1h,w1nu); printf("(i) %ld cases: max ratio  sum_{q nmid k}F / 2(L+q)Lam = %.4f ; multiples / (tau Lam^2/(2|nu|)) [proof allows twice this] = %.4f ; DS / bound = %.4f\n",cnt,worst1,worst2,worstDS); fflush(stdout);
  if(getenv("ONLY_I")) return 0;
  /* (ii) (4) on actual blocks, exact DS */
  { double worst=0; long n=0; for(int t=0;t<300;t++){ long L = 64 + rnd64()%1985; Poly p; long rch[]={1,2,3,5,6,12,30,97}; p.r=rch[rnd64()%8]; p.A3=rnd64()%(6*p.r);
      p.nu = (rnd()-0.5)*pow(10,-(double)(rnd64()%12)); p.s2 = (t%3==0)?1: 1+rnd64()%100000; p.A2 = rnd64()%p.s2; p.s1 = (t%3==0)?1: 1+rnd64()%100000; p.A1=rnd64()%p.s1;
      long long x0 = rnd64()%1000000; double complex s=bsum(&p,x0,L); double d=cabs(s)/L;
      /* xi = A3/r + nu as rational (A3 mod r may not be reduced): use reduced */
      long a=p.A3% p.r, r=p.r; long gg=gcdl(a,r); if(gg==0) gg=r; long ar=a/gg, rr2=r/gg; if(a==0){ar=0;rr2=1;}
      double DS=0; for(long h=1;h<L;h++) for(long k=1;k<L;k++) DS+=FL(fx((long long)h*k,ar,rr2,p.nu),L);
      double rhs = 10.0/L + 16.0*DS/((double)L*L*L); double rat = pow(d,4)/rhs; if(rat>worst) worst=rat; n++; }
    printf("(ii) %ld blocks: max delta^4 / (10/L + 16 DS/L^3) = %.4g\n",n,worst); fflush(stdout); }
  /* (iii) chain */
  { long long M = 1LL<<22; long L0 = 512; printf("(iii) chain, M=2^22, bottom length in [%ld,%ld)\n",L0,2*L0);
    struct { long A3,r; double nuM3; long s2; } cs[] = { {0,1,1.0,1},{0,1,30.0,1},{1,1,0,1},{1,5,3.0,1},{5,12,0.5,1},{7,12,50.0,7919},{1,97,2.0,1},{3,7,1e4,1},
       {1,1,1e6,1},{2,5,-20.0,1},{1,30,0.0,1},{11,60,1.0,104729} };
    for(int c=0;c<12;c++){ Poly p; p.A3=cs[c].A3; p.r=cs[c].r; /* xi = 6*gamma3 ; we set gamma3 = A3/(6r)+nu/6 -> xi = A3/r + nu */
      p.nu = cs[c].nuM3/((double)M*M*M); p.s2=cs[c].s2; p.A2 = p.s2>1? 1+rnd64()%(p.s2-1):0; p.s1=1; p.A1=0;
      /* adversarial variant: xi near a/r at short scale but = A3/r + 1/(r*s) */
      double complex tot = bsum(&p,0,M); double d0=cabs(tot)/M; long long x=0; long L=M; double complex S=tot;
      long long xs[64]; long Lsz[64]; int lev=0; xs[0]=0; Lsz[0]=M;
      while(L>=2*L0){ long l1=L/2, l2=L-l1; double complex s1=bsum(&p,x,l1); double complex s2=S-s1;
        if(cabs(s1)>=d0*l1){ S=s1; L=l1; } else if (cabs(s2)>=d0*l2){ x+=l1; S=s2; L=l2; } else { printf("  no large child?!\n"); break; }
        lev++; xs[lev]=x; Lsz[lev]=L; }
      /* Dirichlet at bottom: Q0 = L (R = L^2 scaled) */
      long Q0=L; long rbest=0; double xi_a = (double)(p.A3%p.r)/p.r; long A3r=p.A3%p.r; 
      for(long q=1;q<=Q0;q++){ double v = dist(fx(q,A3r,p.r,p.nu)); if(v<=1.0/(Q0+1)){ rbest=q; break; } }
      long r=rbest; double qx = fx(r,A3r,p.r,p.nu); long a = (long)floor(qx+0.5) ; (void)xi_a;
      /* nu_r = r*xi - nearest integer */
      double nur = qx - floor(qx+0.5);
      printf("  case %2d: xi=%ld/%ld+%.3g  delta0=%.4f  bottom L=%ld  Dirichlet r=%ld nu_r=%.3g\n",c,A3r,p.r,p.nu,d0,L,r,nur);
      double worst=0; for(int j=lev;j>=0;j--){ long LL=Lsz[j]; double Lam=1+log((double)LL); double L3n = pow((double)LL,3)*fabs(nur);
        int hyp = (double)LL*LL*fabs(nur) < 0.5 && r<=LL; double B1=0; for(long h=1;h<LL;h++){ long q=r/gcdl(h,r); B1+=2.0*(LL+q)*Lam; }
        double rhs = 10.0/LL + 16.0/pow((double)LL,3)*(B1 + (nur!=0? tau(r)*Lam*Lam/(2*fabs(nur)) : INFINITY));
        double dl = cabs(bsum(&p,xs[j],LL))/LL; double rat = pow(dl,4)/rhs; if(hyp && rat>worst) worst=rat;
        if(j==lev || j==0 || j%4==0) printf("     L=%8ld delta=%.4f L^3|nu|=%.3g hyp=%d delta^4/rhs=%.3g\n",LL,dl,L3n,hyp,rat); }
      printf("     max delta^4/rhs over levels with hypothesis = %.4g\n",worst); fflush(stdout); } }
  /* (iv) (8) */
  { double worst=0; long n=0; for(int t=0;t<3000;t++){ long M=10+rnd64()%3000; long N = (t%4==0)? 1+rnd64()%20 : 1+rnd64()%M;
      long q0=1+rnd64()%50; double A = (t%2)? (double)(rnd64()%(2*q0))/(2*q0) + (rnd()-0.5)*pow(10,-(double)(2+rnd64()%8)) : rnd();
      double B = (t%3)? (double)(rnd64()%(2*q0))/(2*q0) + (rnd()-0.5)*pow(10,-(double)(1+rnd64()%6)): rnd();
      double complex s=0; for(long x=0;x<N;x++){ double ph = fmod(A*(double)x*x + B*x,1.0); s+=cexp(2*M_PI*I*ph);} double dM=cabs(s); if(dM<=0) continue;
      long qmax = M<300?M:300; for(long q=1;q<=qmax;q++){ double lhs=dist(2*q*B); double rhs = q/dM + 12.0*M*dist(2*q*A); double rat=lhs/rhs; if(rat>worst) worst=rat; n++; } }
    printf("(iv) %ld (sum,q) pairs: max ||2qB|| / (q/(dM)+12M||2qA||) = %.4f\n",n,worst); }
  return 0; }
