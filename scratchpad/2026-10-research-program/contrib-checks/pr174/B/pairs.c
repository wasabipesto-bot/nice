/* Two-column statistics from the definition, every column pair (y1<y2) at (b,s).
   m2 = largest class of x in [B,bB) under (W(x,y1),W(x,y2)) = largest X for that pair.
   Tests: (2) explicit form  m2 <= 4 tau 3^w (b + bT^2/B) + tau^2 3^w (b^(2/3) + B)
          mutant M2:          m2 <= (B + b + bT^2/B)/8
          Z_pair = m2^2/(bBM), M = G/gcd(G,3), G = gcd(bB, 3(y2-y1))   [(5) for the pair]
          s=1, T > sqrt b:    m2 <= 4b + 72 b tau(b)   [section 3, one digit]; mutant m2 <= b/4
   usage: pairs b s */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
static long gcdl(long a,long c){while(c){long t=a%c;a=c;c=t;}return a<0?-a:a;}
int main(int argc,char**argv){
  long b=atol(argv[1]),s=atol(argv[2]),B=1;for(int i=0;i<s;i++)B*=b;
  long NX=(b-1)*B; uint32_t *W=malloc(4*NX*B); u128 den=(u128)b*B*B;
  for(long x=B;x<b*B;x++)for(long y=0;y<B;y++){u128 N=(u128)x*B+y;W[(x-B)*B+y]=(uint32_t)(((N*N*N)/den)%(u128)B);}
  long tau=0,om=0; for(long d=1;d<=b;d++)if(b%d==0)tau++; {long c=b;for(long p=2;p<=c;p++)if(c%p==0){om++;while(c%p==0)c/=p;}}
  double p3=pow(3,om);
  long *cnt=calloc(B*B,sizeof(long));
  long maxm2=0; double maxr2=0,maxrbare=0,maxZ=0,maxr1=0; long fail2=0,failM2=0,fail1=0,failM1=0,npairs=0,n1=0;
  long arg[4]={0};
  for(long y1=0;y1<B;y1++)for(long y2=y1+1;y2<B;y2++){
    long m2=0;
    for(long i=0;i<NX;i++){long k=(long)W[i*B+y1]*B+W[i*B+y2];if(++cnt[k]>m2)m2=cnt[k];}
    for(long i=0;i<NX;i++)cnt[(long)W[i*B+y1]*B+W[i*B+y2]]=0;
    npairs++;
    long T1=B/gcdl(y1,B),T2=B/gcdl(y2,B),T=T1/gcdl(T1,T2)*T2;
    double bare=B+b+(double)b*T*T/B;
    double bound2=4.0*tau*p3*(b+(double)b*T*T/B)+(double)tau*tau*p3*(cbrt((double)b*b)+B);
    if(m2>bound2)fail2++; if(m2>bare/8)failM2++;
    if(m2/bound2>maxr2)maxr2=m2/bound2; if(m2/bare>maxrbare){maxrbare=m2/bare;}
    long G=gcdl(b*B,3*(y2-y1)),M=G/gcdl(G,3); double Z=(double)m2*m2/((double)b*B*M);
    if(Z>maxZ){maxZ=Z;arg[0]=y1;arg[1]=y2;arg[2]=m2;arg[3]=M;}
    if(m2>maxm2)maxm2=m2;
    if(s==1&&(double)T*T>b){n1++; if(m2>4*b+72*b*tau)fail1++; if(4*m2>b)failM1++; if((double)m2/b>maxr1)maxr1=(double)m2/b;}
  }
  printf("b=%ld s=%ld pairs=%ld maxm2=%ld fail(2)=%ld maxratio(2)=%.4g mutantM2fail=%ld max m2/(B+b+bT^2/B)=%.4f maxZpair=%.4f at y=%ld,%ld m2=%ld M=%ld",
    b,s,npairs,maxm2,fail2,maxr2,failM2,maxrbare,maxZ,arg[0],arg[1],arg[2],arg[3]);
  if(s==1)printf(" s1pairsT>sqrtb=%ld fail(3s1)=%ld max m2/b=%.4f mutantM1fail=%ld",n1,fail1,maxr1,failM1);
  printf("\n");return 0;
}
