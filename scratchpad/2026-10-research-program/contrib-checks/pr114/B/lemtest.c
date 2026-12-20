/* PR114 referee B: exact-data tests of the two elementary estimates of half-353 §2.
   (2) spacing: beta = num/den exactly (den = 2^40), ||l beta|| computed exactly with 128-bit integers.
   (3) quadratic sum: S = sum_{x<N} e(A x^2 + B x), A,B rationals with den 2^40, phases reduced exactly mod 1.
   For each trial meeting the hypotheses we report the ratio (best achievable)/(claimed bound); >1 refutes. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 I128; typedef long double LD; static const LD PI=3.141592653589793238462643383279502884L;
#define DEN (1ULL<<40)
static uint64_t rs=88172645463325252ULL; static uint64_t rnd(){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return rs; }
static LD frac_dist(uint64_t x){ x&=DEN-1; uint64_t y = x<=DEN/2? x: DEN-x; return (LD)y/(LD)DEN; } /* ||x/DEN|| */
int main(){
  /* ---- spacing lemma (2) ---- */
  LD worst=0; long ntr=0, napp=0;
  double etas[6]={1.0,0.5,0.25,0.1,1.0/16,1.0/40};
  for(int ie=0; ie<6; ie++){ double eta=etas[ie]; int Qmax=(int)floor(8/eta);
    int Hs[3]; Hs[0]=(int)ceil(16/eta); Hs[1]=4*Hs[0]; Hs[2]=64*Hs[0];
    for(int ih=0; ih<3; ih++){ int H=Hs[ih]; double eps=eta/32;
      if(ie>=3 && ih==2) continue;
      for(int q=1; q<=3*Qmax+3; q++) for(int ai=0;ai<(q<6?q:6);ai++){ int a = (q<6)? ai : 1+(int)(rnd()%(q-1)); if(q>1 && a==0) continue;
        for(int it=0; it<40; it++){ ntr++;
          /* nu chosen across scales: 0, ~eps/H, ~1/H, uniform */
          LD scale = (it<10)? eps/H*(it): (it<20)? (LD)(it-10)/(H*4.0L) : (it<30)? (LD)(it-20)*eps/(4.0L*H*q) : (LD)(rnd()%1000000)/1e6L/q;
          if(it%2) scale=-scale;
          LD bet = (LD)a/q + scale; bet -= floorl(bet);
          uint64_t num = (uint64_t)llroundl(bet*(LD)DEN) & (DEN-1);
          int cnt=0; for(int l=1;l<=H;l++){ if(frac_dist((uint64_t)((I128)l*num % DEN)) <= eps) cnt++; }
          if(cnt < eta*H) continue; napp++;
          LD best=1; for(int qq=1;qq<=Qmax;qq++){ LD d=frac_dist((uint64_t)((I128)qq*num % DEN)); if(d<best) best=d; }
          LD bound = 16*eps/(eta*H); LD r = best/bound; if(r>worst){worst=r; printf("  spacing new worst ratio %.4Lg eta=%g H=%d q=%d a=%d it=%d cnt=%d\n",r,eta,H,q,a,it,cnt);} }
      } } }
  printf("SPACING: trials=%ld meeting hypotheses=%ld worst ratio (min_q<=8/eta ||q beta||)/(16eps/(eta H)) = %.4Lg\n",ntr,napp,worst);
  /* ---- quadratic sum (3) ---- */
  int Ms[3]={1<<16, 1<<18, 1<<20}; LD wq=0; long nq=0, nqa=0;
  for(int im=0; im<3; im++){ int M=Ms[im]; LD dmin=powl(16384.0L/M,0.25L); int trials = (im==2)? 300: 1500;
    for(int it=0; it<trials; it++){ nq++;
      int qr=(it%2)?4:((int)(32/(dmin*dmin))+4); int q=1+rnd()%qr; int a=rnd()%q; int q2=(it%4==1)? q : 1+rnd()%qr; int c=rnd()%(2*q2);
      LD nu = ((LD)(rnd()%2000000)/1e6L - 1.0L) * (LD)(rnd()%64) / ((LD)M*M);
      LD la = ((LD)(rnd()%2000000)/1e6L - 1.0L) * (LD)(rnd()%64) / (LD)M;
      int N = M - (int)(rnd()% (M/ (1+rnd()%8)));
      LD A=(LD)a/q+nu, Bc=(LD)c/(2*q2)+la; A-=floorl(A); Bc-=floorl(Bc);
      uint64_t An=(uint64_t)llroundl(A*(LD)DEN)&(DEN-1), Bn=(uint64_t)llroundl(Bc*(LD)DEN)&(DEN-1);
      LD re=0,im2=0; for(uint64_t x=0;x<(uint64_t)N;x++){ uint64_t ph = (uint64_t)(((I128)An*x % DEN * x + (I128)Bn*x) % DEN); LD ang=2*PI*(LD)ph/(LD)DEN; re+=cosl(ang); im2+=sinl(ang);} 
      LD d = sqrtl(re*re+im2*im2)/M; if(d>1) d=1;
      if(!(d>0) || (LD)M < 16384.0L/(d*d*d*d)) continue; nqa++;
      int Qm=(int)floorl(32/(d*d)); LD b1=256/(d*d*d*d)/((LD)M*M), b2=4096/(d*d*d*d)/M; LD best=1e9;
      for(int qq=1;qq<=Qm;qq++){ LD r1=frac_dist((uint64_t)((I128)2*qq*An%DEN))/b1, r2=frac_dist((uint64_t)((I128)2*qq*Bn%DEN))/b2; LD r=r1>r2?r1:r2; if(r<best) best=r; }
      if(best>wq){wq=best; printf("  quad new worst ratio %.4Lg M=%d N=%d d=%.4Lf q=%d a=%d q2=%d c=%d\n",best,M,N,d,q,a,q2,c);} }
  }
  printf("QUADRATIC: trials=%ld meeting hypotheses=%ld worst ratio over trials of min_q max(||2qA||/bound1, ||2qB||/bound2) = %.4Lg\n",nq,nqa,wq);
  return 0; }
