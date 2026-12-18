/* Referee B, PR 82: brute force over ALL digits 0 < x < m of the label-distinctness end.
   e_hi(x) = largest l such that the labels
        squares S(p), 2 <= p <= l-3 ; cubes C(k), 2 <= k <= l-5      (high)
   are pairwise distinct; e_lo(x) the same with cubes C(k), -l <= k <= -1 (low; squares
   S(p) = digit p of the b-adic x^2/m^2 for p >= 2).  Labels by mixed-radix (base m) arithmetic:
   Y = [X b^k] mod m^3 = y0 + y1 m + y2 m^2,  C = floor(b Y / m^3);  Y2 = z0 + z1 m, S = floor(b Y2/m^2).
   usage: ends m capfrac recfrac skip x0 x1   (skip=1: skip x with m/g <= E-5, exact square period)
          ends m dump x n                      (print first n labels of each kind, for validation) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef uint64_t u64; typedef int64_t i64;
static u64 m;
static inline void cmul_b(u64 *y){ /* Y*b = Y + mY */
  u64 y0=y[0],y1=y[1],y2=y[2]; u64 t1=y1+y0, c1=0; if(t1>=m){t1-=m;c1=1;}
  u64 t2=y2+y1+c1; while(t2>=m) t2-=m; y[1]=t1; y[2]=t2; }
static inline void cmul_binv(u64 *y){ /* Y*(1-m+m^2) */
  u64 y0=y[0],y1=y[1],y2=y[2]; i64 t1=(i64)y1-(i64)y0, br=0; if(t1<0){t1+=m;br=1;}
  i64 t2=(i64)y2-(i64)y1+(i64)y0-br; while(t2<0) t2+=m; while(t2>=(i64)m) t2-=m; y[1]=(u64)t1; y[2]=(u64)t2; }
static inline u64 clabel(const u64 *y){ u64 s=y[1]+y[2]; return y[2] + ((s>=m) || (s==m-1 && y[0]+y[1]>=m)); }
static inline void smul_b(u64 *z){ u64 t=z[1]+z[0]; if(t>=m) t-=m; z[1]=t; }
static inline void smul_binv(u64 *z){ i64 t=(i64)z[1]-(i64)z[0]; if(t<0) t+=m; z[1]=(u64)t; }
static inline u64 slabel(const u64 *z){ return z[1] + (z[0]+z[1]>=m); }
static void split3(u128 Y,u64 *y){ y[0]=(u64)(Y%m); Y/=m; y[1]=(u64)(Y%m); y[2]=(u64)(Y/m); }
static void split2(u128 Y,u64 *z){ z[0]=(u64)(Y%m); z[1]=(u64)(Y/m); }
static u64 gcd(u64 a,u64 b){ while(b){u64 t=a%b;a=b;b=t;} return a; }

static u64 *bm; static uint32_t *touched; static u64 ntouch;
static inline int ins(u64 v){ u64 w=v>>6, bit=1ULL<<(v&63); if(bm[w]&bit) return 1; bm[w]|=bit; touched[ntouch++]=(uint32_t)v; return 0; }
static void clr(void){ for(u64 i=0;i<ntouch;i++) bm[touched[i]>>6]=0; ntouch=0; }

/* returns e = largest l (<= cap) with distinct label set; hi=1 high end, 0 low end */
static u64 end_len(u64 x,int hi,u64 cap){
  u128 M3=(u128)m*m*m, M2=(u128)m*m; u128 X=(u128)x*x*x; u128 x2=(u128)x*x;
  u64 y[3], z[2];
  split3(X,y); split2(x2,z);
  if(hi){ cmul_b(y); cmul_b(y); /* k=2 */  smul_b(z); /* p=2: x^2 b^(p-1) */ }
  else { cmul_binv(y); /* k=-1 */ split2((M2-x2)%M2,z); smul_binv(z); smul_binv(z); smul_binv(z); /* -x^2 b^-3 */ }
  (void)M3;
  u64 l; int bad=0;
  for(l=1;l<=cap;l++){
    if(l>=5){ if(ins(slabel(z))){bad=1;break;} if(hi) smul_b(z); else smul_binv(z); }
    if(hi){ if(l>=7){ if(ins(clabel(y))){bad=1;break;} cmul_b(y);} }
    else { if(ins(clabel(y))){bad=1;break;} cmul_binv(y); }
  }
  clr();
  return bad? l-1 : cap;
}

