/* aud.c -- independent audit program for the size bound (M) at e = 0.
   Written from the definitions only (W3/C4-Q.md s1, W3/C4-M.md s1), no code of the line reused.

   e = 0: B = b^s, U = B, N = B^2. Prefixes x in [B/b, B), suffixes y in [0, B), n = xB + y,
   window w(x, y) = floor(n^3 / B^2) mod B.  (W*) rectangle X x Y: for each y in Y, w(., y) constant on X.

   modes:
     rect  b s          every closed (W*) rectangle with |X| >= 3 (ppc depth-first enumeration over
                        items (y, window value)); max (|X||Y| - 2|Y|)/B and |X||Y|/B; check < 2|Y| + 93.4 B
     brute b s          tiny B only: every subset Y, largest class; the same two maxima (guards rect)
     tri   b s          every triple of valid prefixes: Y(triple) by direct windows; LY0, Lemma K (z, nu from
                        the actual lifts), |Y| <= kub(c(x1)), kub <= 46.7 D, Prop R (a) logic
     run   b s Pmax e1  every shape (h, a, b) with P <= Pmax, g >= P, every c: Lemma Z, RN, A, B, C, D, RP, E0
                        (e1 = 1: g = gcd(3 b Q, B), the e = 1 class-shape g; V = g^2/(P B) in both)
     gen   H G          generic: every h <= H, g in [2, G], W in {2g, 2g+1, 3g, 5g, 8g}, V = g^2/W, every c
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128;
typedef long long ll;

static ll gcdll(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a;}
static i128 gcd128(i128 a, i128 b){ if(a<0)a=-a; if(b<0)b=-b; while(b){i128 t=a%b;a=b;b=t;} return a;}
static ll ipow(ll b, int s){ ll r=1; while(s--) r*=b; return r; }
static ll cres(i128 v, i128 m){ i128 r=v%m; if(r<0) r+=m; if(2*r>m) r-=m; return (ll)r; }

static ll B_, BL, nx;       /* B, lowest prefix B/b, number of prefixes */
static int *Wt;             /* window table Wt[(x-BL)*B + y] */
static ll win(ll x, ll y){ i128 n=(i128)x*B_+y; i128 n3=n*n*n; i128 q=n3/((i128)B_*B_); return (ll)(q%B_); }
static ll lift(ll x, ll y){ i128 n=(i128)x*B_+y; i128 B3=(i128)B_*B_*B_; i128 Z=(n*n*n)%B3; i128 d=Z-(i128)y*y*y;
  if(d%B_!=0){fprintf(stderr,"lift not integral\n"); exit(2);} return (ll)(d/B_); }
static void setup(ll b, int s){
  B_=ipow(b,s); BL=B_/b; nx=B_-BL;
  Wt=malloc(sizeof(int)*nx*B_);
  for(ll i=0;i<nx;i++) for(ll y=0;y<B_;y++) Wt[i*B_+y]=(int)win(BL+i,y);
}
#define WW(i,y) Wt[(ll)(i)*B_+(y)]

