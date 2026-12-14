/* referee B: exact ends J, K (from the expansions, as in ends.c) of given digits; hash set, so any b < 2^31.
   input lines "b n x1 ... xn"; output per digit "M x J K E" ; steps capped at CAP per end ("cap" if reached).  */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef __int128 i128; typedef long long ll; typedef unsigned long long ull;
#define HB 23
#define HS (1u<<HB)
#define CAP 1500000
static ll *tab; static unsigned *tch; static ll ntch;
static void clr(void){ for (ll i=0;i<ntch;i++) tab[tch[i]]=-1; ntch=0; }
static int add(ll d){ unsigned h=(unsigned)(((ull)d*0x9E3779B97F4A7C15ull)>>(64-HB));
  while (tab[h]!=-1){ if (tab[h]==d) return 1; h=(h+1)&(HS-1);} tab[h]=d; tch[ntch++]=h; return 0; }
static ll b,m,L,E;
static ll lowend(ll x){ i128 B2=(i128)m*m,B3=B2*m,R2=(i128)x*x,R3=-(i128)x*x*x; ll j; ll lim = L<CAP?L:CAP;
  for(j=0;j<lim;j++){ ll d2=(ll)(((R2%b)+b)%b); R2=(R2-B2*d2)/b; ll d3=(ll)((((-R3)%b)+b)%b); R3=(R3-B3*d3)/b;
    if(d2==d3||add(d2)||add(d3)){clr();return j;} } clr(); return -1; }
static ll highend(ll x){ i128 B2=(i128)m*m,B3=B2*m,r2=(i128)x*x,r3=r2*x; i128 t2=r2,t3=r3; ll d2[4],d3[4];
  for(int j=1;j<=3;j++){t2*=b;d2[j]=(ll)(t2/B2);t2%=B2;t3*=b;d3[j]=(ll)(t3/B3);t3%=B3;}
  ll z2=(d2[1]==0),z3=0; if(d3[1]==0){z3=1; if(d3[2]==0) z3=2;}
  ll js=0,jc=0,u; i128 s2=r2,s3=r3; ll lim = L<CAP?L:CAP;
  for(u=1;u<lim;u++){
    while(js<u-3){js++;s2*=b;ll d=(ll)(s2/B2);s2%=B2; if(js>=z2+1&&add(d)){clr();return u-1;}}
    while(jc<u-4){jc++;s3*=b;ll d=(ll)(s3/B3);s3%=B3; if(jc>=z3+1&&add(d)){clr();return u-1;}}
  } clr(); return -1; }
int main(void){ tab=malloc(sizeof(ll)*HS); tch=malloc(sizeof(unsigned)*(4*(ll)CAP+16)); for(ull i=0;i<HS;i++) tab[i]=-1;
  ll bb,n; ll nd=0, over=0, capd=0; double worst=0;
  while(scanf("%lld %lld",&bb,&n)==2){ b=bb; m=b-1; L=(b+4)/5; E=(177*m+1999)/2000;
    for(ll i=0;i<n;i++){ ll x; if(scanf("%lld",&x)!=1) return 2; ll J=lowend(x),K=highend(x); nd++;
      if(J<0||K<0) capd++; else { ll e=J>K?J:K; if((double)e/m>worst) worst=(double)e/m; if(J>=E||K>=E) over++; }
      printf("%lld %lld %lld %lld %lld\n", m/9, x, J, K, E); } }
  printf("SUMMARY digits %lld capped %lld end>=E %lld largest end/m %.6f\n", nd, capd, over, worst); return 0; }
