/* Referee B, PR 192: exhaustive tests of (1), (2) and the two-column bound behind (3) on real floors.
   digit(x,y) = floor((x b + y)^3 / b^3) mod b, x in [b, b^2), y in [0, b).
   For every b in [B0,B1]: every single column (max fibre) and every pair of columns (max simultaneous fibre)
   when b <= PAIRMAX, otherwise only pairs with both t <= sqrt b and lcm^2 <= b/16 (the case of (3)).
   Bounds tested (true bounds) and mutants (weakened versions that should be violated somewhere).
   usage: prefix B0 B1 PAIRMAX */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128;
static long gcdl(long a, long b){ while(b){ long t=a%b; a=b; b=t;} return a<0?-a:a; }
static int isprime(long p){ if(p<2) return 0; for(long d=2;d*d<=p;d++) if(p%d==0) return 0; return 1; }
/* H(q) = prod (1+2a) at 3, 1 + a(1-1/p) elsewhere */
static double Hf(long q){ double h=1; for(long p=2;p<=q;p++){ if(q%p) continue; if(!isprime(p)) continue; int a=0; while(q%p==0){q/=p;a++;} h*= (p==3)? (1+2.0*a) : (1+a*(1-1.0/p)); } return h; }
static int ap(long p){ return (p==3 || p%3==1)?3:1; }
static double Lb(long b){ double L=1; long q=b; for(long p=2;p<=q;p++){ if(q%p) continue; int k=0; while(q%p==0){q/=p;k++;} int c=(k+2)/3; double s=0; for(int w=0;w<c;w++) s+=pow(p,-w); L*= ap(p)*s+pow(p,-c);} return L; }
static double Fb(long b){ double F=1; long q=b; for(long p=2;p<=q;p++){ if(q%p) continue; int k=0; while(q%p==0){q/=p;k++;} int c=(k+2)/3; int r=(p==3)?3:1; int s=(p==3)?3:(ap(p)<2?ap(p):2); F*= s+2.0*c*r+(k>1? ap(p)/((double)p*p-1):0);} return F; }

