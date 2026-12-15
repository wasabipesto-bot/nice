/* Reading B: low end J and high end K of every x in [x0,x1) for base b=m+1, from long division / b-adic
   expansion only (no formula of the proof). Prints x J K when max(J,K) >= thr. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef __int128 i128;
static uint32_t *seen; static uint32_t stamp=0;
static int64_t fmod_(i128 a,int64_t b){ i128 r=a%b; if(r<0) r+=b; return (int64_t)r; }
int main(int argc,char**argv){
  int64_t m=atoll(argv[1]),x0=atoll(argv[2]),x1=atoll(argv[3]),thr=atoll(argv[4]);
  int64_t b=m+1, L=(b+4)/5; i128 m2=(i128)m*m, m3=m2*m;
  seen=calloc(b,sizeof(uint32_t)); setvbuf(stdout,NULL,_IOLBF,0);
  long hist[11]={0};
  for(int64_t x=x0;x<x1;x++){
    i128 X2=(i128)x*x, X3=X2*x;
    /* low end: digits of b-adic X2/m2 and -X3/m3; m^-1 = -1 mod b */
    stamp++; i128 a2=X2, a3=-X3; int64_t J=0;
    for(int64_t v=0; v<L-1; v++){
      int64_t d2=fmod_(a2,b);            /* m^-2 = 1 */
      int64_t d3=fmod_(-a3,b);           /* m^-3 = -1 */
      a2=(a2-(i128)d2*m2)/b; a3=(a3-(i128)d3*m3)/b;
      if(seen[d2]==stamp) break; seen[d2]=stamp;
      if(seen[d3]==stamp) break; seen[d3]=stamp;
      J=v+1;
    }
    /* high end: fractional digits of X2/m2, X3/m3 */
    stamp++; int64_t K=0;
    { i128 r2=X2, r3=X3; int64_t pos2=0,pos3=0; int z2=-1,z3=-1; int64_t dg2[8],dg3[8];
      /* get first few digits to find z2,z3 */
      for(int i=0;i<8;i++){ r2*=b; dg2[i]=(int64_t)(r2/m2); r2%=m2; r3*=b; dg3[i]=(int64_t)(r3/m3); r3%=m3; }
      z2=0; while(dg2[z2]==0) z2++; z3=0; while(dg3[z3]==0) z3++;
      /* digit at position j (1-based) = dg[j-1] for j<=8, then continue from r */
      int64_t next2=9,next3=9; int ok=1;
      for(int64_t u=1; u<=L-1 && ok; u++){
        int64_t j2=u-3, j3=u-4;
        if(j2>=z2+1){ int64_t d; if(j2<=8) d=dg2[j2-1]; else { r2*=b; d=(int64_t)(r2/m2); r2%=m2; next2++; }
          if(seen[d]==stamp){ok=0;break;} seen[d]=stamp; }
        if(j3>=z3+1){ int64_t d; if(j3<=8) d=dg3[j3-1]; else { r3*=b; d=(int64_t)(r3/m3); r3%=m3; next3++; }
          if(seen[d]==stamp){ok=0;break;} seen[d]=stamp; }
        K=u;
      }
      if(K<7) K=7;
    }
    int64_t E=J>K?J:K; int bin=(int)(E*30/m); if(bin>10) bin=10; hist[bin]++;
    if((x-x0)%100000==0) fprintf(stderr,"at %lld\n",(long long)x);
    if(E>=thr) printf("%lld %lld %lld\n",(long long)x,(long long)J,(long long)K);
  }
  fprintf(stderr,"hist (bins of m/30):");
  for(int i=0;i<11;i++) fprintf(stderr," %ld",hist[i]); fprintf(stderr,"\n");
  return 0;
}
