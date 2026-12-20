/* PR 128 referee B: the ends J, K (re-implemented from jEnd/kEnd of F12S/Probe.lean) and the windows of
   Windows.lean/Arc.lean, tested on exact digits.  For every base b = m+1 in [blo, bhi] and every digit 1 <= x < m:
   (1) true digits: low b-adic digits y_k of x^2/m^2 and w_k of -x^3/m^3 (k < V = L-1, by the b-adic recursion),
       high digits s2_j, s3_j of (x/m)^2, (x/m)^3 (long division); J, K as jEnd, kEnd (K >= 7).
   (2) labels: lab(k) = floor(b*((x^3 poly(k)) mod m^3)/m^3) [= digit(m, phase/m)], against s3_{k+1} (k >= 0) and
       w_{-k-1} (k < 0)  [cube_eq + fracDig_eq_lab + dig_low_eq_lab];
       sq(eps,a) = floor(b*((x^2(eps+m a)) mod m^2)/m^2) against s2_{a+1} (a >= 0) [square_high] and
       y_{a-1} (2 <= a-1 < V) [square_low]; at kappa = 0, 1 the mismatches are counted (with b | x^2 or not);
       the XII5 Lemma 1(a) formula (N_k + [N_k >= s], the b | x^2 exception at k = 1) against y_k, k >= 1.
   (3) Window at E = K (if K >= 8; eps=1, A=1, cubes [2,E-5]) and at E = J (eps=-1, A=3, cubes [-E,-1]):
       disjointness of formula labels and injectivity of the square labels on [A, A+E-5]; Window.period E-4 <= M;
       long: m > 440 and an end >= bar => g <= 10 (also counted for m <= 440).
   (4) forbidden in situ: for each window (E >= 8) and each cube k of it, every j with |t| < 1 (t = phase(k) -
       eps x^2/m - g j) and Inside (R j mod M strictly inside (A, A+E-5) modulo M): the conclusion
       exists i: |u + t/2 - i| <= |t|/2 + 1/b; and the hypotheses of lemmaA must fail there.
   (5) lemmaA positive, in situ against TRUE digits: for k in [-(V-1)-1, L-2], eps = +-1, j with |t| < 1, every
       address a == R j (mod M) with a true digit (high: 0 <= a, a+1 <= L-1; low: 2 <= a-1 < V): if the lemmaA
       hypotheses hold then the true cube digit equals the true square digit.
   Output per base: m, x, J, K lines only for the bases of ends_small.out (file 'ends_m.txt'), and totals. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef long long ll;
typedef __int128 i128;
static ll md(ll a, ll n){ ll r=a%n; return r<0?r+n:r; }
static ll md128(i128 a, ll n){ i128 r=a%n; if(r<0) r+=n; return (ll)r; }
static ll gcdl(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a; }
static ll inv_mod(ll a, ll n){ if(n==1) return 0; ll t=0,nt=1,r=n,nr=md(a,n);
  while(nr){ ll q=r/nr, tmp=t-q*nt; t=nt; nt=tmp; tmp=r-q*nr; r=nr; nr=tmp; } return md(t,n); }
static ll cdiv(ll p, ll q){ return (p+q-1)/q; }
static ll lead0(ll b, ll p, ll q){ if(q <= b*p) return 0; if(q <= b*b*p) return 1; return 2; }

static ll m_, b_, x_, m2, m3, x2, x3;
static ll lab(ll k){ /* floor(b * ((x^3 * poly(k)) mod m^3) / m^3), poly = m^2 C(k,2) + m k + 1 */
  ll c2 = md128(((i128)k*(k-1))/2, m3);
  ll poly = md128((i128)m2*c2 + (i128)m_*k + 1, m3);
  ll r = md128((i128)x3*poly, m3);
  return (ll)(((i128)b_*r)/m3);
}
static ll sq(ll eps, ll a){ ll r = md128((i128)x2*(eps + (i128)m_*a), m2); return (ll)(((i128)b_*r)/m2); }

