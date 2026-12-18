// PR 80 referee B: longest run of consecutive positions k on which the cube label Z is injective.
// Z(k) = floor(b*N(k)/M3), N(k) = X*(C(k,2) m^2 + k m + 1) mod M3, M3 = m^3, b = m+1 (XII16 s1).
// N(k+1) = N(k) + Dk, Dk = X*(k m^2 + m) mod M3, D(k+1) = Dk + S, S = X m^2 mod M3.
// Input lines: "J m tag k0 len N0 D0 S" (decimal); "Q" ends a digit (resets table).  Also "V m k0 len N0 D0 S":
// print the labels (validation).  Output per J line: tag k0 len maxrun start_k  second-longest disjoint info.
// Requires m < 2^30 so that b*N < 2^120.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static u128 parse(const char *s){u128 v=0;while(*s>='0'&&*s<='9'){v=v*10+(u128)(*s-'0');s++;}return v;}
static uint32_t *last=NULL; static uint64_t lastsz=0; static uint64_t vp=1;
static inline uint64_t zdiv(u128 Y,u128 M3,double dM3){
  uint64_t q=(uint64_t)((double)Y/dM3);
  u128 qm=(u128)q*M3;
  while(qm>Y){q--;qm-=M3;}
  while(qm+M3<=Y){q++;qm+=M3;}
  return q;
}
int main(void){
  char line[1024];
  while(fgets(line,sizeof line,stdin)){
    if(line[0]=='Q'){ if(last) memset(last,0,lastsz*4); vp=1; continue; }
    char kind; char tag[64]; long long m,k0,len; char sN[64],sD[64],sS[64];
    if(line[0]=='J'){
      if(sscanf(line,"%c %lld %63s %lld %lld %63s %63s %63s",&kind,&m,tag,&k0,&len,sN,sD,sS)!=8){fprintf(stderr,"bad\n");return 1;}
    } else if(line[0]=='V'){
      if(sscanf(line,"%c %lld %lld %lld %63s %63s %63s",&kind,&m,&k0,&len,sN,sD,sS)!=7){fprintf(stderr,"bad\n");return 1;}
    } else continue;
    u128 M3=(u128)m*m*m; double dM3=(double)M3; u128 b=(u128)(m+1);
    u128 N=parse(sN),D=parse(sD),S=parse(sS);
    if(kind=='V'){
      for(long long i=0;i<len;i++){
        uint64_t z=zdiv(b*N,M3,dM3); printf("%llu\n",(unsigned long long)z);
        N+=D; if(N>=M3)N-=M3; D+=S; if(D>=M3)D-=M3;
      }
      fflush(stdout); continue;
    }
    if((uint64_t)(m+1)>lastsz){ free(last); lastsz=m+1; last=calloc(lastsz,4); if(!last){fprintf(stderr,"oom\n");return 1;} vp=1; }
    if(vp+(uint64_t)len+2>4000000000ULL){ memset(last,0,lastsz*4); vp=1; }
    uint64_t start=vp, left=vp, best=0, bestleft=vp, second=0;
    for(long long i=0;i<len;i++){
      uint64_t z=zdiv(b*N,M3,dM3);
      uint32_t lz=last[z];
      if((uint64_t)lz>=left){
        uint64_t runlen=vp-left;
        if(runlen>best){ if(best>second) second=best; best=runlen; bestleft=left; }
        else if(runlen>second) second=runlen;
        left=(uint64_t)lz+1;
      }
      last[z]=(uint32_t)vp; vp++;
      N+=D; if(N>=M3)N-=M3; D+=S; if(D>=M3)D-=M3;
    }
    { uint64_t runlen=vp-left; int open=1;
      if(runlen>best){ if(best>second) second=best; best=runlen; bestleft=left; }
      else if(runlen>second) second=runlen; (void)open; }
    long long bk=k0+(long long)(bestleft-start);
    // a run touching the stretch end is truncated (flag it)
    int trunc = (bestleft==start) || (bestleft-start+best==(uint64_t)len);
    printf("%s %lld %lld %llu %lld %d %llu\n",tag,k0,len,(unsigned long long)best,bk,trunc,(unsigned long long)second);
    fflush(stdout);
    vp+=2;
  }
  return 0;
}
