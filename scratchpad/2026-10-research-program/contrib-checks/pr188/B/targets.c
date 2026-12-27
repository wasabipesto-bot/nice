/* Referee B, PR 188, section 1 cited local counts, tested directly.
   J_{l,u}(x) = l^2 x^3 + 3 l u x^2 + 3 u^2 x. (S) one column, l | B, l^2 <= B: for every target, the number of
   x mod b l^2 with J(x) = target mod b l^2 is <= A_b b^(2/3).  (P) two columns with l_i^2 <= B/b, T0 = lcm:
   the number of x mod b T0^2 with both targets fixed is <= A_b min(T0^2, b^(2/3)).
   Mutants: (S) A_b -> 1, (S) A_b counting the prime 2 (no effect expected: weaker), (P) min(T0^2,.) -> min(T0,.). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef long long ll;
static ll g(ll a, ll b){ while(b){ll t=a%b;a=b;b=t;} return a; }
static ll J(ll l, ll u, ll x, ll mod){ ll xm=x%mod; __int128 v=(__int128)l*l%mod*xm%mod*xm%mod*xm + (__int128)3*l*u%mod*xm%mod*xm + (__int128)3*u*u%mod*xm; return (ll)(v%mod); }
int main(int argc,char**argv){
  int bmax=atoi(argv[1]); ll sf=0, sm1=0, st=0, pf=0, pm=0, pt=0; double sworst=0, pworst=0;
  for(ll b=2;b<=bmax;b++) for(int s=2;s<=3;s++){ ll B=1; for(int k=0;k<s;k++) B*=b; if(s==3 && b>12) continue;
    ll odd=0, bb=b; for(ll p=2;p<=bb;p++) if(bb%p==0){ if(p%2) odd++; while(bb%p==0) bb/=p; }
    double Ab=pow(3,odd), b23=cbrt((double)b*b);
    for(ll l=1;l*l<=B;l++){ if(B%l) continue; ll mod=b*l*l; if(mod>400000) continue; int *c=calloc(mod,sizeof(int));
      for(ll u=0;u<l;u++){ if(g(u,l)!=1) continue; memset(c,0,sizeof(int)*mod); int mx=0;
        for(ll x=0;x<mod;x++){ int v=++c[J(l,u,x,mod)]; if(v>mx) mx=v; }
        st++; if(mx > Ab*b23+1e-9) sf++; if(mx > b23+1e-9) sm1++; if(mx/(Ab*b23)>sworst) sworst=mx/(Ab*b23); }
      free(c); }
    /* pairs, small case */
    for(ll l1=1;l1*l1*b<=B;l1++){ if(B%l1) continue; for(ll l2=l1;l2*l2*b<=B;l2++){ if(B%l2) continue;
      ll T0=l1/g(l1,l2)*l2; ll mod=b*T0*T0; if(mod>200000) continue; ll m1=b*l1*l1, m2=b*l2*l2;
      int *c=malloc(sizeof(int)*mod*1); 
      for(ll u1=0;u1<l1;u1++){ if(g(u1,l1)!=1) continue; for(ll u2=0;u2<l2;u2++){ if(g(u2,l2)!=1) continue; if(l1==l2&&u2<=u1) continue;
        /* key = (J1 mod m1)*m2 + J2 mod m2 ; count via sort-free hashing on small table */
        ll K=m1*m2; if(K>20000000) continue; int *h=calloc(K,sizeof(int)); int mx=0;
        for(ll x=0;x<mod;x++){ ll k=J(l1,u1,x,m1)*m2+J(l2,u2,x,m2); int v=++h[k]; if(v>mx) mx=v; }
        free(h); pt++; double T2=(double)T0*T0; double bd=Ab*(T2<b23?T2:b23); double bm=Ab*((double)T0<b23?(double)T0:b23);
        if(mx>bd+1e-9) pf++; if(mx>bm+1e-9) pm++; if(mx/bd>pworst) pworst=mx/bd; } }
      free(c); } }
  }
  printf("b<=%d (s=2; s=3 for b<=12): single-target tests=%lld fail=%lld worst ratio=%.4f | mutant Ab->1 fail=%lld\n",bmax,st,sf,sworst,sm1);
  printf("pair tests=%lld fail=%lld worst ratio=%.4f | mutant min(T0,.) fail=%lld\n",pt,pf,pworst,pm);
  return 0; }
