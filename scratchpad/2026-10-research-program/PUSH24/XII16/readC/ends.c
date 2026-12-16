/* Reading C of XII-16: exact ends J(x), K(x) of [C12] and runs of distinct cube digits.
   Own code. Cube digit Z(k) = floor(b*{F(k)/m}), kept as T(k) = m^3*{F(k)/m} in base-m digits (t2,t1,t0).
   Input lines:  m x nmax
   Output: m x J K runlow runhigh z2 z3 L   (runlow = # distinct Z(-1),Z(-2),... before first repeat,
           runhigh = same for Z(z3),Z(z3+1),...; value -1 means no repeat within nmax steps)
   Memory: one bitmap of W bits over cube values, banded passes if m+1 > W. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
typedef unsigned __int128 u128;
typedef uint64_t u64; typedef int64_t i64;

static u64 *bm; static u64 W;
static u64 m, b, X0, X1, X2, s, q2, g, M, sinv, x;

static u64 gcd64(u64 a, u64 c){ while(c){u64 t=a%c;a=c;c=t;} return a; }
static u64 mulmod(u64 a, u64 c, u64 n){ /* n < 2^62, a,c < n */
  long double q=(long double)a*(long double)c/(long double)n; u64 qq=(u64)q; i64 r=(i64)(a*c - qq*n);
  while(r<0) r+=(i64)n; while(r>=(i64)n) r-=(i64)n; return (u64)r; }
static i64 inv64(i64 a, i64 n){ i64 t=0,nt=1,r=n,nr=a%n; if(nr<0)nr+=n; while(nr){i64 q=r/nr,tmp=t-q*nt;t=nt;nt=tmp;tmp=r-q*nr;r=nr;nr=tmp;} if(r!=1) return -1; if(t<0)t+=n; return t; }

static inline u64 zval(u64 t2,u64 t1,u64 t0){
  u64 sum=t1+t2;
  if(sum>=m) return t2+1;              /* (t1+t2) m^2 >= m^3 */
  if(sum+4<=m) return t2;              /* (t1+t2)m^2 + <3m^2 < m^3 */
  u128 lhs=(u128)sum*m*m+(u128)(t0+t1)*m+t0; u128 m3=(u128)m*m*m;
  return t2 + (lhs>=m3);
}

/* low square digits: index 0,1 direct; k>=2 formula. */
static u64 ysq_low0, ysq_low1;
/* smallest low-square index k>=0 with y_k == z, or UINT64_MAX */
static u64 sq_low_index(u64 z){
  if(z==ysq_low0) return 0;
  if(z==ysq_low1) return 1;
  if(z==s) return UINT64_MAX;
  u64 N = (z<s)? z : z-1;
  u64 R = (N + q2 + 1) % m;
  if(R % g) return UINT64_MAX;
  u64 kp1 = mulmod(R/g % M, sinv, M);     /* k+1 mod M */
  u64 k = (kp1 + M - 1) % M;
  while(k<2) k+=M;
  return k;
}
/* high square digit j>=1: N=(q2+(j-1)s) mod m, y=N+[N+s>=m]. smallest j>=jmin with y_j==z */
static u64 sq_high_index(u64 z, u64 jmin){
  if(z==m-s) return UINT64_MAX;
  u64 N = (z< m-s)? z : z-1;
  u64 R = (N + m - q2) % m;                /* (j-1)s == R */
  if(R % g) return UINT64_MAX;
  u64 jm1 = mulmod(R/g % M, sinv, M);
  u64 j = jm1+1; while(j<jmin) j+=M;
  return j;
}
static u64 sq_high_digit(u64 j){ u64 N=(q2+mulmod((j-1)%m,s,m))%m; return N+((N+s)>=m); }
static u64 sq_low_digit(u64 k){ if(k==0) return ysq_low0; if(k==1) return ysq_low1; u64 N=(mulmod((k+1)%m,s,m)+2*m-q2-1)%m; return N+(N>=s); }

static uint32_t *touched; static u64 ntouched, tcap=40000000ULL; static int track;
static inline int tas(u64 v){ u64 w=v>>6, bit=1ULL<<(v&63); int r=(bm[w]&bit)!=0; if(!bm[w] && track){ if(ntouched<tcap) touched[ntouched++]=(uint32_t)w; else track=0; } bm[w]|=bit; return r; }
static int dirty=1;
static void clearbm(void){ if(dirty && !track){ memset(bm,0,W/8); } else if(track){ for(u64 i=0;i<ntouched;i++) bm[touched[i]]=0; } ntouched=0; track=1; dirty=0; }

