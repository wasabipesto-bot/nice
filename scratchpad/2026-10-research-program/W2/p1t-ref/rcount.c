/* Referee's own counter (written from the definition, not from W2/p1t or W2/p1c*).
   T_k(b) = #{r mod b^k : low k digits of r^2 and r^3 (2k digits) pairwise distinct}.
   Depth-first tree; every child's new digits are read off x^2 mod b^(i+1) and x^3 mod b^(i+1)
   computed directly (u64; the program refuses b, K with b^(2K) >= 2^63).
   usage: rcount B1 B2 K [classes]
   Output per base: "b T_1 .. T_K | for each level i (2i<b, i<K): exc_i = T_{i+1}-(b-2i)T_i".
   With 'classes' and b = 2Q (Q = q or q^2, q >= 5 prime), also per level i the class tallies:
   unit, and even class m = min(v2(r mod 2^i), i): N, sum ch, excess sum ch - (b-2i)N,
   and the minimum loss over unit nodes (Lemma 2 says >= 2i). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64;
#define MAXK 8
static int b, K, cls;
static u64 pw[2*MAXK+2];
static u64 T[MAXK+1];
static int ds[MAXK], dc[MAXK];
/* class tallies: [level][class] class 0 = unit, 1..K = even with m */
static u64 cN[MAXK+1][MAXK+2], cS[MAXK+1][MAXK+2];
static long minUnitL[MAXK+1];

static void dfs(u64 r, int i){ /* r is a node at depth i (mod b^i), letters ds,dc[0..i-1] */
  T[i]++;
  if(i==K) return;
  u64 M=pw[i+1], ch=0;
  for(int t=0;t<b;t++){
    u64 x=r+(u64)t*pw[i];
    u64 s=(x*x)%M; u64 c=(s*x)%M;
    int d2=(int)(s/pw[i]), d3=(int)(c/pw[i]);
    if(d2==d3) continue;
    int ok=1;
    for(int j=0;j<i;j++){ if(ds[j]==d2||dc[j]==d2||ds[j]==d3||dc[j]==d3){ok=0;break;} }
    if(!ok) continue;
    ch++;
    ds[i]=d2; dc[i]=d3;
    dfs(x,i+1);
  }
  if(cls && i>=1){
    int k;
    if(r&1) k=0; else { u64 mask=(i>=63)?~0ULL:((1ULL<<i)-1); u64 rr=r&mask; int m=0; if(rr==0) m=i; else while(!((rr>>m)&1)) m++; k=m; }
    cN[i][k]++; cS[i][k]+=ch;
    if(k==0){ long L=b-(long)ch; if(L<minUnitL[i]) minUnitL[i]=L; }
  }
}
int main(int argc,char**argv){
  if(argc<4){fprintf(stderr,"usage\n");return 1;}
  int B1=atoi(argv[1]),B2=atoi(argv[2]); K=atoi(argv[3]); cls=(argc>4);
  if(K>MAXK) return 1;
  for(b=B1;b<=B2;b++){
    if(b<3) continue;
    pw[0]=1; int bad=0;
    for(int j=1;j<=2*K;j++){ pw[j]=pw[j-1]*b; if(pw[j]/b!=pw[j-1] || pw[j]>(1ULL<<63)) {bad=1;break;} }
    if(bad){ printf("%d SKIP overflow\n",b); continue; }
    memset(T,0,sizeof T); memset(cN,0,sizeof cN); memset(cS,0,sizeof cS);
    for(int j=0;j<=K;j++) minUnitL[j]=1000000;
    T[0]=0;
    for(int r0=0;r0<b;r0++){
      u64 s=((u64)r0*r0)%b, c=(s*r0)%b;
      if(s==c) continue;
      ds[0]=(int)s; dc[0]=(int)c;
      dfs((u64)r0,1);
    }
    printf("%d",b);
    for(int j=1;j<=K;j++) printf(" %llu",(unsigned long long)T[j]);
    printf(" |");
    for(int i=1;i<K;i++){ if(2*i>=b) break;
      long long exc=(long long)T[i+1]-(long long)(b-2*i)*(long long)T[i];
      printf(" exc%d=%lld",i,exc);
    }
    printf("\n");
    if(cls){
      for(int i=1;i<K;i++){ if(2*i>=b) break;
        printf("  cls b=%d i=%d unit N=%llu S=%llu exc=%lld minL=%ld",b,i,(unsigned long long)cN[i][0],(unsigned long long)cS[i][0],
          (long long)cS[i][0]-(long long)(b-2*i)*(long long)cN[i][0],minUnitL[i]);
        for(int m=1;m<=i;m++) printf(" | m=%d N=%llu S=%llu exc=%lld",m,(unsigned long long)cN[i][m],(unsigned long long)cS[i][m],
          (long long)cS[i][m]-(long long)(b-2*i)*(long long)cN[i][m]);
        printf("\n");
      }
    }
    fflush(stdout);
  }
  return 0;
}