/* ---------------- rect: closed rectangles ---------------- */
static ll r_best3=-1,r_bx3,r_by3; static ll r_nodes=0, r_best1=-1, r_best2=-1, r_fail=0, r_mut=0, r_bx1,r_by1,r_bx2,r_by2;
static int *cntv, *stampv; static int stampc=0;
static void dfs(int *X, int nXs, char *Yin, int nY, int core){
  r_nodes++;
  ll v1=(ll)nXs*nY, v2=(ll)(nXs-2)*nY;
  if(v1>r_best1){r_best1=v1; r_bx1=nXs; r_by1=nY;}
  if(v2>r_best2){r_best2=v2; r_bx2=nXs; r_by2=nY;}
  if(nY>=2 && v1>r_best3){r_best3=v1; r_bx3=nXs; r_by3=nY;}
  if(!(10*v2 < 934*B_)) r_fail++;          /* the theorem: |X||Y| < 2|Y| + 93.4 B */
  if(!(2*v2 < B_)) r_mut++;                /* mutant: constant 0.5 in place of 93.4 */
  int *grp=malloc(sizeof(int)*nXs); int *off=malloc(sizeof(int)*(nXs+1)); char *Y2=malloc(B_);
  for(ll y=core+1;y<B_;y++){ if(Yin[y]) continue;
    /* collect all groups (window value classes of size >= 3) BEFORE recursing: cntv is global */
    stampc++;
    for(int i=0;i<nXs;i++){ int v=WW(X[i],y); if(stampv[v]!=stampc){stampv[v]=stampc;cntv[v]=0;} cntv[v]++; }
    int ng=0, tot=0;
    for(int i0=0;i0<nXs;i0++){ int v=WW(X[i0],y); if(cntv[v]<3) continue;
      off[ng]=tot; for(int i=i0;i<nXs;i++) if(WW(X[i],y)==v) grp[tot++]=X[i];
      cntv[v]=-1; ng++; }
    off[ng]=tot;
    for(int gi=0;gi<ng;gi++){
      int *buf=grp+off[gi]; int m=off[gi+1]-off[gi];
      /* ppc: no y2 < y outside Yin constant on buf */
      int ok=1;
      for(ll y2=0;y2<y && ok;y2++){ if(Yin[y2]) continue; int w0=WW(buf[0],y2); int c=1;
        for(int i=1;i<m;i++) if(WW(buf[i],y2)!=w0){c=0;break;} if(c) ok=0; }
      if(!ok) continue;
      memcpy(Y2,Yin,B_); Y2[y]=1; int nY2=nY+1;
      for(ll y2=y+1;y2<B_;y2++){ if(Y2[y2]) continue; int w0=WW(buf[0],y2); int c=1;
        for(int i=1;i<m;i++) if(WW(buf[i],y2)!=w0){c=0;break;} if(c){Y2[y2]=1;nY2++;} }
      int *Xc=malloc(sizeof(int)*m); memcpy(Xc,buf,sizeof(int)*m);
      dfs(Xc,m,Y2,nY2,(int)y);
      free(Xc);
    }
  }
  free(grp); free(off); free(Y2);
}
static void mode_rect(ll b,int s){
  setup(b,s);
  cntv=calloc(B_,sizeof(int)); stampv=calloc(B_,sizeof(int));
  int *X=malloc(sizeof(int)*nx); for(ll i=0;i<nx;i++) X[i]=(int)i;
  char *Y=calloc(B_,1); int nY=0;
  for(ll y=0;y<B_;y++){ int w0=WW(0,y),c=1; for(ll i=1;i<nx;i++) if(WW(i,y)!=w0){c=0;break;} if(c){Y[y]=1;nY++;} }
  if(nx>=3) dfs(X,(int)nx,Y,nY,-1);
  printf("rect b=%lld s=%d B=%lld nodes=%lld max|X||Y|=%lld (%lldx%lld) ratio=%.4f max(|X|-2)|Y|=%lld (%lldx%lld) ratio=%.4f | |Y|>=2: max|X||Y|=%lld (%lldx%lld) ratio=%.4f | fails=%lld mutant0.5_fails=%lld\n",
    b,s,B_,r_nodes,r_best1,r_bx1,r_by1,(double)r_best1/B_,r_best2,r_bx2,r_by2,(double)r_best2/B_,r_best3,r_bx3,r_by3,(double)r_best3/B_,r_fail,r_mut);
}
static void mode_brute(ll b,int s){
  setup(b,s);
  if(B_>16){printf("brute: B too large\n");return;}
  ll best1=-1,best2=-1; int rep[64];
  for(ll mask=1;mask<(1LL<<B_);mask++){
    int cl[64]; int ncl=0; int sz[64];
    for(ll i=0;i<nx;i++){ int found=-1;
      for(int c=0;c<ncl;c++){ int r=rep[c],eq=1; for(ll y=0;y<B_;y++) if((mask>>y)&1) if(WW(i,y)!=WW(r,y)){eq=0;break;} if(eq){found=c;break;} }
      if(found<0){rep[ncl]=(int)i; sz[ncl]=1; ncl++;} else sz[found]++; cl[i]=found; }
    int m=0; for(int c=0;c<ncl;c++) if(sz[c]>m) m=sz[c];
    int k=__builtin_popcountll(mask);
    if(m>=3){ if((ll)m*k>best1) best1=(ll)m*k; if((ll)(m-2)*k>best2) best2=(ll)(m-2)*k; }
  }
  printf("brute b=%lld s=%d B=%lld max|X||Y|(|X|>=3)=%lld max(|X|-2)|Y|=%lld\n",b,s,B_,best1,best2);
}

