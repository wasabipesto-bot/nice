/* PR 140 referee B: exact first-collision ends J, K from the F12S definitions (Defs.lean).
 * Written from the mathematics; no contributed code used.
 *
 * b = m+1.  High end: fracDig n of x^2/m^2 (n >= z2+1) and of x^3/m^3 (n >= z3+1),
 *   HighOK(u) = squares at n in [z2+1, u-3] and cubes at n in [z3+1, u-4] jointly distinct.
 *   uf = first u with HighOK(u) false; K = uf-1 (capped).  Long-high iff HighOK(bar), i.e. uf-1 >= bar.
 * Low end: b-adic digits 0..v-1 of y = x^2/m^2 and z = -x^3/m^3, LowOK(v) = jointly distinct.
 *   vf = first v with LowOK(v) false; J = vf-1.  Long-low iff vf-1 >= bar.
 * Limb recurrences in base m (all limbs < m):
 *   frac x^2/m^2: R = r1*m + r0, r0 fixed; t = r1+r0, c=[t>=m]; digit = r1 + c; r1 = t - c*m.
 *   frac x^3/m^3: R = r2 m^2 + r1 m + r0; t1 = r1+r0 (c1); t2 = r2+r1+c1 (c2); digit = r2 + c2.
 *   b-adic x^2/m^2: p0 = x^2, d = p mod b, p <- (p - d m^2)/b; from n = 2 on p = -P, P = r1 m + r0 in [0,m^2):
 *     d = (r1 - r0) mod b; r1 <- (r1 - r0) mod m.
 *   b-adic -x^3/m^3: P = x^3 in [0, m^3): d = (r0 - r1 + r2) mod b; s1 = r1 - r0 (+m, b1); s2 = r2 - s1 - b1 (+m, b2).
 * usage: ends one m x cap      -> prints vf uf (each capped at cap+1)
 *        ends exh m lo hi T    -> for x in [lo,hi): histogram of max end; lists x with an end >= T
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;

static uint8_t *bits; static u64 *ins; static u64 nins; static int noins; static u64 nbytes;
static u64 collV; static int collKind;
static inline int seen(u64 v){ return (bits[v>>3]>>(v&7))&1; }
static inline void mark(u64 v){ bits[v>>3] |= (uint8_t)(1u<<(v&7)); if(!noins) ins[nins++] = v; }
static void clearall(void){ if(noins){ memset(bits,0,nbytes); return; } for(u64 i=0;i<nins;i++) bits[ins[i]>>3]=0; nins=0; }
/* insert a pair (two values) jointly; return 1 if a collision occurs */
static inline int add2(u64 a, int hasa, u64 b, int hasb){
  if(hasa){ if(seen(a)){ collV=a; collKind=0; return 1;} }
  if(hasb){ if(seen(b)){ collV=b; collKind=1; return 1;} if(hasa && a==b){ collV=b; collKind=2; return 1;} }
  if(hasa) mark(a); if(hasb) mark(b); return 0;
}
static int lead0(u128 b, u128 p, u128 q){ /* 0 if q <= b p ; 1 if q <= b^2 p ; else 2 */
  u128 c1 = (q + b - 1)/b;            /* q <= b p  <=> p >= ceil(q/b) */
  if(p >= c1) return 0;
  u128 c2 = (c1 + b - 1)/b;           /* q <= b^2 p <=> p >= ceil(ceil(q/b)/b) */
  if(p >= c2) return 1;
  return 2;
}
static u64 low_end(u64 m, u64 x, u64 cap){
  u64 b = m+1;
  /* y: first two digits directly */
  i128 p = (i128)x*x; i128 q2 = (i128)m*m;
  u64 dy[2];
  for(int n=0;n<2;n++){ i128 d = p % (i128)b; if(d<0) d += b; dy[n]=(u64)d; p = (p - d*q2)/(i128)b; }
  /* p <= 0 now */
  u128 P = (u128)(-p); u64 y1 = (u64)(P / m), y0 = (u64)(P % m);
  u128 X3 = (u128)x*x*x; u64 z0 = (u64)(X3 % m); u128 t = X3 / m; u64 z1 = (u64)(t % m), z2 = (u64)(t / m);
  for(u64 v=1; v<=cap+1; v++){
    u64 n = v-1, yd, zd;
    if(n<2) yd = dy[n];
    else { if(y1>=y0){ y1-=y0; yd=y1; } else { y1 = y1 + m - y0; yd = y1+1; } }
    /* z digit */
    { i128 dd = (i128)z0 - (i128)z1 + (i128)z2; dd %= (i128)b; if(dd<0) dd+=b; zd=(u64)dd;
      u64 s1,b1,s2,b2;
      if(z1>=z0){ s1=z1-z0; b1=0; } else { s1=z1+m-z0; b1=1; }
      u64 sub = s1 + b1;
      if(z2>=sub){ s2=z2-sub; b2=0; } else { s2=z2+m-sub; b2=1; }
      if(s2 + b2 != zd){ fprintf(stderr,"low cube identity fails m=%llu x=%llu n=%llu\n",(unsigned long long)m,(unsigned long long)x,(unsigned long long)n); exit(3);}
      z1=s1; z2=s2; }
    if(add2(yd,1,zd,1)){ clearall(); return v; }
  }
  clearall(); return cap+2;
}
static u64 high_end(u64 m, u64 x, u64 cap){
  u64 b = m+1;
  u128 X2 = (u128)x*x, Q2 = (u128)m*m, X3 = X2*x, Q3 = Q2*m;
  int zs = lead0(b, X2, Q2), zc = lead0(b, X3, Q3);
  u64 s1 = (u64)(X2 / m), s0 = (u64)(X2 % m);
  u64 c0 = (u64)(X3 % m); u128 t = X3 / m; u64 c1 = (u64)(t % m), c2 = (u64)(t / m);
  u64 sqpos = 0, cupos = 0; u64 sqd=0, cud=0;
  for(u64 u=1; u<=cap+1; u++){
    int hs=0, hc=0;
    /* new square position u-3, new cube position u-4 (if >= 1); advance sequences in order */
    if(u>=4){ u64 n=u-3; while(sqpos<n){ u64 tt=s1+s0, c=0; if(tt>=m){tt-=m;c=1;} sqd=s1+c; s1=tt; sqpos++; }
      if(n >= (u64)zs+1) hs=1; }
    if(u>=5){ u64 n=u-4; while(cupos<n){ u64 t1=c1+c0, k1=0; if(t1>=m){t1-=m;k1=1;} u64 t2=c2+c1+k1, k2=0; if(t2>=m){t2-=m;k2=1;} cud=c2+k2; c1=t1; c2=t2; cupos++; }
      if(n >= (u64)zc+1) hc=1; }
    if(add2(sqd,hs,cud,hc)){ clearall(); return u; }
  }
  clearall(); return cap+2;
}
int main(int argc, char**argv){
  if(argc<4){ fprintf(stderr,"usage\n"); return 1; }
  u64 m = strtoull(argv[2],0,10); u64 bar = (m+9)/10;
  nbytes=(m+1)/8+2; bits = calloc(nbytes,1);
  if(!strcmp(argv[1],"one")){
    u64 x = strtoull(argv[3],0,10); u64 cap = argc>4? strtoull(argv[4],0,10): bar;
    noins = 1;
    u64 vf = low_end(m,x,cap); u64 lv=collV; int lk=collKind;
    u64 uf = high_end(m,x,cap); u64 hv=collV; int hk=collKind;
    printf("lowcoll value=%llu kind=%d highcoll value=%llu kind=%d\n",(unsigned long long)lv,lk,(unsigned long long)hv,hk);
    printf("m=%llu x=%llu bar=%llu vf=%llu uf=%llu J=%llu K=%llu longlow=%d longhigh=%d\n",
      (unsigned long long)m,(unsigned long long)x,(unsigned long long)bar,(unsigned long long)vf,(unsigned long long)uf,
      (unsigned long long)(vf-1),(unsigned long long)(uf-1),(int)(vf-1>=bar),(int)(uf-1>=bar));
    return 0;
  }
  if(!strcmp(argv[1],"exh")){
    u64 lo=strtoull(argv[3],0,10), hi=strtoull(argv[4],0,10), T=strtoull(argv[5],0,10);
    ins = malloc(sizeof(u64)*(2*bar+8));
    u64 hist[64]={0}; u64 maxe=0, maxx=0; u64 tot=0;
    for(u64 x=lo;x<hi;x++){
      u64 vf=low_end(m,x,bar), uf=high_end(m,x,bar);
      u64 J=vf-1, K=uf-1, e = J>K?J:K; tot+=vf+uf;
      int lg=0; while((1ull<<(lg+1))<=e) lg++; hist[lg]++;
      if(e>maxe){maxe=e;maxx=x;}
      if(J>=T||K>=T) printf("x=%llu J=%llu K=%llu%s\n",(unsigned long long)x,(unsigned long long)J,(unsigned long long)K,(J>=bar||K>=bar)?" LONG":"");
      if((x & 0xFFFFF)==0){ fprintf(stderr,"progress x=%llu\n",(unsigned long long)x); fflush(stdout);}
    }
    printf("DONE m=%llu lo=%llu hi=%llu bar=%llu maxend=%llu at x=%llu steps=%llu\n",(unsigned long long)m,(unsigned long long)lo,(unsigned long long)hi,(unsigned long long)bar,(unsigned long long)maxe,(unsigned long long)maxx,(unsigned long long)tot);
    for(int i=0;i<64;i++) if(hist[i]) printf("hist [2^%d,2^%d): %llu\n",i,i+1,(unsigned long long)hist[i]);
    return 0;
  }
  return 1;
}
