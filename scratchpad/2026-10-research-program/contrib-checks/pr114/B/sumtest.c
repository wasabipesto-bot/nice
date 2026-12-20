/* PR114 referee B: (7) and the string sums of §4, plus Lemma-3.2/3.3 style checks for the new envelope.
   For each b=2^k: max_{a'} sum_a g(a,a') vs the stated bound 2+(sqrt2+pi/b)(2/pi(1+ln b)+1) and G=6+.91 ln b;
   sum_a sup_{a'} g vs 2G; transfer-matrix string sums with trailing zero vs G^w; with free follower vs 2G^l;
   and the TRUE sum over all h<b^w of prod_i psi(b^i h/b^w) (b<=16, small w) vs the envelope sum. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef long double LD; static const LD PI=3.141592653589793238462643383279502884L; static int B;
static LD genv(int a,int ap){int r=a<B-1-a?a:B-1-a; if(!r) return 1; LD v=(2/(PI*r)+2.0L/B)*(fabsl(sinl(PI/2*(a+(LD)ap/B)))+PI/(2*B)); return v<1?v:1;}
static LD psi(LD t){ t-=floorl(t); LD s=sinl(PI*t); if(fabsl(s)<1e-300L) return 1; return (2.0L/B)*fabsl(sinl(PI*B*t/2))/fabsl(s);}
int main(){
  for(int k=1;k<=13;k++){B=1<<k; LD G=6+.91L*logl(B); LD bnd=2+(sqrtl(2)+PI/B)*(2/PI*(1+logl(B))+1);
    LD mx=0; int amx=0; for(int ap=0;ap<B;ap++){LD s=0; for(int a=0;a<B;a++) s+=genv(a,ap); if(s>mx){mx=s;amx=ap;}}
    LD ss=0; for(int a=0;a<B;a++){LD m=0; for(int ap=0;ap<B;ap++){LD g=genv(a,ap); if(g>m)m=g;} ss+=m;}
    printf("k=%2d max_a' sum_a g=%.6Lf (a'=%d) stated=%.6Lf G=%.6Lf | sum sup=%.6Lf 2G=%.6Lf %s\n",k,mx,amx,bnd,G,ss,2*G,(mx<=bnd&&bnd<=G&&ss<=2*G)?"ok":"FAIL");
    if(k<=10){ /* transfer: vector over current digit */ 
      LD *v=malloc(sizeof(LD)*B),*nv=malloc(sizeof(LD)*B);
      for(int w=1; w<=6; w++){
        /* S_w(trailing zero) = sum_{a1..aw} prod_{i<w} g(a_i,a_{i+1}) g(a_w,0) ; compute from the end */
        for(int a=0;a<B;a++) v[a]=genv(a,0);
        for(int s=1;s<w;s++){ for(int a=0;a<B;a++){LD t=0; for(int c=0;c<B;c++) t+=genv(a,c)*v[c]; nv[a]=t;} for(int a=0;a<B;a++) v[a]=nv[a]; }
        LD tot=0; for(int a=0;a<B;a++) tot+=v[a];
        /* free follower: last factor sup */
        for(int a=0;a<B;a++){LD m=0; for(int c=0;c<B;c++){LD g=genv(a,c); if(g>m)m=g;} v[a]=m;}
        for(int s=1;s<w;s++){ for(int a=0;a<B;a++){LD t=0; for(int c=0;c<B;c++) t+=genv(a,c)*v[c]; nv[a]=t;} for(int a=0;a<B;a++) v[a]=nv[a]; }
        LD tot2=0; for(int a=0;a<B;a++) tot2+=v[a];
        if(w==1||w==3||w==6) printf("   w=%d envsum(trail0)=%.4Le G^w=%.4Le ratio=%.3Lg | free follower %.4Le 2G^w=%.4Le %s\n",w,tot,powl(G,w),tot/powl(G,w),tot2,2*powl(G,w),(tot<=powl(G,w)&&tot2<=2*powl(G,w))?"ok":"FAIL");
      }
      free(v);free(nv);
    }
    if(k<=4){ for(int w=1; w<=(k<=2?8:(k==3?6:4)); w++){ long Nw=1; for(int i=0;i<w;i++) Nw*=B; LD tp=0, te=0;
        for(long h=0;h<Nw;h++){ LD p=1,e=1; long hh=h; int dig[16]; for(int j=w;j>=1;j--){dig[j]=hh%B; hh/=B;} dig[w+1]=0;
          for(int i=0;i<w;i++){ LD t=(LD)h/Nw*powl(B,i); p*=psi(t); e*=genv(dig[i+1],dig[i+2]); if(psi(t)>genv(dig[i+1],dig[i+2])+1e-15L) printf("POINTWISE FAIL b=%d h=%ld i=%d\n",B,h,i);} tp+=p; te+=e; }
        printf("   exact b=%d w=%d: sum_h prod psi=%.5Lf  sum prod g=%.5Lf  G^w=%.5Lf\n",B,w,tp,te,powl(G,w)); } }
  }
  /* Lemma 3.2/3.3 for the factors: sup psi on ||t||>=1/(3b), and |phi-mu phi1|/(b||t||) sup over theta, b<=1024 */
  for(int k=2;k<=10;k++){B=1<<k; LD mp=0, ml=0; for(long j=1;j<200000;j++){ LD t=(LD)j/400000.0L; LD p=psi(t); if(t>=1.0L/(3*B) && p>mp) mp=p;
      if(j%50==0) for(int q=0;q<8;q++){ LD th=q/8.0L; LD re=0,im=0; for(int d=0;d<B;d++){ LD fx=(d<B/2)?2*PI*th:0; LD x=-2*PI*d*t; /* phi_f - mu phi1 */
          re+=cosl(x+fx)-0.5L*(cosl(x)+cosl(x+2*PI*th)); im+=sinl(x+fx)-0.5L*(sinl(x)+sinl(x+2*PI*th)); }
        LD r=sqrtl(re*re+im*im)/B/(B*t); if(r>ml) ml=r; } }
    printf("k=%d sup psi on ||t||>=1/(3b): %.6Lf (claim<=.96); sup |phi-mu phi1|/(b||t||) sampled: %.4Lf (claim<=2pi)\n",k,mp,ml);}
  return 0; }
