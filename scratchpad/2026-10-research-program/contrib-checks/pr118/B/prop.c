/* PR118 referee B, item (7): exact proportion, per residue class mod b-1 of the length interval, of n with exactly b/2
   digits < b/2 in the ordinary base-b words of n^2 and n^3 together; b = 2^k, k = 2,3,5 (exhaustive). */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned __int128 u128;
static int bitlen(u128 x){ int l=0; while(x){ x>>=1; l++; } return l; }
static int len_b(u128 x,int k){ return (bitlen(x)+k-1)/k; }
static int f(u128 n,int k){ return len_b(n*n,k)+len_b(n*n*n,k); }
static int popc(u128 x){ return __builtin_popcountll((unsigned long long)x)+__builtin_popcountll((unsigned long long)(x>>64)); }
int main(int argc,char**argv){ int k=atoi(argv[1]); long b=1L<<k; long c=b-1;
  /* interval: f nondecreasing; find lo = min n with f>=b, hi = min n with f>=b+1 */
  u128 lo=1,hi=1; while(f(hi,k)<b) hi*=2; { u128 L=hi/2>0?hi/2:1, H=hi; while(L<H){ u128 m=(L+H)/2; if(f(m,k)>=b) H=m; else L=m+1;} lo=L; }
  u128 h2=lo; while(f(h2,k)<b+1) h2*=2; { u128 L=lo, H=h2; while(L<H){ u128 m=(L+H)/2; if(f(m,k)>=b+1) H=m; else L=m+1;} hi=L; }
  /* masks of top bits of each digit */
  u128 mask=0; for(int i=0;i<128/k;i++) mask |= ((u128)1)<<(i*k+k-1);
  long *tot=calloc(c,sizeof(long)), *hit=calloc(c,sizeof(long)); int w2=len_b(lo*lo,k), w3=len_b(lo*lo*lo,k);
  printf("b=%ld interval [%llu,%llu) size %llu, w2=%d w3=%d (last: %d %d)\n",b,(unsigned long long)lo,(unsigned long long)hi,(unsigned long long)(hi-lo),w2,w3,len_b((hi-1)*(hi-1),k),len_b((hi-1)*(hi-1)*(hi-1),k));
  for(u128 n=lo;n<hi;n++){ u128 s=n*n, t=s*n; int ws=len_b(s,k), wt=len_b(t,k);
    u128 ms = ws*k>=128? mask : (mask & ((((u128)1)<<(ws*k))-1)); u128 mt = wt*k>=128? mask : (mask & ((((u128)1)<<(wt*k))-1));
    int high = popc(s&ms)+popc(t&mt); int low = ws+wt-high; long r=(long)(n%c); tot[r]++; if(low==b/2) hit[r]++; }
  double mn=1e9,mx=0,smn=1e9,smx=0; long T=0,Hh=0,ST=0,SH=0; int nsieve=0;
  for(long r=0;r<c;r++){ if(!tot[r]) continue; double p=(double)hit[r]/tot[r]*sqrt((double)b); T+=tot[r]; Hh+=hit[r]; if(p<mn)mn=p; if(p>mx)mx=p;
    if(((r*r)%c)*(r+1)%c==0){ nsieve++; ST+=tot[r]; SH+=hit[r]; if(p<smn)smn=p; if(p>smx)smx=p; } }
  printf("  all classes: sqrt(b)*P overall %.4f, per class min %.4f max %.4f\n",(double)Hh/T*sqrt((double)b),mn,mx);
  printf("  sieve (%d classes, %ld n): sqrt(b)*P overall %.4f, per class min %.4f max %.4f ; .79 for reference\n",nsieve,ST,(double)SH/ST*sqrt((double)b),smn,smx);
  return 0; }