int main(int argc, char**argv){
  ll blo=atoll(argv[1]), bhi=atoll(argv[2]);
  FILE* fe = fopen(argv[3], "a");
  ll nb=0, nx=0, nlab=0, labfail=0, nsqh=0, sqhfail=0, nsql=0, sqlfail=0, low01_mis[2]={0,0}, low01_mis_bx[2]={0,0}, low01_n[2]={0,0};
  ll x51n=0, x51fail=0, x51fail_k1=0;
  ll winH=0, winL=0, winfail=0, perfail=0, longn=0, longfail=0, longsmall_g11=0;
  ll fbn=0, fbfail=0, fbhyp=0, posn=0, posfail=0, posbx=0, maxJ=0, maxK=0;
  ll lowBX=0, pos_tu=0, pos_tu_fail=0, pos_bx_hyp=0;
  for(ll b=blo;b<=bhi;b++){
    ll m=b-1; if(m<2) continue; nb++;
    m_=m; b_=b; m2=m*m; m3=m*m*m;
    ll L=cdiv(b,5), V=L-1, bar=cdiv(m,10);
    ll *y=malloc(sizeof(ll)*(V+2)), *w=malloc(sizeof(ll)*(V+2)), *s2=malloc(sizeof(ll)*(L+3)), *s3=malloc(sizeof(ll)*(L+3));
    char *mk=calloc(b+1,1), *mk2=calloc(b+1,1);
    ll inv2 = inv_mod(m2%b, b), inv3 = inv_mod(m3%b, b); /* m == -1 mod b, so both are units */
    for(ll x=1;x<m;x++){
      nx++; x_=x; x2=x*x; x3=x*x*x;
      /* low digits: p/q b-adically, p = d q + b p' */
      { ll p=x2; for(ll k=0;k<V;k++){ ll d=md128((i128)md(p,b)*inv2,b); y[k]=d; p=(ll)(((i128)p-(i128)d*m2)/b); } }
      { ll p=-x3; for(ll k=0;k<V;k++){ ll d=md128((i128)md(p,b)*inv3,b); w[k]=d; p=(ll)(((i128)p-(i128)d*m3)/b); } }
      /* high digits j = 1..L+1 */
      { ll r=x2; for(ll j=1;j<=L+1;j++){ i128 t=(i128)r*b; s2[j]=(ll)(t/m2); r=(ll)(t%m2); } }
      { ll r=x3; for(ll j=1;j<=L+1;j++){ i128 t=(i128)r*b; s3[j]=(ll)(t/m3); r=(ll)(t%m3); } }
      /* J: largest v <= V with y_0..y_{v-1}, w_0..w_{v-1} all distinct */
      ll J=0; memset(mk,0,b+1);
      for(ll v=0; v<V; v++){ if(y[v]==w[v]||mk[y[v]]||mk[w[v]]) break; mk[y[v]]=1; mk[w[v]]=1; J=v+1; }
      /* K: largest u <= L-1 with squares j in [l2+1,u-3], cubes j in [l3+1,u-4] distinct; max with 7 */
      ll l2=lead0(b,x2,m2), l3=lead0(b,x3,m3);
      ll Kc=0;
      { memset(mk,0,b+1);
        for(ll u=1; u<=L-1; u++){
          int ok=1;
          ll js=u-3, jc=u-4; /* the new elements when going from u-1 to u */
          if(js>=l2+1){ if(mk[s2[js]]) ok=0; else mk[s2[js]]=1; }
          if(ok && jc>=l3+1){ if(mk[s3[jc]]) ok=0; else mk[s3[jc]]=1; }
          if(!ok) break; Kc=u; }
      }
      ll K = Kc>7?Kc:7;
      if(J>maxJ) maxJ=J; if(K>maxK) maxK=K;
      if(fe && (m==30||m==49||m==96||m==127||m==200||m==342)) fprintf(fe,"%lld %lld %lld %lld \n",m,x,J,K);
      ll g=gcdl(m,x2), M=m/g, R=(M==1)?0:inv_mod((x2/g)%M,M);
      int bx = (x2%b)==0; if(bx) lowBX++;
      /* (2) labels */
      for(ll k=0;k+1<=L+1;k++){ nlab++; if(lab(k)!=s3[k+1]){ labfail++; if(labfail<10) printf("LAB FAIL hi m=%lld x=%lld k=%lld\n",m,x,k);} }
      for(ll kap=0;kap<V;kap++){ nlab++; if(lab(-kap-1)!=w[kap]){ labfail++; if(labfail<10) printf("LAB FAIL lo m=%lld x=%lld kap=%lld\n",m,x,kap);} }
      for(ll a=0;a+1<=L+1;a++){ nsqh++; if(sq(1,a)!=s2[a+1]){ sqhfail++; if(sqhfail<10) printf("SQH FAIL m=%lld x=%lld a=%lld\n",m,x,a);} }
      for(ll kap=0;kap<V;kap++){
        ll f=sq(-1,kap+1);
        if(kap>=2){ nsql++; if(f!=y[kap]){ sqlfail++; if(sqlfail<10) printf("SQL FAIL m=%lld x=%lld kap=%lld\n",m,x,kap);} }
        else { low01_n[kap]++; if(f!=y[kap]){ low01_mis[kap]++; if(bx) low01_mis_bx[kap]++; } }
      }
      /* XII5 Lemma 1(a) */
      { ll q2=x2/m, s=x2%m;
        for(ll k=1;k<V;k++){ ll N=md((k+1)*s-q2-1,m); ll yy=N+(N>=s);
          if(k==1 && bx) yy=(yy+1)%b;
          x51n++; if(yy!=y[k]){ x51fail++; if(k==1) x51fail_k1++; } } }
      /* (3) windows */
      for(int br=0;br<2;br++){
        ll E, eps, A, lo, hi;
        if(br==0){ if(Kc<8) continue; E=K; eps=1; A=1; lo=2; hi=E-5; winH++; }
        else { E=J; eps=-1; A=3; lo=-E; hi=-1; winL++; }
        memset(mk,0,b+1); memset(mk2,0,b+1);
        int bad=0;
        for(ll a=A;a<=A+E-5;a++){ ll s=sq(eps,a); if(mk[s]) { bad=1; if(winfail<10) printf("INJ FAIL m=%lld x=%lld br=%d E=%lld a=%lld\n",m,x,br,E,a);} mk[s]=1; }
        for(ll k=lo;k<=hi;k++){ ll c=lab(k); if(mk[c]){ bad=1; if(winfail<10) printf("DISJ FAIL m=%lld x=%lld br=%d E=%lld k=%lld\n",m,x,br,E,k);} }
        if(bad) winfail++;
        if(E>=4 && E-4>M){ perfail++; printf("PERIOD FAIL m=%lld x=%lld E=%lld M=%lld\n",m,x,E,M); }
        /* (4) forbidden */
        if(E>=8) for(ll k=lo;k<=hi;k++){
          ll c2 = md128(((i128)k*(k-1))/2, m3);
          ll poly = md128((i128)m2*c2 + (i128)m*k + 1, m3);
          ll X = md128((i128)x3*poly, m3);                 /* (F/m mod 1)*m^3, F = phase(k) */
          ll G = md128((i128)X - (i128)eps*x2*m, m3);     /* (F - eps x^2/m)*m^2 mod m^3 (= g m^2 M) */
          ll U = md128((i128)X + (i128)eps*x2*m2, m3);    /* u*m^3 */
          ll Phi = G % (g*m2);
          for(int c=0;c<2;c++){
            ll T = c==0 ? Phi : Phi - g*m2;                /* t*m^2 */
            if(!(T < m2 && T > -m2)) continue;
            ll jM = md((G - T)/(g*m2), M);                  /* j mod M */
            ll rj = md(R*jM - A - 1, M);
            if(!(rj <= E-7)) continue;                      /* Inside: R j - n M in [A+1, A+E-6] */
            fbn++;
            /* conclusion: exists i: |2 U b + 2? ...| scaled by 2 m^3 b */
            i128 v = (i128)2*U*b + (i128)T*m*b;             /* 2 m^3 b (u + t/2) */
            i128 W2 = (i128)2*m3*b;
            i128 rhs = (i128)(T<0?-T:T)*m*b + (i128)2*m3;
            i128 n0 = v / W2; int ok=0;
            for(i128 n=n0-1;n<=n0+2;n++){ i128 d=v-n*W2; if(d<0)d=-d; if(d<=rhs) ok=1; }
            if(!ok){ fbfail++; if(fbfail<10) printf("FORBIDDEN FAIL m=%lld x=%lld k=%lld\n",m,x,k); }
            /* lemmaA hypotheses must fail here: -u <= t < 1-u, 1/b <= u < 1-1/b */
            i128 Tm = (i128)T*m;
            if(-(i128)U <= Tm && Tm < (i128)m3 - U && (i128)U*b >= m3 && (i128)U*b < (i128)m3*b - m3){ fbhyp++; printf("HYP HOLDS IN WINDOW m=%lld x=%lld k=%lld\n",m,x,k); }
          }
        }
        if(br==0 || br==1){ if(E>=bar){ longn++; if(m>440 && g>10){ longfail++; printf("LONG g FAIL m=%lld x=%lld g=%lld\n",m,x,g);} if(m<=440 && g>10) longsmall_g11++; } }
      }
      /* (5) lemmaA positive against true digits */
      for(ll k=-V; k<=L-2; k++){
        ll ctrue = k>=0 ? s3[k+1] : w[-k-1];
        ll c2 = md128(((i128)k*(k-1))/2, m3);
        ll poly = md128((i128)m2*c2 + (i128)m*k + 1, m3);
        ll X = md128((i128)x3*poly, m3);
        for(ll eps=-1; eps<=1; eps+=2){
          ll G = md128((i128)X - (i128)eps*x2*m, m3);
          ll U = md128((i128)X + (i128)eps*x2*m2, m3);
          ll Phi = G % (g*m2);
          for(int c=0;c<2;c++){
            ll T = c==0 ? Phi : Phi - g*m2;
            if(!(T < m2 && T > -m2)) continue;
            i128 Tm=(i128)T*m;
            int h = (-(i128)U <= Tm && Tm < (i128)m3 - U && (i128)U*b >= m3 && (i128)U*b < (i128)m3*b - m3);
            if(!h) continue;
            if(Tm == -(i128)U) pos_tu++;
            if(bx) pos_bx_hyp++;
            ll jM = md((G - T)/(g*m2), M);
            ll r = md(R*jM, M);
            if(eps==1){ for(ll a=r; a+1<=L-1; a+=M){ posn++; if(bx) posbx++; if(s2[a+1]!=ctrue){ posfail++; if(posfail<10) printf("POS FAIL hi m=%lld x=%lld k=%lld a=%lld\n",m,x,k,a);} } }
            else { ll a0 = r; while(a0-1<2) a0+=M; for(ll a=a0; a-1<V; a+=M){ posn++; if(bx) posbx++; if(y[a-1]!=ctrue){ posfail++; if(posfail<10) printf("POS FAIL lo m=%lld x=%lld k=%lld a=%lld\n",m,x,k,a);} } }
          }
        }
      }
    }
    free(y); free(w); free(s2); free(s3); free(mk); free(mk2);
  }
  if(fe) fclose(fe);
  printf("b=[%lld,%lld]: bases %lld, digits %lld, maxJ %lld maxK %lld\n", blo,bhi,nb,nx,maxJ,maxK);
  printf("labels: cube %lld fails %lld; high square %lld fails %lld; low square (kappa>=2) %lld fails %lld; b|x^2 digits %lld\n",nlab,labfail,nsqh,sqhfail,nsql,sqlfail,lowBX);
  printf("low square formula at kappa=0: %lld digits, %lld differ (%lld with b|x^2); kappa=1: %lld, %lld differ (%lld with b|x^2)\n",low01_n[0],low01_mis[0],low01_mis_bx[0],low01_n[1],low01_mis[1],low01_mis_bx[1]);
  printf("XII5 Lemma 1(a) formula k>=1: %lld digits, %lld differ (%lld at k=1)\n",x51n,x51fail,x51fail_k1);
  printf("windows: high %lld, low %lld, failing %lld; period fails %lld; long ends %lld, g>10 at m>440: %lld (g>10 at m<=440: %lld)\n",winH,winL,winfail,perfail,longn,longfail,longsmall_g11);
  printf("forbidden: %lld nontrivial (k,j) with |t|<1 inside the arc, conclusion fails %lld, lemmaA hyp holds %lld\n",fbn,fbfail,fbhyp);
  printf("lemmaA positive vs true digits: %lld instances (b|x^2: %lld), fails %lld\n",posn,posbx,posfail);
  printf("in situ: lemmaA hypotheses with t = -u exactly: %lld (k,eps) instances; with b | x^2: %lld\n",pos_tu,pos_bx_hyp);
  return 0;
}
