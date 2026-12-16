/* Reading A: independent ledger for XII-15 Theorem S. Written from the text of PROOF.md only. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

typedef long double LD;
static const LD PI = 3.14159265358979323846264338327950288L;
static long NT = 400000; /* terms */

/* U_{a,beta}: Uhat(n) = sin(pi a n) sin(pi beta n)/(pi^2 beta n^2). Upper bounds for S0, S12. */
static void norms(LD a, LD be, LD *S0, LD *S12) {
  LD s0 = 0, s12 = 0;
  for (long n = 1; n <= NT; n++) {
    LD v = fabsl(sinl(PI * a * n) * sinl(PI * be * n)) / (PI * PI * be * (LD)n * n);
    s0 += v; s12 += sqrtl((LD)n) * v;
  }
  *S0 = (2 * s0 + 2 / (PI * PI * be * NT)) * (1 + 1e-12L);
  *S12 = (2 * s12 + 4 / (PI * PI * be * sqrtl((LD)NT))) * (1 + 1e-12L);
}
static void Bs(LD aU, LD bU, LD aP, LD bP, LD *B0, LD *B1, LD *s0U, LD *s12U, LD *s0P, LD *s12P) {
  LD a, b, c, d;
  norms(aU, bU, &a, &b); norms(aP, bP, &c, &d);
  LD w = aU, p = aP;
  *B0 = (w + a) * (1 - p + c) - w * (1 - p);
  *B1 = b * (1 - p + c) + (w + a) * d;
  if (s0U) { *s0U = a; *s12U = b; *s0P = c; *s12P = d; }
}
static LD Lam(LD a0, LD e1, LD Q1) {
  return a0 - (PI * PI / 6) * a0 * e1 * e1 - (1 / (3 * a0 * Q1 * Q1)) * (1 + (PI * PI / 4) * e1 * e1);
}
static int dmax(int g) { int t[] = {0, 1, 2, 3, 8, 5, 6, 7, 8, 27, 10, 11, 24, 13}; return t[g]; }
static int rad(int g) { int r = 1; for (int p = 2; p <= g; p++) if (g % p == 0) { int q = 1; for (int k = 2; k < p; k++) if (p % k == 0) q = 0; if (q) r *= p; } return r; }

/* pass 1 at bar alpha */
static void pass1(int g, LD m, LD alpha, LD a0, LD be, LD ga, LD Q1, LD kap) {
  LD d = dmax(g);
  LD iota = alpha - 5 / m;
  LD E = ceill(alpha * m), T = floorl((E - 5) / 2);
  LD e1 = m / (kap * T);
  LD L = Lam(a0, e1, Q1);
  LD B0, B1, s0U, s12U, s0P, s12P;
  Bs((iota - be) * g, be * g, (a0 + ga) * g + 2 * g / m, ga * g, &B0, &B1, &s0U, &s12U, &s0P, &s12P);
  LD lhs = g * (iota - be - a0 - ga - 2 / m) * L;
  LD r2 = sqrtl(m) / T * B0;
  LD rhs = powl(d / m, 0.25L) * B1 + r2;
  LD mstar = d * powl(B1 / (lhs - r2), 4);
  printf("P1 g=%d d=%.0Lf m=%.3Le Lam-=%.6Lf w+S0U=%.4Lf S12U=%.4Lf 1-p+S0P=%.4Lf S12P=%.4Lf B0=%.4Lf B1=%.4Lf lhs=%.5Le rhs=%.5Le ok=%d m*~%.3Le\n",
         g, d, m, L, (iota - be) * g + s0U, s12U, 1 - ((a0 + ga) * g + 2 * g / m) + s0P, s12P, B0, B1, lhs, rhs, lhs > rhs, mstar);
}

/* pass 2: returns margin lhs - rhs (positive = (L2) fails = case excluded). */
static LD pass2(int g, int Q, LD u, LD m, LD alpha, LD d, int verbose, LD *mstar) {
  LD rho = 0.0005L;
  LD a1 = alpha - 2 * rho - 9 / m, iota = alpha - 5 / m;
  LD tq = 1 - a1 * u; if (tq < 0) tq = 0;
  LD S = iota - tq / (2 * Q) - u / (2 * m);
  LD be = 0.26L * S, ga = 0.26L * S, nu = 0.03L * S;
  LD tb = tq / (2 * Q) + u / (2 * m) + nu;
  LD T2 = floorl(m * fminl(nu / u, rho / Q));
  int adm = (g * tb < 1) && ((tb + 2 * ga) * g + 2 * g / m < 1) && T2 >= 1 && S > 0 && be <= iota - be;
  if (!adm) { if (verbose) printf("P2 g=%d Q=%d u=%.0Lf NOT ADMISSIBLE S=%.5Lf\n", g, Q, u, S); return -1; }
  LD B0, B1;
  Bs((iota - be) * g, be * g, (tb + ga) * g + 2 * g / m, ga * g, &B0, &B1, 0, 0, 0, 0);
  LD pim = g * (iota - be - tb - ga - 2 / m);
  LD r2 = sqrtl(m) / T2 * B0;
  LD rhs = sqrtl((LD)Q) * powl(d / m, 0.25L) * B1 + r2;
  *mstar = d * powl(sqrtl((LD)Q) * B1 / pim, 4); /* ignoring r2 */
  if (verbose) printf("P2 g=%d Q=%d u=%.0Lf S=%.6Lf tb=%.6Lf B0=%.3Lf B1=%.3Lf pi-=%.5Le rhs=%.5Le excl=%d m*~%.3Le\n",
                      g, Q, u, S, tb, B0, B1, pim, rhs, pim > rhs, *mstar);
  return pim - rhs;
}


