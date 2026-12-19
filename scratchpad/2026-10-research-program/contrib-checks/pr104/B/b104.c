/* PR 104 referee B: controls from the definitions.
   Modes (one per stdin line):
   R m G Q t nrand seed   : enumerate digits 1<=x<m with gcd(m,x^2)=G and Q*x^3 = +-G*t (mod G*m);
                            for each: exact J, K by digit expansion (b-adic low digits, long division high),
                            cross-check cube labels Z(k) against the digits (signed positions),
                            longest injective run of Z on [-3N,3N] and on nrand random stretches of length 3N.
   S m X a len            : longest injective run of Z (given X, any integer, noncube allowed) on [a, a+len).
   Labels: Z(k) = floor(b*N_k/(2m^3)) with N_k = X(m^2 k(k-1)+2mk+2) mod 2m^3  (= floor(b{F(k)/m})). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128;

static i128 pmod(i128 a, i128 M){ a%=M; if(a<0)a+=M; return a; }
static i128 mulmod(i128 a, i128 b, i128 M){ /* M < 2^126 */
  a=pmod(a,M); b=pmod(b,M); u128 r=0, x=(u128)a; u128 y=(u128)b;
  while(y){ if(y&1){ r+=x; if(r>=(u128)M) r-=M; } x+=x; if(x>=(u128)M) x-=M; y>>=1; }
  return (i128)r; }
static void p128(char*buf,i128 v){ char t[64]; int n=0,neg=v<0; u128 u=neg?(u128)(-v):(u128)v;
  do{t[n++]='0'+(int)(u%10);u/=10;}while(u); int k=0; if(neg)buf[k++]='-'; while(n)buf[k++]=t[--n]; buf[k]=0; }
static i128 s128(const char*s){ int neg=0; if(*s=='-'){neg=1;s++;} i128 v=0; while(*s>='0'&&*s<='9'){v=v*10+(*s-'0');s++;} return neg?-v:v; }
static int64_t gcd64(int64_t a,int64_t b){ while(b){int64_t t=a%b;a=b;b=t;} return a<0?-a:a; }

static int64_t *last=0; static int64_t lastsz=0; static int64_t gctr=1; /* last-seen global counters */
static uint8_t *seen=0;

static i128 Nval(i128 m, i128 X, i128 k, i128 M){ /* X(m^2 k(k-1) + 2mk + 2) mod M, M = 2m^3 */
  i128 kk = pmod(k,2*m); i128 kk1 = pmod(k-1,2*m); i128 q = pmod(kk*kk1, 2*m); /* k(k-1) mod 2m */
  i128 t = pmod(m*m*q + 2*m*pmod(k,m*m) + 2, M);
  return mulmod(X,t,M); }

/* longest injective run of Z on [a, a+len); returns run, sets *at to its start */
static int64_t scan(i128 m, i128 X, i128 a, int64_t len, i128 *at){
  i128 b=m+1, M=2*m*m*m; if(lastsz<(int64_t)b){ free(last); last=calloc((size_t)b,8); lastsz=(int64_t)b; }
  i128 N=Nval(m,X,a,M); i128 D=pmod(Nval(m,X,a+1,M)-N,M); i128 D2=mulmod(2*m*m,X,M);
  int64_t base=gctr, start=gctr, best=0, bestj=0;
  for(int64_t j=0;j<len;j++){
    int64_t lab=(int64_t)((b*N)/M); int64_t g=gctr++;
    if(last[lab]>=start) start=last[lab]+1;
    last[lab]=g; if(g-start+1>best){best=g-start+1; bestj=start-base;}
    N+=D; if(N>=M)N-=M; D+=D2; if(D>=M)D-=M; }
  *at=a+bestj; return best; }

static int64_t Zat(i128 m,i128 X,i128 k){ i128 M=2*m*m*m; return (int64_t)(((m+1)*Nval(m,X,k,M))/M); }

