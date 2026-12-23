/* Sanity checks for the five called estimates (referee H27).
   Usage: ./called T1 | T2 | T3 | T4      (each a few seconds to ~2 min, single thread)
   T1: Section 3 offset energy (line 150): exact E_w sum_{0<max(|h|,|l|)<=H} |mu_w(h,l)|^2
       against (i) the intermediate bound from the single differencing, (ii) H^2/Y + H^2 tau(P)^2/sqrt(P).
   T2: Section 2 van der Corput step (line 99): |mean_p e(phi(p))| / sqrt(|l|/N), f(y)=y^{3/2}.
   T3: Section 7 smoothing (line 464, 505-512): (a) Weyl fourth-power inequality, (b) Fejer lower bound
       near 0, (c) near-integer probabilities of n^2/P, n^3/P, n^3/N^2 and their Fejer majorant.
   T4: Section 6 line 386 bullet 1: complete quadratic sums and interval sums.  */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

typedef long long ll;
static const double TWO_PI = 6.283185307179586476925286766559;
static ll gcdl(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a; }
static ll ipow(ll b, int e){ ll r=1; while(e-->0) r*=b; return r; }
static double fracdist(double x){ double f = x - floor(x); return f < 0.5 ? f : 1.0 - f; }
static unsigned long long rs = 88172645463325252ULL;
static unsigned long long xr(void){ rs ^= rs<<13; rs ^= rs>>7; rs ^= rs<<17; return rs; }
static double ur(void){ return (xr()>>11) * (1.0/9007199254740992.0); }

/* ---------------- T1 ---------------- */
static void T1one(ll b, int m, int r){
  ll B = ipow(b,m), P = ipow(b,r), Y = B*B*B, PB = P*B;
  ll H = (ll)floor((double)B * pow((double)b, m/8.0));
  if (Y >= P) { printf("skip b=%lld m=%d r=%d (Y>=P)\n", b,m,r); return; }
  int nh = 2*H+1;
  double *ct = malloc(sizeof(double)*PB), *st = malloc(sizeof(double)*PB);
  for (ll k=0;k<PB;k++){ ct[k]=cos(TWO_PI*k/PB); st[k]=sin(TWO_PI*k/PB); }
  ll *x2 = malloc(sizeof(ll)*Y), *x3 = malloc(sizeof(ll)*Y);
  double energy = 0;
  for (ll w=0; w<P; w++){
    for (ll y=0;y<Y;y++){ ll X = w + B*y; ll q = (X%PB)*(X%PB)%PB; x2[y]=q; x3[y]=(q*(X%PB))%PB; }
    for (ll h=-H; h<=H; h++) for (ll l=-H; l<=H; l++){
      if (h==0 && l==0) continue;
      ll hh = ((h%PB)+PB)%PB, lll = ((l%PB)+PB)%PB;
      double re=0, im=0;
      for (ll y=0;y<Y;y++){ ll k = (hh*x2[y] + lll*x3[y]) % PB; re+=ct[k]; im+=st[k]; }
      re/=Y; im/=Y; energy += re*re+im*im;
    }
  }
  energy /= P;
  /* intermediate bound */
  double diag = (double)(nh*nh-1)/Y, l0 = 0, lnz = 0;
  for (ll v=-(Y-1); v<=Y-1; v++){
    if (v==0) continue;
    double wt = (double)(Y - llabs(v))/((double)Y*Y);
    for (ll h=1; h<=H; h++) if ((2*h*v) % P == 0) l0 += 2*wt;   /* +-h */
    for (ll l=1; l<=H; l++){ double g = (double)gcdl(6*l*v, P); lnz += 2*nh*wt*sqrt(g/P); }
  }
  double inter = diag + l0 + lnz;
  /* tau(P) for P = b^r, b = p^e */
  ll p=b; for (ll d=2; d<=b; d++) if (b%d==0){p=d;break;}
  int e=0; ll t=b; while(t%p==0){t/=p;e++;}
  double tau = 1 + (double)r*e;
  double crude = (double)H*H/Y + (double)H*H*tau*tau/sqrt((double)P);
  printf("T1 b=%lld m=%d r=%d B=%lld P=%lld Y=%lld H=%lld: energy=%.6g  intermediate=%.6g  ratio=%.4f  crude(H^2/Y+H^2tau^2/sqrtP)=%.6g ratio=%.4f\n",
         b,m,r,B,P,Y,H,energy,inter,energy/inter,crude,energy/crude);
  free(ct);free(st);free(x2);free(x3);
}

