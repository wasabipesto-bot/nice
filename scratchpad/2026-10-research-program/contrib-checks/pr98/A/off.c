/* Referee A, PR 98: the off-line box sum of phase-box §1, written from the text.
   For each row, direction (L,N) and r <= cap: max over units u mod r (u = 0 when r = 1) of
   sum_{1<=i<=64, 1<=|j|<=64, L j != N i} W(i,|j|) * cost[ |Lj - Ni| * gcd(r, i + j u) ],
   W = 2 x_j Y / i^2 and cost[t] = [sqrt(t/Z0) - s]_+, both at scale 2^48, given as upper and
   lower integer bounds. Output: g d L N r lo hi (scale 2^48; hi rounded up, lo down). */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
static int gcdi(int a, int b){ if(a<0)a=-a; if(b<0)b=-b; while(b){int t=a%b;a=b;b=t;} return a; }
int main(void){
  int g,d,np,tmax;
  while(scanf("%d %d %d %d",&g,&d,&np,&tmax)==4){
    u64 *chi=malloc(sizeof(u64)*(tmax+1)), *clo=malloc(sizeof(u64)*(tmax+1));
    for(int t=0;t<=tmax;t++) if(scanf("%llu",&chi[t])!=1) return 2;
    for(int t=0;t<=tmax;t++) if(scanf("%llu",&clo[t])!=1) return 2;
    static u64 whi[65][65], wlo[65][65];
    for(int i=1;i<=64;i++)for(int j=1;j<=64;j++) if(scanf("%llu",&whi[i][j])!=1) return 2;
    for(int i=1;i<=64;i++)for(int j=1;j<=64;j++) if(scanf("%llu",&wlo[i][j])!=1) return 2;
    for(int p=0;p<np;p++){
      int L,N,cap; if(scanf("%d %d %d",&L,&N,&cap)!=3) return 2;
      int *gt=malloc(sizeof(int)*(cap+1));
      for(int r=1;r<=cap;r++){
        for(int t=0;t<r;t++) gt[t]=gcdi(r,t);
        u128 bh=0, bl=0;
        for(int u=0;u<r;u++){
          if(gt[u]!=1) continue;            /* r=1: gt[0]=1, u=0 */
          u128 sh=0, sl=0;
          for(int i=1;i<=64;i++) for(int s=-1;s<=1;s+=2) for(int jj=1;jj<=64;jj++){
            int j=s*jj;
            int del=L*j-N*i; if(del<0) del=-del;
            if(del==0) continue;
            long long res=((long long)i+(long long)j*u)%r; if(res<0) res+=r;
            int t=del*gt[res];
            if(t>tmax){ fprintf(stderr,"tmax\n"); return 3; }
            sh+=(u128)whi[i][jj]*chi[t];
            sl+=(u128)wlo[i][jj]*clo[t];
          }
          if(sh>bh) bh=sh;
          if(sl>bl) bl=sl;
        }
        u128 S=(u128)1<<48;
        u64 hi=(u64)((bh+S-1)/S), lo=(u64)(bl/S);
        printf("%d %d %d %d %d %llu %llu\n",g,d,L,N,r,lo,hi);
      }
      free(gt);
    }
    free(chi); free(clo);
  }
  return 0;
}
