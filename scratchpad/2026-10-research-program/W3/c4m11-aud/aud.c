/* Independent audit program for Theorem S2 (W3/C4-M11.md), written from the definitions of
   W3/BRIEF-C4M.md lines 18-20 only (no other code read).
   Setting: prime p, s >= 2, e = 1. B = p^s, U = pB, N = B*U = pB^2. Valid prefixes x in [B, pB),
   columns y in [0, B), n = xB + y, window w(x,y) = floor(n^3 / N) mod B.
   Part A (theorem): for every pair y < y', M2 = max over (v, v') of #{x : w(x,y)=v, w(x,y')=v'}
     = the largest X of a (W*) rectangle with columns {y, y'}; compare with the first form of S2,
     the second form, and 30 B.
   Part B (Step 1, exact integers): for every (x, pair): Z = n^3 mod BN, H_y = (Z - y^3)/B integer,
     D = H_y' - H_y; check D == 3 d x (Bx + sig) (mod N) and
     -N < B*D + (y'^3 - y^3) - (v' - v)N < N   (the open arc of length 2U around (cN-(y'^3-y^3))/B);
     also its mutation with the half-length N - B (expected to fail somewhere) and the closed form
     |.| <= N - 1 (must hold).
   Part C (small sets only): Lemma W2 |S_h|^2 <= 2Nx^2/q'_h + Nx(9+6 ln pB) for every (d, sig, h),
     and Lemma G sum_{h<=H} sqrt gcd(2h,q) <= gamma H for every H < B.
   Usage: aud p s doC
*/
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
typedef __int128 i128;
typedef long long ll;

static ll gcdll(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a; }

