/* Exact J and K of [C12] (definitions as quoted in XII15 §1) for digit x in base b = m + 1.
   Own code, referee B of PR 90.  Input lines: "m x cap" (cap = 0: up to L-1).  Output: "m x J K"
   where J, K are exact if < cap; a value equal to cap means "at least cap".
   Digits: high expansions of x^2/m^2, x^3/m^3 by long division with b = 1 + m, remainders kept as
   base-m digit vectors (no overflow); low b-adic digits of -x^3/m^3 by the backward orbit
   r_{k+1} = r_k * b^{-1} mod m^3, digit_k = floor(b r_{k+1} / m^3); low b-adic digits of x^2/m^2 by
   the direct recursion p <- (p - d m^2)/b in __int128 (d = p mod b, since m^2 = 1 mod b).
   m < 2^40 assumed.  Distinctness by a bitmap over 0..m. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned long long u64;
typedef __int128 i128;

static uint8_t *bm = NULL; static u64 bmsize = 0;
static u64 *logv = NULL; static u64 nlog = 0; static int overflow = 0;
#define LOGMAX (1ull<<22)

static void bm_need(u64 m){ u64 sz=(m>>3)+2; if(sz>bmsize){ free(bm); bm=calloc(sz,1); bmsize=sz; if(!bm){fprintf(stderr,"oom\n"); exit(1);} } }
static void bm_clear(void){ if(overflow){ memset(bm,0,bmsize); overflow=0; } else { for(u64 i=0;i<nlog;i++) bm[logv[i]>>3]=0; } nlog=0; }
/* returns 1 if v already present; else inserts */
static int bm_ins(u64 v){ uint8_t bit=1u<<(v&7); if(bm[v>>3]&bit) return 1; bm[v>>3]|=bit; if(!overflow){ if(nlog<LOGMAX) logv[nlog++]=v; else overflow=1; } return 0; }

/* forward step for a remainder r < m^2 given as (r1,r0): returns digit, updates */
static inline u64 fwd2(u64 m, u64 *r1, u64 *r0){ u64 a=*r1,c=*r0; u64 t=a+c; u64 car = t>=m; *r1 = t - car*m; /* r0 stays */ (void)c; return a+car; }
/* forward step for r < m^3 given as (r2,r1,r0) */
static inline u64 fwd3(u64 m, u64 *r2, u64 *r1, u64 *r0){ u64 a=*r2,bb=*r1,c=*r0; u64 t1=bb+c; u64 c1=t1>=m; t1-=c1*m; u64 t2=a+bb+c1; u64 c2=t2>=m; t2-=c2*m; *r2=t2; *r1=t1; *r0=c; return a+c2; }
/* backward step: r <- r*(1 - m + m^2) mod m^3 */
static inline void bwd3(u64 m, u64 *r2, u64 *r1, u64 *r0){ long long a=*r2,bb=*r1,c=*r0; long long p0=c, p1=bb-c, p2=a-bb+c; /* normalise */
  long long M=(long long)m; long long br=0; if(p1<0){p1+=M; br=1;} p2-=br; while(p2<0)p2+=M; while(p2>=M)p2-=M; *r2=p2; *r1=p1; *r0=p0; }

static u64 J_end(u64 m, u64 x, u64 cap){
  u64 b=m+1; i128 q=(i128)m*m; i128 p=(i128)x*x; /* square low */
  i128 X=(i128)x*x*x; u64 r0=(u64)(X%m); X/=m; u64 r1=(u64)(X%m); u64 r2=(u64)(X/m); /* cube r_0 = x^3 */
  bm_clear(); u64 v=0;
  for(;;){ if(v>=cap) return cap;
    /* square digit v */
    i128 bb=(i128)b; i128 d=p%bb; if(d<0) d+=bb; p=(p-d*q)/bb; u64 ds=(u64)d;
    /* cube digit v: r_{v+1} then forward quotient */
    u64 s2=r2,s1=r1,s0=r0; bwd3(m,&s2,&s1,&s0); r2=s2;r1=s1;r0=s0; u64 a2=s2,a1=s1,a0=s0; u64 dc=fwd3(m,&a2,&a1,&a0);
    if(ds==dc) return v; if(bm_ins(ds)) return v; if(bm_ins(dc)) return v; v++; }
}
static u64 K_end(u64 m, u64 x, u64 cap, u64 L){
  /* high digits; precompute leading zeros by scanning first few digits */
  u64 sq1=(u64)(((i128)x*x)/m), sq0=(u64)(((i128)x*x)%m);
  i128 X=(i128)x*x*x; u64 c0=(u64)(X%m); X/=m; u64 c1=(u64)(X%m); u64 c2=(u64)(X/m);
  /* digit streams: sd(j), cd(j) for j>=1 */
  /* compute z2,z3 */
  u64 t1=sq1,t0=sq0; int z2=0; for(int j=1;j<=4;j++){ u64 d=fwd2(m,&t1,&t0); if(d==0 && z2==j-1) z2=j; }
  u64 u2=c2,u1=c1,u0=c0; int z3=0; for(int j=1;j<=6;j++){ u64 d=fwd3(m,&u2,&u1,&u0); if(d==0 && z3==j-1) z3=j; }
  bm_clear();
  u64 nexts=1, nextc=1; /* next digit index of each stream */
  u64 s1=sq1,s0=sq0,k2=c2,k1=c1,k0=c0;
  u64 lim = cap<L-1?cap:L-1;
  for(u64 u=0;;u++){
    if(u>lim) return lim>7?lim:7; /* distinct for all u<=lim */
    /* at this u, square digits up to u-3, cube digits up to u-4 */
    while((long long)nexts <= (long long)u-3){ u64 d=fwd2(m,&s1,&s0); if((long long)nexts>=z2+1){ if(bm_ins(d)){ u64 K=u-1; return K>7?K:7; } } nexts++; }
    while((long long)nextc <= (long long)u-4){ u64 d=fwd3(m,&k2,&k1,&k0); if((long long)nextc>=z3+1){ if(bm_ins(d)){ u64 K=u-1; return K>7?K:7; } } nextc++; }
  }
}
int main(void){
  logv=malloc(sizeof(u64)*LOGMAX);
  u64 m,x,cap; char line[256];
  while(fgets(line,sizeof line,stdin)){
    if(sscanf(line,"%llu %llu %llu",&m,&x,&cap)!=3) continue;
    u64 b=m+1, L=(b+4)/5; bm_need(m+1); overflow=1; bm_clear();
    u64 cJ = (cap==0||cap>L-1)? L-1 : cap;
    u64 J=J_end(m,x,cJ);
    u64 K=K_end(m,x,cap==0?L:cap,L);
    printf("%llu %llu %llu %llu\n",m,x,J,K); fflush(stdout);
  }
  return 0;
}
