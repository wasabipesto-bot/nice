/* Referee B, PR 188: section 1 at the real base b = 210, s = 2 (B = 44100, 9,216,900 prefixes).
   For each pair of ~60 structured columns: the largest set of prefixes with both windows equal, against 17 t B
   (= 4.46e6; the prefix interval is larger, so this is a real test) and against the case bound. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
static const u64 b=210, B=44100;
static u64 gcdu(u64 a, u64 c){ while(c){u64 t=a%c;a=c;c=t;} return a; }
int main(){
  u64 Q=b*B*B*B, D2=b*B*B, nx=(b-1)*B; double t=cbrt(210.0), tB=t*B;
  u64 ys[80]; int ny=0;
  for(u64 y=0;y<B && ny<80;y++){ u64 l=B/gcdu(y,B); if(l<=12) ys[ny++]=y; }      /* small denominators */
  for(u64 y=1;y<=10;y++) ys[ny++]=y;                                               /* near 0 (l = B) */
  u64 extra[]={B/2+1, 2100*7, 2100*7+1, 441*50, 441*50+3, 9261, 9261*2, 4410*3, 1470*11, 210*17, 210*17+105, 22049, 30000, 43999, 12345, 777, 6300*5, 3150};
  for(unsigned i=0;i<sizeof(extra)/8;i++) ys[ny++]=extra[i];
  unsigned short *W=malloc((size_t)ny*nx*2);
  for(int c=0;c<ny;c++){ u64 y=ys[c]; u64 v0=B*B+y; /* x = B: v = xB + y; step B in v */
    u64 c0=(u64)((u128)((u128)v0*v0%Q)*v0%Q), v1=v0+B, v2=v0+2*B;
    u64 c1=(u64)((u128)((u128)v1*v1%Q)*v1%Q), c2=(u64)((u128)((u128)v2*v2%Q)*v2%Q);
    u64 d1=(c1+Q-c0)%Q, d2=(c2+(2*(Q-c1))%Q+c0)%Q, d3=(u64)((u128)6*B%Q*B%Q*B%Q);
    u64 cc=c0; for(u64 i=0;i<nx;i++){ W[(size_t)c*nx+i]=(unsigned short)(cc/D2); cc+=d1; if(cc>=Q)cc-=Q; d1+=d2; if(d1>=Q)d1-=Q; d2+=d3; if(d2>=Q)d2-=Q; } }
  /* self-check against direct evaluation */
  long bad=0; for(int c=0;c<ny;c++) for(u64 i=0;i<nx;i+=99991){ u64 v=(B+i)*B+ys[c]; u64 cc=(u64)((u128)((u128)v*v%Q)*v%Q); if(W[(size_t)c*nx+i]!=cc/D2) bad++; }
  printf("columns=%d self-check mismatches=%ld\n",ny,bad);
  unsigned *st=malloc(4*(B+1)), *ord=malloc(4*nx), *cnt=calloc(B,4), *touch=malloc(4*nx); double worst=0; long pairs=0, over17=0;
  for(int a=0;a<ny;a++){ memset(st,0,4*(B+1)); const unsigned short *w1=W+(size_t)a*nx;
    for(u64 i=0;i<nx;i++) st[w1[i]+1]++; for(u64 w=0;w<B;w++) st[w+1]+=st[w];
    { unsigned *pos=malloc(4*B); memcpy(pos,st,4*B); for(u64 i=0;i<nx;i++) ord[pos[w1[i]]++]=(unsigned)i; free(pos); }
    for(int c=a+1;c<ny;c++){ const unsigned short *w2=W+(size_t)c*nx; long best=0;
      for(u64 w=0;w<B;w++){ unsigned s0=st[w], e=st[w+1]; if((long)(e-s0)<=best) continue; long nt=0;
        for(unsigned k=s0;k<e;k++){ unsigned v=w2[ord[k]]; if(cnt[v]++==0) touch[nt++]=v; if(cnt[v]>best) best=cnt[v]; }
        for(long k=0;k<nt;k++) cnt[touch[k]]=0; }
      pairs++; double r=best/tB; if(r>worst) worst=r; if(r>17) over17++;
      u64 l1=B/gcdu(ys[a],B), l2=B/gcdu(ys[c],B);
      printf("pair y=%llu (l=%llu) y'=%llu (l=%llu): max m=%ld m/(tB)=%.5f\n",(unsigned long long)ys[a],(unsigned long long)l1,(unsigned long long)ys[c],(unsigned long long)l2,best,r); } }
  printf("SUMMARY pairs=%ld max m/(tB)=%.5f (claim <= 17) violations=%ld\n",pairs,worst,over17);
  return 0; }
