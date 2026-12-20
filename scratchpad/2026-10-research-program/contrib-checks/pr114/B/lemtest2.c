/* PR114 referee B: adversarial scans for half-353 §2 (2) and (3). Exact phases (den 2^40, 128-bit). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 I128; typedef long double LD; static const LD PI=3.141592653589793238462643383279502884L;
#define DEN (1ULL<<40)
static LD fd(uint64_t x){ x&=DEN-1; uint64_t y=x<=DEN/2?x:DEN-x; return (LD)y/(LD)DEN; }
static uint64_t tofix(LD v){ v-=floorl(v); return (uint64_t)llroundl(v*(LD)DEN)&(DEN-1); }
int main(){
  /* (2): beta = a/q0 + nu, nu scanned upward on a fine grid; every configuration with count >= eta H is checked */
  double etas[5]={1.0,0.5,0.25,0.125,1.0/16}; LD worst=0; long chk=0;
  for(int ie=0;ie<5;ie++){ double eta=etas[ie]; int Qmax=(int)floor(8/eta); LD eps=eta/32;
    int Hs[2]; Hs[0]=(int)ceil(16/eta); Hs[1]=8*Hs[0];
    for(int ih=0;ih<2;ih++){ int H=Hs[ih];
      for(int q0=1;q0<=2*Qmax+2;q0++) for(int a=(q0==1?0:1); a<q0 && a<4; a++){
        for(int j=0;j<=400;j++){ LD nu = (LD)j/400.0L * (eta/4)/q0 ; /* up to well past the threshold */
          uint64_t num=tofix((LD)a/q0+nu); int cnt=0; for(int l=1;l<=H;l++) if(fd((uint64_t)((I128)l*num%DEN))<=eps) cnt++;
          if(cnt<eta*H) continue; chk++;
          LD best=1; for(int q=1;q<=Qmax;q++){ LD d=fd((uint64_t)((I128)q*num%DEN)); if(d<best)best=d; }
          LD r=best/(16*eps/(eta*H)); if(r>worst){worst=r; printf("  (2) worst %.4Lg eta=%g H=%d q0=%d a=%d nu=%.3Le cnt=%d\n",r,eta,H,q0,a,nu,cnt);} } } } }
  printf("(2) SPACING adversarial: configurations meeting hypotheses=%ld, worst ratio=%.4Lg (must be <=1)\n",chk,worst);
  /* (3): A = a/q + nu, B = c/(2q) + lam; scan nu, lam; N = M and N = 3M/4 */
  int M=1<<16; LD wq=0; long nq=0;
  for(int q=1;q<=4;q++) for(int a=0;a<q;a++) for(int c=0;c<2*q;c++) for(int iN=0;iN<2;iN++){ int N= iN? (3*M)/4 : M;
    for(int i=0;i<16;i++) for(int j=0;j<16;j++){ LD nu=(LD)i*0.25L/((LD)M*M), lam=(LD)j*0.25L/(LD)M;
      uint64_t An=tofix((LD)a/q+nu), Bn=tofix((LD)c/(2*q)+lam);
      LD re=0,im=0; for(uint64_t x=0;x<(uint64_t)N;x++){ uint64_t ph=(uint64_t)(((I128)An*x%DEN*x+(I128)Bn*x)%DEN); LD ang=2*PI*(LD)ph/(LD)DEN; re+=cosl(ang); im+=sinl(ang);} 
      LD d=sqrtl(re*re+im*im)/M; if(d>1)d=1; if(!(d>0) || (LD)M<16384.0L/(d*d*d*d)) continue; nq++;
      int Qm=(int)floorl(32/(d*d)); LD b1=256/(d*d*d*d)/((LD)M*M), b2=4096/(d*d*d*d)/M, best=1e9;
      for(int qq=1;qq<=Qm;qq++){ LD r1=fd((uint64_t)((I128)2*qq*An%DEN))/b1, r2=fd((uint64_t)((I128)2*qq*Bn%DEN))/b2; LD r=r1>r2?r1:r2; if(r<best)best=r; }
      if(best>wq){wq=best; printf("  (3) worst %.4Lg q=%d a=%d c=%d N=%d nu*M^2=%.3Lg lam*M=%.3Lg d=%.4Lf\n",best,q,a,c,N,nu*M*(LD)M,lam*M,d);} } }
  printf("(3) QUADRATIC adversarial: configurations meeting hypotheses=%ld, worst ratio=%.4Lg (must be <=1)\n",nq,wq);
  return 0; }
