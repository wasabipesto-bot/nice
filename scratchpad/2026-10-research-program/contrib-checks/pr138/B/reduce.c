/* Referee B, PR 138: brute force over all 1 <= x < m = 2^i 3^j.
   x is "in a class" if g = gcd(m, x^2) and some (g,Q,T) in ElevenT ++ ResidT and sign s have
   g*m | Q x^3 - s T with A = (Q x^3 - s T)/(g m) and gcd(Q, A) = 1  (F12S.Rel with |tau| = T).
   Report every class member that is not x = (m/6) r + d, d in offsets(i), and the counts per class. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64; typedef __int128 i128;
static u64 gcd(u64 a,u64 b){while(b){u64 t=a%b;a=b;b=t;}return a;}
static const int CL[14][3]={{3,1,9},{4,1,8},{4,1,16},{4,2,16},{7,1,49},{8,1,64},{9,1,27},{9,1,54},{9,2,27},{9,2,54},{9,3,27},
 {3,1,18},{4,1,24},{9,4,27}};
int main(int argc,char**argv){
  int i=atoi(argv[1]), j=atoi(argv[2]); u64 m=1; for(int t=0;t<i;t++)m*=2; for(int t=0;t<j;t++)m*=3;
  u64 M6=m/6; long cnt[14]={0}; long bad=0, members=0; int nd = (i==3)?6:4; long offs[6]={2,-2,3,-3,4,-4};
  for(u64 x=1;x<m;x++){
    u64 g=gcd(m,(u64)((i128)x*x%m)); if(g==1) continue;
    int in=0;
    for(int c=0;c<14;c++){ if((u64)CL[c][0]!=g) continue;
      u64 Q=CL[c][1]; i128 T=CL[c][2]; i128 MOD=(i128)g*m*Q;
      i128 xm=x%MOD; i128 x3=xm*xm%MOD*xm%MOD; i128 v=(i128)Q*x3%MOD;
      for(int s=-1;s<=1;s+=2){ i128 r=((v - s*T)%MOD+MOD)%MOD; if(r%((i128)g*m)) continue;
        u64 Amod=(u64)(r/((i128)g*m)); /* A mod Q */ if(gcd(Q,Amod)!=1) continue;
        cnt[c]++; in=1; }
    }
    if(!in) continue; members++;
    int ok=0; for(int t=0;t<nd;t++){ long long d=offs[t]; long long r=((long long)x-d)%(long long)M6; if(r==0) ok=1; }
    if(!ok){ bad++; if(bad<20) printf("NOT A CANDIDATE: m=%llu x=%llu g=%llu\n",m,x,g); }
  }
  printf("m=%llu (i=%d j=%d) class members=%ld not-candidates=%ld counts:",m,i,j,members,bad);
  for(int c=0;c<14;c++) if(cnt[c]) printf(" (%d,%d,%d):%ld",CL[c][0],CL[c][1],CL[c][2],cnt[c]); printf("\n");
  return 0;}
