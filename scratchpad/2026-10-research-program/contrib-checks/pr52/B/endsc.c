/* Referee B, PR 52: exhaustive end lengths in base b = 4*3^J + 1, my own derivation (see ends.py, FIRST.md).
   For every digit x in [1, m-1]:
     Jlow(x): v <= Jlow(x) for any nice [a]^u[x]^v  (first repeat among the low digits of x^2/m^2, -x^3/m^3, b-adic)
     Khi(x):  u <= Khi(x) for any nice [x]^u[c]^v  (first repeat among the leading fractional base-b digits of
              x^2/m^2 and x^3/m^3, leading zeros skipped, plus the carry margin: u <= max(k2,k3)+2, 0-based)
   Build: cc -O2 -DJJ=14 endsc.c -o endsc14 ; run: ./endsc14 [PRINT_THRESHOLD] [XLO XHI]
   Output: max J, max K, the digits attaining them, every x with J or K >= threshold, sum vs L.            */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned long long u64; typedef __int128 i128;
#ifndef JJ
#define JJ 6
#endif
static u64 pow3(int j){u64 r=1;while(j--)r*=3;return r;}
static u64 M_; static u64 *bm; static u64 *lst; static u64 nl;
static inline int seen(u64 d){u64 w=d>>6,bit=1ULL<<(d&63); if(bm[w]&bit) return 1; bm[w]|=bit; lst[nl++]=d; return 0;}
static inline void clr(void){for(u64 i=0;i<nl;i++){u64 d=lst[i];bm[d>>6]&=~(1ULL<<(d&63));} nl=0;}