/* ---------------- T2 ---------------- */
static void T2(void){
  double bb = 32.0; ll N = 1000000; double S = pow(bb,8);
  double lo = pow(bb,-2.0/3.0);
  ll p0 = (ll)ceil(lo*N), p1 = N-1; ll n = p1-p0+1;
  double worst=0; int wl=0, wv=0;
  int vs[3] = {0, 7, 1000};
  for (int iv=0; iv<3; iv++) for (int l=1; l<=300; l++){
    double re=0, im=0; int v = vs[iv];
    for (ll p=p0;p<=p1;p++){
      double y = (double)p/N;
      /* phase l*N*f(y) + v*f'(y)/S, reduce l*N*f mod 1 carefully: N*f = N*y^1.5 */
      double Nf = (double)N * y*sqrt(y);
      double ph = fmod((double)l*Nf, 1.0) + v*1.5*sqrt(y)/S;
      re += cos(TWO_PI*ph); im += sin(TWO_PI*ph);
    }
    double mod = sqrt(re*re+im*im)/n;
    double ratio = mod / sqrt((double)l/N);
    if (ratio>worst){worst=ratio; wl=l; wv=v;}
  }
  printf("T2 f=y^1.5 on [32^(-2/3),1), N=%lld, n=%lld cells, l=1..300, v in {0,7,1000}: max |mean e(phi)|/sqrt(l/N) = %.4f (at l=%d, v=%d)\n", N, n, worst, wl, wv);
}

/* ---------------- T3 ---------------- */
static void T3a(void){
  double worst=0;
  int Ns[3]={64,128,256};
  for (int in=0; in<3; in++){
    int N=Ns[in];
    for (int it=0; it<150; it++){
      ll Q = 2 + (ll)(xr() % ((ll)N*N*4));
      ll A; do { A = (ll)(xr()%Q); } while (gcdl(A,Q)!=1);
      double al = (double)A/Q, be = ur(), ga = ur();
      int a0 = (it%3==0)?0:(int)(xr()%(N/2)), len = (it%3==0)?N:1+(int)(xr()%(N-a0));
      double re=0, im=0;
      for (int k=a0;k<a0+len;k++){ double nn=k; double ph = fmod(al*nn*nn*nn,1.0)+be*nn*nn+ga*nn; re+=cos(TWO_PI*ph); im+=sin(TWO_PI*ph);}
      double S = sqrt(re*re+im*im)/N, lhs = S*S*S*S;
      double rhs=0;
      for (int d=-(N-1); d<=N-1; d++) for (int e=-(N-1); e<=N-1; e++){
        /* 6*alpha*d*e mod 1 computed exactly via integers */
        ll num = ((6*(ll)A % Q) * (((ll)d*e % Q + Q) % Q)) % Q;
        double dist = fracdist((double)num/Q);
        double t = (dist==0)?1.0:1.0/(2.0*N*dist); rhs += (t<1?t:1);
      }
      rhs *= 2.0/((double)N*N);
      if (lhs/rhs>worst) worst=lhs/rhs;
    }
  }
  printf("T3a Weyl: |S|^4 <= (2/N^2) sum_{|d|,|e|<N} min(1,1/(2N||6 alpha d e||)), 450 random cubics, N=64,128,256, random intervals: max ratio = %.4f\n", worst);
}
static double fejer(int J, double x){ double s = sin(M_PI*x); if (fabs(s)<1e-300) return J+1; double t = sin(M_PI*(J+1)*x)/s; return t*t/(J+1); }
static void T3b(void){
  double Es[3]={10,100,1000};
  for (int i=0;i<3;i++){
    double E2 = Es[i]*Es[i]; int J = (int)floor(E2/4); double del = 1.0/E2;
    double mn = 1e300; for (int k=0;k<=2000;k++){ double x = del*k/2000.0; double v=fejer(J,x); if(v<mn)mn=v; }
    printf("T3b E^2=%g J=%d delta=E^-2: min_{|x|<=delta} K_J(x) = %.6g ; 4(J+1)/pi^2 = %.6g ; so 1[||x||<=delta] <= C delta K_J with C = 1/(delta*min) = %.4f\n",
           E2, J, mn, 4.0*(J+1)/(M_PI*M_PI), 1.0/(del*mn));
  }
}
static void T3c(void){
  ll b=5; int L=8, g=1; ll N=ipow(b,L), B=ipow(b,g), P=N/B, N2=N*N;
  double dels[2]={1e-2,1e-3};
  for (int id=0; id<2; id++){
    double del=dels[id]; int J=(int)floor(1.0/(4*del));
    ll c[3]={0,0,0}; double maxs[3]={0,0,0};
    double mn=1e300; for (int k=0;k<=2000;k++){ double v=fejer(J,del*k/2000.0); if(v<mn)mn=v; }
    double maj[3]={0,0,0};
    for (int which=0; which<3; which++){
      ll mod = (which==2)? N2 : P;
      for (ll n=0;n<N;n++){
        ll r; if (which==0) r = (ll)(((__int128)n*n) % mod); else r = (ll)(((__int128)n*n*n) % mod);
        double x = (double)r/mod; if (fracdist(x)<=del) c[which]++;
        maj[which] += fejer(J,x);
      }
      for (int j=1;j<=J;j++){
        double re=0,im=0;
        for (ll n=0;n<N;n++){ ll r; if (which==0) r=(ll)(((__int128)n*n*j)%mod); else r=(ll)(((__int128)n*n*n%mod)*j%mod);
          double ph=(double)r/mod; re+=cos(TWO_PI*ph); im+=sin(TWO_PI*ph);}
        double s=sqrt(re*re+im*im)/N; if (s>maxs[which]) maxs[which]=s;
      }
    }
    const char *nm[3]={"n^2/P","n^3/P","n^3/N^2"};
    for (int w=0;w<3;w++){
      double pr=(double)c[w]/N, mj=maj[w]/N/mn;
      printf("T3c b=5 L=8 g=1 delta=%g J=%d %s: Pr(||.||<=delta)=%.5g  ratio to 2delta=%.4f  Fejer majorant=%.5g (Pr/majorant=%.4f)  max_{1<=j<=J}|E e(j.)|=%.4g\n",
             del,J,nm[w],pr,pr/(2*del),mj,pr/mj,maxs[w]);
    }
  }
}

