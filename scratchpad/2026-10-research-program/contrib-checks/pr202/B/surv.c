/* Referee B, PR 202, point (d)/(i): exact survival probabilities of a Fourier mode
   in the one-step transfer.  For B = b^m, a uniform mod B, mode (u,v) mod B:
     P(u,v) = #{a mod B : u*2a + v*3a^2 == 0 mod B} / B.
   Claim checked (NOTES 3.3): for every mode with NOT (b | u and b | v), and EVERY prime p | b
   with p^e || b and p^e not dividing both u and v:  P <= 7/J_p, J_p = p^ceil(beta/2),
   beta = v_p(B / gcd(u,v,B)) >= (m-1)e+1; hence P <= 7 c^{-(m-1)/2}, c = min component.
   Composite bases: P equals the product of the per-prime-power probabilities (CRT), so the
   worst mode is governed by ONE component and the number of components never enters.
   Mutants that must fail: M1 J replaced by p^ceil(me/2); M2 the factor 7 replaced by 1;
   M3 the subgroup exclusion dropped (modes with b | u, b | v included).               */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

typedef long long ll;
static ll gcdl(ll a, ll b){ while(b){ ll t=a%b; a=b; b=t;} return a<0?-a:a; }
static int vp(ll x, ll p){ int k=0; while(x%p==0){x/=p;k++;} return k; }
static ll ipow(ll p,int k){ ll r=1; while(k--) r*=p; return r; }

/* count of a mod B with (2a u + 3a^2 v) == 0 mod B */
static ll count(ll B, ll u, ll v, const ll *al, const ll *ga){
  ll c=0; for(ll a=0;a<B;a++){ if(((al[a]*u + ga[a]*v) % B)==0) c++; } return c; }

static void run(const char *name, int np, const ll *ps, const int *es, int m){
  ll b=1; for(int i=0;i<np;i++) b*=ipow(ps[i],es[i]);
  ll B=ipow(b,m);
  ll *al=malloc(sizeof(ll)*B), *ga=malloc(sizeof(ll)*B);
  for(ll a=0;a<B;a++){ al[a]=(2*a)%B; ga[a]=(3*((a*a)%B))%B; }
  /* per-prime tables for the CRT check */
  ll Bp[8]; ll *alp[8], *gap[8];
  for(int i=0;i<np;i++){ Bp[i]=ipow(ps[i],es[i]*m); alp[i]=malloc(sizeof(ll)*Bp[i]); gap[i]=malloc(sizeof(ll)*Bp[i]);
    for(ll a=0;a<Bp[i];a++){ alp[i][a]=(2*a)%Bp[i]; gap[i][a]=(3*((a*a)%Bp[i]))%Bp[i]; } }
  ll cmin=-1; for(int i=0;i<np;i++){ ll A=ipow(ps[i],es[i]); if(cmin<0||A<cmin) cmin=A; }
  ll modes=0, viol=0, crtbad=0, m1=0, m2=0, m3=0; double worst=0, worstc=0;
  for(ll u=0;u<B;u++) for(ll v=0;v<B;v++){
    ll cnt=count(B,u,v,al,ga);
    int excluded = (u%b==0 && v%b==0);
    if(excluded){ if(!(u==0&&v==0) && cnt*1 > 7*B/ (ll)pow((double)cmin,(m-1)/2.0) ) m3++; continue; }
    modes++;
    if(np>1){ /* CRT: cnt/B == prod cnt_p/B_p */
      long double lhs=(long double)cnt, rhs=(long double)B; ll prodc=1, prodB=1;
      for(int i=0;i<np;i++){ ll c2=count(Bp[i],u%Bp[i],v%Bp[i],alp[i],gap[i]); prodc*=c2; prodB*=Bp[i]; }
      if(cnt*prodB != prodc*B) crtbad++; (void)lhs; (void)rhs; }
    ll g=gcdl(gcdl(u,v),B); ll D=B/g;
    for(int i=0;i<np;i++){ ll p=ps[i]; ll A=ipow(p,es[i]);
      if(u%A==0 && v%A==0) continue;            /* this prime does not qualify */
      int beta=vp(D,p); ll J=ipow(p,(beta+1)/2);
      if(beta < (m-1)*es[i]+1) viol++;
      if(cnt*J > 7*B) viol++;
      double r=(double)cnt*J/B; if(r>worst) worst=r;
      ll Jm=ipow(p,(m*es[i]+1)/2); if(cnt*Jm > 7*B) m1++;
      if(cnt*J > B) m2++;
    }
    double rc=(double)cnt/B*pow((double)cmin,(m-1)/2.0); if(rc>worstc) worstc=rc;
  }
  printf("%-14s b=%lld m=%d B=%lld modes=%lld  viol=%lld crt_mismatch=%lld  max P*J=%.4f  max P*c^((m-1)/2)=%.4f  | M1(J=p^ceil(me/2)) fails=%lld  M2(factor 1) fails=%lld  M3(subgroup modes) fails=%lld\n",
    name,b,m,B,modes,viol,crtbad,worst,worstc,m1,m2,m3);
  fflush(stdout);
  free(al); free(ga); for(int i=0;i<np;i++){ free(alp[i]); free(gap[i]); }
}

int main(void){
  struct { const char *n; int np; ll p[4]; int e[4]; int m; } T[] = {
    {"2",1,{2},{1},6},{"2",1,{2},{1},8},{"2",1,{2},{1},10},{"4",1,{2},{2},3},{"4",1,{2},{2},5},
    {"8",1,{2},{3},2},{"8",1,{2},{3},3},{"16",1,{2},{4},2},{"32",1,{2},{5},2},
    {"3",1,{3},{1},4},{"3",1,{3},{1},6},{"9",1,{3},{2},2},{"9",1,{3},{2},3},{"27",1,{3},{3},2},
    {"5",1,{5},{1},3},{"5",1,{5},{1},4},{"25",1,{5},{2},2},{"7",1,{7},{1},3},{"11",1,{11},{1},2},
    {"13",1,{13},{1},2},{"31",1,{31},{1},2},
    {"2*3",2,{2,3},{1,1},2},{"2*3",2,{2,3},{1,1},3},{"2*5",2,{2,5},{1,1},3},{"4*3",2,{2,3},{2,1},2},
    {"4*5",2,{2,5},{2,1},2},{"2*9",2,{2,3},{1,2},2},{"2*3*5",3,{2,3,5},{1,1,1},2},
    {"5*7",2,{5,7},{1,1},2},{"3*5*7?",0,{0},{0},0}
  };
  int nt=sizeof(T)/sizeof(T[0]);
  for(int t=0;t<nt;t++){ if(T[t].np==0) continue; run(T[t].n,T[t].np,T[t].p,T[t].e,T[t].m); }
  printf("DONE\n");
  return 0;
}
