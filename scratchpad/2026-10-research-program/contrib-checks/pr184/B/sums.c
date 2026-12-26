/* Referee B, PR 184: exponential sums sum_{P<=n<=Q} e(F(n)),
   F(x) = v x^3/N^2 + r x^2/N + theta x,  r = R/2^32, theta = T/2^32 (dyadic reals).
   The phase of each integer n is reduced mod 1 EXACTLY in 128-bit integers; only the final
   e(.) and the summation are floating point (double).
   The dual main term of (5) is evaluated in double (phase size ~ vN <= 1e12: error <= ~1e-4).
   Usage: sums MODE N b count seed
   MODE 4 : (4) regime: N^(1/3)<=v<=N^(2/3), |r|<=v/b^2, theta in [0,1), random P<Q in [N/b,N];
            prints |S|, both bounds, the transformation residual and three mutants of the main term.
   MODE 5 : mutant of the hypothesis |r|<=v/b^2: r = -3v x0/N, the curvature zero x0 in the first 30% of [P,Q].
   MODE 2 : (2) at a zero of curvature, theta tuned so F'(x0) is an integer; v in [1,N^(2/3)].
   MODE 3 : (3), v = 0, r log-uniform in [N^-1, N^0.9].
   MODE 6 : prime-power N with v = p^s (EX.11 resonance), r = theta = 0, P,Q the full [ceil(N/b),N].
*/
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
static const double TWO32 = 4294967296.0;
static uint64_t rs;
static double urand(void){ rs ^= rs<<13; rs ^= rs>>7; rs ^= rs<<17; return (rs>>11)*(1.0/9007199254740992.0); }

typedef struct { int64_t N; int64_t v; int64_t R; uint64_t T; } Ph;

static void exact_sum(const Ph *f, int64_t P, int64_t Q, double *re, double *im, double *eP, double *eQ){
  u128 N2 = (u128)f->N * f->N;
  i128 M2 = (i128)f->N << 32;
  u128 vm = (u128)(f->v >= 0 ? f->v : -f->v) % N2;
  double sr=0, si=0, cr=0, ci=0;
  for (int64_t n=P; n<=Q; n++){
    u128 n3 = ((u128)n*n % N2) * (u128)n % N2;
    u128 c = n3 * vm % N2;
    i128 s = ((i128)f->R * ((i128)n*n)) % M2; if (s<0) s += M2;
    uint64_t t = (f->T * (uint64_t)n) & 0xffffffffULL;
    double ph = (double)c/(double)N2 + (double)s/(double)M2 + (double)t/TWO32;
    double a = 2*M_PI*ph;
    double x = cos(a), y = sin(a);
    /* Kahan */
    double yr = x - cr, tr = sr + yr; cr = (tr - sr) - yr; sr = tr;
    double yi = y - ci, ti = si + yi; ci = (ti - si) - yi; si = ti;
    if (n==P){ eP[0]=x; eP[1]=y; }
    if (n==Q){ eQ[0]=x; eQ[1]=y; }
  }
  *re = sr; *im = si;
}

/* main term of (5): c0 * sum_{F'(P)+1<=j<=F'(Q)-1} e(Phi(j))/sqrt(lambda_j); flags: 1 drop j*t, 2 wrong c0 */
static void main_term(const Ph *f, int64_t P, int64_t Q, int flags, double *re, double *im, long *cnt){
  double N=(double)f->N, v=(double)f->v, r=(double)f->R/TWO32, th=(double)f->T/TWO32;
  double t = r*N/(3*v), beta = th - r*r/(3*v);
  double FpP = 3*v*(P+t)*(P+t)/(N*N)+beta, FpQ = 3*v*(Q+t)*(Q+t)/(N*N)+beta;
  /* C0 = F(-t) */
  double C0 = -v*t*t*t/(N*N) + r*t*t/N - th*t;
  double K = 2*N/(3*sqrt(3*v));
  double c0r = cos(2*M_PI/8)/sqrt(2.0), c0i = sin(2*M_PI/8)/sqrt(2.0);
  if (flags & 2) c0i = -c0i;
  double sr=0, si=0; long c=0;
  long j1 = (long)ceil(FpP+1), j2 = (long)floor(FpQ-1);
  for (long j=j1; j<=j2; j++){
    double jb = (double)j - beta;
    if (jb <= 0) continue;
    double phi = -K*jb*sqrt(jb) + ((flags&1)?0.0:(double)j*t) + C0;
    phi -= floor(phi);
    double y = N*sqrt(jb/(3*v));
    double lam = 3*v*y/(N*N);
    double w = 1/sqrt(lam);
    sr += w*cos(2*M_PI*phi); si += w*sin(2*M_PI*phi); c++;
  }
  *re = c0r*sr - c0i*si; *im = c0r*si + c0i*sr; *cnt = c;
}

/* dual sum of (6) over the whole interior range, unweighted */
static double dual_abs(const Ph *f, int64_t P, int64_t Q){
  double N=(double)f->N, v=(double)f->v, r=(double)f->R/TWO32, th=(double)f->T/TWO32;
  double t = r*N/(3*v), beta = th - r*r/(3*v);
  double FpP = 3*v*(P+t)*(P+t)/(N*N)+beta, FpQ = 3*v*(Q+t)*(Q+t)/(N*N)+beta;
  double K = 2*N/(3*sqrt(3*v));
  double sr=0, si=0, best=0;
  long j1 = (long)ceil(FpP+1), j2 = (long)floor(FpQ-1);
  for (long j=j1; j<=j2; j++){
    double jb=(double)j-beta; if (jb<=0) continue;
    double phi = -K*jb*sqrt(jb) + (double)j*t; phi -= floor(phi);
    sr += cos(2*M_PI*phi); si += sin(2*M_PI*phi);
    double a = sqrt(sr*sr+si*si); if (a>best) best=a; /* max over initial segments */
  }
  return best;
}

