/* tkfull.c -- full-depth tree for b = 2q (P1T-HIGH-LEVELS.md, profile and per-node failures).
   Usage: tkfull b Kmax
   Depth-first over all nodes to depth min(Kmax, last non-empty). New digits of a child by the identity
   d2 = c + 2rt, d3 = c' + 3r^2 t (mod b), c, c' = digit k of r^2, r^3 (r least residue mod b^k), 128-bit arithmetic
   (valid while b^(2k+1) < 2^128; checked at start).
   Per level i (nodes at depth i) it prints: T_i, children sum (= T_{i+1}), and for the per-node bound ch <= b - 2i:
   the number of nodes with ch > b - 2i ("failing"), their total excess, how many of them are even nodes with
   Pi2 = Pi3, how many are at the residue 3s = -1 (mod q), how many are unit nodes; and the number of nodes with
   ch < b - 2i and their total shortfall. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
static int b, q, Kmax; static u128 pw[40];
static long long T[40], CH[40], nfail[40], exc[40], fdiag[40], fstar[40], funit[40], nshort[40], shortf[40];
static int rstar = -1;
static long long Rn[40], Rsum[40], Rfail[40], Rstar_n[40], Rstar_sum[40];
static void visit(u128 r, int k, int *let){            /* r node at depth k, let[0..2k) its letters (sq digits, cube digits) */
  T[k]++;
  u128 M = pw[k+1];
  u128 sq = r*r % M, cu = sq*r % M;
  int c = (int)(sq / pw[k]), c3 = (int)(cu / pw[k]);
  int r0 = (int)(r % b);
  int a2 = (int)((2*(r % b)) % b), a3 = (int)((3*((r % b)*(r % b) % b)) % b);
  unsigned char used[512]; memset(used,0,b);
  for(int j=0;j<2*k;j++) used[let[j]]=1;
  int d2=c, d3=c3, ch=0; int kids[512];
  for(int t=0;t<b;t++){
    if(d2!=d3 && !used[d2] && !used[d3]) kids[ch++]=t;
    d2+=a2; if(d2>=b) d2-=b; d3+=a3; if(d3>=b) d3-=b;
  }
  CH[k]+=ch;
  int bound = b - 2*k;
  if(bound > 0){
    if(ch > bound){ nfail[k]++; exc[k]+=ch-bound;
      if(r0%2==1) funit[k]++; else { if((c&1)==(c3&1)) fdiag[k]++; if(r0==rstar) fstar[k]++; } }
    else if(ch < bound){ nshort[k]++; shortf[k]+=bound-ch; }
    if(k%2==0 && r0%2==0){            /* residual class R_k = X_{k, k/2-1}: v2(r mod 2^k) = k/2 - 1 */
      u128 rr2 = r & ((((u128)1)<<k)-1); int v=0; while(v<k && !((rr2>>v)&1)) v++;
      if(v == k/2-1){ Rn[k]++; Rsum[k]+=bound-ch; if(ch>bound) Rfail[k]++;
        if(r0==rstar){ Rstar_n[k]++; Rstar_sum[k]+=bound-ch; } }
    }
  }
  if(k+1 > Kmax || ch==0) return;
  int nl[80];
  for(int x=0;x<ch;x++){
    int t=kids[x];
    u128 rr = r + (u128)t*pw[k];
    /* letters of the child: old letters plus the new digit k of rr^2, rr^3 */
    u128 s2 = rr*rr % pw[k+1], s3 = s2*rr % pw[k+1];
    for(int j=0;j<k;j++){ nl[j]=let[j]; nl[k+1+j]=let[k+j]; }
    nl[k]=(int)(s2/pw[k]); nl[2*k+1]=(int)(s3/pw[k]);
    visit(rr,k+1,nl);
  }
}
int main(int argc,char**argv){
  b=atoi(argv[1]); q=b/2; Kmax=atoi(argv[2]);
  if(Kmax > q) Kmax = q;
  pw[0]=1; for(int j=1;j<=Kmax+1;j++) pw[j]=pw[j-1]*(u128)b;
  /* overflow guard: need b^(2*Kmax+1) < 2^128 */
  { long double lg=0; for(int j=0;j<2*Kmax+1;j++) lg+=__builtin_logl((long double)b); if(lg > 127.9L*0.693147L){ fprintf(stderr,"overflow risk\n"); return 1; } }
  for(int s=1;s<q;s++) if((3*s+1)%q==0) rstar=2*s;     /* r0 = 2s with 3s = -1 mod q */
  rstar %= b;
  int only=-1; if(argc>3) only=atoi(argv[3]);   /* optional: a single root r0 (partial tree; sums over roots give the total) */
  for(int r=0;r<b;r++){
    if(only>=0 && r!=only) continue;
    int let[2]; let[0]=(r*r)%b; let[1]=(int)(((long long)r*r%b)*r%b);
    if(let[0]!=let[1]) visit((u128)r,1,let);
  }
  printf("b=%d q=%d Kmax=%d r0star=%d root=%d\n",b,q,Kmax,rstar,only);
  for(int i=1;i<=Kmax && T[i];i++){
    long long bound=b-2*i;
    printf("i=%d T_i=%lld T_i+1=%lld bound=%lld",i,T[i],CH[i],bound);
    if(bound>0) printf(" excess=(b-2i)T_i-T_i+1=%lld nfail=%lld excess_of_failing=%lld fail_diag=%lld fail_at_r0star=%lld fail_unit=%lld nshort=%lld shortfall=%lld",
      bound*T[i]-CH[i],nfail[i],exc[i],fdiag[i],fstar[i],funit[i],nshort[i],shortf[i]);
    if(i%2==0 && bound>0) printf(" | R_i: nodes=%lld sum(bound-ch)=%lld failing=%lld at_r0star: nodes=%lld sum=%lld",Rn[i],Rsum[i],Rfail[i],Rstar_n[i],Rstar_sum[i]);
    printf("\n");
  }
  return 0;
}
