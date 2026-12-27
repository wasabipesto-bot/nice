/* Referee B, PR 192: attempt to refute mn <= 10000 b^(4/3) where it binds (b >= 256).
   For a base b and an ordered list of columns y_1, y_2, ..., the exact largest simultaneous fibre m_n of the
   first n columns over ALL prefixes x in [b, b^2) is found by refining classes (hash of (class, digit)).
   Families: progressions y = a + g j (g | b or not, a = 0, 1, b/2), multiples of b/T (T | b), suffixes near 0,
   and a greedy list (each next column keeps the largest sub-fibre of the current best class).
   Output per base: the largest m n / b^(4/3), with n, m, T, and which sufficient condition of the statement holds.
   usage: search b [greedy_steps] */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static long B; static long NX; static u128 B3;
static inline long digit(long x,long y){ u128 v=(u128)x*B+y; return (long)(((v*v*v)/B3)%B); }
static long gcdl(long a,long b){ while(b){long t=a%b;a=b;b=t;} return a; }
static int isprime(long p){ if(p<2)return 0; for(long d=2;d*d<=p;d++) if(p%d==0) return 0; return 1; }
static double Hf(long q){ double h=1; for(long p=2;p<=q;p++){ if(q%p||!isprime(p)) continue; int a=0; while(q%p==0){q/=p;a++;} h*=(p==3)?(1+2.0*a):(1+a*(1-1.0/p)); } return h; }
static int32_t *cls, *ncls; static int64_t *hk; static int32_t *hv; static int32_t *csz; static long HS;
static double best=0; static double *HA; static char bestdesc[400];
static void record(const char*fam,long n,long m,long T,long *ts){
  double r=(double)m*n/pow((double)B,4.0/3);
  double sb=sqrt((double)B); int allsmall=1; double minH=1e300; for(long i=0;i<n;i++){ if(ts[i]>sb){allsmall=0; double h=4+4*HA[ts[i]]; if(h<minH)minH=h;} }
  char cond[200]; cond[0]=0;
  if(n<=160) strcat(cond,"n<=160 ");
  if(n>=10*cbrt((double)B)) strcat(cond,"n>=10b^(1/3) ");
  if((double)m*m*T<=1e6*(double)B*B*B) strcat(cond,"m^2T<=10^6b^3 ");
  if(allsmall) strcat(cond,"all-t<=sqrt(b) ");
  if(!allsmall && minH<=1000*sqrt((double)B/T)) strcat(cond,"H-test ");
  if(r>best){ best=r; snprintf(bestdesc,sizeof bestdesc,"%s n=%ld m=%ld T=%ld ratio=%.4f [%s]",fam,n,m,T,r,cond); }
  if(cond[0]==0) printf("OPEN-RANGE POINT b=%ld %s n=%ld m=%ld T=%ld ratio=%.4f\n",B,fam,n,m,T,r);
}
/* refine classes by column y; return largest class size */
static long refine(long y){
  for(long i=0;i<HS;i++) hk[i]=-1;
  long nc=0;
  for(long i=0;i<NX;i++){ long x=B+i; int64_t key=(int64_t)cls[i]*B+digit(x,y); uint64_t h=((uint64_t)key*0x9E3779B97F4A7C15ULL)%(uint64_t)HS;
    while(hk[h]!=-1 && hk[h]!=key) h=(h+1)%HS;
    if(hk[h]==-1){hk[h]=key; hv[h]=nc; csz[nc]=0; nc++;}
    ncls[i]=hv[h]; csz[hv[h]]++; }
  memcpy(cls,ncls,sizeof(int32_t)*NX);
  long mx=0; for(long c=0;c<nc;c++) if(csz[c]>mx) mx=csz[c];
  return mx;
}
static void family(const char*name,long *ys,long K){
  for(long i=0;i<NX;i++) cls[i]=0;
  long *ts=malloc(sizeof(long)*K); long T=1;
  for(long n=1;n<=K;n++){ long y=ys[n-1]; long m=refine(y); ts[n-1]=B/gcdl(B,y); T=T/gcdl(T,ts[n-1])*ts[n-1];
    if(n>=2) record(name,n,m,T,ts);
    if((double)m*K/pow((double)B,4.0/3) < 0.5*best || m<=1) break; }
  free(ts);
}
int main(int argc,char**argv){
  B=atol(argv[1]); long gsteps=argc>2?atol(argv[2]):0; NX=B*B-B; B3=(u128)B*B*B; HS=2*NX+1;
  cls=malloc(4*NX); ncls=malloc(4*NX); hk=malloc(8*HS); hv=malloc(4*HS); csz=malloc(4*NX);
  HA=malloc(sizeof(double)*(B+1)); for(long q=1;q<=B;q++) HA[q]=(B%q==0)?Hf(q):0;
  long *ys=malloc(sizeof(long)*B); char nm[100];
  long gs[]={1,2,3,4,5,6,7,8,9,10,12,16,24,30,0};
  for(int gi=0; gs[gi]; gi++){ long g=gs[gi]; long a0s[3]={0,1,B/2}; for(int ai=0;ai<3;ai++){ long a=a0s[ai]; long K=0; for(long j=0;j<B && K<400;j++){ long y=(a+g*j)%B; int dup=0; for(long q=0;q<K;q++) if(ys[q]==y){dup=1;break;} if(dup)break; ys[K++]=y; }
      snprintf(nm,sizeof nm,"prog(a=%ld,g=%ld)",a,g); family(nm,ys,K); } }
  for(long T=2;T<=B;T++){ if(B%T) continue; long K=0; for(long j=0;j<T && K<400;j++) ys[K++]=j*(B/T); snprintf(nm,sizeof nm,"mult(b/T),T=%ld",T); family(nm,ys,K);
    /* the same subgroup ordered from the column b/T outward (nonzero first) */
    K=0; for(long j=1;j<T && K<400;j++) ys[K++]=j*(B/T); if(K>=2){ snprintf(nm,sizeof nm,"mult(b/T) no 0,T=%ld",T); family(nm,ys,K);} }
  /* greedy from y=0: S = largest fibre; next column maximises the sub-fibre */
  if(gsteps>0){ long *S=malloc(sizeof(long)*NX), *S2=malloc(sizeof(long)*NX); long sz=0; long *cnt=calloc(B,sizeof(long));
    long y0s[2]={0,B/2};
    for(int yi=0;yi<2;yi++){ long y0=y0s[yi];
      memset(cnt,0,sizeof(long)*B); for(long i=0;i<NX;i++) cnt[digit(B+i,y0)]++; long bd=0; for(long d=1;d<B;d++) if(cnt[d]>cnt[bd]) bd=d;
      sz=0; for(long i=0;i<NX;i++) if(digit(B+i,y0)==bd) S[sz++]=B+i;
      char *used=calloc(B,1); used[y0]=1; long ts[2000]; long n=1; ts[0]=B/gcdl(B,y0); long T=ts[0];
      for(long st=0; st<gsteps && sz>1; st++){ long by=-1, bm=0, bdig=0;
        for(long y=0;y<B;y++){ if(used[y]) continue; memset(cnt,0,sizeof(long)*B); long mx=0, md=0; for(long i=0;i<sz;i++){ long d=digit(S[i],y); if(++cnt[d]>mx){mx=cnt[d];md=d;} } if(mx>bm){bm=mx;by=y;bdig=md;} }
        if(by<0) break; used[by]=1; long s2=0; for(long i=0;i<sz;i++) if(digit(S[i],by)==bdig) S2[s2++]=S[i]; memcpy(S,S2,sizeof(long)*s2); sz=s2;
        ts[n]=B/gcdl(B,by); T=T/gcdl(T,ts[n])*ts[n]; n++; snprintf(nm,sizeof nm,"greedy(y0=%ld)",y0); record(nm,n,sz,T,ts); }
      free(used); }
  }
  printf("b=%ld best %s\n",B,bestdesc);
  return 0;
}
