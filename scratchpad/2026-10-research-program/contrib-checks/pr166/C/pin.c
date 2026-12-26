/* Pinned parameters (L = floor((b+3)/5) odd, s = L/2, e = 1): where the contributed theorem applies and with which
   constant 1000*(32/S)*F, S = min(32, (B/b^(19/3))^(1/12)) >= 1, s >= 8. Logs in long double. */
#include <stdio.h>
#include <math.h>
static int omega(long b){int w=0;long t=b;for(long p=2;p*p<=t;p++) if(t%p==0){w++;while(t%p==0)t/=p;} if(t>1)w++; return w;}
int main(void){
  long first=0, first1000=0, cnt=0, tot=0, c1000=0, w3=0, w3c=0; double worst=0; long worstb=0;
  for(long b=2;b<=3000;b++){ long L=(b+3)/5,s=L/2; if(L-2*s!=1||s<2) continue; tot++;
    if(s<8) continue; long double lb=logl((long double)b); long double lS=((long double)s*lb-19.0L/3*lb)/12; if(lS<0) continue;
    long double S=expl(lS); if(S>32) S=32; int w=omega(b); long double F=powl(1.5L,(w>2)?w-2:0); long double C=1000*(32/S)*F;
    cnt++; if(!first) first=b; if(S>=32){ if(!first1000) first1000=b; } if(C<=1000.0L+1e-9) c1000++; if(w>=3){w3++; if(C<=1500.0L+1e-9) w3c++;}
    if(b<=200) printf("b=%ld s=%ld w=%d S=%.3Lf const=%.0Lf\n",b,s,w,S,C);
  }
  printf("pinned e=1 s>=2 up to 3000: %ld ; covered (s>=8): %ld from b=%ld ; S=32 from b=%ld ; constant <= 1000: %ld ; w>=3 covered %ld, of which constant <= 1500: %ld\n",tot,cnt,first,first1000,c1000,w3,w3c);
  long fb=0; for(long b=2;b<=100000000L;b++){ long L=(b+3)/5,s=L/2; if(L-2*s!=1) continue; if(s<8) continue; long double lb=logl((long double)b);
    if((long double)s*lb-19.0L/3*lb >= 60*logl(2.0L)){ fb=b; break; } }
  printf("first pinned e=1 base with S=32 available: %ld\n",fb);
  return 0; }
