/* PR 130 referee B: exact ends of x from the definitions, label identities, and the two sides of the
   proof's comparison.  Usage: fs m x d scan(0/1)   (one pair per call; prints one block)
   All integer arithmetic exact (128-bit, m <= 1.1e9 so m^3 < 1.4e27, b*m^3 < 1.6e36). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>

typedef __int128 i128;
typedef unsigned __int128 u128;
typedef long long ll;

static uint64_t *bm; static uint64_t *touched; static ll ntouched;
static int test_set(ll v){ uint64_t w=v>>6, bit=1ULL<<(v&63); if(bm[w]&bit) return 1; if(!bm[w]) touched[ntouched++]=w; bm[w]|=bit; return 0; }
static void clear_set(void){ for(ll i=0;i<ntouched;i++) bm[touched[i]]=0; ntouched=0; }
static i128 fmod128(i128 a, i128 n){ i128 r=a%n; return r<0?r+n:r; }

/* low end J from the definition LowOK: y*m^2 == x^2, z*m^3 == -x^3 (mod b^v), 2v low digits distinct.
   Hensel: m^2 == 1, m^3 == -1 (mod b); digit y = r2 mod b, digit z = (-r3) mod b, then r <- (r - digit*m^e)/b. */
static ll endJ2(ll m, ll x, ll cap, ll *ydig, ll *zdig, ll nd){
  ll b=m+1; i128 M2=(i128)m*m, M3=M2*m; i128 r2=(i128)x*x, r3=-((i128)x*x*x); ll v;
  for(v=1; v<=cap; v++){
    ll y=(ll)fmod128(r2,b); i128 t=r2-(i128)y*M2; if(t%b) {fprintf(stderr,"hensel2\n"); exit(2);} r2=t/b;
    ll z=(ll)fmod128(-r3,b); t=r3-(i128)z*M3; if(t%b) {fprintf(stderr,"hensel3\n"); exit(2);} r3=t/b;
    if(v-1<nd){ ydig[v-1]=y; zdig[v-1]=z; }
    if(test_set(y)) break; if(test_set(z)) break;
  }
  clear_set(); return v-1;
}
static int lead0(ll b, i128 p, i128 q){ if(q<=(i128)b*p) return 0; if(q<=(i128)b*b*p) return 1; return 2; }
/* high end K from HighOK: square digits idx l2+1..u-3 of x^2/m^2, cube idx l3+1..u-4 of x^3/m^3, distinct */
static ll endK(ll m, ll x, ll cap, ll *sq, ll *cu, ll nd){
  ll b=m+1; i128 M2=(i128)m*m, M3=M2*m; i128 p2=(i128)x*x, p3=p2*x;
  int l2=lead0(b,p2,M2), l3=lead0(b,p3,M3);
  i128 r2=p2, r3=p3; ll j2=0, j3=0; /* digits generated so far */
  ll u, best=0;
  for(u=1; u<=cap; u++){
    /* list for u: squares idx l2+1..u-3, cubes idx l3+1..u-4 */
    int bad=0;
    while(j2 < u-3){ j2++; ll dg=(ll)((r2*b)/M2); r2=(r2*b)%M2; if(j2<=nd) sq[j2-1]=dg; if(j2>=l2+1 && test_set(dg)) {bad=1;break;} }
    if(bad) break;
    while(j3 < u-4){ j3++; ll dg=(ll)((r3*b)/M3); r3=(r3*b)%M3; if(j3<=nd) cu[j3-1]=dg; if(j3>=l3+1 && test_set(dg)) {bad=1;break;} }
    if(bad) break;
    best=u;
  }
  clear_set(); return best<7?7:best;
}
/* theta(k) = m^3 {F(k)/m}, F(k)/m = X k(k-1)/(2m) + X k/m^2 + X/m^3 */
static i128 theta(ll m, ll X1, i128 X2, i128 X3, ll k){
  i128 M2=(i128)m*m, M3=M2*m;
  i128 kk=k; i128 T2=kk*(kk-1)/2; ll T2m=(ll)fmod128(T2,m);
  i128 a=(i128)m*m*(((i128)X1*T2m)%m);
  i128 km2=fmod128(kk,M2);
  i128 c=(i128)m*((X2*km2)%M2);     /* X2 < m^2 <= 1.2e18, km2 < 1.2e18: product < 1.5e36 */
  return (a+c+X3)%M3;
}