int main(int argc,char**argv){
  long B0=atol(argv[1]), B1=atol(argv[2]), PAIRMAX=atol(argv[3]);
  long fail[8]={0}, mut[8]={0}; double worst[8]={0};
  long tests1=0,tests2=0,tests3=0,stest=0;
  for(long b=B0;b<=B1;b++){
    long N=b*b-b; /* prefixes x=b..b^2-1 */
    int skipA = (argc>4 && atoi(argv[4])==1);
    long *tt0=malloc(sizeof(long)*b); for(long y=0;y<b;y++) tt0[y]=b/gcdl(b,y);
    long nrow=0; long *rowof=malloc(sizeof(long)*b); for(long y=0;y<b;y++){ if(!skipA || 16*tt0[y]*tt0[y]<=b) rowof[y]=nrow++; else rowof[y]=-1; }
    unsigned short *D0=malloc(sizeof(unsigned short)*nrow*N);
    u128 b3=(u128)b*b*b;
    for(long y=0;y<b;y++) if(rowof[y]>=0) for(long x=b;x<b*b;x++){ u128 v=(u128)x*b+y; u128 c=v*v*v; D0[rowof[y]*N+(x-b)]=(unsigned short)((c/b3)%b); }
#define D(idx) D0[rowof[(idx)/N]*N+(idx)%N]
    double L=Lb(b), F=Fb(b), sb=sqrt((double)b);
    long *cnt=calloc(b,sizeof(long));
    long *t=malloc(sizeof(long)*b); for(long y=0;y<b;y++) t[y]=b/gcdl(b,y);
    long *m1=malloc(sizeof(long)*b);
    int skip1 = (argc>4 && atoi(argv[4])==1);
    for(long y=0;y<b && !skip1;y++){ memset(cnt,0,sizeof(long)*b); long mx=0; for(long i=0;i<N;i++){ long c=++cnt[D(y*N+i)]; if(c>mx)mx=c;} m1[y]=mx; tests1++;
      /* structural step of section 1, on every fibre (not only the largest): for x=r+bk, x'=r+bk' in one fibre,
         j=k'-k, u/t=y/b reduced, z = 3ju(2rt+u) mod t^2 centred; claim |z| < t^2/b (mutant: |z| < t^2/(2b)),
         and for t<=sqrt b: t^2 | 3j (mutant: t^2 | j). */
      { long tt=t[y], u=y/(b/tt), t2=tt*tt; long *first=malloc(sizeof(long)*b*b); for(long i=0;i<b*b;i++) first[i]=-1;
        for(long x=b;x<b*b;x++){ long dg=D(y*N+(x-b)), r=x%b, k=x/b; long key=dg*b+r; if(first[key]<0){first[key]=k; continue;}
          long j=k-first[key]; long z=(long)(((__int128)3*j*u%t2*((2*r*tt+u)%t2))%t2); if(z>t2/2) z-=t2; double az=fabs((double)z);
          stest++; if(az*b>=(double)t2){ fail[4]++; if(fail[4]<5) printf("FAIL(z) b=%ld y=%ld x=%ld j=%ld z=%ld\n",b,y,x,j,z);} if(2*az*b>=(double)t2) mut[4]++;
          if((double)tt<=sb){ if((3*j)%t2){fail[5]++;} if(j%t2) mut[5]++; } }
        free(first); }
      double ty=t[y];
      if(ty<=sb){ double bd=b+3.0*b*b/(ty*ty); if(mx>bd+1e-9){fail[0]++; printf("FAIL(1) b=%ld y=%ld m=%ld bd=%.1f\n",b,y,mx,bd);} if(mx/bd>worst[0])worst[0]=mx/bd;
        double mu=b+1.0*b*b/(ty*ty); if(mx>mu+1e-9) mut[0]++; }
      else { double bd=(4+4*Hf(t[y]))*b; if(mx>bd+1e-9){fail[1]++; printf("FAIL(2) b=%ld y=%ld m=%ld bd=%.1f\n",b,y,mx,bd);} if(mx/bd>worst[1])worst[1]=mx/bd;
        double mu=(1+1*Hf(t[y]))*b*0+ (double)b + 3.0*b*b/(ty*ty); /* mutant: pretend (1) holds for large t */ if(mx>mu+1e-9) mut[1]++; }
    }
    /* pairs */
    long *pc=calloc((size_t)b*b,sizeof(long));
    for(long y1=0;y1<b;y1++) for(long y2=y1+1;y2<b;y2++){
      long Q=t[y1]/gcdl(t[y1],t[y2])*t[y2];
      int small = (t[y1]<=sb && t[y2]<=sb);
      int case3 = small && (double)Q*Q <= b/16.0;
      if(b>PAIRMAX && !case3) continue;
      memset(pc,0,sizeof(long)*b*b); long mx=0;
      for(long i=0;i<N;i++){ long c=++pc[D(y1*N+i)*b+D(y2*N+i)]; if(c>mx)mx=c; }
      tests2++;
      if(small){ double bd=b+3.0*b*b/((double)Q*Q); if(mx>bd+1e-9){fail[2]++; printf("FAIL(1pair) b=%ld y=%ld,%ld m=%ld bd=%.1f\n",b,y1,y2,mx,bd);} if(mx/bd>worst[2])worst[2]=mx/bd; }
      if(case3){ tests3++;
        long V1=y1*Q/b, V2=y2*Q/b; double dl=(double)labs(V1-V2);
        double bd=8*b*L + dl*dl*F*(1.0+(double)b/((double)Q*Q));
        if(mx>bd+1e-9){fail[3]++; printf("FAIL(3pre) b=%ld y=%ld,%ld m=%ld bd=%.1f\n",b,y1,y2,mx,bd);} if(mx/bd>worst[3])worst[3]=mx/bd;
        /* mutants: drop 8bL; or keep only the large-profile term with delta^2 dropped */
        double mu1=dl*dl*F*(1.0+(double)b/((double)Q*Q)); if(mx>mu1+1e-9) mut[2]++;
        double mu2=8*b*L*0.25 + F*(1.0+(double)b/((double)Q*Q)); if(mx>mu2+1e-9) mut[3]++;
      }
    }
    free(pc); free(D0); free(tt0); free(rowof); free(cnt); free(t); free(m1);
  }
  printf("bases %ld..%ld pairmax %ld: single columns %ld, pairs %ld, of which (3)-case %ld\n",B0,B1,PAIRMAX,tests1,tests2,tests3);
  printf("section-1 structural pair tests %ld: failures |z|<t^2/b: %ld, t^2|3j: %ld; mutants violated: |z|<t^2/(2b): %ld, t^2|j: %ld\n",stest,fail[4],fail[5],mut[4],mut[5]);
  printf("failures: (1)=%ld (2)=%ld (1 on pairs)=%ld (3 pre-sum)=%ld\n",fail[0],fail[1],fail[2],fail[3]);
  printf("largest ratio to bound: (1) %.4f (2) %.4f (1 pairs) %.4f (3 pre-sum) %.4f\n",worst[0],worst[1],worst[2],worst[3]);
  printf("mutants violated (count of instances): (1) with 3->1: %ld; (1) used for t>sqrt b: %ld; (3) without 8bL: %ld; (3) with delta^2 dropped and 8bL/4: %ld\n",mut[0],mut[1],mut[2],mut[3]);
  return 0;
}
