/* PR114 referee B: exhaustive S(n)=16 count on A_32 per class mod 31 (I_32 endpoints passed in, from smallk.py's search). */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 U;
static int len32(U x){ int l=0; while(x){ l++; x>>=5; } return l; }
int main(int argc,char**argv){ uint64_t s=strtoull(argv[1],0,10), e=strtoull(argv[2],0,10);
  long hit[31]={0}, cnt[31]={0};
  for(uint64_t n=s;n<e;n++){ int r=n%31; if(!(r==0||r==30)) continue; U n2=(U)n*n, n3=n2*n;
    if(len32(n2)+len32(n3)!=32){ printf("length fail %llu\n",(unsigned long long)n); return 1; }
    int c=0; for(U x=n2;x;x>>=5) c += ((x&31)<16); for(U x=n3;x;x>>=5) c += ((x&31)<16);
    cnt[r]++; if(c==16) hit[r]++; }
  for(int r=0;r<31;r++) if(cnt[r]) printf("r=%d M=%ld hits=%ld P=%.6f P*sqrt(32)=%.5f\n",r,cnt[r],hit[r],(double)hit[r]/cnt[r],(double)hit[r]/cnt[r]*5.656854249);
  printf("pooled P*sqrt(32)=%.5f\n",(double)(hit[0]+hit[30])/(cnt[0]+cnt[30])*5.656854249); return 0; }