/* ---------------- kub ---------------- */
static ll kub(ll h, ll g, i128 W, ll c){ /* #{z in [0,g): |cres(3h z(z+cg), g^2)| * W < g^2} */
  i128 g2=(i128)g*g; ll k=0;
  for(ll z=0;z<g;z++){ ll nu=cres((i128)3*h*z*((i128)z+(i128)c*g),g2); i128 a=nu<0?-nu:nu; if(a*W<g2) k++; }
  return k;
}
static void egcd(ll a, ll b, ll *u, ll *v){ /* u a + v b = gcd */
  ll x0=1,y0=0,x1=0,y1=1; while(b){ ll q=a/b,t; t=a-q*b;a=b;b=t; t=x0-q*x1;x0=x1;x1=t; t=y0-q*y1;y0=y1;y1=t; } *u=x0;*v=y0; }

/* ---------------- tri ---------------- */
static void mode_tri(ll b,int s){
  setup(b,s);
  int words=(int)((B_+63)/64);
  uint64_t *row=malloc(sizeof(uint64_t)*words*nx);
  ll nb1old=0, mutLY0=0; ll ex1=-1,ex2=-1,ex3=-1,exm=0,exh=0; ll ntri=0, nY2=0, fLY0=0, fG0=0, fCol=0, fNu=0, fK=0, fE0=0, fR=0, mutK=0, ncarry=0, ngP=0;
  double maxYD=0, maxKD=0; ll maxY=0;
  int *Ys=malloc(sizeof(int)*B_);
  for(ll i=0;i<nx;i++){
    for(ll j=i+1;j<nx;j++){ uint64_t *r=row+j*words; memset(r,0,8*words);
      for(ll y=0;y<B_;y++) if(WW(i,y)==WW(j,y)) r[y>>6]|=1ULL<<(y&63); }
    for(ll j=i+1;j<nx;j++) for(ll k=j+1;k<nx;k++){
      ntri++;
      uint64_t *r1=row+j*words,*r2=row+k*words; int cnt=0;
      for(int t=0;t<words;t++) cnt+=__builtin_popcountll(r1[t]&r2[t]);
      if(cnt<2) continue;
      nY2++;
      int m=0; for(int t=0;t<words;t++){ uint64_t q=r1[t]&r2[t]; while(q){int bb=__builtin_ctzll(q); Ys[m++]=t*64+bb; q&=q-1;} }
      ll x1=BL+i,x2=BL+j,x3=BL+k, d1=x2-x1,d2=x3-x2, h=gcdll(d1,d2), al=d1/h, be=d2/h, P=al+be;
      ll D=h*(al>be?al:be); i128 Q=(i128)h*h*al*be*P; ll g=(ll)gcd128(3*Q,B_);
      if(m>maxY) maxY=m;
      if((double)m/D>maxYD) maxYD=(double)m/D;
      /* LY0 */
      ll om=g*(2*((P-1)/g)+1); if(m>om) fLY0++;
      if(P>=3){ ll om2=g*(2*((P-2)/g)+1); if(m>om2) mutLY0++; }   /* mutant: P - 1 in place of P */
      if(g<P && (i128)(m-1)*(m-1)*(m-1) > (i128)9*h*h*h){ nb1old++; if(ex1<0){ex1=x1;ex2=x2;ex3=x3;exm=m;exh=h;} } /* NB1's original clause for g < P */
      if(m>=6*D){ ll A=gcdll(3*h,g*g); if(!(g>=P && (i128)g*g>(i128)P*B_*A)) fR++; }
      if(g<P){ if(10*(ll)m>467*D) fE0++; continue; }
      ngP++;
      ll G0=B_/g; ll u,v; egcd(al,P,&u,&v); /* u al + v P = 1 */
      i128 K=(i128)u*al*al+(i128)v*P*P; ll c=(ll)((( (i128)2*x1+(i128)h*K)%g+g)%g);
      int carry=0;
      for(int q=0;q<m;q++){ ll y=Ys[q]; if(y%G0){fG0++;continue;} ll z=y/G0;
        ll H1=lift(x1,y),H2=lift(x2,y),H3=lift(x3,y);
        if((i128)(H3-H2)*al!=(i128)(H2-H1)*be){fCol++;continue;}
        if((H2-H1)%al){fCol++;continue;}
        ll Lam=(H2-H1)/al; i128 G02=(i128)G0*G0; if(Lam%G02){fNu++;continue;}
        ll nu=(ll)(Lam/G02); ll nu2=cres((i128)3*h*z*((i128)z+(i128)c*g),(i128)g*g);
        i128 an=nu<0?-nu:nu;
        if(nu!=nu2 || !(an*P*B_<(i128)g*g)) fNu++;
        if(nu) carry=1; }
      if(carry) ncarry++;
      ll kc=kub(h,g,(i128)P*B_,c);
      if(m>kc) fK++;
      if(m>kub(h,g,(i128)2*P*B_,c)) mutK++;   /* mutant: V/2 */
      if((double)kc/D>maxKD) maxKD=(double)kc/D;
      if(10*kc>467*D || 10*(ll)m>467*D) fE0++;
    }
  }
  printf("tri b=%lld s=%d B=%lld triples=%lld with|Y|>=2=%lld gP=%lld carrytriples=%lld maxY=%lld max|Y|/D=%.4f max kub(c(x1))/D=%.4f | fails LY0=%lld PropRa=%lld G0=%lld collinear=%lld nu=%lld |Y|<=kub=%lld E0=%lld | mutant V/2 fails=%lld | mutant LY0(P-1) fails=%lld | NB1-original-clause(g<P) violations=%lld first=(%lld,%lld,%lld) |Y|=%lld h=%lld\n",
    b,s,B_,ntri,nY2,ngP,ncarry,maxY,maxYD,maxKD,fLY0,fR,fG0,fCol,fNu,fK,fE0,mutK,mutLY0,nb1old,ex1,ex2,ex3,exm,exh);
}