/* ---------------- T4 ---------------- */
static void T4(void){
  ll ps[4]={3,2,5,7}; int es[4]={7,11,5,4};
  for (int ip=0; ip<4; ip++){
    ll p=ps[ip]; ll J=ipow(p,es[ip]); ll K=p*p; ll P=K*J;
    double *ct=malloc(sizeof(double)*J), *st=malloc(sizeof(double)*J);
    for (ll k=0;k<J;k++){ct[k]=cos(TWO_PI*k/J); st[k]=sin(TWO_PI*k/J);}
    double wc=0;
    for (ll l=1;l<=40;l++) for (int it=0; it<300; it++){
      ll t = (ll)(xr()%J); double re=0,im=0;
      for (ll j=0;j<J;j++){ ll k=(l*(j*j%J)+t*j)%J; re+=ct[k]; im+=st[k]; }
      double s2=(re*re+im*im)/((double)J*J); double bd=(double)gcdl(2*l,J)/J;
      if (s2/bd>wc) wc=s2/bd;
    }
    double wi=0, wlog=0;
    for (int it=0; it<1500; it++){
      ll l = 1 + (ll)(xr()%40); ll a=(ll)(xr()%K);
      double th = fmod(2.0*l*a/(double)P, 1.0);     /* frequency per j */
      ll j0 = (ll)(xr()%J), len = 1 + (ll)(xr()%(J-j0));
      if (it%4==0){ j0=0; len=J; }
      double re=0,im=0;
      for (ll j=j0;j<j0+len;j++){ double ph = (double)((l*(j*j%J))%J)/J + th*j; re+=cos(TWO_PI*ph); im+=sin(TWO_PI*ph);}
      double act = sqrt(re*re+im*im)/J;
      double fs=0; for (ll t=0;t<J;t++){ double d=fracdist(th - (double)t/J); double v = (d==0)?(double)len:1.0/(2*d); fs += (v<len?v:len); }
      fs/=J;
      double g=sqrt((double)gcdl(2*l,J)/J);
      double expl = fs*g, logb = log(2.0*J)*g;
      if (act/expl>wi) wi=act/expl;
      if (act/logb>wlog) wlog=act/logb;
    }
    printf("T4 J=%lld^%d=%lld: complete sums max |E e((lj^2+tj)/J)|^2 / (gcd(2l,J)/J) = %.4f ; interval sums: max actual/explicit-bound = %.4f, max actual/(log(2J) sqrt(gcd(2l,J)/J)) = %.4f\n",
           p,es[ip],J,wc,wi,wlog);
    free(ct);free(st);
  }
}

int main(int argc, char**argv){
  if (argc<2) return 1;
  if (!strcmp(argv[1],"T1")){
    T1one(2,1,5); T1one(3,1,5); T1one(4,1,5); T1one(5,1,5); T1one(2,2,10); T1one(7,1,5);
    if (argc>2) { T1one(2,3,15); }
  }
  if (!strcmp(argv[1],"T2")) T2();
  if (!strcmp(argv[1],"T3")){ T3a(); T3b(); T3c(); }
  if (!strcmp(argv[1],"T4")) T4();
  return 0;
}
