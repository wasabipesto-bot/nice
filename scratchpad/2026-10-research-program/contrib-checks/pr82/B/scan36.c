/* Referee B, PR 82: exhaustive square-cube scan of one LOW end.  For every cube position k = -1 ... -K, the cube
   label v = C(k) (mixed radix base m), the unique square position class with S(p) = v (closed form of the low
   square label: v = N + [N >= s], N = [m-1-q2 + (p+1)s]_m), the least p >= 2 in it, and l(k) = max(|k|, p+3) =
   the least window length containing both.  Prints the minimum of l over all k (and the k, p), plus every pair
   with l <= LIM.  usage: scan36 m x K LIM */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64; typedef int64_t i64;
static u64 m;
static void cmul_binv(u64 *y){ u64 y0=y[0],y1=y[1],y2=y[2]; i64 t1=(i64)y1-(i64)y0, br=0; if(t1<0){t1+=m;br=1;}
  i64 t2=(i64)y2-(i64)y1+(i64)y0-br; while(t2<0) t2+=m; while(t2>=(i64)m) t2-=m; y[1]=(u64)t1; y[2]=(u64)t2; }
static inline u64 clabel(const u64 *y){ u64 s=y[1]+y[2]; return y[2] + ((s>=m) || (s==m-1 && y[0]+y[1]>=m)); }
static u64 gcd(u64 a,u64 b){ while(b){u64 t=a%b;a=b;b=t;} return a; }
static i64 inv(i64 a,i64 n){ i64 t=0,nt=1,r=n,nr=a%n; while(nr){ i64 q=r/nr,tmp; tmp=t-q*nt;t=nt;nt=tmp; tmp=r-q*nr;r=nr;nr=tmp;} if(t<0) t+=n; return t; }
int main(int argc,char**argv){
  m=strtoull(argv[1],0,10); u64 x=strtoull(argv[2],0,10); u64 K=strtoull(argv[3],0,10); u64 LIM=strtoull(argv[4],0,10);
  u128 X=(u128)x*x*x, x2=(u128)x*x; u64 q2=(u64)(x2/m), s=(u64)(x2%m); u64 g=gcd(s,m), mg=m/g;
  u64 is=(u64)inv((i64)((s/g)%mg),(i64)mg); u64 base=m-1-q2;
  u64 y[3]; y[0]=(u64)(X%m); y[1]=(u64)((X/m)%m); y[2]=(u64)(X/((u128)m*m)); cmul_binv(y); /* k=-1 */
  u64 best=~0ULL, bk=0, bp=0, nhit=0;
  printf("# m=%llu x=%llu s=%llu q2=%llu g=%llu K=%llu LIM=%llu\n",(unsigned long long)m,(unsigned long long)x,(unsigned long long)s,(unsigned long long)q2,(unsigned long long)g,(unsigned long long)K,(unsigned long long)LIM); fflush(stdout);
  for(u64 k=1;k<=K;k++){
    u64 v=clabel(y);
    for(int c=0;c<2;c++){
      u64 N; if(c==0){ if(v>=s) continue; N=v; } else { if(v<s+1) continue; N=v-1; }
      u64 rhs=(N+m-base)%m; if(rhs%g) continue;
      u64 r=(u64)(((u128)(rhs/g)*is)%mg);      /* p+1 = r mod mg */
      u64 p = (r>=3)? r-1 : r-1+mg; while(p<2) p+=mg;
      u64 l = k > p+3 ? k : p+3;
      if(l<best){best=l;bk=k;bp=p;}
      if(l<=LIM){ nhit++; if(nhit<=20) printf("HIT k=-%llu p=%llu v=%llu l=%llu\n",(unsigned long long)k,(unsigned long long)p,(unsigned long long)v,(unsigned long long)l); }
    }
    cmul_binv(y);
    if((k & ((1ULL<<32)-1))==0){ printf("# progress k=%llu best=%llu\n",(unsigned long long)k,(unsigned long long)best); fflush(stdout);}
  }
  printf("# min l=%llu at k=-%llu p=%llu ; hits with l<=LIM: %llu\n# done\n",(unsigned long long)best,(unsigned long long)bk,(unsigned long long)bp,(unsigned long long)nhit);
  return 0; }