/* ---------------- run analysis of one (h, g, W, c) ---------------- */
typedef struct { ll n_cases, fZ, fA, fRN, fB, fC, fCa, fD, fDa, fdelta, fRPpts, fRP, fE0, fbig, fiso, fZ1;
  ll mut1v, mut2v, mutD, mutRP, mutE0; ll maxv, maxruns, maxk; double maxkD, maxptsr, minRPslack; } stats;
static stats S;
#define MAXZ 70000
static ll zs[MAXZ], nus[MAXZ]; static char smallt[MAXZ], cov[MAXZ], mark[MAXZ];
static void analyze(ll h, ll g, i128 W, ll c, ll D){
  i128 g2=(i128)g*g; int k=0;
  for(ll z=0;z<g;z++){ ll nu=cres((i128)3*h*z*((i128)z+(i128)c*g),g2); i128 a=nu<0?-nu:nu; if(a*W<g2){ zs[k]=z; nus[k]=nu; k++; } }
  S.n_cases++;
  if(k>S.maxk) S.maxk=k;
  double r=sqrtl((long double)2*g2/((long double)3*h*W));
  ll nbig=0;
  memset(cov,0,k);
  for(int i=0;i+2<k;i++){
    ll d1=zs[i+1]-zs[i], d2=zs[i+2]-zs[i+1], hp=gcdll(d1,d2);
    i128 Sun=(i128)d2*nus[i]-(i128)(d1+d2)*nus[i+1]+(i128)d1*nus[i+2];
    i128 tgt=(i128)3*h*d1*d2*(d1+d2);
    i128 diff=tgt-Sun;
    if(diff % ((i128)hp*g2) !=0 || diff<0) S.fZ++;
    smallt[i]=(diff==0);
    if(smallt[i]){ cov[i]=cov[i+1]=cov[i+2]=1;
      if(!((i128)3*h*d1*d2*W < 2*g2)) S.fA++; }
    else { nbig++; ll w=d1+d2;
      if(2*w<=g && !((i128)3*h*w*w*w > 2*g2)) S.fZ1++; }
  }
  double cb=cbrt((double)12*h*g);
  if(!((double)nbig < 3+cb+1e-9)) S.fbig++;
  ll iso=0; for(int i=0;i<k;i++) if(!cov[i]) iso++;
  if(iso>nbig+2) S.fiso++;
  /* runs */
  int nr=0; static int rs[MAXZ], re[MAXZ]; static i128 vn[MAXZ], vd[MAXZ], mul[MAXZ], ldv[MAXZ]; static i128 phn[MAXZ], phd[MAXZ];
  for(int i=0;i+2<k;){ if(!smallt[i]){i++;continue;} int j=i; while(j+1+2<k && smallt[j+1]) j++;
    rs[nr]=i; re[nr]=j+2; nr++; i=j+1; }
  if(k<3) nr=0;
  for(int q=0;q<nr;q++){
    int a=rs[q], e=re[q];
    ll dC=0; for(int i=a;i<e;i++) dC=gcdll(dC,zs[i+1]-zs[i]);
    if(!((i128)3*h*dC*dC*W < 2*g2)) S.fA++;
    ll za=zs[a], zb=zs[a+1]; i128 Ld=zb-za;
    i128 Ln=(i128)nus[a+1]-nus[a]-(i128)3*h*(za+zb)*(zb-za);
    i128 MuL=(i128)nus[a]*Ld-(i128)3*h*za*za*Ld-Ln*za;
    for(int i=a;i<=e;i++){ i128 z=zs[i]; if((i128)3*h*z*z*Ld+Ln*z+MuL != (i128)nus[i]*Ld) S.fRN++; }
    /* Lemma C (a) */
    i128 t=(Ln-(i128)3*h*c*g*Ld)*dC; if(t % (Ld*g2) !=0) S.fCa++;
    /* vertex z* = -Ln/(6h Ld) */
    i128 nn=-Ln, dd=(i128)6*h*Ld; i128 gg=gcd128(nn,dd); nn/=gg; dd/=gg; if(dd<0){dd=-dd;nn=-nn;}
    vn[q]=nn; vd[q]=dd; mul[q]=MuL; ldv[q]=Ld;
    /* Lemma B: window and the pair claim */
    i128 lhs=nn*3*h*W*dC;
    if(!(lhs > -g2*dd) || !(lhs < ((i128)g*3*h*W*dC+g2)*dd)) S.fB++;
    for(int i=a;i<=e;i++) for(int j=i+1;j<=e;j++){
      i128 pu=(i128)zs[i]*dd-nn, pw=(i128)zs[j]*dd-nn;
      if((pu>=0)==(pw>=0) || pu==0 || pw==0){
        i128 su=pu<0?-pu:pu, sw=pw<0?-pw:pw;
        if(!((i128)(zs[j]-zs[i])*(su+sw)*3*h*W < 2*g2*dd)) S.fB++; } }
    /* phi = -(2 nn + c g dd) 3h / (dd g^2) */
    i128 pn=-(2*nn+(i128)c*g*dd)*3*h, pd=dd*g2; i128 g3=gcd128(pn,pd); pn/=g3; pd/=g3; if(pd<0){pd=-pd;pn=-pn;}
    phn[q]=pn; phd[q]=pd;
    if(pd > ((i128)1<<40) || !(pd*pd*3*h*W < 2*g2)) S.fdelta++;
  }
  /* distinct vertices */
  int nv=0; static int vid[MAXZ];
  for(int q=0;q<nr;q++){ int f=-1; for(int p=0;p<q;p++) if(vn[p]==vn[q]&&vd[p]==vd[q]){f=vid[p];break;} if(f<0) f=nv++; vid[q]=f; }
  if(nv>3) S.fC++;
  if(nv>1) S.mut1v++;
  if(nv>2) S.mut2v++;
  if(nv>S.maxv) S.maxv=nv;
  if(nr>S.maxruns) S.maxruns=nr;
  ll tot=0; memset(mark,0,k);
  for(int v=0;v<nv;v++){
    static char m2[MAXZ]; memset(m2,0,k); ll cnt=0; int first=-1;
    for(int q=0;q<nr;q++) if(vid[q]==v){
      if(first<0) first=q; else {
        /* Lemma D (a): (mu_q - mu_first) * delta / g^2 integer, delta = phd */
        i128 mo=ldv[q]*ldv[first]*g2;
        i128 num=((mul[q]*ldv[first]-mul[first]*ldv[q])%mo)*phd[q];
        if(phd[q]!=phd[first]) S.fDa++;
        if(num % mo !=0) S.fDa++; }
      for(int i=rs[q];i<=re[q];i++){ if(!m2[i]){m2[i]=1;cnt++;} if(!mark[i]){mark[i]=1;tot++;} } }
    /* cnt <= 6r + 4 */
    if(cnt>4 && !((i128)(cnt-4)*(cnt-4)*h*W <= 24*g2)) S.fD++;
    if(cnt>1 && !((i128)(cnt-1)*(cnt-1)*3*h*W <= 8*g2)) S.mutD++;
    double pr=(double)cnt/(r+1); if(pr>S.maxptsr) S.maxptsr=pr;
  }
  if(tot>12 && !((i128)(tot-12)*(tot-12)*3*h*W <= 648*g2)) S.fRPpts++;
  double bound=17+cb+18*r; double sl=bound-k; if(sl<S.minRPslack) S.minRPslack=sl;
  if((double)k>bound+1e-9) S.fRP++;
  if((double)k>5+cb+1e-9) S.mutRP++;
  if(D>0){ if(10*k>467*D) S.fE0++; if(2*k>D) S.mutE0++; double kd=(double)k/D; if(kd>S.maxkD) S.maxkD=kd; }
}
static void prstats(const char *hdr){
  printf("%s cases=%lld maxk=%lld maxvertices=%lld maxruns=%lld max pts/vertex/(r+1)=%.3f min RP slack=%.3f max kub/D=%.4f | fails Z=%lld A=%lld RN=%lld B=%lld Ca=%lld C(<=3)=%lld delta<r=%lld Da=%lld D(6r+4)=%lld RPpts=%lld RP=%lld E0=%lld big=%lld Z1span=%lld iso=%lld | mutants: >1 vertex=%lld >2 vertices=%lld pts<=2r+1 fails=%lld kub<=5+cbrt fails=%lld kub<=D/2 fails=%lld\n",
    hdr,S.n_cases,S.maxk,S.maxv,S.maxruns,S.maxptsr,S.minRPslack,S.maxkD,S.fZ,S.fA,S.fRN,S.fB,S.fCa,S.fC,S.fdelta,S.fDa,S.fD,S.fRPpts,S.fRP,S.fE0,S.fbig,S.fZ1,S.fiso,
    S.mut1v,S.mut2v,S.mutD,S.mutRP,S.mutE0);
}
static void mode_run(ll b,int s,ll Pmax,int e1){
  ll B=ipow(b,s), BLo=B/b; memset(&S,0,sizeof S); S.minRPslack=1e18; ll nsh=0;
  for(ll P=2;P<=Pmax;P++) for(ll al=1;al<P;al++){ ll be=P-al; if(gcdll(al,be)!=1) continue;
    for(ll h=1; h*P <= B-BLo-1; h++){
      i128 Q=(i128)h*h*al*be*P; ll g=(ll)gcd128((e1?3*(i128)b:3)*Q,B);
      if(g<P) continue;
      if(g>MAXZ){fprintf(stderr,"g too large\n");exit(3);}
      nsh++; ll D=h*(al>be?al:be);
      for(ll c=0;c<g;c++) analyze(h,g,(i128)P*B,c,e1?0:D);
    } }
  char hdr[200]; sprintf(hdr,"run b=%lld s=%d e1=%d Pmax=%lld shapes=%lld",b,s,e1,Pmax,nsh); prstats(hdr);
}
static void mode_gen(ll H, ll G){
  memset(&S,0,sizeof S); S.minRPslack=1e18;
  for(ll h=1;h<=H;h++) for(ll g=2;g<=G;g++){ ll Ws[5]={2*g,2*g+1,3*g,5*g,8*g};
    for(int w=0;w<5;w++) for(ll c=0;c<g;c++) analyze(h,g,Ws[w],c,0); }
  char hdr[200]; sprintf(hdr,"gen H=%lld G=%lld",H,G); prstats(hdr);
}
static void mode_gen2(ll g, ll H1, ll H2){ /* fixed g, h in [H1,H2], W = 2g and 2g+1, every c */
  memset(&S,0,sizeof S); S.minRPslack=1e18;
  for(ll h=H1;h<=H2;h++) for(int w=0;w<2;w++) for(ll c=0;c<g;c++) analyze(h,g,2*g+w,c,0);
  char hdr[200]; sprintf(hdr,"gen2 g=%lld h=%lld..%lld",g,H1,H2); prstats(hdr);
}
int main(int argc,char**argv){
  if(argc<2) return 1;
  if(!strcmp(argv[1],"rect")) mode_rect(atoll(argv[2]),atoi(argv[3]));
  else if(!strcmp(argv[1],"brute")) mode_brute(atoll(argv[2]),atoi(argv[3]));
  else if(!strcmp(argv[1],"tri")) mode_tri(atoll(argv[2]),atoi(argv[3]));
  else if(!strcmp(argv[1],"run")) mode_run(atoll(argv[2]),atoi(argv[3]),atoll(argv[4]),atoi(argv[5]));
  else if(!strcmp(argv[1],"gen")) mode_gen(atoll(argv[2]),atoll(argv[3]));
  else if(!strcmp(argv[1],"gen2")) mode_gen2(atoll(argv[2]),atoll(argv[3]),atoll(argv[4]));
  fflush(stdout); return 0;
}
