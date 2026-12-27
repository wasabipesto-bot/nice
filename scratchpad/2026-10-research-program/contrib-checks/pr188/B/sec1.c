/* Referee B, PR 188, section 1: exhaustive two-column test and step test.
   usage: sec1 b s   (B = b^s). Prints one summary line per (b,s). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef long long ll;
static ll gcdl(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a; }
int main(int argc,char**argv){
  ll b=atoll(argv[1]); int s=atoi(argv[2]); ll B=1; for(int i=0;i<s;i++) B*=b;
  ll nx=(b-1)*B; /* x = B + i */
  ll tau=0, odd=0; for(ll d=1; d<=b; d++) if(b%d==0) tau++;
  { ll bb=b; for(ll p=2;p<=bb;p++) if(bb%p==0){ if(p%2) odd++; while(bb%p==0) bb/=p; } }
  ll Ab=1; for(int i=0;i<odd;i++) Ab*=3;
  int *W=malloc(sizeof(int)*nx*B); if(!W){printf("nomem\n");return 1;}
  u128 den=(u128)b*B*B;
  for(ll y=0;y<B;y++) for(ll i=0;i<nx;i++){ u128 v=(u128)(B+i)*B+y; W[y*nx+i]=(int)((v*v*v/den)%(u128)B); }
  ll *L=malloc(sizeof(ll)*B); for(ll y=0;y<B;y++) L[y]= B/gcdl(y,B);
  /* single-column fibres */
  int *cnt=calloc(B,sizeof(int)); int *ord=malloc(sizeof(int)*nx); int *st=malloc(sizeof(int)*(B+1));
  int *touch=malloc(sizeof(int)*nx);
  ll fail[8]={0}, pairs=0, maxm=0; double worst[4]={0,0,0,0}; double maxmu=0; ll maxsingle_large=0;
  double t=0; { t=1; while((t+1e-9)*(t)*(t) < b) t+=1e-4; } /* not used for decisions */
  for(ll y1=0;y1<B;y1++){
    /* counting sort by w1 */
    memset(st,0,sizeof(int)*(B+1));
    for(ll i=0;i<nx;i++) st[W[y1*nx+i]+1]++;
    for(ll w=0;w<B;w++) st[w+1]+=st[w];
    { int *pos=malloc(sizeof(int)*B); memcpy(pos,st,sizeof(int)*B); for(ll i=0;i<nx;i++) ord[pos[W[y1*nx+i]]++]=(int)i; free(pos); }
    ll single=0; for(ll w=0;w<B;w++){ ll c=st[w+1]-st[w]; if(c>single) single=c; }
    if(L[y1]*L[y1]>B){ if(single>maxsingle_large) maxsingle_large=single; if(single>(4+4*tau)*B) fail[0]++; }
    for(ll y2=y1+1;y2<B;y2++){
      ll best=0; const int *w2=W+y2*nx;
      for(ll w=0;w<B;w++){ int a=st[w], e=st[w+1]; if(e-a<=best) continue; int nt=0;
        for(int k=a;k<e;k++){ int v=w2[ord[k]]; if(cnt[v]++==0) touch[nt++]=v; if(cnt[v]>best) best=cnt[v]; }
        for(int k=0;k<nt;k++) cnt[touch[k]]=0; }
      pairs++; if(best>maxm) maxm=best;
      ll l1=L[y1], l2=L[y2]; ll T0=l1/gcdl(l1,l2)*l2; i128 m=best;
      int c; double ratio;
      if(l1*l1>B || l2*l2>B){ c=0; ll bd=(4+4*tau)*B; ratio=(double)best/bd; if(best>bd) fail[1]++;
        if(best>4*B) fail[4]++; }               /* mutant M1: 4B */
      else if(l1*l1*b>B || l2*l2*b>B){ c=1; i128 k=4*b*Ab; /* m^3 <= k^3 b^2 */
        ratio=0; if(m*m*m > k*k*k*b*b) fail[2]++;
        i128 k2=4*b; if(m*m*m > k2*k2*k2*b*b) fail[5]++;   /* mutant M2: A_b -> 1 */
        { double bd=4.0*b*Ab*__builtin_cbrt((double)b*b); ratio=best/bd; } }
      else { c=2; i128 T2=(i128)T0*T0; i128 lhs, ok;
        if(T2*T2*T2 <= (i128)b*b){ ok = m <= Ab*(T2+B); ratio=(double)best/(double)(Ab*(T2+B)); }
        else { lhs=m*T2; i128 rhs3=(i128)Ab*Ab*Ab*b*b*(T2+B)*(T2+B)*(T2+B); ok = lhs*lhs*lhs <= rhs3;
               ratio=(double)best/(Ab*__builtin_cbrt((double)b*b)*(1.0+(double)B/(double)T2)); }
        if(!ok) fail[3]++;
        /* mutant M3: drop the extra representative: A_b min(T0^2,b^(2/3)) B/T0^2 */
        { double mn = (double)T2 < __builtin_cbrt((double)b*b) ? (double)T2 : __builtin_cbrt((double)b*b);
          if((double)best > Ab*mn*(double)B/(double)T2 + 1e-9) fail[6]++;
          if((double)best > Ab*(1.0+(double)B/(double)T2) + 1e-9) fail[7]++; } /* M4: min -> 1 */
      }
      if(ratio>worst[c]) worst[c]=ratio;
    }
  }
  double tt=__builtin_cbrt((double)b);
  printf("b=%lld s=%d B=%lld tau=%lld Ab=%lld pairs=%lld max_m=%lld max_m/(tB)=%.4f max_single_large=%lld "
         "fail_single_large=%lld fail_large=%lld fail_mid=%lld fail_small=%lld | worst_ratio large=%.4f mid=%.4f small=%.4f "
         "| mutants M1(4B)=%lld M2(Ab->1)=%lld M3(no +1)=%lld M4(min->1)=%lld\n",
    b,s,B,tau,Ab,pairs,maxm,(double)maxm/(tt*B),maxsingle_large,fail[0],fail[1],fail[2],fail[3],worst[0],worst[1],worst[2],
    fail[4],fail[5],fail[6],fail[7]);
  return 0;
}