int main(int argc,char**argv){
  m=strtoull(argv[1],0,10);
  if(argc>2 && !strcmp(argv[2],"dump")){
    u64 x=strtoull(argv[3],0,10); int n=atoi(argv[4]);
    u128 X=(u128)x*x*x, x2=(u128)x*x, M2=(u128)m*m; u64 y[3],z[2];
    split3(X,y); cmul_b(y); cmul_b(y); printf("CH");
    for(int k=2;k<2+n;k++){ printf(" %llu",(unsigned long long)clabel(y)); cmul_b(y);} printf("\n");
    split3(X,y); cmul_binv(y); printf("CL");
    for(int k=1;k<=n;k++){ printf(" %llu",(unsigned long long)clabel(y)); cmul_binv(y);} printf("\n");
    split2(x2,z); smul_b(z); printf("SH");
    for(int p=2;p<2+n;p++){ printf(" %llu",(unsigned long long)slabel(z)); smul_b(z);} printf("\n");
    split2((M2-x2)%M2,z); smul_binv(z); smul_binv(z); smul_binv(z); printf("SL");
    for(int p=2;p<2+n;p++){ printf(" %llu",(unsigned long long)slabel(z)); smul_binv(z);} printf("\n");
    return 0; }
  double capf=atof(argv[2]), recf=atof(argv[3]); int skip=atoi(argv[4]);
  u64 x0=strtoull(argv[5],0,10), x1=strtoull(argv[6],0,10);
  u64 E=(u64)ceil(0.09*(double)m); while(100*E < 9*m) E++; while(100*(E-1) >= 9*m) E--; /* exact ceil(9m/100) */
  u64 Lp=(92*m+99)/100;
  u64 cap=(u64)(capf*m); if(cap<Lp) cap=Lp;
  u64 rec=(u64)(recf*m);
  bm=calloc((m+1)/64+2,8); touched=malloc(sizeof(uint32_t)*(2*cap+16));
  u64 nskip=0, ntest=0, nreachE_hi=0, nreachE_lo=0, nreachL_hi=0, nreachL_lo=0, maxh=0,maxl=0,amaxh=0,amaxl=0;
  u64 hist[21]={0};
  printf("# m=%llu E=%llu Lp=%llu cap=%llu rec=%llu skip=%d x=[%llu,%llu)\n",(unsigned long long)m,(unsigned long long)E,(unsigned long long)Lp,(unsigned long long)cap,(unsigned long long)rec,skip,(unsigned long long)x0,(unsigned long long)x1);
  fflush(stdout);
  for(u64 x=x0;x<x1;x++){
    if(x==0||x>=m) continue;
    u64 s=(u64)(((u128)x*x)%m); u64 g=gcd(s,m); if(g==0) g=m;
    if(skip && m/g <= E-5){ nskip++; continue; }
    ntest++;
    u64 eh=end_len(x,1,cap), el=end_len(x,0,cap);
    if(eh>maxh){maxh=eh;amaxh=x;} if(el>maxl){maxl=el;amaxl=x;}
    u64 e=eh>el?eh:el; int bin=(int)(20.0*(double)e/(double)m*10.0); if(bin>20) bin=20; hist[bin]++;
    if(eh>=E) nreachE_hi++; if(el>=E) nreachE_lo++; if(eh>=Lp) nreachL_hi++; if(el>=Lp) nreachL_lo++;
    if(eh>=rec||el>=rec) { printf("R %llu g=%llu eh=%llu el=%llu ehf=%.5f elf=%.5f\n",(unsigned long long)x,(unsigned long long)g,(unsigned long long)eh,(unsigned long long)el,(double)eh/m,(double)el/m); fflush(stdout);}
  }
  printf("# tested=%llu skipped(m/g<=E-5)=%llu reachE_hi=%llu reachE_lo=%llu reachLp_hi=%llu reachLp_lo=%llu\n",(unsigned long long)ntest,(unsigned long long)nskip,(unsigned long long)nreachE_hi,(unsigned long long)nreachE_lo,(unsigned long long)nreachL_hi,(unsigned long long)nreachL_lo);
  printf("# max_hi=%llu (%.6f m) at x=%llu ; max_lo=%llu (%.6f m) at x=%llu\n",(unsigned long long)maxh,(double)maxh/m,(unsigned long long)amaxh,(unsigned long long)maxl,(double)maxl/m,(unsigned long long)amaxl);
  printf("# hist of max(eh,el)/m in bins of 0.005:"); for(int i=0;i<21;i++) printf(" %llu",(unsigned long long)hist[i]); printf("\n# done\n");
  return 0;
}
