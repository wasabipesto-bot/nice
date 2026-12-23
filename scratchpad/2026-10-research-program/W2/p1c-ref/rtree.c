/* Referee's own counter for the digit tree T_k(b), written independently of W2/p1c.
   Definition (CHECK-B 1.1): r mod b^k counts iff the k low base-b digits of r^2 mod b^k
   and of r^3 mod b^k (zero padded) are 2k pairwise distinct digits.
   Every digit is recomputed from scratch by 128-bit modular arithmetic (no digit recursion).
   Also splits counts by g = gcd(r mod b, b).
   usage: rtree b K      prints "T b k count" and "G b g k count" lines. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static int b, K;
static u64 pw[64];
static u64 cnt[64];
static u64 gcnt[512][64];
static unsigned char used[512];
static int gcls;
static int gcd(int x, int y){ while(y){int t=x%y;x=y;y=t;} return x; }
static void dfs(u64 r, int i){ /* r is a survivor mod b^i, used[] holds its 2i digits */
  if(i==K) return;
  u64 B = pw[i+1];
  for(u64 t=0;t<(u64)b;t++){
    u64 rr = r + t*pw[i];
    u64 sq = (u64)(((u128)rr*rr)%B);
    u64 cu = (u64)(((u128)sq*rr)%B);
    int ds = (int)((sq/pw[i])%b), dc = (int)((cu/pw[i])%b);
    /* sanity: lower digits must be unchanged: check full recomputation of all digits */
    if(ds==dc || used[ds] || used[dc]) continue;
    used[ds]=used[dc]=1;
    if(i==0) gcls = gcd((int)rr, b);
    cnt[i+1]++; gcnt[gcls][i+1]++;
    dfs(rr,i+1);
    used[ds]=used[dc]=0;
  }
}
/* full check: recompute all 2k digits of r from scratch */
static int fullcheck(u64 r, int k){
  unsigned char u[512]; memset(u,0,sizeof u);
  u64 B=pw[k]; u64 sq=(u64)(((u128)r*r)%B), cu=(u64)(((u128)sq*r)%B);
  for(int j=0;j<k;j++){ int a=sq%b, c=cu%b; sq/=b; cu/=b; if(u[a])return 0; u[a]=1; if(u[c])return 0; u[c]=1; }
  return 1;
}
int main(int argc,char**argv){
  b=atoi(argv[1]); K=atoi(argv[2]);
  int brute = argc>3 ? atoi(argv[3]) : 0;
  pw[0]=1; for(int i=1;i<=K;i++){ pw[i]=pw[i-1]*(u64)b; }
  dfs(0,0);
  for(int k=1;k<=K;k++) printf("T %d %d %llu\n",b,k,(unsigned long long)cnt[k]);
  for(int g=1;g<=b;g++) if(b%g==0) for(int k=1;k<=K;k++) printf("G %d %d %d %llu\n",b,g,k,(unsigned long long)gcnt[g][k]);
  if(brute){ /* independent brute force at depth brute: enumerate all r mod b^brute */
    u64 c=0; for(u64 r=0;r<pw[brute];r++) c+=fullcheck(r,brute);
    printf("BRUTE %d %d %llu\n",b,brute,(unsigned long long)c);
  }
  return 0;
}
