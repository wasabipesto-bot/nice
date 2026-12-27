/* Referee B, PR 188, section 4 finite forms.
   (A) approximation: for 1<=a<=c<=Cmax, 1<=D<=Dmax there are 1<=i<=D, 0<=j<=i with (D+1)|ia-jc| <= c.
       mutants: bound c/(D+2); j restricted to j<=i-1 when i>=1 is not a mutant -> use i<=D-1.
   (B) grid count: b in [2,bmax], s=2,3: every M | bB with M<B, every Delta in [1, bB], K in [1,Kmax]:
       n = #{0<=z<B/M : ||3 Delta M z/(bB)|| < K/B};  U = reduced denominator of 3 Delta M/(bB);
       check n <= (1+2KU/B)(1+B/(MU)) always; if U >= B/K check n <= 1+(2b+3)K/M; if U < B/K check every such z
       gives an exact integer. mutants: n <= (2KU/B)(1+B/(MU)) and n <= 1+(2b)K/M - 1. */
#include <stdio.h>
#include <stdlib.h>
typedef long long ll;
static ll g(ll a, ll b){ if(a<0)a=-a; while(b){ll t=a%b;a=b;b=t;} return a; }
int main(){
  ll fa=0, fm1=0, fm2=0, tests=0;
  for(ll c=1;c<=300;c++) for(ll a=1;a<=c;a++) for(ll D=1;D<=40;D++){ tests++;
    int ok=0, okm1=0, okm2=0;
    for(ll i=1;i<=D;i++) for(ll j=0;j<=i;j++){ ll d=i*a-j*c; if(d<0)d=-d; if((D+1)*d<=c) ok=1; if((D+2)*d<=c) okm1=1; if(i<=D-1 && (D+1)*d<=c) okm2=1; }
    if(!ok) fa++; if(!okm1) fm1++; if(!okm2) fm2++; }
  printf("(A) approximation: tests=%lld failures=%lld | mutant c/(D+2) failures=%lld | mutant i<=D-1 failures=%lld\n",tests,fa,fm1,fm2);
  ll gt=0, gf1=0, gf2=0, gf3=0, gm1=0, gm2=0, nU=0;
  for(ll b=2;b<=12;b++) for(int s=2;s<=3;s++){ ll B=1; for(int k=0;k<s;k++) B*=b; ll bB=b*B; if(bB>20000) continue;
    for(ll M=1;M<B;M++){ if(bB%M) continue;
      for(ll Del=1;Del<=bB;Del++){ ll num=3*Del*M % bB; ll gg=g(num,bB); ll U=bB/gg; ll A=num/gg; /* value = A z / U */
        for(ll K=1;K<=8;K++){ gt++; ll n=0; int nonint=0;
          for(ll z=0; z*M<B; z++){ ll r=(A*z)%U; ll dist = r < U-r ? r : U-r; /* ||A z/U|| = dist/U < K/B */
            if(dist*B < K*U){ n++; if(dist) nonint=1; } }
          /* (1+2KU/B)(1+B/(MU)) = (B+2KU)(MU+B)/(B*M*U) */
          if( n*B*M*U > (B+2*K*U)*(M*U+B) ) gf1++;
          if( (2*K*U)*(M*U+B) < n*B*M*U ) gm1++;
          if(U*K >= B){ nU++; if( (n-1)*M > (2*b+3)*K ) gf2++; if( (n-1)*M > 2*b*K - M ) gm2++; }
          else if(nonint) gf3++; } } } }
  printf("(B) grid: tests=%lld product-bound failures=%lld; with U>=B/K: %lld tests, 1+(2b+3)K/M failures=%lld; U<B/K non-integral=%lld | mutants: drop the 1 in first factor fail=%lld, 1+(2bK-M)/M fail=%lld\n",gt,gf1,nU,gf2,gf3,gm1,gm2);
  return 0; }
