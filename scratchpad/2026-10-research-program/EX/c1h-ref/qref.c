/* Referee recount of Q_j(b) from Basic.lean (Niceness), written independently.
   A_b = { n < b^((b-2)/5+1) : len(n^2)+len(n^3) = b, n^2+n^3 == b(b-1)/2 (mod b-1) }.
   The total length is nondecreasing in n, so the length condition is an interval [lo, hi), found by binary search;
   the residue test is applied to every n of the interval (no residue-class shortcut).
   Digits by generic division by b (Nat.digits semantics).  Usage: ./qref b  */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b;
static int len(u128 x){int k=0;while(x){x/=(u128)b;k++;}return k;}
static int tot(uint64_t n){u128 s=(u128)n*n;return len(s)+len(s*n);}
static uint64_t firstwith(uint64_t lo,uint64_t hi,int t){ /* least n in [lo,hi] with tot(n)>=t (hi if none) */
  while(lo<hi){uint64_t mid=lo+(hi-lo)/2; if(tot(mid)>=t) hi=mid; else lo=mid+1;} return lo;}
int main(int argc,char**argv){
  b=atoi(argv[1]); int m=b/2; uint64_t B1=b-1;
  int rb=(b-2)/5+1; uint64_t top=1; for(int i=0;i<rb;i++) top*=b;   /* b^rootBound */
  uint64_t lo=firstwith(0,top,b), hi=firstwith(0,top,b+1);
  uint64_t target=((uint64_t)b*(b-1)/2)%B1;
  printf("b=%d rootBound=%d top=%llu band=[%llu,%llu) tot(lo)=%d tot(hi-1)=%d\n",b,rb,(unsigned long long)top,
         (unsigned long long)lo,(unsigned long long)hi, lo<top?tot(lo):-1, hi>lo?tot(hi-1):-1);
  uint64_t A=0, Q[64]={0}, unequal=0, outside=0;
  for(uint64_t n=lo;n<hi;n++){
    uint64_t r=n%B1; if(((r*r%B1)+(r*r%B1)*r%B1)%B1!=target) continue;
    A++;
    int cnt[256]={0}; u128 s=(u128)n*n, c=s*n, x;
    for(x=s;x;x/=(u128)b) cnt[(int)(x%(u128)b)]++;
    for(x=c;x;x/=(u128)b) cnt[(int)(x%(u128)b)]++;
    int ok=1,ev=0,od=0;
    for(int i=0;i<m;i++){ if(cnt[2*i]+cnt[2*i+1]!=2){ok=0;break;} if(cnt[2*i]==2)ev++; if(cnt[2*i+1]==2)od++; }
    if(!ok) continue;
    if(ev!=od){unequal++;continue;}
    Q[ev]++; printf("pairbalanced n=%llu level=%d\n",(unsigned long long)n,ev);
  }
  /* sanity: lengths just outside the band */
  if(lo>0) outside += (tot(lo-1)>=b); if(hi<top) outside += (tot(hi)<=b);
  printf("|A_b|=%llu unequal=%llu band_edge_violations=%llu\n",(unsigned long long)A,(unsigned long long)unequal,(unsigned long long)outside);
  for(int j=0;j<=m;j++) if(Q[j]) printf("Q_%d=%llu\n",j,(unsigned long long)Q[j]);
  printf("Q_0=%llu Q_1=%llu\n",(unsigned long long)Q[0],(unsigned long long)Q[1]);
  return 0;
}