int main(int argc,char**argv){
  const u64 m=4*pow3(JJ); M_=m; const u64 b=m+1; const u64 L=(b+4)/5;
  u64 thr = argc>1? strtoull(argv[1],0,10) : L/8;
  u64 xlo = argc>3? strtoull(argv[2],0,10):1, xhi = argc>3? strtoull(argv[3],0,10): m-1;
  bm=calloc((m+64)/64+1,8); lst=malloc(sizeof(u64)*(2*L+16));
  u64 cap=L; /* never need more than L indices */
  u64 maxJ=0,argJ=0,maxK=0,argK=0, nJcap=0,nKcap=0;
  printf("J=%d m=%llu b=%llu L=%llu ceilL2=%llu thr=%llu range [%llu,%llu]\n",JJ,m,b,L,(L+1)/2,thr,xlo,xhi);
  for(u64 x=xlo;x<=xhi;x++){
    /* ---------- low end ---------- */
    u64 Jx=cap; int done=0;
    { /* exact positions: square 0,1 ; cube 0,1,2 */
      i128 n2=(i128)x*x, n3=-(i128)x*x*x; i128 M2=(i128)m*m, M3=(i128)m*m*m;
      u64 ds2[2], ds3[3];
      for(int k=0;k<3;k++){
        if(k<2){ i128 d=n2% (i128)b; if(d<0)d+=b; ds2[k]=(u64)d; n2=(n2-d*M2)/(i128)b; }
        { i128 d=(-n3)%(i128)b; if(d<0)d+=b; ds3[k]=(u64)d; n3=(n3-d*M3)/(i128)b; }
      }
      /* square lambda_K, K=3: lambda_0 = -x^2 mod m^2, times (1-m) three times */
      u64 v2 = m*m - x*x; u64 sa=v2/m, sb=v2%m;
      for(int t=0;t<3;t++){ sa = (sa>=sb)? sa-sb : sa+m-sb; }
      /* cube lambda_K, K=4: lambda_0 = x^3 mod m^3, times (1-m+m^2) four times */
      i128 X=(i128)x*x*x; u64 cg=(u64)(X%(i128)m); i128 Q=X/(i128)m; u64 cb=(u64)(Q%(i128)m); u64 ca=(u64)(Q/(i128)m);
      #define CSTEP { long long t1=(long long)cb-(long long)cg; int br=0; if(t1<0){t1+=m;br=1;} \
                      long long t2=(long long)ca-(long long)cb+(long long)cg-br; while(t2<0)t2+=m; while(t2>=(long long)m)t2-=m; \
                      cb=(u64)t1; ca=(u64)t2; }
      for(int t=0;t<4;t++) CSTEP
      for(u64 k=0;k<cap;k++){
        u64 d2,d3;
        if(k<2) d2=ds2[k]; else { d2 = sa + (sa+sb>=m); sa = (sa>=sb)? sa-sb : sa+m-sb; }
        if(k<3) d3=ds3[k]; else { d3 = ca + (ca+cb+(cb+cg>=m) >= m); CSTEP }
        if(seen(d2)||seen(d3)){ Jx=k; done=1; break; }
      }
      clr();
    }
    /* ---------- high end ---------- */
    u64 Kx=cap;
    {
      u64 x2=x*x; u64 ha=x2/m, hb=x2%m;               /* mu_1 = x^2 */
      i128 X=(i128)x*x*x; u64 g=(u64)(X%(i128)m); i128 Q=X/(i128)m; u64 cb=(u64)(Q%(i128)m); u64 ca=(u64)(Q/(i128)m);
      int lz2=1,lz3=1; u64 rep=cap;
      u64 i;
      for(i=0;i<cap;i++){
        u64 d2 = ha + (ha+hb>=m);
        u64 d3 = ca + (ca+cb+(cb+g>=m) >= m);
        int hit=0;
        if(!(lz2 && d2==0)){ lz2=0; if(seen(d2)) hit=1; }
        if(!hit && !(lz3 && d3==0)){ lz3=0; if(seen(d3)) hit=1; }
        /* advance */
        ha = ha+hb; if(ha>=m) ha-=m;
        { u64 t=cb+g; int c1 = t>=m; if(c1) t-=m; u64 na=ca+cb+c1; if(na>=m) na-=m; if(na>=m) na-=m; cb=t; ca=na; }
        if(hit){ rep=i; break; }
      }
      clr();
      if(rep<cap){
        /* continue to find k2, k3: first index > rep with digit not in {0,m} in each expansion */
        u64 k2=cap,k3=cap;
        for(u64 i2=rep+1;i2<cap && (k2==cap||k3==cap);i2++){
          u64 d2 = ha + (ha+hb>=m);
          u64 d3 = ca + (ca+cb+(cb+g>=m) >= m);
          if(k2==cap && d2!=0 && d2!=m) k2=i2;
          if(k3==cap && d3!=0 && d3!=m) k3=i2;
          ha = ha+hb; if(ha>=m) ha-=m;
          { u64 t=cb+g; int c1 = t>=m; if(c1) t-=m; u64 na=ca+cb+c1; if(na>=m) na-=m; if(na>=m) na-=m; cb=t; ca=na; }
        }
        Kx = (k2>k3?k2:k3)+2; if(Kx>cap) Kx=cap;
      }
    }
    if(Jx>maxJ){maxJ=Jx;argJ=x;} if(Kx>maxK){maxK=Kx;argK=x;}
    if(Jx>=cap)nJcap++; if(Kx>=cap)nKcap++;
    if(Jx>=thr||Kx>=thr) printf("x=%llu J=%llu K=%llu\n",x,Jx,Kx);
    if(argc>4) printf("ALL %llu %llu %llu\n",x,Jx,Kx);
    if((x&((1ULL<<20)-1))==0){printf("PROGRESS x=%llu maxJ=%llu at %llu maxK=%llu at %llu\n",x,maxJ,argJ,maxK,argK);fflush(stdout);}
    if(Jx>=thr||Kx>=thr) fflush(stdout);
  }
  printf("DONE J=%d m=%llu L=%llu maxJ=%llu at %llu  maxK=%llu at %llu  capped J:%llu K:%llu  maxJ+maxK=%llu %s L\n",
    JJ,m,L,maxJ,argJ,maxK,argK,nJcap,nKcap,maxJ+maxK,(maxJ+maxK<L)?"<":">=");
  return 0;
}
