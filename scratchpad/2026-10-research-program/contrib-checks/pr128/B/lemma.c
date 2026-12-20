/* PR 128 referee B: exact test of `lemmaA` and `corollaryA` (Address.lean) as stated.
   Everything is scaled to integers.  With b = m+1, K >= 1 a refinement factor, t = i/(K m b):
     W   = K m^2 b                       (common denominator of F/m, u, t/m)
     F/m = (i + K(eps x^2 b + g j m b)) / W
     z   = {F/m},  u = {z + eps x^2/m}  (u*W = (Z + K eps x^2 m b) mod W)
   hypotheses: -u <= t < 1-u  <=>  -U <= i m < W - U ;  1/b <= u < 1-1/b  <=>  K m^2 <= U < W - K m^2
   lemmaA conclusion: floor(b Z / W) == floor(b * ((x^2 (eps + m a)) mod m^2) / m^2)
   corollaryA: digits differ => exists integer n: |2U + T - 2nW| <= |T| + 2 K m^2  (T = i m).
   The condition m | a x^2 - g j is met by every a == R j (mod M); we test a = r, r+M, r-M, r-7M.
   Usage: lemma mlo mhi K xextra jmode   (jmode 0: all j in [-2, M+1]; >0: that many random j) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef long long ll;
typedef __int128 i128;
static ll md(ll a, ll n){ ll r=a%n; return r<0?r+n:r; }
static ll gcdl(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a; }
static ll inv_mod(ll a, ll n){ /* a unit mod n, n>=1 */
  if(n==1) return 0; ll t=0,nt=1,r=n,nr=md(a,n);
  while(nr){ ll q=r/nr, tmp=t-q*nt; t=nt; nt=tmp; tmp=r-q*nr; r=nr; nr=tmp; }
  return md(t,n);
}
static unsigned long long rs=88172645463325252ULL;
static ll rnd(ll n){ rs^=rs<<13; rs^=rs>>7; rs^=rs<<17; return (ll)(rs%(unsigned long long)n); }
int main(int argc, char**argv){
  ll mlo=atoll(argv[1]), mhi=atoll(argv[2]), K=atoll(argv[3]), xextra=atoll(argv[4]), jmode=atoll(argv[5]);
  ll sh[4]={0,0,0,0}, shf[4]={0,0,0,0};
  ll cases=0, hyp=0, fail=0, cor=0, corfail=0, bnd_u_lo=0, bnd_u_hi=0, bnd_t_lo=0, bnd_t_hi=0, hyp_bx=0;
  for(ll m=mlo;m<=mhi;m++){
    ll b=m+1, W=K*m*m*b;
    for(ll x=0;x<m+xextra;x++){
      ll x2=x*x, g=gcdl(m,x2), M=m/g;
      ll R = (M==1)?0:inv_mod((x2/g)%M, M);           /* R (x^2/g) == 1 mod M, so R x^2 == g mod m */
      if(md(R*md(x2,m),m)!=md(g,m)){ printf("R bad m=%lld x=%lld\n",m,x); return 1; }
      int bx = (x2 % b)==0;
      for(ll eps=-2;eps<=2;eps++){
        ll nj = jmode? jmode : M+4;
        for(ll jj=0;jj<nj;jj++){
          ll j = jmode? rnd(3*M+5)-M-2 : jj-2;
          ll r = md(R*j, M);
          ll as[4]={r, r+M, r-M, r-7*M};
          ll sq[4];
          for(int q=0;q<4;q++){
            ll a=as[q];
            /* check m | a x^2 - g j */
            if(md((i128)a*x2 - (i128)g*j, m)!=0 && 0){}
            i128 num = (i128)x2*(eps + (i128)m*a);
            ll S = (ll)(num % (m*m)); if(S<0) S+=m*m;
            sq[q] = (b*S)/(m*m);
            i128 chk = ((i128)a*x2 - (i128)g*j) % m; if(chk!=0){ printf("address bad\n"); return 1; }
          }
          for(ll i=-K*m*b+1; i<K*m*b; i++){
            cases++;
            i128 Fm = (i128)i + (i128)K*((i128)eps*x2*b + (i128)g*j*m*b);
            ll Z = (ll)(Fm % W); if(Z<0) Z+=W;
            i128 Ut = (i128)Z + (i128)K*eps*x2*m*b;
            ll U = (ll)(Ut % W); if(U<0) U+=W;
            ll T = i*m;
            int h = (-U <= T) && (T < W-U) && (K*m*m <= U) && (U < W-K*m*m);
            ll dF = (ll)(((i128)b*Z)/W);
            if(h){ hyp++; if(bx) hyp_bx++;
              if(U==K*m*m) bnd_u_lo++;
              if(U==W-K*m*m-1) bnd_u_hi++;
              if(T==-U) bnd_t_lo++;
              if(T>W-U-m) bnd_t_hi++;
            }
            { int tl=(-U<=T), th=(T<W-U), ul=(K*m*m<=U), uh=(U<W-K*m*m);
              int v[4]={ (U==W-K*m*m)&&tl&&th&&ul, (T==W-U)&&tl&&ul&&uh, (U<K*m*m)&&(U>=K*m*m-m)&&tl&&th&&uh, (T==-U-m)&&th&&ul&&uh };
              for(int e=0;e<4;e++) if(v[e]){ sh[e]++; if(dF!=sq[0]) shf[e]++; } }
            for(int q=0;q<4;q++){
              if(h && dF!=sq[q]){ fail++; if(fail<20) printf("LEMMA_A FAIL m=%lld x=%lld eps=%lld j=%lld a=%lld i=%lld K=%lld dF=%lld sq=%lld\n",m,x,eps,j,as[q],i,K,dF,sq[q]); }
              if(dF!=sq[q]){ cor++;
                ll v = 2*U + T; /* compare with multiples of 2W */
                ll n0 = v>=0 ? v/(2*W) : -((-v+2*W-1)/(2*W));
                ll best=-1;
                for(ll n=n0-1;n<=n0+2;n++){ ll d=v-2*n*W; if(d<0)d=-d; if(best<0||d<best)best=d; }
                ll rhs = (T<0?-T:T) + 2*K*m*m;
                if(best>rhs){ corfail++; if(corfail<20) printf("COR_A FAIL m=%lld x=%lld eps=%lld j=%lld a=%lld i=%lld\n",m,x,eps,j,as[q],i); }
              }
            }
          }
        }
      }
    }
  }
  printf("m=[%lld,%lld] K=%lld xextra=%lld jmode=%lld: cases %lld, lemmaA hyp %lld (b|x^2: %lld), fails %lld; "
         "boundary hits u=1/b %lld, u=1-1/b-1/W %lld, t=-u %lld, t=1-u-1/W %lld; corollaryA premises %lld, fails %lld\n",
         mlo,mhi,K,xextra,jmode,cases,hyp,hyp_bx,fail,bnd_u_lo,bnd_u_hi,bnd_t_lo,bnd_t_hi,cor,corfail);
  printf("sharpness (one hypothesis just violated, others hold): u=1-1/b %lld cases %lld digit differs; t=1-u %lld/%lld; u just below 1/b %lld/%lld; t just below -u %lld/%lld\n",sh[0],shf[0],sh[1],shf[1],sh[2],shf[2],sh[3],shf[3]);
  return 0;
}
