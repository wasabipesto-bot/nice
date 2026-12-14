/* referee B, experiment 2: Lemma 9 ("Lemma V") and Lemma 8 of XII-10 on real digits.
   input lines "M x tag" (3 !| x, M prime, m = 9M >= 1.6e7).  For each digit, three progressions with step s = x^2 mod m
   (the low-end a_i, the high-end a_i with z2 = 0, the b_j = [j s]_m) and a random start, each with both Hann windows
   (on [theta, m) and on [0, theta), theta = (m+1)/2), and every j in {0} u {1..17, 9 !| j}:
     S_j = sum_{i<T} phi(a_i) e(-j M a_i / b),  dev_j = |S_j - [j=0] T ell/(2m)| / (T ell/(2m)).
   Bounds: (1) err_j of Lemma 9 with the EXACT c(zeta) of Lemma 8(a) for |r| <= 12, the digit's own |nu_M(r)|, and the
   tail tau_j(12) of Lemma 8(c);  (2) the uniform bound errbar_j of section 7 (h-values + 2e-5, mu0, t0, N_r) when the
   digit satisfies the profile |nu_M(r)| >= N_r.  Also the second moment sum phi^2 against err^(2) (exact c2 is not
   coded: the uniform bound only).  Output: one line per (digit, progression, window) with the largest ratios.  */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
typedef long long ll; typedef __int128 i128; typedef long double ld;
static const int NPROF[13]={0,1043,810,735,544,311,147,129,88,79,61,55,46};
static ld PI;
static ld hann_h(ld w){ w=fabsl(w); if (fabsl(w-1)<1e-12) return 0.5L; if (w<1e-15) return 1; return fabsl(sinl(PI*w)/(PI*w)/(1-w*w)); }
static ld hann2_h(ld w){ /* |sinc(w)/((1-w^2)(1-w^2/4))| via the three-term form */
  #define SNC(u) (fabsl(u)<1e-15?1.0L:sinl(PI*(u))/(PI*(u)))
  return fabsl(0.375L*SNC(w)+0.25L*(SNC(w-1)+SNC(w+1))+0.0625L*(SNC(w-2)+SNC(w+2)))/0.375L; }
