/* referee B, XII-10: exact ends J, K of every digit of the residual classes (XII-9's R(m) at 10^6, i.e. the 21
   classes of XII-10 plus the (8;tau), (2;79,83,97), (4;77,85) classes) and of K9 = (2;+-1), for b = 9M+1.
   Independent of the proof's code: digits enumerated by brute force over x' < 3M (3 | x) and x < m (3 !| x), class
   membership from the definition q0*y = 3M*a + t (resp. q0*X0 = a*m + tau) with gcd(a, q0) = 1; ends from the
   b-adic and ordinary expansions directly (C12: low end = b-adic x^2/m^2 and -x^3/m^3; high end = digits after the
   point of (x/m)^2, (x/m)^3, forced digits z2+1..u-3 and z3+1..u-4).
   usage: ends M     (M prime; m < 2^31 assumed)                                                             */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 i128;
typedef long long ll;
static uint8_t *seen; static ll *touched; static ll nt;
static void clr(void){ for (ll i=0;i<nt;i++) seen[touched[i]]=0; nt=0; }
static int add(ll d){ if (seen[d]) return 1; seen[d]=1; touched[nt++]=d; return 0; }
static ll b, m, L, E;
static ll lowend(ll x){            /* J(x) */
  i128 B2=(i128)m*m, B3=B2*m, R2=(i128)x*x, R3=-(i128)x*x*x; ll j;
  for (j=0;j<L;j++){
    ll d2=(ll)(((R2%b)+b)%b);  R2=(R2-B2*d2)/b;     /* m^2 = 1 mod b */
    ll d3=(ll)((((-R3)%b)+b)%b); R3=(R3-B3*d3)/b;   /* m^3 = -1 mod b */
    if (d2==d3 || add(d2) || add(d3)) { clr(); return j; }
  }
  clr(); return L;
}
static ll highend(ll x){           /* K(x) */
  i128 B2=(i128)m*m, B3=B2*m, r2=(i128)x*x, r3=r2*x;
  ll sq[8], cu[8];
  /* digit j (j>=1) after the point: r <- r*b; d = r / B; r = r mod B */
  ll z2=0,z3=0; ll dig2[4],dig3[4];
  i128 t2=r2,t3=r3;
  for(int j=1;j<=3;j++){ t2*=b; dig2[j]=(ll)(t2/B2); t2%=B2; t3*=b; dig3[j]=(ll)(t3/B3); t3%=B3; }
  if (dig2[1]==0) z2=1;
  if (dig3[1]==0){ z3=1; if (dig3[2]==0) z3=2; }
  (void)sq;(void)cu;
  /* stream digits; at u: square digits z2+1..u-3, cube digits z3+1..u-4 */
  ll js=0, jc=0; i128 s2=r2, s3=r3; ll u;
  for (u=1; u<L; u++){
    while (js < u-3){ js++; s2*=b; ll d=(ll)(s2/B2); s2%=B2; if (js>=z2+1 && add(d)) { clr(); return u-1; } }
    while (jc < u-4){ jc++; s3*=b; ll d=(ll)(s3/B3); s3%=B3; if (jc>=z3+1 && add(d)) { clr(); return u-1; } }
  }
  clr(); return L-1;
}
static ll gcdl(ll a, ll c){ if(a<0)a=-a; if(c<0)c=-c; while(c){ll t=a%c;a=c;c=t;} return a; }
static int verbose=0;
int main(int argc, char **argv){
  verbose = argc>2;
  ll M=atoll(argv[1]); m=9*M; b=m+1; L=(b+4)/5; E=(177*m+1999)/2000;
  seen=calloc(b,1); touched=malloc(sizeof(ll)*4*(L+8));
  ll M3=3*M;
  printf("M=%lld m=%lld E=%lld L=%lld\n",M,m,E,L);
  /* 3 | x */
  int cls9[][2]={{2,1},{2,3},{4,1},{4,3},{6,3},{8,1}};
  double worst9[6]={0}; ll cnt9[6]={0}; ll over=0;
  for (ll xp=1; xp<M3; xp++){
    if (xp%M==0) continue;
    ll y=((xp*xp)%M3)*xp%M3;
    for (int c=0;c<6;c++){
      ll q=cls9[c][0], t=cls9[c][1];
      ll v=(q*y)%M3; ll tc = v> M3/2 ? v-M3 : v;
      if (tc!=t && tc!=-t) continue;
      ll a=(q*y-tc)/M3; if (gcdl(a,q)!=1) continue;
      ll x=3*xp; ll J=lowend(x), K=highend(x); ll e = J>K?J:K;
      cnt9[c]++; if (verbose) printf("D %lld %lld %lld\n",x,J,K); if ((double)e/m>worst9[c]) worst9[c]=(double)e/m;
      if (J>=E||K>=E){ over++; printf("LONG 3|x (%lld;%lld) x=%lld J=%lld K=%lld\n",q,tc,x,J,K); }
    }
  }
  for (int c=0;c<6;c++) printf("class (%d;+-%d): %lld digits, largest end %.5f m\n",cls9[c][0],cls9[c][1],cnt9[c],worst9[c]);
  /* 3 !| x */
  int t2l[]={7,11,25,29,43,47,61,65,79,83,97}, t4l[]={5,13,23,31,41,49,59,67,77,85}, t8l[]={1,17,19,35,37,53};
  double w2=0,w4=0,w8=0,w2o=0,w4o=0; ll n2=0,n4=0,n8=0;
  for (ll x=1; x<m; x++){
    if (x%3==0 || x%M==0) continue;
    ll X0=((x*x)%m)*x%m;
    for (int qi=0; qi<3; qi++){
      ll q = qi==0?2:(qi==1?4:8);
      ll v=(q*X0)%m; ll tc = v> m/2 ? v-m : v; ll at = tc<0?-tc:tc;
      int *lst = qi==0?t2l:(qi==1?t4l:t8l); int nl = qi==0?11:(qi==1?10:6); int hit=-1;
      for (int i=0;i<nl;i++) if (at==lst[i]) hit=i;
      if (hit<0) continue;
      ll a=(q*X0-tc)/m; if (gcdl(a,q)!=1) continue;
      ll J=lowend(x), K=highend(x); ll e=J>K?J:K; double r=(double)e/m; if (verbose) printf("D %lld %lld %lld\n",x,J,K);
      int in16 = (qi==0 && hit<8) || (qi==1 && hit<8);
      if (qi==0){ n2++; if (in16){ if(r>w2)w2=r;} else if(r>w2o)w2o=r; }
      else if (qi==1){ n4++; if (in16){ if(r>w4)w4=r;} else if(r>w4o)w4o=r; }
      else { n8++; if (r>w8)w8=r; }
      if (J>=E||K>=E){ over++; printf("LONG 3!|x (%lld;%lld) x=%lld J=%lld K=%lld\n",q,tc,x,J,K); }
    }
  }
  printf("3!|x: q0=2: %lld digits, largest end %.5f m (16 classes) %.5f m (79,83,97)\n",n2,w2,w2o);
  printf("3!|x: q0=4: %lld digits, largest end %.5f m (16 classes) %.5f m (77,85)\n",n4,w4,w4o);
  printf("3!|x: q0=8: %lld digits, largest end %.5f m\n",n8,w8);
  printf("digits with an end >= E: %lld\nEND\n",over);
  return 0;
}
