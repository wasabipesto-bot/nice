/* PR118 referee B: §5 tests. F(t) = sup_theta |digit factor| = (2/b)|sin(pi b t/2)/sin(pi t)| (true factor;
   the model factor is <= F too). g(a,a') = C10.3 (6). P_a = sin(pi a/2b)+cos(pi a/2b), G = 5+.64 ln b.
   (a) F <= g on a mesh (exhaustive a,a' for k<=11; 9 offsets per cell incl. adversarial ends + random)
   (b) max_{a'} sum_a P_a g(a,a') / P_{a'} and sum_a P_a sup g / 2, vs G   (k up to 20; a' sampled for k>12)
   (c) full-word masses sum_h prod_i F(b^i h/b^w) vs G^w, and edge strings with sup over next digit vs 2G^l */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static double F(double t, double b){ t = t - floor(t); double s = sin(M_PI*t);
  if (fabs(s) < 1e-300) return 1.0; double v = 2.0/b*fabs(sin(M_PI*b*t/2.0)/s); return v; }
static double g(long a, long ap, long b){ long s = a < b-1-a ? a : b-1-a; if (s==0) return 1.0;
  double v = (2.0/(M_PI*s) + 2.0/b)*(fabs(sin(M_PI*(a + (double)ap/b)/2.0)) + M_PI/(2.0*b)); return v<1?v:1; }
static double P(long a, long b){ double x = M_PI*a/(2.0*b); return sin(x)+cos(x); }
static unsigned long long rs=88172645463325252ULL; static double rnd(void){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return (rs>>11)*(1.0/9007199254740992.0);}
int main(void){
  /* (a) */
  for (int k=2;k<=11;k++){ long b=1L<<k; double worst=0; long wa=0,wap=0; double wu=0;
    double us[9]={0,1e-12,1e-6,0.25,0.5,0.75,1-1e-6,1-1e-12,0};
    for(long a=0;a<b;a++) for(long ap=0;ap<b;ap++){ double gg=g(a,ap,b);
      for(int j=0;j<9;j++){ double u = (j==8)? rnd(): us[j]; double t = (a + (ap+u)/b)/b; double f=F(t,(double)b);
        double r=f/gg; if(r>worst){worst=r;wa=a;wap=ap;wu=u;} } }
    printf("(a) k=%2d b=%5ld max F/g = %.9f at a=%ld a'=%ld u=%.3g\n",k,b,worst,wa,wap,wu); fflush(stdout);}
  /* sanity: sup over theta of true factor equals F */
  { long b=32; double t=0.3712345; double best=0; for(int i=0;i<4096;i++){ double th=i/4096.0;
      double re=0,im=0; for(long d=0;d<b;d++){ double ph = -2*M_PI*d*t + (d<b/2? 2*M_PI*th:0); re+=cos(ph); im+=sin(ph);} 
      double m=sqrt(re*re+im*im)/b; if(m>best)best=m;} printf("(a') b=32 t=.3712345 sup_theta|phi|=%.9f F=%.9f\n",best,F(t,32)); }
  /* (b) */
  for (int k=2;k<=20;k++){ long b=1L<<k; double G=5+.64*log((double)b); double worst=0; long wap=0; double supsum=0;
    long nap = b<=4096? b : 4096;
    for(long i=0;i<nap;i++){ long ap = (b<=4096)? i : (i<2048? (long)(rnd()*b) : (i<3072? (i-2048) : b-1-(i-3072)));
      double S=0; for(long a=0;a<b;a++) S+=P(a,b)*g(a,ap,b); double r=S/P(ap,b); if(r>worst){worst=r;wap=ap;} }
    for(long a=0;a<b;a++){ long s=a<b-1-a?a:b-1-a; double gs = s==0?1.0: fmin(1.0,(2.0/(M_PI*s)+2.0/b)*(1+M_PI/(2.0*b))); supsum+=P(a,b)*gs; }
    printf("(b) k=%2d G=%.4f max_a' sum P g/P_a' = %.4f (a'=%ld) ratio %.4f ; sum P sup g /2 = %.4f ratio %.4f\n",
      k,G,worst,wap,worst/G,supsum/2,supsum/2/G); fflush(stdout);}
  /* (c) full words */
  int cases[][2]={{4,8},{8,7},{16,5},{32,4},{64,3},{128,3}};
  for(int c=0;c<6;c++){ long b=cases[c][0]; int W=cases[c][1]; double G=5+.64*log((double)b);
    for(int w=1;w<=W;w++){ long N=1; for(int i=0;i<w;i++) N*=b; double mass=0;
      for(long h=0;h<N;h++){ double pr=1; long bi=1; for(int i=0;i<w;i++){ double t = (double)((h*bi)%N)/N; pr*=F(t,(double)b); bi*=b;} mass+=pr; }
      printf("(c) b=%4ld w=%d mass=%.6g  mass^(1/w)=%.4f  G=%.4f  mass/G^w=%.3g\n",b,w,mass,pow(mass,1.0/w),G,mass/pow(G,w)); fflush(stdout);} }
  /* (c') edge strings: l digits, sup over everything after (positions after string free): sum over strings of prod_i sup_{tail} F */
  /* the factor at position i of an l-string depends on digits i+1.. ; for the last positions the tail is free: we take
     sup over a fine set of tails (1024 random + extremes) for the whole remaining expansion */
  for(int c=0;c<4;c++){ long b=cases[c][0]; double G=5+.64*log((double)b); for(int l=1;l<=3;l++){ long N=1; for(int i=0;i<l;i++)N*=b;
      double mass=0; for(long h=0;h<N;h++){ double best=0; for(int j=0;j<258;j++){ double tail = j==0?0: (j==1? 1-1e-12 : rnd());
          double pr=1; long bi=1; for(int i=0;i<l;i++){ double t = ((double)((h*bi)%N) + tail)/N; pr*=F(t,(double)b); bi*=b;} if(pr>best)best=pr;} mass+=best; }
      printf("(c') b=%4ld l=%d edge mass (sup tail)=%.6g  2G^l=%.6g ratio %.3g\n",b,l,mass,2*pow(G,l),mass/(2*pow(G,l))); fflush(stdout);} }
  return 0; }
