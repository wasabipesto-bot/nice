/* PR114 referee B: test the two-digit envelope (6) of half-353 §4 against the exact local factors.
   psi(t) = sup_theta |phi_f(t)| = (2/b)|sum_{d<b/2} e(-dt)|; also |mu*phi_1(t)| for all theta <= psi(t).
   Direct summation (not the closed form) for b <= 2^10; closed form cross-checked. long double. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef long double LD;
static const LD PI = 3.141592653589793238462643383279502884L;
static int B;
/* exact sup over theta of |phi_f(t)| by direct sum: |sum_{d<b/2}e(-dt)| * |e(theta)+e(-bt/2)|/b, max = 2|A|/b.
   We also evaluate directly the full phi_f at theta = -b t/2 (the maximiser) and at a few other theta. */
static LD half_abs(LD t){ LD re=0,im=0; for(int d=0; d<B/2; d++){ LD x=-2*PI*d*t; re+=cosl(x); im+=sinl(x);} return sqrtl(re*re+im*im); }
static LD phi_full(LD t, LD th){ LD re=0,im=0; for(int d=0; d<B; d++){ LD x=-2*PI*d*t + (d<B/2? 2*PI*th:0); re+=cosl(x); im+=sinl(x);} return sqrtl(re*re+im*im)/B; }
static LD model(LD t, LD th){ LD re=0,im=0; for(int d=0; d<B; d++){ LD x=-2*PI*d*t; re+=cosl(x); im+=sinl(x);} LD mu=fabsl(cosl(PI*th)); return mu*sqrtl(re*re+im*im)/B; }
static LD closed(LD t){ LD s=sinl(PI*t); if(fabsl(s)<1e-300L) return 1; return (2.0L/B)*fabsl(sinl(PI*B*t/2))/fabsl(s); }
static LD genv(int a, int ap){ int r = a < B-1-a ? a : B-1-a; if(r==0) return 1; LD v=(2/(PI*r)+2.0L/B)*(fabsl(sinl(PI/2*(a+(LD)ap/B)))+PI/(2*B)); return v<1?v:1; }
static LD worst_slack=1e9; static LD worst_t; static LD ws1=1e9, wt1; static int wa1, wap1; static int nviol=0; static long ntest=0;
static void test_t(LD t, int direct){
  t = t - floorl(t); LD bt=B*t; int a=(int)floorl(bt); if(a>=B)a=B-1; LD v=bt-a; int ap=(int)floorl(B*v); if(ap>=B) ap=B-1; if(ap<0) ap=0;
  LD psi = direct ? 2*half_abs(t)/B : closed(t);
  if(direct){ LD th[4]={-B*t/2, 0, 0.25L, 0.5L}; for(int j=0;j<4;j++){ LD p=phi_full(t,th[j]); LD m=model(t,th[j]); if(p>psi) psi=p; if(m>psi) psi=m; } }
  LD g=genv(a,ap); LD s=g-psi; ntest++;
  if(s<worst_slack){worst_slack=s; worst_t=t;}
  { int r=a<B-1-a?a:B-1-a; if(r>0 && g<1 && s<ws1){ws1=s; wt1=t; wa1=a; wap1=ap;} }
  if(s< -1e-15L && genv(a,ap)>=1) { s=0; }
  if(s< -1e-15L){ nviol++; if(nviol<20) printf("VIOLATION b=%d t=%.20Lg a=%d a'=%d psi=%.18Lg g=%.18Lg\n",B,t,a,ap,psi,g); }
}
int main(int argc,char**argv){
  int kmax=atoi(argv[1]); int mesh=atoi(argv[2]);
  for(int k=1;k<=kmax;k++){ B=1<<k; worst_slack=1e9; ws1=1e9; nviol=0; ntest=0; int direct = (k<=8);
    /* fine mesh within each cell a + v, v on mesh points and adversarial offsets */
    for(int a=0;a<B;a++){
      for(int j=0;j<mesh;j++){ LD v=(LD)j/mesh; test_t((a+v)/B,direct); }
      for(int ap=0; ap<B; ap++){ LD offs[6]={0,1e-15L,1e-9L,0.5L,1-1e-9L,1-1e-15L};
        for(int o=0;o<6;o++){ LD v=(ap+offs[o])/B; test_t((a+v)/B,direct);} }
    }
    /* adversarial: dyadic, near b^-i, near 1/3, 2/3, 1/6, carries */
    for(int m=1;m<=3*k+4 && m<62;m++) for(long j=1;j<(1L<<(m<12?m:12));j+=2){ LD t=(LD)j/ (LD)(1UL<<m); test_t(t,direct); test_t(t+1e-12L,direct); test_t(t-1e-12L,direct);} 
    for(int i=0;i<6;i++){ LD bi=powl(B,-i); LD ds[7]={1,1+1e-6L,1-1e-6L,1+1.0L/B,1-1.0L/B,0.5L,2}; for(int j=0;j<7;j++){ test_t(bi*ds[j],direct); test_t(1-bi*ds[j],direct);} }
    LD thirds[6]={1.0L/3,2.0L/3,1.0L/6,5.0L/6,1.0L/7,1.0L/5}; for(int i=0;i<6;i++) for(int e=-20;e<=20;e++){ LD t=thirds[i]+e*1e-4L/B; test_t(t,direct); for(int p=1;p<5;p++){ LD u=powl(B,p)*thirds[i]; test_t(u-floorl(u)+e*1e-6L/B,direct);} }
    printf("b=%d direct=%d tests=%ld violations(g<1 cells, tol 1e-15)=%d min(g-psi)=%.3Le at t=%.15Lg | uncapped cells r>=1: min slack %.3Le at t=%.15Lg a=%d a'=%d\n",B,direct,ntest,nviol,worst_slack,worst_t,ws1,wt1,wa1,wap1);
    fflush(stdout);
  }
  return 0;
}
