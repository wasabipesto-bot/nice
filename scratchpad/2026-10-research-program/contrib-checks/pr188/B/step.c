/* Referee B, PR 188, section 1 large denominator: congruence, |z|<b, step uniqueness, charge count.
   usage: step b s. For every y, every r0, every pair k0<k in [1,b) with equal window. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef long long ll;
static ll gcdl(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a; }
int main(int argc,char**argv){
  ll b=atoll(argv[1]); int s=atoi(argv[2]); ll B=1; for(int i=0;i<s;i++) B*=b;
  ll tau=0; for(ll d=1;d<=b;d++) if(b%d==0) tau++;
  ll bB=b*B; u128 den=(u128)b*B*B; ll *w=malloc(sizeof(ll)*b);
  ll pairsEq=0, badz=0, badcong=0, nonuniq=0, ynonuniq=0, zcount=0, z0=0, chargefail=0, maxcharge=0;
  ll *jz=malloc(sizeof(ll)*(2*b+1));
  for(ll y=0;y<B;y++){
    ll l=B/gcdl(y,B); for(ll i=0;i<2*b+1;i++) jz[i]=0; int yn=0; ll charged=0;
    for(ll r0=0;r0<B;r0++){
      for(ll k=1;k<b;k++){ u128 v=(u128)(r0+k*B)*B+y; w[k]=(ll)((v*v*v/den)%(u128)B); }
      /* charge relative to least k of each window class (a group = equal window in this column) */
      for(ll k0=1;k0<b;k0++){
        int least=1; for(ll q=1;q<k0;q++) if(w[q]==w[k0]) {least=0;break;}
        if(!least) continue;
        for(ll k=k0+1;k<b;k++) if(w[k]==w[k0]){
          ll j=k-k0; pairsEq++;
          i128 z=((i128)3*j*y%(i128)bB)*(((i128)2*r0*B+y)%(i128)bB)%(i128)bB; if(z>bB/2) z-=bB;
          if(z<=-b || z>=b) badz++;
          /* exact increment: ((x'B+y)^3-(xB+y)^3) mod bB^3 must equal z*B^2 mod bB^3 */
          u128 x0=(u128)(r0+k0*B)*B+y, x1=(u128)(r0+k*B)*B+y; u128 M=(u128)bB*B*B;
          u128 d=(x1*x1%M*x1%M + M - x0*x0%M*x0%M)%M; i128 zz=z; u128 zm=(u128)((zz% (i128)M + (i128)M)% (i128)M);
          if(d != (zm*(u128)B%M)*(u128)B%M) badcong++;
          if(z==0) z0++; else { zcount++; ll idx=(ll)z+b; if(jz[idx]==0) jz[idx]=j; else if(jz[idx]!=j){ nonuniq++; yn=1; } }
          if(l*l>B) charged++;
        }
      }
    }
    if(yn) ynonuniq++;
  }
  printf("b=%lld s=%d B=%lld equal-window pairs(rel. least)=%lld bad|z|=%lld badcongruence=%lld z0=%lld znonzero=%lld "
         "nonunique(z->j)=%lld columns_with_nonunique=%lld\n", b,s,B,pairsEq,badz,badcong,z0,zcount,nonuniq,ynonuniq);
  return 0;
}