int main(int argc, char **argv){
  if (argc<6){ fprintf(stderr,"usage\n"); return 1; }
  int mode = atoi(argv[1]); int64_t N = atoll(argv[2]); int b = atoi(argv[3]);
  int count = atoi(argv[4]); rs = 0x9E3779B97F4A7C15ULL ^ (uint64_t)atoll(argv[5])*2654435761ULL;
  for (int i=0;i<20;i++) urand();
  double Nd=(double)N; int64_t lo = (N + b - 1)/b;
  for (int it=0; it<count; it++){
    Ph f; f.N=N; int64_t P, Q;
    double u = urand();
    if (u < 0.3){ P = lo; Q = N; }
    else if (u < 0.5){ P = lo + (int64_t)(urand()*(N-lo)); Q = P + 1 + (int64_t)(urand()*sqrt(Nd)); if (Q>N) Q=N; }
    else { int64_t a = lo + (int64_t)(urand()*(N-lo)), c = lo + (int64_t)(urand()*(N-lo)); P = a<c?a:c; Q = a<c?c:a; if (Q==P) Q=P+1; }
    double vmax = pow(Nd, 2.0/3), vmin = pow(Nd, 1.0/3);
    f.T = (uint64_t)(urand()*TWO32);
    if (mode==4 || mode==5){
      f.v = (int64_t)llround(vmin*pow(vmax/vmin, urand())); if (f.v<1) f.v=1;
      double rr;
      if (mode==4) rr = (2*urand()-1)*(double)f.v/((double)b*b);
      else { if (Q-P < 100) { P = lo; Q = N; } double x0 = (double)P + 0.3*urand()*(double)(Q-P); rr = -3*(double)f.v*x0/Nd; }
      f.R = (int64_t)llround(rr*TWO32);
    } else if (mode==2){
      f.v = (int64_t)llround(pow(vmax, urand())); if (f.v<1) f.v=1;
      P = lo; Q = N;
      double x0 = lo + (0.1+0.8*urand())*(double)(N-lo);
      double rr = -3*(double)f.v*x0/Nd; f.R = (int64_t)llround(rr*TWO32);
      double r2 = (double)f.R/TWO32;
      double Fp0 = 3*(double)f.v*x0*x0/(Nd*Nd) + 2*r2*x0/Nd; /* F'(x0) without theta */
      double th = -Fp0 - floor(-Fp0) + 0.02*(urand()-0.5); if (th<0) th+=1; if (th>=1) th-=1;
      f.T = (uint64_t)(th*TWO32);
    } else if (mode==3){
      f.v = 0;
      double rr = pow(Nd, -1.0 + 1.9*urand()); if (urand()<0.5) rr=-rr;
      f.R = (int64_t)llround(rr*TWO32); if (f.R==0) f.R=1;
    } else if (mode==6){
      int p = b; /* here b is the prime p of N = p^k; v = p^s */
      P = lo; Q = N; f.R = 0; f.T = 0;
      int64_t v=1; int s=(int)(urand()*40); for(int k=0;k<s && v*(int64_t)p <= (int64_t)vmax;k++) v*=p;
      f.v = v;
    }
    double re, im, eP[2], eQ[2];
    exact_sum(&f, P, Q, &re, &im, eP, eQ);
    double S = sqrt(re*re+im*im);
    double av = fabs((double)f.v), ar = fabs((double)f.R/TWO32);
    double b2 = (pow(Nd,-1.0/3) + sqrt((av+ar)/Nd));   /* (2), normalized */
    double b3 = sqrt(ar/Nd) + 1/sqrt(Nd*ar);           /* (3) */
    double b4 = (av>0)? pow(Nd,-3.0/7)*pow(av,2.0/7) : 0; /* (4) */
    printf("%d,%lld,%d,%lld,%.9g,%.9g,%lld,%lld,%.6g,%.6g,%.6g,%.6g", mode,(long long)N,b,(long long)f.v,
      (double)f.R/TWO32,(double)f.T/TWO32,(long long)P,(long long)Q,S,S/Nd/b2,(av>0?S/Nd/b4:-1),(f.v==0?S/Nd/b3:-1));
    if (mode==4 || mode==5){
      double hr = re - 0.5*(eP[0]+eQ[0]), hi = im - 0.5*(eP[1]+eQ[1]);
      double mr, mi; long cnt; double sc = sqrt((double)b*Nd/av);
      main_term(&f,P,Q,0,&mr,&mi,&cnt);
      double res0 = hypot(hr-mr, hi-mi)/sc;
      main_term(&f,P,Q,1,&mr,&mi,&cnt);
      double res1 = hypot(hr-mr, hi-mi)/sc;
      main_term(&f,P,Q,2,&mr,&mi,&cnt);
      double res2 = hypot(hr-mr, hi-mi)/sc;
      double Lam = Nd/(av*av*av);
      double d6 = dual_abs(&f,P,Q)/(av*pow(Lam,1.0/14));
      printf(",%ld,%.6g,%.6g,%.6g,%.6g,%.6g", cnt, res0, res1, res2, S/sc, d6);
    }
    printf("\n"); fflush(stdout);
  }
  return 0;
}