static LD ALPHA_MUP=0.1L;
static LD uhat(LD a, LD be, long n){ if(n==0) return a; return fabsl(sinl(PI*a*n)*sinl(PI*be*n))/(PI*PI*be*(LD)n*n); }
static long gcdl(long a,long b){ if(a<0)a=-a; while(b){long t=a%b;a=b;b=t;} return a; }
/* generic two-dim step: returns mu' */
static LD mup(int g,int Q,LD u,LD m,LD d,LD be,LD ga,LD nu,LD *tbo,LD *wo,LD *po,LD *pas){
  LD rho=0.0005L, alpha=ALPHA_MUP; LD a1=alpha-2*rho-9/m, iota=alpha-5/m;
  LD tq=1-a1*u; if(tq<0)tq=0; LD tb=tq/(2*Q)+u/(2*m)+nu;
  LD T2=floorl(m*fminl(nu/u,rho/Q));
  LD aU=(iota-be)*g,bU=be*g,aP=(tb+ga)*g+2*g/m,bP=ga*g;
  if(aP+bP>=1){ printf("inadmissible P support\n"); }
  LD B0,B1; Bs(aU,bU,aP,bP,&B0,&B1,0,0,0,0);
  *tbo=tb; *wo=aU; *po=aP; pas[0]=aU;pas[1]=bU;pas[2]=aP;pas[3]=bP;
  return aU*(1-aP)-sqrtl((LD)Q)*powl(d/m,0.25L)*B1-sqrtl(m)/T2*B0;
}
static void mode4(void){
  LD m=2e17L, tb,w,p,pa[4];
  LD mn=1e9; LD worstres=0;
  for(int Q=1;Q<=5;Q++) for(int t=1;t<=8;t++){
    LD mu=mup(1,Q,t,m,1,.01L,.04L,.002L,&tb,&w,&p,pa);
    LD N0=0.5294L/mu; LD res=N0*N0*N0*Q*Q*Q*t*(LD)(t*t+Q*Q);
    if(res>worstres)worstres=res;
    if(mu<mn)mn=mu;
    printf("P3 Q=%d tau=%d mu'=%.5Lf N0=%.3Lf res=%.3Le\n",Q,t,mu,N0,res);
  }
  printf("P3 min mu'=%.5Lf  N0max=%.4Lf worst resultant bound=%.4Le\n",mn,0.5294L/mn,worstres);
  /* Prop 4 */
  { LD rho=.0005L,alpha=.1L,a1=alpha-2*rho-9/m,iota=alpha-5/m,be=.01L,ga=.01L,nu=.002L; int Q=1; LD u=8;
    LD tq=1-a1*u; LD tbb=tq/2+u/(2*m)+nu; LD T2=floorl(m*fminl(nu/u,rho/Q));
    LD aU=iota-be,bU=be,aP=tbb+ga+2/m,bP=ga; LD B0,B1; Bs(aU,bU,aP,bP,&B0,&B1,0,0,0,0);
    LD pim=aU-aP*(aU+bU+0.25L); LD rhs=powl(1/m,.25L)*B1+sqrtl(m)/T2*B0;
    printf("P4 tb=%.5Lf p=%.5Lf pi-=%.5Lf rhs=%.5Lf B1=%.3Lf excl=%d\n",tbb,aP,pim,rhs,B1,pim>rhs); }
  /* Prop 5 */
  LD gs[4]={0,.04L,.01L,.01L};
  for(int Q=1;Q<=3;Q++){
    LD mu=mup(1,Q,Q,m,1,.006L,gs[Q],.002L,&tb,&w,&p,pa);
    LD Lv=0; long J=2000000; for(long j=1;j<=J;j++) Lv+=2*sqrtl((LD)j)*uhat(pa[0],pa[1],j)*uhat(pa[2],pa[3],j);
    Lv+= 2*2/(PI*PI*sqrtl((LD)J)); /* tail: sum_{j>J} j^{1/2}/(pi^2 j^2) *2 */
    LD rmax=(Lv/mu)*(Lv/mu);
    printf("P5 Q=%d mu'=%.5Lf Lambda(v0)=%.4Lf rmax=%.3Lf survivors:",Q,mu,Lv,rmax);
    for(long r=1;r<=(long)rmax;r++){ LD s=0; for(long j=1;j<=J;j++) s+=2*uhat(pa[0],pa[1],j)*uhat(pa[2],pa[3],j)*sqrtl((LD)gcdl(j,r)/r);
      s+=2/(PI*PI*J); if(s>=mu) printf(" %ld(%.4Lf)",r,s); else printf(" [%ld:%.4Lf]",r,s);}
    printf("\n");
  }
}
static void mode5(void){ /* Prop 7 at 1e16 */
  LD m=1e16L; LD alpha=.1L,a1=alpha-.001L-9/m; int cnt=0; LD mn=1e9,wr=0;
  for(int g=2;g<=9;g++){ int st=(g==8)?8:rad(g); for(int u=st;u<=10;u+=st) for(int Q=1;2*Q+u<=10;Q++){
    LD tq=1-a1*u; if(tq<0)tq=0; LD t0=tq/(2*Q)+u/(2*m);
    if(g*t0>0.98L){ printf("P7 keep g=%d Q=%d tau=%d g*t0=%.4Lf\n",g,Q,g*u,g*t0); continue;}
    cnt++; LD room=1.0L/g-t0; LD nu=fminl(.002L,room/10), ga=fminl(.04L,.3L*room);
    LD tb,w,p,pa[4]; LD d=dmax(g);
    LD mu=mup(g,Q,u,m,d,.01L,ga,nu,&tb,&w,&p,pa);
    LD N0=.5294L/mu; LD tau=g*u; LD res=N0*N0*N0*Q*Q*Q*tau*(tau*tau+(LD)Q*Q*g*g*g);
    if(mu<mn)mn=mu; if(res>wr)wr=res;
    printf("P7 g=%d Q=%d tau=%.0Lf g*t0=%.4Lf g*tb=%.4Lf mu'=%.5Lf N0=%.3Lf res=%.3Le\n",g,Q,tau,g*t0,g*tb,mu,N0,res);
  }}
  printf("P7 classes=%d min mu'=%.5Lf worst res=%.3Le\n",cnt,mn,wr);
}