/* exact c(zeta) at zeta = r - jM/b, window length ell (Lemma 8(a)), via integers */
static ld c_exact(ll r, ll j, ll M, ll m, ll b, ll ell){
  i128 Z = (i128)r*b - (i128)j*M;           /* zeta = Z / b ; z = Z/(b m) ; delta = 1/ell */
  if (Z==0) return 1.0L;
  i128 bm = (i128)b*m;
  i128 A = (Z*ell) % (2*bm); ld sl = sinl(PI*(ld)A/(ld)bm);            /* sin(pi ell z) */
  ld z = (ld)Z/(ld)bm;
  i128 Nm = Z*ell - bm, Np = Z*ell + bm;                                  /* (z -+ delta) = N/(b m ell) */
  ld bml = (ld)bm*(ld)ell;
  ld den = (ld)ell*fabsl(sinl(PI*z))*fabsl(sinl(PI*(ld)Nm/bml)*sinl(PI*(ld)Np/bml));
  ld sd = sinl(PI/(ld)ell);
  if (den==0) return 1e9;
  return fabsl(sl)*sd*sd*fabsl(cosl(PI*z))/den;
}
static ld env(ld u){ return 8.005L/(PI*u*(u*u-4.000001L)); }
static ld tailj[18], tail2;
static ll cres(ll a, ll n){ a%=n; if(a<0)a+=n; if (a>n/2) a-=n; return a; }
int main(void){
  PI = acosl(-1.0L);
  for (int j=0;j<18;j++){ ld t=0; for (ll r=13;r<=100000;r++) t+=env(r-j/9.0L)+env(r+j/9.0L-1e-6L); tailj[j]=t+8.006L/(PI*(100000-3.0L)*(100000-3.0L))+1e-8L; }
  { ld t=0; for (ll r=13;r<=100000;r++) t+=2*128.01L/(PI*powl(r-4.000001L,5)); tail2=t+1e-8L; }
  ll M,x; char tag[64]; unsigned long long rng=88172645463325252ull;
  ld gmax_exact=0, gmax_uni=0, gmax2=0; ll nlines=0, npairs=0, nuni=0;
  while (scanf("%lld %lld %63s",&M,&x,tag)==3){
    ll m=9*M, b=m+1, E=(177*m+1999)/2000, T=(E-5)/2, theta=(m+1)/2;
    i128 xx=(i128)x*x; ll s=(ll)(xx%m), q2=(ll)(xx/m);
    ll nu[13]; int prof_ok=1; for(int r=1;r<=12;r++){ nu[r]=llabs(cres((ll)(((i128)r*s)%M),M)); if (nu[r]<NPROF[r]) prof_ok=0; }
    ld m0=9.0L*1777778, t0=(0.0885L*m0-6)/2, mu0=1/(0.0885L-6/m0);
    ll starts[4]; const char *pn[4]={"low","high","b","rand"};
    starts[0]=(ll)((((i128)(T+1)*s - q2 - 1)%m+m)%m);
    starts[1]=(ll)((((i128)T*s + q2)%m+m)%m);
    starts[2]=0;
    rng^=rng<<13; rng^=rng>>7; rng^=rng<<17; starts[3]=(ll)(rng%m);
    for (int pq=0;pq<4;pq++) for (int win=0;win<2;win++){
      ll th0 = win==0?theta:0, ell = win==0?(m-theta):theta;
      ld Sre[18]={0}, Sim[18]={0}, S2=0;
      ll a=starts[pq];
      for (ll i=0;i<T;i++){
        ll d=a-th0;
        if (d>=0 && d<ell){
          ld ph = 0.5L*(1-cosl(2*PI*(ld)d/(ld)ell));
          if (ph>0){
            S2+=ph*ph;
            ll u=(ll)(((i128)M*a)%b);
            ld ang=-2*PI*(ld)u/(ld)b; ld cr=cosl(ang), ci=sinl(ang);
            ld er=1, ei=0;
            Sre[0]+=ph;
            for (int j=1;j<18;j++){ ld nr=er*cr-ei*ci, ni=er*ci+ei*cr; er=nr; ei=ni; Sre[j]+=ph*er; Sim[j]+=ph*ei; }
          }
        }
        a+=s; if (a>=m) a-=m;
      }
      ld main_ = (ld)T*(ld)ell/(2.0L*m);
      ld worst_e=0, worst_u=0; int wj_e=-1, wj_u=-1;
      for (int j=0;j<18;j++){
        if (j==9) continue;
        ld dev = (j==0? fabsl(Sre[0]-main_) : sqrtl(Sre[j]*Sre[j]+Sim[j]*Sim[j]))/main_;
        /* (1) exact c, own profile */
        ld err=0;
        if (j) err += c_exact(0,j,M,m,b,ell)/((ld)T*sinl(PI/9));
        for (int r=1;r<=12;r++){ ld f = (ld)m/(2.0L*T*nu[r]); if (f>1) f=1; err += (c_exact(r,j,M,m,b,ell)+c_exact(-r,j,M,m,b,ell))*f; }
        err += tailj[j];
        ld ratio = dev/err; if (ratio>worst_e){worst_e=ratio; wj_e=j;}
        npairs++;
        /* (2) uniform bound with N_r (only for digits with the profile) */
        if (prof_ok){
          ld eu=0;
          if (j) eu += (hann_h(j/18.0L)+2e-5L)/(t0*sinl(PI/9));
          for (int r=1;r<=12;r++){ ld f=mu0/NPROF[r]; if (f>1) f=1; eu += (hann_h((r-j/9.0L)/2)+2e-5L + hann_h((-r-j/9.0L)/2)+2e-5L)*f; }
          eu += tailj[j];
          ld ru = dev/eu; if (ru>worst_u){worst_u=ru; wj_u=j;}
          nuni++;
        }
      }
      /* second moment, uniform bound (profile digits only) */
      ld dev2 = fabsl(S2 - 3.0L*T*ell/(8.0L*m))/(3.0L*T*ell/(8.0L*m)), r2=-1;
      if (prof_ok){ ld e2=tail2; for(int r=1;r<=12;r++){ ld f=mu0/NPROF[r]; if(f>1)f=1; e2+=2*(hann2_h(r/2.0L)+2e-5L)*f; } r2=dev2/e2; if (r2>gmax2) gmax2=r2; }
      if (worst_e>gmax_exact) gmax_exact=worst_e; if (worst_u>gmax_uni) gmax_uni=worst_u;
      printf("%lld %lld %s %s win=%c prof=%d exact_max=%.4Lf(j=%d) uniform_max=%.4Lf(j=%d) mom2=%.4Lf nu1..3=%lld,%lld,%lld\n",
             M,x,tag,pn[pq],win?'b':'a',prof_ok,worst_e,wj_e,worst_u,wj_u,r2,nu[1],nu[2],nu[3]);
      nlines++;
    }
    fflush(stdout);
  }
  printf("SUMMARY lines %lld (digit,progression,window); (digit,progression,window,j) pairs %lld (uniform-bound pairs %lld); "
         "largest dev/err exact %.4Lf, uniform %.4Lf; second moment %.4Lf\n", nlines, npairs, nuni, gmax_exact, gmax_uni, gmax2);
  return 0;
}