/* exact J, K; cross-check cube digits against Z */
static void ends(int64_t m, int64_t x, int64_t *Jo, int64_t *Ko, int64_t *mism){
  i128 b=m+1, L=(b+4)/5; i128 X=(i128)x*x*x, m2=(i128)m*m, m3=m2*m;
  if(!seen) seen=calloc(1,1);
  static int64_t seensz=0; if(seensz<(int64_t)b){ free(seen); seen=calloc((size_t)b,1); seensz=(int64_t)b; }
  int64_t *used=malloc(sizeof(int64_t)*(size_t)(2*L+40)); int64_t nu=0;
  /* low digits: square x^2/m^2 (Q=m^2 = 1 mod b), cube -X/m^3 (Q=m^3 = -1 mod b) */
  i128 Rs=(i128)x*x, Rc=-X; int64_t J=0; *mism=0;
  for(i128 v=1; v<=L-1; v++){
    i128 ds=pmod(Rs,b); Rs=(Rs-ds*m2)/b;           /* inverse of m^2 mod b is 1 */
    i128 dc=pmod(-Rc,b); Rc=(Rc-dc*m3)/b;          /* inverse of m^3 mod b is -1 */
    if(v<=3000 && Zat(m,X,-(v-1)-1)!=(int64_t)dc) (*mism)++;
    if(seen[ds]) break; seen[ds]=1; used[nu++]=(int64_t)ds;
    if(seen[dc]) break; seen[dc]=1; used[nu++]=(int64_t)dc;
    J=(int64_t)v; }
  for(int64_t i=0;i<nu;i++) seen[used[i]]=0; nu=0;
  /* high digits: long division; digit j>=1 */
  i128 rs=(i128)x*x, rc=X; int64_t maxd=(int64_t)L+8;
  int64_t *sq=malloc(8*(size_t)(maxd+2)), *cu=malloc(8*(size_t)(maxd+2));
  for(int64_t j=1;j<=maxd;j++){ rs*=b; sq[j]=(int64_t)(rs/m2); rs%=m2; rc*=b; cu[j]=(int64_t)(rc/m3); rc%=m3;
    if(j<=3000 && Zat(m,X,j-1)!=cu[j]) (*mism)++; }
  int64_t z2=0,z3=0; while(sq[z2+1]==0) z2++; while(cu[z3+1]==0) z3++;
  int64_t K=7; int ok=1;
  for(int64_t j=z2+1;j<=4&&ok;j++){ if(seen[sq[j]]) ok=0; else {seen[sq[j]]=1; used[nu++]=sq[j];} }
  for(int64_t j=z3+1;j<=3&&ok;j++){ if(seen[cu[j]]) ok=0; else {seen[cu[j]]=1; used[nu++]=cu[j];} }
  if(ok){ for(int64_t u=8; u<=(int64_t)L-1; u++){
      int64_t js=u-3, jc=u-4; int bad=0;
      if(js>=z2+1){ if(seen[sq[js]]) bad=1; else {seen[sq[js]]=1; used[nu++]=sq[js];} }
      if(!bad && jc>=z3+1){ if(seen[cu[jc]]) bad=1; else {seen[cu[jc]]=1; used[nu++]=cu[jc];} }
      if(bad) break; K=u; } }
  for(int64_t i=0;i<nu;i++) seen[used[i]]=0;
  free(used); free(sq); free(cu); *Jo=J; *Ko=K; }

static uint64_t rs_=88172645463325252ULL; static uint64_t rnd(void){ rs_^=rs_<<13; rs_^=rs_>>7; rs_^=rs_<<17; return rs_; }