static void mode6(LD m){ /* bar 3/40 */
  LD al=.075L;
  for(int g=2;g<=13;g++) pass1(g,m,al,.026L,.012L,.009L,80,400);
  for(int g=2;g<=13;g++){ LD d=dmax(g); int step=(g==8)?8:rad(g);
    LD wm=0; int wq=0,wu=0,nc=0,nf=0;
    for(int Q=1;Q<=80;Q++){
      for(int u=step;u<=14;u+=step){ if(2*Q+u<14) continue; LD ms; LD mg=pass2(g,Q,u,m,al,d,0,&ms); nc++;
        if(mg<=0){nf++; pass2(g,Q,u,m,al,d,1,&ms);} if(ms>wm){wm=ms;wq=Q;wu=u;} }
      { int ub=(400/step)*step; LD ms; LD mg=pass2(g,Q,ub,m,al,d,0,&ms); nc++; if(mg<=0){nf++; pass2(g,Q,ub,m,al,d,1,&ms);} if(ms>wm){wm=ms;wq=Q;wu=ub;} }
    }
    printf("A075 PASS2 g=%d m=%.1Le cases=%d failures=%d worst m*~%.3Le at Q=%d u=%d\n",g,m,nc,nf,wm,wq,wu);
    LD ms; pass2(g,wq,wu,m,al,d,1,&ms);
  }
}

static int iscube_ratio(long num,long den){ /* num/den rational cube? */
  long gg=gcdl(num,den); num/=gg; den/=gg;
  long c=lround(cbrt((double)num)), e=lround(cbrt((double)den));
  return c*c*c==num && e*e*e==den; }