int main(int argc,char**argv){
  W = 12800000000ULL; if(argc>1) W=strtoull(argv[1],0,10);
  W = (W+63)/64*64;
  bm = aligned_alloc(1<<21, (W/8+(1<<21)-1)/(1<<21)*(1<<21)); if(!bm){fprintf(stderr,"alloc\n");return 1;}
  madvise(bm, W/8, MADV_HUGEPAGE); memset(bm,0,W/8); dirty=0;
  touched = malloc(tcap*sizeof(uint32_t)); track=1; ntouched=0;
  u64 nmaxin;
  while(scanf("%lu %lu %lu",&m,&x,&nmaxin)==3){
    struct timespec ts0,ts1; clock_gettime(CLOCK_MONOTONIC,&ts0);
    b=m+1;
    u128 XX=(u128)x*x*x; X0=(u64)(XX%m); XX/=m; X1=(u64)(XX%m); XX/=m; X2=(u64)XX;
    u128 x2=(u128)x*x; q2=(u64)(x2/m); s=(u64)(x2%m);
    g=gcd64(s,m); M=m/g; sinv = (M==1)?0:(u64)inv64((i64)((s/g)%M),(i64)M);
    { u128 b2=(u128)b*b; u128 v=( (x2 % b2) * ((1+2*(u128)b)%b2) ) % b2; ysq_low0=(u64)(v%b); ysq_low1=(u64)(v/b); }
    u64 L=(b+4)/5;
    u64 nmax = nmaxin? nmaxin : L+10;
    /* ---------------- low side ---------------- */
    /* step v adds square index v-1 and cube index v-1 = Z(-v) */
    u64 best_cc = UINT64_MAX;     /* step of first cube-cube repeat */
    u64 best_cs = UINT64_MAX;     /* step of first cube-square / square-square conflict */
    /* square-square: formula digits k>=2 periodic M; digit0/1 vs formula */
    { u64 k; k=sq_low_index(ysq_low0); /* returns 0 */
      /* digit 0 against later squares: */
      if(ysq_low1==ysq_low0) best_cs = 2;
      { u64 N; /* find smallest k>=2 with y_k==y0 */
        u64 save0=ysq_low0, save1=ysq_low1; ysq_low0=UINT64_MAX; ysq_low1=UINT64_MAX;
        u64 k0=sq_low_index(save0), k1=sq_low_index(save1);
        ysq_low0=save0; ysq_low1=save1;
        if(k0!=UINT64_MAX && k0+1<best_cs) best_cs=k0+1;
        if(k1!=UINT64_MAX && k1+1<best_cs) best_cs=k1+1;
        (void)N; }
      if(2+M+1<best_cs) best_cs=2+M+1;  /* y_{2+M}=y_2 */
      (void)k; }
    u64 nbands = (m+1+W-1)/W;
    for(u64 band=0; band<nbands; band++){
      u64 lo=band*W, hi=lo+W; clearbm(); dirty=1;
      u64 t2=X2,t1=X1,t0=X0; u64 i2=X1%m; /* i2(k)=(X0 k + X1) mod m at k=0 */
      u64 lim = best_cc<nmax? best_cc : nmax;
      #define PF 32
      u64 q[PF];
      #define NEXT_LOW(zout) { i2 = (i2>=X0)? i2-X0 : i2+m-X0; \
        u64 nt1; u64 br; if(t1>=X0){nt1=t1-X0;br=0;} else {nt1=t1+m-X0;br=1;} \
        u64 sub=i2+br; u64 nt2 = (t2>=sub)? t2-sub : t2+m-sub; t1=nt1; t2=nt2; zout=zval(t2,t1,t0); }
      for(int i=0;i<PF;i++){ u64 zz; NEXT_LOW(zz); q[i]=zz; if(zz>=lo&&zz<hi) __builtin_prefetch(&bm[(zz-lo)>>6],1,0); }
      for(u64 v=1; v<=lim; v++){
        int slot=(int)((v-1)%PF); u64 z=q[slot];
        { u64 zz; NEXT_LOW(zz); q[slot]=zz; if(zz>=lo&&zz<hi) __builtin_prefetch(&bm[(zz-lo)>>6],1,0); }
        if(band==0){
          u64 j=v-1; if(j+1<best_cs){ u64 k=sq_low_index(z); if(k!=UINT64_MAX){ u64 tt=(k>j?k:j)+1; if(tt<best_cs) best_cs=tt; } }
        }
        if(z>=lo && z<hi){ if(tas(z-lo)){ if(v<best_cc) best_cc=v; break; } }
      }
    }
    u64 tmin = best_cc<best_cs?best_cc:best_cs;
    u64 J = (tmin==UINT64_MAX)? L-1 : tmin-1; if(J>L-1) J=L-1;
    i64 runlow = (best_cc==UINT64_MAX)? -1 : (i64)best_cc-1;
    /* ---------------- high side ---------------- */
    u64 y1 = sq_high_digit(1); u64 z2 = (y1==0)?1:0;
    u64 Z0,Z1; { u64 t2=X2,t1=X1,t0=X0; Z0=zval(t2,t1,t0); u64 i2=X1%m; u64 nt1=t1+X0, c=0; if(nt1>=m){nt1-=m;c=1;} u64 nt2=(t2+i2+c)%m; Z1=zval(nt2,nt1,t0); }
    u64 z3 = (Z0==0)? ((Z1==0)?2:1) : 0;
    /* u admits square indices z2+1..u-3 and cube indices z3+1..u-4 (cube index j = Z(j-1)). */
    u64 hcc=UINT64_MAX, hcs=UINT64_MAX;
    hcs = (z2+1)+M+3;   /* square-square */
    u64 hmax = nmax;    /* number of cube indices to scan */
    for(u64 band=0; band<nbands; band++){
      u64 lo=band*W, hi=lo+W; clearbm(); dirty=1;
      /* start at k = z3 (cube index z3+1) */
      u64 t2=X2,t1=X1,t0=X0; u64 i2=X1%m;
      for(u64 k=0;k<z3;k++){ u64 nt1=t1+X0,c=0; if(nt1>=m){nt1-=m;c=1;} t2=(t2+i2+c)%m; t1=nt1; i2=(i2+X0)%m; }
      u64 lim = hcc<hmax? hcc: hmax;
      u64 q[PF];
      #define NEXT_HIGH(zout) { zout=zval(t2,t1,t0); u64 nt1=t1+X0,c=0; if(nt1>=m){nt1-=m;c=1;} t2=t2+i2+c; if(t2>=m) t2-=m; if(t2>=m) t2-=m; t1=nt1; i2=(i2+X0); if(i2>=m) i2-=m; }
      for(int i=0;i<PF;i++){ u64 zz; NEXT_HIGH(zz); q[i]=zz; if(zz>=lo&&zz<hi) __builtin_prefetch(&bm[(zz-lo)>>6],1,0); }
      for(u64 v=1; v<=lim; v++){
        int slot=(int)((v-1)%PF); u64 z=q[slot]; u64 jc=z3+v;   /* cube index */
        { u64 zz; NEXT_HIGH(zz); q[slot]=zz; if(zz>=lo&&zz<hi) __builtin_prefetch(&bm[(zz-lo)>>6],1,0); }
        if(band==0){
          u64 tc=jc+4; if(tc<hcs){ u64 js=sq_high_index(z,z2+1); if(js!=UINT64_MAX){ u64 tt=(js+3>tc)?js+3:tc; if(tt<hcs) hcs=tt; } }
        }
        if(z>=lo && z<hi){ if(tas(z-lo)){ if(v<hcc) hcc=v; break; } }
      }
    }
    /* hcc = v of first repeat: cube index z3+v, conflict at u = z3+v+4 */
    u64 tcc = (hcc==UINT64_MAX)?UINT64_MAX: z3+hcc+4;
    u64 tm2 = tcc<hcs?tcc:hcs;
    u64 K = (tm2==UINT64_MAX)? L-1 : tm2-1; if(K>L-1) K=L-1; if(K<7) K=7;
    i64 runhigh = (hcc==UINT64_MAX)? -1 : (i64)hcc-1;
    clock_gettime(CLOCK_MONOTONIC,&ts1);
    printf("%lu %lu %lu %lu %ld %ld %lu %lu %lu %.1f\n", m,x,J,K,runlow,runhigh,z2,z3,L,(ts1.tv_sec-ts0.tv_sec)+1e-9*(ts1.tv_nsec-ts0.tv_nsec));
    fflush(stdout);
  }
  return 0;
}