int main(void){
  char line[512];
  while(fgets(line,sizeof line,stdin)){
    char mode[8]; if(sscanf(line,"%7s",mode)!=1) continue;
    if(mode[0]=='S'){ char ms[64],xs[64],as[64]; long long len;
      sscanf(line,"%*s %63s %63s %63s %lld",ms,xs,as,&len);
      i128 m=s128(ms),X=s128(xs),a=s128(as),at; int64_t r=scan(m,X,a,len,&at);
      char b1[64],b2[64]; p128(b1,a); p128(b2,at);
      int64_t N=(49*(int64_t)m+499)/500;
      printf("S m=%s a=%s len=%lld maxrun=%lld at=%s N=%lld %s\n",ms,b1,len,(long long)r,b2,(long long)N, r>=N?"VIOLATION":"ok");
      fflush(stdout); continue; }
    if(mode[0]=='T'){ /* T m X d a len : hits Z(l)=Z(l+d); worst 12(l+d-a) over a in [a0, a0+len-gap) */
      char ms[64],xs[64],as[64]; long long d,len; sscanf(line,"%*s %63s %63s %lld %63s %lld",ms,xs,&d,as,&len);
      i128 m=s128(ms),X=s128(xs),a=s128(as),M=2*m*m*m,b=m+1;
      int64_t *ring=malloc(8*(size_t)d);
      i128 N=Nval(m,X,a,M); i128 D=pmod(Nval(m,X,a+1,M)-N,M); i128 D2=mulmod(2*m*m,X,M);
      int64_t prev=-1, maxgap=0, nh=0;
      for(int64_t j=0;j<len+d;j++){
        int64_t lab=(int64_t)((b*N)/M);
        if(j>=d){ int64_t l=j-d; if(ring[l%d]==lab){ nh++; if(prev>=0 && l-prev>maxgap) maxgap=l-prev; if(prev<0) maxgap=l+1; prev=l; } }
        ring[j%d]=lab; N+=D; if(N>=M)N-=M; D+=D2; if(D>=M)D-=M; }
      /* worst a = prev_hit+1: needs 12((next-prev-1)+d) < m */
      i128 worst=12*(i128)((maxgap-1)+d); char w[64],mm[64]; p128(w,worst); p128(mm,m);
      printf("T m=%s d=%lld len=%lld hits=%lld maxgap=%lld 12*(gap-1+d)=%s vs m=%s %s\n",ms,d,len,(long long)nh,(long long)maxgap,w,mm,
        worst<m?"ok":"VIOLATION"); fflush(stdout); free(ring); continue; }
    if(mode[0]=='E'){ long long m,x; sscanf(line,"%*s %lld %lld",&m,&x); int64_t J,K,mis; ends(m,x,&J,&K,&mis);
      printf("E b=%lld x=%lld J=%lld K=%lld mism=%lld\n",m+1,x,(long long)J,(long long)K,(long long)mis); fflush(stdout); continue; }
    if(mode[0]=='R'){ long long m,G,Q,t,nr,seed; char tag[64]="";
      sscanf(line,"%*s %lld %lld %lld %lld %lld %lld %63s",&m,&G,&Q,&t,&nr,&seed,tag);
      rs_=0x9E3779B97F4A7C15ULL^(uint64_t)seed;
      i128 GM=(i128)G*m; int64_t N=(49*m+499)/500, E=(m+9)/10; int64_t nd=0,worstJ=0,worstK=0,worstrun=0,bad=0;
      for(long long x=1;x<m;x++){
        i128 c=pmod((i128)Q*(((i128)x*x%GM)*x%GM),GM);
        if(c!=(i128)G*t && c!=GM-(i128)G*t) continue;
        int64_t xm=x%m; if(gcd64(m,(int64_t)(((i128)xm*xm)%m))!=G) continue;
        nd++; int64_t J,K,mis; ends(m,x,&J,&K,&mis);
        i128 X=(i128)x*x*x, at; int64_t run0=scan(m,X,-3*(i128)N,6*N,&at); int64_t runmax=run0;
        for(int i=0;i<nr;i++){ i128 a=(i128)(rnd()%2000000000000001ULL)-1000000000000000LL; i128 at2;
          int64_t r=scan(m,X,a,3*N,&at2); if(r>runmax)runmax=r; }
        int viol = (J>N-1)||(K>N+5)||(J>=E)||(K>=E)||(runmax>=N)||mis;
        if(viol) bad++;
        if(J>worstJ)worstJ=J; if(K>worstK)worstK=K; if(runmax>worstrun)worstrun=runmax;
        printf("  %s m=%lld x=%lld J=%lld K=%lld run0=%lld runmax=%lld N=%lld E=%lld J/m=%.5f K/m=%.5f run/m=%.5f mism=%lld %s\n",
          tag,m,x,(long long)J,(long long)K,(long long)run0,(long long)runmax,(long long)N,(long long)E,
          (double)J/m,(double)K/m,(double)runmax/m,(long long)mis, viol?"VIOLATION":"ok");
        fflush(stdout); }
      printf("BASE %s m=%lld G=%lld Q=%lld t=%lld digits=%lld maxJ/m=%.5f maxK/m=%.5f maxrun/m=%.5f violations=%lld\n",
        tag,m,G,Q,t,(long long)nd,(double)worstJ/m,(double)worstK/m,(double)worstrun/m,(long long)bad);
      fflush(stdout); continue; }
  }
  return 0; }