/* first nd digits, independent of the ends: low y, z (Hensel), high squares/cubes (long division) */
static void digits(ll m, ll x, ll nd, ll *yd, ll *zd, ll *sq, ll *cu){
  ll b=m+1; i128 M2=(i128)m*m, M3=M2*m; i128 r2=(i128)x*x, r3=-((i128)x*x*x), p2=r2, p3=p2*x;
  for(ll v=0; v<nd; v++){
    ll y=(ll)fmod128(r2,b); r2=(r2-(i128)y*M2)/b; yd[v]=y;
    ll z=(ll)fmod128(-r3,b); r3=(r3-(i128)z*M3)/b; zd[v]=z;
    sq[v]=(ll)((p2*b)/M2); p2=(p2*b)%M2; cu[v]=(ll)((p3*b)/M3); p3=(p3*b)%M3;
  }
}
int main(int argc, char**argv){
  ll m=atoll(argv[1]), x=atoll(argv[2]), d=atoll(argv[3]); int scan=atoi(argv[4]);
  ll b=m+1; i128 M2=(i128)m*m, M3=M2*m;
  i128 X=(i128)x*x*x;
  /* hypotheses */
  i128 x2=(i128)x*x; if(fmod128(x2-d,m)!=0){printf("BADPAIR residue\n"); return 1;}
  ll g=x, h=m; while(h){ll t=g%h; g=h; h=t;} if(g!=1){printf("BADPAIR gcd\n"); return 1;}
  ll X1=(ll)(X%m); ll t0=X1< m-X1? X1 : m-X1;
  ll Lw=(b+4)/5, cap=Lw-1, bar=(m+9)/10;
  ll nwords=(b>>6)+2; bm=calloc(nwords,8); touched=malloc(sizeof(uint64_t)*nwords); ntouched=0;
  if(!bm||!touched){printf("OOM\n");return 1;}
  ll ND=3000; ll *yd=malloc(8*ND),*zd=malloc(8*ND),*sq=malloc(8*ND),*cu=malloc(8*ND);
  for(ll i=0;i<ND;i++) yd[i]=zd[i]=sq[i]=cu[i]=-1;
  ll J=endJ2(m,x,cap,yd,zd,0); ll K=endK(m,x,cap,sq,cu,0); digits(m,x,ND,yd,zd,sq,cu);
  /* label identities of section 1 / Lemma 1 on the first digits */
  i128 X2=X%M2, X3=X%M3; ll bad=0, checked=0;
  for(ll j=1;j<=ND;j++){ /* high square digit j = floor(b{x^2(1+m(j-1))/m^2}) */
    if(sq[j-1]<0) break; i128 th=fmod128(x2*(1+(i128)m*((j-1)%m)) ,M2); /* x2*(...) < 1.2e18*1.2e18 ok */
    ll dg=(ll)((th*b)/M2); checked++; if(dg!=sq[j-1]) bad++; }
  for(ll j=1;j<=ND;j++){ if(cu[j-1]<0) break; i128 th=theta(m,X1,X2,X3,j-1); ll dg=(ll)((th*b)/M3); checked++; if(dg!=cu[j-1]) bad++; }
  for(ll k=2;k<ND;k++){ if(yd[k]<0) break; i128 th=fmod128(x2*((i128)m*((k+1)%m)-1),M2); ll dg=(ll)((th*b)/M2); checked++; if(dg!=yd[k]) bad++; }
  for(ll j=0;j<ND;j++){ if(zd[j]<0) break; i128 th=theta(m,X1,X2,X3,-j-1); ll dg=(ll)((th*b)/M3); checked++; if(dg!=zd[j]) bad++; }
  /* square label reduction: square(a) = (floor(b eps x^2/m^2 + a d/m) + a d) mod b, for a few a, both eps */
  ll badred=0;
  for(int e=-1;e<=1;e+=2) for(ll a=1;a<2000;a+=7){
    i128 th=fmod128(x2*((i128)e+(i128)m*a),M2); ll lab=(ll)((th*b)/M2);
    /* floor(b e x^2/m^2 + a d/m) = floor((b e x^2 + a d m)/m^2) */
    i128 num=(i128)b*e*x2+(i128)a*d*m; i128 fl= num>=0? num/M2 : -((-num+M2-1)/M2);
    ll lab2=(ll)fmod128(fl+(i128)a*d,b); if(lab!=lab2) badred++; }
  int longend = (J>=bar)||(K>=bar);
  printf("PAIR m=%lld x=%lld d=%lld t0=%lld J=%lld K=%lld bar=%lld LONG=%d maxfrac=%.3e labelchk=%lld/%lld redbad=%lld\n",
    m,x,d,t0,J,K,bar,longend,(double)(J>K?J:K)/m,bad,checked,badred);
  fflush(stdout);
  free(bm); free(touched);
  if(!scan) return 0;
  /* ---- the two sides of the comparison, for every Y, at two centres z ---- */
  ll T=m/20-3, L=m/40-2; ll ad=d<0?-d:d;
  double beta=(double)X1/m; double del=(double)t0/m; ll hh; if(del>=0.3) hh=1; else if(del>=0.2) hh=2; else hh=(ll)ceil(0.4/del);
  double hb=fmod(hh*beta,1.0); double nhb= hb<0.5?hb:1-hb;
  double lowproof=(1.0-(double)hh/T)*(nhb-1.0/m)*(double)L/m;
  double upproof=0.005001+61.0/(17*4000.0);
  printf("  T=%lld L=%lld h=%lld lower_proof=%.6f (claimed>0.0059) upper_proof=%.6f\n",T,L,hh,lowproof,upproof);
  ll off=ad*L+2; ll len=b+2*off+2;
  double *A=malloc(8*len); if(!A){printf("OOM2\n");return 1;}
  int NB=16384; double *H=malloc(8*NB);
  ll zs[2]={T+2,-T-1};
  for(int zi=0;zi<2;zi++){
    ll z=zs[zi]; memset(A,0,8*len); memset(H,0,8*NB);
    double Xm2=(double)(X%M2)/(double)M2; /* X/m^2 mod 1 */
    for(ll n=-T+1;n<=T-1;n++){
      ll k=z+n; i128 th=theta(m,X1,X2,X3,k); i128 bt=th*b; ll c=(ll)(bt/M3); double phi=(double)(bt%M3)/(double)M3;
      double w=(double)(T-(n<0?-n:n)); double wk=w*(1.0-2.0*fabs(phi-0.5));
      ll base=c+off; A[base-ad*L]+=wk/L; A[base]-=2*wk/L; A[base+ad*L]+=wk/L;
      /* projected point u_n = Xk/m + X/m^2 + 1/2 + 1/(2b) mod 1 */
      ll km=(ll)fmod128((i128)k,m); double u=(double)(((i128)X1*km)%m)/m + Xm2 + 0.5 + 0.5/b; u-=floor(u);
      int bi=(int)(u*NB); if(bi>=NB) bi=NB-1; H[bi]+=w;
    }
    /* stride prefix sums: value(Y) = sum_{j<n} P1 */
    double *a1=calloc(ad,8),*a2=calloc(ad,8);
    for(ll Y=0;Y<len;Y++){ int r=Y%ad; double v=a2[r]; a1[r]+=A[Y]; a2[r]+=a1[r]; A[Y]=v; }
    free(a1); free(a2);
    /* fold modulo b into A[off .. off+b-1] */
    for(ll Y=0;Y<off;Y++) A[Y+b]+=A[Y];
    for(ll Y=off+b;Y<len;Y++) A[Y-b]+=A[Y];
    double T2=(double)T*T; double mn=1e9,mx=-1,sm=0; ll ymn=0,ymx=0;
    for(ll Y=0;Y<b;Y++){ double v=A[Y+off]/T2; sm+=v; if(v<mn){mn=v;ymn=Y;} if(v>mx){mx=v;ymx=Y;} }
    /* S0(Y) = (1/m) sum_bins H/T^2 * g(center + Y/b), g(c)=sum_a B_L(a) tent(c + d a/b) (stride s) */
    ll s=L/4000; if(s<1) s=1;
    ll Ys[4]={ymn,ymx,0,b/2}; double S0[4], gm[4];
    for(int q=0;q<4;q++){
      double tot=0, minf=1e9;
      for(int bi=0;bi<NB;bi++){ if(H[bi]==0) continue; double c=(bi+0.5)/NB + (double)Ys[q]/b; double gg=0;
        for(ll a=-(L-1)/s*s; a<L; a+=s){ double uu=c+(double)(d*a)/b; uu-=floor(uu); double dist=uu<0.5?uu:1-uu;
          double f=1.0-2.0*(double)b/m*dist; if(f>0) gg+=s*(1.0-fabs((double)a)/L)*f; }
        tot+=H[bi]/T2*gg; }
      S0[q]=tot/m; gm[q]=minf; }
    printf("  z=%lld A: min=%.6f (Y=%lld) max=%.6f (Y=%lld) mean=%.6f | S0(Ymin)=%.6f rest(Ymin)=%+.6f | S0(Ymax)=%.6f rest(Ymax)=%+.6f | S0(0)=%.6f rest(0)=%+.6f S0(b/2)=%.6f rest(b/2)=%+.6f\n",
      z,mn,ymn,mx,ymx,sm/b,S0[0],mn-S0[0],S0[1],mx-S0[1],S0[2],A[off]/T2-S0[2],S0[3],A[off+b/2]/T2-S0[3]);
    fflush(stdout);
  }
  return 0;
}
