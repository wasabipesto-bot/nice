/* Referee A, PR 52: own end check for m = 4*3^j (written from XII5 Lemmas 1-2; adapted from our pr48/A/ends.c).
   g = gcd(x^2, m): g=1 (gcd(x,6)=1), g=4 (x even, 3 !| x), g=9 (x odd, 3 || x); others have g >= 36 (skipped).
   Certify: for g in {1,4} both ends < E, for g = 9 the high end < E, E = ceil(888 m / 10000).
   Low end: square digits p = 2..E-1 of the b-adic x^2/m^2, cube digits j = 0..E-1 of -x^3/m^3.
   High end: square digits p = 2..E-3 of (x/m)^2, cube digits j = 3..E-4 of (x/m)^3.
   A window is certified by a repeated value among those digits (cube = square, or cube = cube).
   usage: ends52 j [xlo xhi] [slow]   (slow: build full digit sets directly, compare; small m only) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned long long u64; typedef long long i64; typedef unsigned __int128 u128;
static u64 m, E, HS, CAP; static u64 *key; static uint32_t *stamp; static uint32_t gen=0;
static int seen(u64 z){ u64 h=(z*0x9E3779B97F4A7C15ULL)>>20; h&=HS-1;
  for(;;){ if(stamp[h]!=gen){stamp[h]=gen;key[h]=z;return 0;} if(key[h]==z) return 1; h=(h+1)&(HS-1);} }
static i64 inv(i64 a,i64 n){ i64 t=0,nt=1,r=n,nr=a%n; while(nr){i64 q=r/nr,x; x=t-q*nt;t=nt;nt=x; x=r-q*nr;r=nr;nr=x;}
  if(r!=1){fprintf(stderr,"noinv\n");exit(2);} return t<0?t+n:t; }
static inline u64 digit(u64 A,u64 B,u64 C){ return A + ((A+B+(B+C>=m))>=m); }
static inline void up(u64*A,u64*B,u64*C){ u64 b2=*B+*C,a2=*A+*B; if(b2>=m){b2-=m;a2++;} *B=b2; *A=a2%m; }
static inline void down(u64*A,u64*B,u64*C){ i64 b2=(i64)*B-(i64)*C, a2=(i64)*A-(i64)*B+(i64)*C; if(b2<0){b2+=m;a2--;}
  a2%=(i64)m; if(a2<0)a2+=m; *B=b2; *A=a2; }
int main(int argc,char**argv){
  int j=atoi(argv[1]); m=4; for(int i=0;i<j;i++) m*=3; E=(888*m+9999)/10000;
  u64 xlo=1,xhi=m-1; if(argc>3){xlo=strtoull(argv[2],0,10);xhi=strtoull(argv[3],0,10);} int slow=argc>4;
  HS=1; while(HS<2*E) HS<<=1; if(HS>(1ULL<<27)) HS=1ULL<<27; CAP=HS*7/10; if(CAP>E) CAP=E;
  key=malloc(HS*8); stamp=calloc(HS,4); if(!key||!stamp){fprintf(stderr,"oom\n");return 3;}
  u64 win[3][2]={{0}}, probes=0,maxp=0,bycube=0,fails=0,capped=0,slowdis=0;
  for(u64 x=xlo;x<=xhi;x++){
    u64 g; if(x%2 && x%3) g=1; else if(x%3) g=4; else if(x%2 && x%9) g=9; else continue;
    int gi = g==1?0:(g==4?1:2);
    u128 xx=(u128)x*x; u64 s=(u64)(xx%m), q2=(u64)(xx/m); u64 mg=m/g;
    if(s%g){fprintf(stderr,"g\n");return 4;}
    u64 sinv=(u64)inv((i64)(s/g),(i64)mg);
    u128 X=xx*x; u64 C0=(u64)(X%m), B0=(u64)((X/m)%m), A0=(u64)(X/((u128)m*m));
    for(int end=0;end<2;end++){
      if(end==0 && g==9) continue;
      win[gi][end]++; gen++; if(gen==0){ for(u64 i=0;i<HS;i++) stamp[i]=0; gen=1; }
      u64 A=A0,B=B0,C=C0,np=0; int ok=0;
      if(end==0){
        for(u64 jj=0;jj<E && np<CAP;jj++){ down(&A,&B,&C); np++; u64 z=digit(A,B,C);
          if(z!=s){ u64 N=z<s?z:z-1; u64 r=(N+q2+1)%m; if(r%g==0){ u64 p1=(u64)((u128)(r/g)*sinv%mg); u64 p=(p1+mg-1)%mg;
              if(p>=2 && p<=E-1){ok=1;break;} } }
          if(seen(z)){ok=2;break;} }
      } else {
        up(&A,&B,&C); up(&A,&B,&C);
        for(u64 jj=3;jj<=E-4 && np<CAP;jj++){ if(jj>3) up(&A,&B,&C); np++; u64 z=digit(A,B,C);
          if(z!=m-s){ u64 N=z<m-s?z:z-1; u64 d=(N+m-q2%m)%m; if(d%g==0){ u64 jm1=(u64)((u128)(d/g)*sinv%mg); u64 p=jm1+1;
              if(p>=2 && p<=E-3){ok=1;break;} } }
          if(seen(z)){ok=2;break;} }
      }
      probes+=np; if(np>maxp)maxp=np; if(ok==2)bycube++;
      if(slow){ /* direct: all square digits in range and all cube digits in range, any repeat? */
        u64 L=end?E-3:E-1; gen++; int rep=0;
        for(u64 p=2;p<=L && !rep;p++){ u64 y; if(end==0){ u64 N=(u64)(((u128)(p+1)*s+2*m-q2%m-1)%m); y=N+(N>=s);} 
          else { u64 N=(u64)((q2+(u128)(p-1)*s)%m); y=N+(N+s>=m);} if(seen(y)) rep=1; }
        A=A0;B=B0;C=C0; if(end){up(&A,&B,&C);up(&A,&B,&C);}
        u64 j0=end?3:0, j1=end?E-4:E-1;
        for(u64 jj=j0;jj<=j1 && !rep;jj++){ if(end==0) down(&A,&B,&C); else if(jj>3) up(&A,&B,&C); if(seen(digit(A,B,C))) rep=1; }
        if(rep!=(ok!=0)){ slowdis++; if(slowdis<20) printf("DIS x=%llu end=%d fast=%d slow=%d\n",x,end,ok,rep);} }
      if(!ok){ if(np>=CAP && np<(end?E-6:E)){capped++; printf("CAP x=%llu end=%d g=%llu\n",x,end,g);} else {fails++; if(fails<50) printf("FAIL x=%llu end=%s g=%llu\n",x,end?"high":"low",g);} }
    }
  }
  printf("j=%d m=%llu E=%llu range=[%llu,%llu] HS=%llu CAP=%llu windows: g1 low %llu high %llu, g4 low %llu high %llu, g9 high %llu; total %llu probes=%llu maxprobes=%llu bycube=%llu fails=%llu capped=%llu slowdis=%llu\n",
    j,m,E,xlo,xhi,HS,CAP,win[0][0],win[0][1],win[1][0],win[1][1],win[2][1],win[0][0]+win[0][1]+win[1][0]+win[1][1]+win[2][1],probes,maxp,bycube,fails,capped,slowdis);
  return 0; }