static LD M7=1e20L;
static void mode7(void){
  LD m=M7, alpha=.075L; ALPHA_MUP=alpha; LD a1=alpha-.001L-9/m; int cnt=0,keep=0,cub=0; LD mn=1e9,wr=0;
  for(int g=2;g<=12;g++){ int st=(g==8)?8:rad(g); for(int u=st;u<=13;u+=st) for(int Q=1;2*Q+u<=13;Q++){
    LD tq=1-a1*u; if(tq<0)tq=0; LD t0=tq/(2*Q)+u/(2*m);
    int cube=iscube_ratio((long)u*u,(long)Q*Q*g);
    if(g*t0>0.98L){ keep++; printf("A7 keep g=%d Q=%d tau=%d g*t0=%.4Lf cube=%d\n",g,Q,g*u,g*t0,cube); continue;}
    if(cube){ cub++; printf("A7 cube g=%d Q=%d tau=%d g*t0=%.4Lf\n",g,Q,g*u,g*t0); continue;}
    cnt++; LD room=1.0L/g-t0; LD nu=fminl(.002L,room/10), ga=fminl(.04L,.3L*room);
    LD tb,w,p,pa[4]; LD d=dmax(g);
    LD mu=mup(g,Q,u,m,d,.01L,ga,nu,&tb,&w,&p,pa);
    LD N0=.5294L/mu; LD tau=g*u; LD res=N0*N0*N0*Q*Q*Q*tau*(tau*tau+(LD)Q*Q*g*g*g);
    if(mu<mn)mn=mu; if(res>wr)wr=res;
    printf("A7 excl g=%d Q=%d tau=%.0Lf g*t0=%.4Lf mu'=%.5Lf res=%.3Le %s\n",g,Q,tau,g*t0,mu,res, mu>0?"":"MU<=0!");
  }}
  printf("A7 excluded=%d kept(g*t0>0.98)=%d cube=%d total=%d min mu'=%.5Lf worst res=%.3Le\n",cnt,keep,cub,cnt+keep+cub,mn,wr);
}
int main(int argc, char **argv) {
  int mode = atoi(argv[1]);
  if (argc > 2) NT = atol(argv[2]);
  if (mode == 1) { /* pass 1, bar 1/10 */
    pass1(1, 2e17L, 0.1L, .035L, .016L, .012L, 60, 300);
    pass1(1, 1.62e17L, 0.1L, .035L, .016L, .012L, 60, 300);
    for (int g = 2; g <= 10; g++) pass1(g, 1e16L, 0.1L, .035L, .016L, .012L, 60, 300);
  }
  if (mode == 2) { /* pass 2 at bar 1/10: g=1 at 2e17, g>=2 at 1e16 */
    for (int g = 1; g <= 10; g++) {
      LD m = g == 1 ? 2e17L : 1e16L; LD d = dmax(g);
      int step = (g == 8) ? 8 : rad(g);
      LD worst = 1e9, wm = 0; int wq = 0, wu = 0, nc = 0, nfail = 0;
      for (int Q = 1; Q <= 60; Q++) {
        for (int u = step; u <= 12; u += step) {
          if (2 * Q + u < 11) continue;
          if (g == 1 && Q <= 5 && u <= 8 && Q != u) continue; /* the 18-pair box, left to Prop 3 */
          LD ms; LD mg = pass2(g, Q, u, m, 0.1L, d, 0, &ms); nc++;
          if (mg <= 0) { nfail++; pass2(g, Q, u, m, 0.1L, d, 1, &ms); }
          if (ms > wm) { wm = ms; wq = Q; wu = u; }
        }
        /* u in [13,300] (multiples of step): one trapezoid pair at the worst end u=300 (S smallest, T2 smallest) */
        { LD ms; int ub = (300 / step) * step; LD mg = pass2(g, Q, ub, m, 0.1L, d, 0, &ms); nc++;
          if (mg <= 0) { nfail++; pass2(g, Q, ub, m, 0.1L, d, 1, &ms); }
          if (ms > wm) { wm = ms; wq = Q; wu = ub; } }
      }
      printf("PASS2 g=%d m=%.1Le cases=%d failures=%d worst m*~%.3Le at Q=%d u=%d\n", g, m, nc, nfail, wm, wq, wu);
      LD ms; pass2(g, wq, wu, m, 0.1L, d, 1, &ms);
    }
  }
  if (mode == 3) { /* line 7 detail and a few named cases */
    LD ms;
    pass2(3, 4, 3, 1e16L, 0.1L, 3, 1, &ms);
    pass2(2, 5, 2, 1e16L, 0.1L, 2, 1, &ms);
    pass2(1, 6, 1, 2e17L, 0.1L, 1, 1, &ms);
    pass2(1, 4, 4, 2e17L, 0.1L, 1, 1, &ms);
    pass2(1, 5, 5, 2e17L, 0.1L, 1, 1, &ms);
    pass2(9, 4, 3, 1e16L, 0.1L, 27, 1, &ms);
  }
  if(mode==4) mode4();
  if(mode==5) mode5();
  if(mode==7){ if(argc>3) M7=strtold(argv[3],0); mode7(); }
  if(mode==6) mode6(argc>3?strtold(argv[3],0):1e20L);
  return 0;
}
