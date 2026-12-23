/* Referee program for W2/P4-SINGLE-LABELS.md (written independently; does not reuse W2/p4/).
   Modes:
     ref count b SET1 SET2 ...   exhaustive over I_b; SET = comma list of labels; prints exactly-once and
                                 exactly-twice counts and ratios to the uniform model P_b(m).
     ref low b tmax               exact bottom-digit laws: for e=2,3 and t<=tmax, b*max_w pi_(e,t)(w), argmax,
                                 and exact G_e(b,v) = mean over rho mod b^v of gcd(e rho^(e-1), b^v).
     ref empty b                  prints #I_b (checks b = 1 mod 5 gives an empty set). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
static int ndig(u128 x, u64 b){int k=0; while(x){x/=b;k++;} return k;}
static int tot(u64 n, u64 b){u128 s=(u128)n*n; return ndig(s,b)+ndig(s*n,b);}
static u64 pw(u64 b,int k){u64 r=1; while(k--) r*=b; return r;}
/* I_b = [lo,hi): smallest n with tot >= b, smallest n with tot > b, within [b^(L-1), b^L) */
static void interval(u64 b,u64*lo,u64*hi){
  int L=(int)((b+3)/5); u64 A=pw(b,L-1), B=pw(b,L);
  u64 a=A,c=B; while(a<c){u64 m=a+(c-a)/2; if(tot(m,b)>= (int)b) c=m; else a=m+1;} *lo=a;
  a=A;c=B; while(a<c){u64 m=a+(c-a)/2; if(tot(m,b)> (int)b) c=m; else a=m+1;} *hi=a;
}
static u64 gcdu(u64 a,u64 b){while(b){u64 t=a%b;a=b;b=t;}return a;}
static double logPb(int b,int q,int M,const int*m){ /* log of b!/(m!(b-M)!) b^-M (1-q/b)^(b-M) */
  double r=lgamma(b+1.0)-lgamma(b-M+1.0)-M*log((double)b)+(b-M)*log(1.0-(double)q/b);
  for(int i=0;i<q;i++) r-=lgamma(m[i]+1.0); return r;}
int main(int argc,char**argv){
  if(argc<3){fprintf(stderr,"usage\n");return 1;}
  u64 b=strtoull(argv[2],0,10);
  if(!strcmp(argv[1],"empty")){u64 lo,hi; interval(b,&lo,&hi); printf("b=%llu #I_b=%llu\n",b,hi-lo); return 0;}
  if(!strcmp(argv[1],"count")){
    int ns=argc-3; int inJ[16][64]; int qs[16]; memset(inJ,0,sizeof inJ);
    for(int s=0;s<ns;s++){qs[s]=0; char buf[256]; strncpy(buf,argv[3+s],255); buf[255]=0;
      for(char*t=strtok(buf,",");t;t=strtok(0,",")){inJ[s][atoi(t)]=1; qs[s]++;}}
    u64 lo,hi; interval(b,&lo,&hi);
    u64 once[16]={0}, twice[16]={0}, bad=0;
    for(u64 n=lo;n<hi;n++){
      int h[64]={0}; u128 x=(u128)n*n; int len=0;
      for(u128 y=x;y;y/=b){h[(int)(y%b)]++;len++;}
      x*=n; for(u128 y=x;y;y/=b){h[(int)(y%b)]++;len++;}
      if(len!=(int)b) bad++;
      for(int s=0;s<ns;s++){int o=1,t2=1; for(u64 v=0;v<b;v++) if(inJ[s][v]){ if(h[v]!=1) o=0; if(h[v]!=2) t2=0; }
        once[s]+=o; twice[s]+=t2;}
    }
    double N=(double)(hi-lo);
    printf("b=%llu I_b=[%llu,%llu) #I_b=%llu badlen=%llu\n",b,lo,hi,hi-lo,bad);
    for(int s=0;s<ns;s++){int q=qs[s]; int m1[64],m2[64]; for(int i=0;i<q;i++){m1[i]=1;m2[i]=2;}
      double P1=exp(logPb((int)b,q,q,m1)), P2=(2*q<=(int)b)?exp(logPb((int)b,q,2*q,m2)):0;
      double r1=once[s]/N/P1, r2=twice[s]/N/P2;
      double z1=(once[s]-N*P1)/sqrt(N*P1*(1-P1));
      printf("J={%s} q=%d once=%llu ratio_once=%.4f z=%.1f twice=%llu ratio_twice=%.4f\n",argv[3+s],q,once[s],r1,z1,twice[s],r2);}
    return 0;}
  if(!strcmp(argv[1],"rho")){ /* P4T referee: per-position Np, NEp for one label set, exactly-once event */
    int inJ[64]={0}; char buf[256]; strncpy(buf,argv[3],255); buf[255]=0;
    for(char*t=strtok(buf,",");t;t=strtok(0,",")) inJ[atoi(t)]=1;
    u64 lo,hi; interval(b,&lo,&hi);
    static u64 Np[2][64], NEp[2][64]; u64 NE=0; int l2=0,l3=0;
    for(u64 n=lo;n<hi;n++){
      int dg[2][64]; int len[2]; u128 x=(u128)n*n; int h[64]={0};
      for(int e=0;e<2;e++){ int k=0; for(u128 y=x;y;y/=b){dg[e][k]=(int)(y%b); h[dg[e][k]]++; k++;} len[e]=k; x*=n; }
      l2=len[0]; l3=len[1];
      int inE=1; for(u64 v=0;v<b;v++) if(inJ[v] && h[v]!=1) inE=0;
      NE+=inE;
      for(int e=0;e<2;e++) for(int t=0;t<len[e];t++) if(inJ[dg[e][t]]){Np[e][t]++; if(inE) NEp[e][t]++;}
    }
    printf("b=%llu J={%s} N=%llu NE=%llu l2=%d l3=%d\n",b,argv[3],hi-lo,NE,l2,l3);
    for(int e=0;e<2;e++){int ln=e?l3:l2; for(int t=0;t<ln;t++)
      printf("e=%d t=%d dtop=%d Np=%llu NEp=%llu rho=%.4f\n",e+2,t,ln-t,Np[e][t],NEp[e][t],
             Np[e][t]? ((double)NEp[e][t]/Np[e][t])/((double)NE/(hi-lo)) : 0.0);}
    return 0;}
  if(!strcmp(argv[1],"low")){
    int tmax=atoi(argv[3]);
    for(int e=2;e<=3;e++) for(int t=0;t<=tmax;t++){
      u64 mod=pw(b,t+1), bt=pw(b,t); u64 *c=calloc(b,sizeof(u64));
      for(u64 r=0;r<mod;r++){u128 y=(u128)r*r%mod; if(e==3) y=y*r%mod; c[(u64)(y/bt)%b]++;}
      u64 mx=0,arg=0; for(u64 w=0;w<b;w++) if(c[w]>mx){mx=c[w];arg=w;}
      double bpi=(double)mx*b/mod; double G=-1; int v=(t+1)/2;
      if(t>=1){u64 bv=pw(b,v); double s=0; for(u64 r=0;r<bv;r++){u128 x=(u128)e*r%bv; if(e==3) x=x*r%bv; s+=gcdu((u64)x,bv);} G=s/bv;}
      printf("b=%llu e=%d t=%d b*max_pi=%.5f argmax=%llu",b,e,t,bpi,arg);
      if(t>=1) printf(" v=%d G=%.4f bound_ii=b*(1/b+G/b^v)=%.5f",v,G,1.0+G*b/pow((double)b,v));
      printf("\n"); free(c);}
    return 0;}
  return 1;}
