/* Referee B, PR 94: exact ends J(x), K(x) from the definitions of [C12] (XII15 section 1).
   Input lines: "m x tag"; output: "m x tag J K capped" where capped=1 means an end reached CAPMAX < L-1.
   J: largest v <= L-1 such that the low v b-adic digits of x^2/m^2 and of -x^3/m^3 are 2v distinct values.
   K: largest u <= L-1 such that the forced digits (square digits z2+1..u-3 after the point of (x/m)^2,
      cube digits z3+1..u-4 of (x/m)^3) are distinct; K >= 7 by convention.
   Digits by long division (high) and by the b-adic recursion p <- (p - d q)/b (low); no digit formula used. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef __int128 i128; typedef unsigned __int128 u128;
#define TB 23
#define TS (1u<<TB)
#define CAPMAX 3000000LL
static uint32_t *tab; static uint32_t *used; static long nused;
static void tclear(void){ for(long i=0;i<nused;i++) tab[used[i]]=0; nused=0; }
/* insert value v (0..m), stored as v+1; return 1 if already present */
static int tins(uint64_t v){ uint32_t key=(uint32_t)(v+1); uint32_t hh=(uint32_t)((v*0x9E3779B97F4A7C15ull)>>(64-TB));
  while(tab[hh]){ if(tab[hh]==key) return 1; hh=(hh+1)&(TS-1);} tab[hh]=key; used[nused++]=hh; return 0; }
static int64_t mod_b(i128 p, int64_t b){ i128 r=p%b; if(r<0) r+=b; return (int64_t)r; }
int main(void){
  tab=calloc(TS,4); used=malloc(sizeof(uint32_t)*TS); if(!tab||!used) return 2;
  long long m,x; char tag[64];
  while(scanf("%lld %lld %63s",&m,&x,tag)==3){
    int64_t b=m+1; int64_t L=(b+4)/5; int64_t lim=L-1; int capped=0;
    if(lim>CAPMAX){ lim=CAPMAX; }
    i128 m2=(i128)m*m, m3=m2*m, X2=(i128)x*x, X3=X2*x;
    /* ---- J: low digits. q2=m^2 == 1 mod b, q3=m^3 == -1 mod b ---- */
    int64_t i2=mod_b(m2,b), i3=mod_b(m3,b);
    if(i2!=1 || i3!=b-1){ fprintf(stderr,"inverse assumption fails\n"); return 3; }
    i128 p2=X2, p3=-X3; int64_t J=lim; tclear();
    for(int64_t v=1; v<=lim+1; v++){ /* add digit position v-1 of both; if collision, J=v-1 */
      int64_t d2=mod_b(p2,b);                 /* d2 = p2 * inv(m^2) = p2 mod b */
      int64_t d3=mod_b(-p3,b);                /* d3 = p3 * inv(m^3) = -p3 mod b */
      p2=(p2-(i128)d2*m2)/b; p3=(p3-(i128)d3*m3)/b;
      int c=tins(d2); c|=tins(d3);
      if(c){ J=v-1; break; }
      if(v==lim+1) J=lim;
    }
    if(J>=lim && lim<L-1) capped=1;
    /* ---- K: high digits after the point ---- */
    /* digit sequences: sq[j], j>=1 ; cu[j], j>=1 ; compute on the fly */
    u128 r2=(u128)X2, r3=(u128)X3; /* x<m so x^2<m^2, x^3<m^3 */
    /* leading zeros */
    int64_t z2=0,z3=0;
    /* We need digit j of square for j up to u-3 and cube for j up to u-4. Generate sequentially. */
    int64_t sqpos=0, cupos=0; int64_t sqdig=0, cudig=0;
    /* first determine z2, z3 by generating the first 3 digits of each, store them */
    int64_t sqfirst[4], cufirst[4];
    { u128 r=r2; for(int j=1;j<=3;j++){ u128 t=r*(u128)b; sqfirst[j]=(int64_t)(t/(u128)m2); r=t%(u128)m2; }
      u128 s=r3; for(int j=1;j<=3;j++){ u128 t=s*(u128)b; cufirst[j]=(int64_t)(t/(u128)m3); s=t%(u128)m3; } }
    while(z2<3 && sqfirst[z2+1]==0) z2++;
    while(z3<3 && cufirst[z3+1]==0) z3++;
    if(z2>1||z3>2){ fprintf(stderr,"zeros %lld %lld %lld %lld\n",m,x,(long long)z2,(long long)z3); return 4; }
    tclear(); int64_t K=-1;
    int64_t ulim = (L-1>CAPMAX)?CAPMAX:L-1;
    for(int64_t u=1; u<=ulim+1; u++){
      int c=0;
      /* square digit j=u-3 enters when u-3 >= z2+1 */
      if(u-3>=z2+1){ while(sqpos<u-3){ u128 t=r2*(u128)b; sqdig=(int64_t)(t/(u128)m2); r2=t%(u128)m2; sqpos++; } c|=tins(sqdig); }
      if(u-4>=z3+1){ while(cupos<u-4){ u128 t=r3*(u128)b; cudig=(int64_t)(t/(u128)m3); r3=t%(u128)m3; cupos++; } c|=tins(cudig); }
      if(c){ K=u-1; break; }
      if(u==ulim+1) K=ulim;
    }
    if(K<7) K=7;
    if(K>=ulim && ulim<L-1) capped=1;
    printf("%lld %lld %s %lld %lld %d\n",m,x,tag,(long long)J,(long long)K,capped);
  }
  return 0;
}
