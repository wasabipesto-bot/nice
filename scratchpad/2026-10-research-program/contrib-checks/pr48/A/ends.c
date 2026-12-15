/* Referee A, PR 48: own exhaustive end check for m = 3^e.
   For every unit x (3 does not divide x), 1 <= x < m: certify J(x) < E and K(x) < E.
   For every x with v3(x) = 1: certify K(x) < E.
   E = ceil(888 m / 10000).  A certificate = a repeated value among
   low end: square digits at positions 2..E-1 of x^2/m^2 (b-adic) and cube digits at positions 0..E-1 of -x^3/m^3;
   high end: square digits at positions 2..E-3 of (x/m)^2 and cube digits at positions 3..E-4 of (x/m)^3.
   Cube digit at k (digit = floor(b*R/m^3), R = X*b^k mod m^3), stepping R by b or b^{-1} = 1 - m + m^2 (mod m^3).
   Square digits from XII5 Lemma 1 (a),(b); found by inverting the progression.
   usage: ends e [xlo xhi]   (prints failures and totals) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned long long u64; typedef long long i64; typedef unsigned __int128 u128;
static u64 m, E;
static u64 *tab; static u64 *stamp; static u64 HS, gen=0;
static int seen(u64 z){ /* insert z; return 1 if already present this generation */
  u64 h = (z*0x9E3779B97F4A7C15ULL) >> 40; h &= HS-1;
  for(;;){ if(stamp[h]!=gen){stamp[h]=gen;tab[h]=z;return 0;} if(tab[h]==z) return 1; h=(h+1)&(HS-1);} }
static i64 inv(i64 a, i64 n){ i64 t=0,nt=1,r=n,nr=a%n; while(nr){i64 q=r/nr,x; x=t-q*nt;t=nt;nt=x; x=r-q*nr;r=nr;nr=x;} if(r!=1){fprintf(stderr,"noinv\n");exit(2);} return t<0?t+n:t; }
/* state limbs: R = A m^2 + Bq m + C */
static inline u64 digit(u64 A,u64 Bq,u64 C){ u64 t = (Bq+C>=m); return A + ((A+Bq+t)>=m); }
static inline void up(u64 *A,u64 *Bq,u64 *C){ /* R*(1+m) */ u64 b2=*Bq+*C, a2=*A+*Bq; if(b2>=m){b2-=m;a2++;} a2%=m; *Bq=b2; *A=a2; }
static inline void down(u64 *A,u64 *Bq,u64 *C){ /* R*(1-m+m^2) = R - m*R + m^2*R: c'=c, b'=b-c, a'=a-b+c */
  i64 b2=(i64)*Bq-(i64)*C, a2=(i64)*A-(i64)*Bq+(i64)*C; if(b2<0){b2+=m;a2--;} a2%= (i64)m; if(a2<0)a2+=m; *Bq=b2; *A=a2; }
int main(int argc,char**argv){
  int e=atoi(argv[1]); m=1; for(int i=0;i<e;i++) m*=3;
  E=(888*m+9999)/10000;
  u64 xlo=1,xhi=m-1; if(argc>3){xlo=strtoull(argv[2],0,10); xhi=strtoull(argv[3],0,10);}
  HS=1; while(HS<4*E) HS<<=1; if(HS>(1ULL<<24)) HS=1ULL<<24;
  tab=malloc(HS*8); stamp=calloc(HS,8);
  u64 windows=0, probes=0, maxp=0, bycube=0, fails=0;
  for(u64 x=xlo;x<=xhi;x++){
    int v=0; u64 y=x; while(y%3==0){y/=3;v++;} if(v>1) continue;
    u64 g = v? 9:1;
    u128 xx=(u128)x*x; u64 s=(u64)(xx%m), Bq2=(u64)(xx/m);
    u64 mg=m/g; u64 sinv=(u64)inv((i64)(s/g)%(i64)mg,(i64)mg);
    u128 X=xx*x; u64 C0=(u64)(X%m), B0=(u64)((X/m)%m), A0=(u64)(X/((u128)m*m));
    for(int end=0; end<2; end++){
      if(end==0 && v==1) continue; /* low end only for units */
      windows++; gen++; u64 A=A0,Bq=B0,C=C0; u64 np=0; int ok=0;
      if(end==0){ /* low: cube positions j=0..E-1, k=-1-j */
        for(u64 j=0;j<E;j++){ down(&A,&Bq,&C); np++; u64 z=digit(A,Bq,C);
          if(z!=s){ u64 N = z<s? z : z-1; u64 rhs=(u64)(((u128)N+Bq2+1)%m); u64 p1=(u64)((u128)rhs*sinv%m); u64 p=(p1+m-1)%m;
            if(p>=2 && p<=E-1){ok=1;break;} }
          if(seen(z)){ok=2;break;} }
      } else { /* high: cube digit j = floor(b{F(j-1)/m}), R = X b^(j-1); positions j=3..E-4 */
        up(&A,&Bq,&C); up(&A,&Bq,&C); /* k=2, j=3 */
        for(u64 j=3;j<=E-4;j++){ if(j>3) up(&A,&Bq,&C); np++; u64 z=digit(A,Bq,C);
          if(z!=m-s){ u64 N = z<m-s? z : z-1; u64 d=(N+m-(Bq2%m))%m; if(d%g==0){ u64 jm1=(u64)((u128)(d/g)*sinv%mg); u64 jj=jm1+1; if(jj>=2 && jj<=E-3){ok=1;break;} } }
          if(seen(z)){ok=2;break;} }
      }
      probes+=np; if(np>maxp)maxp=np; if(ok==2)bycube++;
      if(getenv("VERB")) printf("W %llu %d %llu %d\n",x,end,np,ok);
      if(!ok){fails++; if(fails<50) printf("FAIL x=%llu end=%s v3=%d\n",x,end?"high":"low",v);}
    }
  }
  printf("e=%d m=%llu E=%llu range=[%llu,%llu] windows=%llu probes=%llu maxprobes=%llu bycuberepeat=%llu fails=%llu\n",e,m,E,xlo,xhi,windows,probes,maxp,bycube,fails);
  return 0; }