int main(int argc, char **argv){
  int p = atoi(argv[1]), s = atoi(argv[2]), doC = argc > 3 ? atoi(argv[3]) : 0;
  ll B = 1; for(int i=0;i<s;i++) B *= p;
  ll U = p*B, N = B*U, BN = B*N;
  ll x0 = B, x1 = p*B, Nx = x1 - x0;
  ll K = B/2;
  double gam = (p==2) ? 1+sqrt(2.0) : 1+1/sqrt((double)p);
  double err = sqrt((double)Nx*(9+6*log((double)p*B)));
  /* windows and lifts */
  int *W = malloc(sizeof(int)*B*Nx);
  ll *H = malloc(sizeof(ll)*B*Nx);
  for(ll y=0;y<B;y++) for(ll x=x0;x<x1;x++){
    i128 n = (i128)x*B + y; i128 n3 = n*n*n;
    W[y*Nx + (x-x0)] = (int)((n3 / N) % B);
    i128 Z = n3 % BN; i128 t = Z - (i128)y*y*y;
    if(t % B != 0){ printf("FAIL lift not integer x=%lld y=%lld\n",x,y); return 1; }
    H[y*Nx + (x-x0)] = (ll)(t / B);
  }
  int *cnt = calloc((size_t)B*B, sizeof(int));
  ll pairs=0, failS2a=0, failS2b=0, fail30=0, failStep1=0, failCong=0, failClosed=0, mutHalf=0;
  double worst=0, worst30=0; ll wy=0, wyp=0, wM=0; ll maxM=0, maxMy=0, maxMyp=0;
  /* per-v statistics of largest M2 */
  ll maxByV[64]={0};
  for(ll y=0;y<B;y++) for(ll yp=y+1; yp<B; yp++){
    pairs++;
    ll d = yp - y, sig = y + yp;
    ll q = (p*B)/gcdll(3*d, p*B);
    ll M=0;
    for(ll i=0;i<Nx;i++){ int v=W[y*Nx+i], vp=W[yp*Nx+i]; int c=++cnt[(ll)v*B+vp]; if(c>M)M=c;
      /* Step 1 */
      ll x = x0 + i;
      ll D = H[yp*Nx+i] - H[y*Nx+i];
      i128 g = (i128)3*d*x*((i128)B*x + sig);
      i128 r = ((i128)D - g) % N; if(r!=0) failCong++;
      i128 dc = (i128)yp*yp*yp - (i128)y*y*y;
      i128 val = (i128)B*D + dc - (i128)(vp - v)*N;
      if(!(val > -N && val < N)) failStep1++;
      if(!(val >= -(N-1) && val <= N-1)) failClosed++;
      if(!(val > -(N-B) && val < N-B)) mutHalf++;
    }
    for(ll i=0;i<Nx;i++){ int v=W[y*Nx+i], vp=W[yp*Nx+i]; cnt[(ll)v*B+vp]=0; }
    double sq = sqrt((double)q);
    double f1 = (M_PI*M_PI/(4.0*K))*(Nx + 2.0*(K-1)*(sqrt(2.0)*gam*Nx/sq + err));
    double f2 = (M_PI*M_PI/4.0)*((double)Nx/K + 2*sqrt(2.0)*gam*Nx/sq + 2*err);
    if(M > f1) failS2a++;
    if(f1 > f2*(1+1e-12)) failS2b++;
    if(f2 > 30.0*B) fail30++;
    if(M/f1 > worst){worst=M/f1; wy=y; wyp=yp; wM=M;}
    if(f2/(30.0*B) > worst30) worst30 = f2/(30.0*B);
    if(M>maxM){maxM=M;maxMy=y;maxMyp=yp;}
    int v=0; ll dd=d; while(dd%p==0){dd/=p;v++;}
    if(M>maxByV[v]) maxByV[v]=M;
  }
  printf("p=%d s=%d B=%lld Nx=%lld K=%lld pairs=%lld\n",p,s,B,Nx,K,pairs);
  printf(" A: fail(M2>form1)=%lld fail(form1>form2)=%lld fail(form2>30B)=%lld  max M2/form1=%.4f at (y,y')=(%lld,%lld) M2=%lld; max form2/(30B)=%.4f\n",
         failS2a,failS2b,fail30,worst,wy,wyp,wM,worst30);
  printf(" A: max M2=%lld (=%.4f B) at (%lld,%lld); max M2 by v:",maxM,(double)maxM/B,maxMy,maxMyp);
  for(int v=0;v<s;v++) printf(" v%d:%lld",v,maxByV[v]); printf("\n");
  printf(" B: fail(cong)=%lld fail(open arc)=%lld fail(closed |.|<=N-1)=%lld  mutation(half-length N-B) violations=%lld\n",
         failCong,failStep1,failClosed,mutHalf);
  if(doC){
    ll failW2=0, casesW2=0, mutW2=0; double worstW2=0;
    for(ll d=1; d<B; d++) for(ll sig=d; sig<2*B-d; sig+=2){ /* sig = y+y' with y = (sig-d)/2 >= 0, y' < B */
      ll q = (p*B)/gcdll(3*d, p*B);
      for(ll h=1; h<K; h++){
        /* f(x) = 3d x^2/(pB) + 3 d sig x/(pB^2) = 3 d x (Bx + sig) / N; phase mod 1 exactly via integers mod N */
        double re=0, im=0;
        for(ll x=x0;x<x1;x++){ i128 g = ((i128)h*3*d*x % N) * (((i128)B*x + sig) % N) % N; double th = 2*M_PI*(double)g/(double)N; re+=cos(th); im+=sin(th); }
        double S2 = re*re+im*im;
        ll qh = q / gcdll(2*h, q);
        double bnd = 2.0*Nx*Nx/qh + Nx*(9+6*log((double)p*B));
        double mut = (double)Nx*Nx/qh + Nx;
        casesW2++; if(S2 > bnd*(1+1e-9)) failW2++; if(S2 > mut) mutW2++;
        if(S2/bnd > worstW2) worstW2 = S2/bnd;
      }
    }
    printf(" C: W2 cases=%lld fail=%lld max ratio=%.4f; mutant (Nx^2/q'+Nx) violations=%lld\n",casesW2,failW2,worstW2,mutW2);
    ll failG=0, mutG=0;
    for(ll d=1; d<B; d++){ ll q=(p*B)/gcdll(3*d,p*B); double sum=0;
      for(ll Hh=1; Hh<B; Hh++){ sum += sqrt((double)gcdll(2*Hh,q)); if(sum > gam*Hh*(1+1e-12)) failG++; if(sum > Hh*(1+1e-12)) mutG++; } }
    printf(" C: Lemma G fail=%lld; mutant gamma=1 violations=%lld\n",failG,mutG);
  }
  return 0;
}
