/* EX-A small test: averages over all roots (length band I_b, and the digit-sum
   class A_b) of products of quadratic / cubic digit phases over the cube's middle.
   usage: midphase b   (b prime, b = 5L - j, j in 0..3)   prints a table. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
typedef unsigned __int128 u128;
static int ndig(u128 x, int b){int k=0; while(x){x/=b;k++;} return k;}
int main(int argc,char**argv){
  int b=atoi(argv[1]); int L=(b+4)/5; if(5*L-b>3){printf("no band\n");return 0;}
  u128 N=1; for(int i=0;i<L;i++) N*=b;
  u128 pw[80]; pw[0]=1; for(int i=1;i<80;i++) pw[i]=pw[i-1]*b;
  int m=L-2; /* interior middle digits: local 1..L-2 */
  long nt=1; for(int i=0;i<m;i++) nt*=b;
  long *H[2]; H[0]=calloc(nt,sizeof(long)); H[1]=calloc(nt,sizeof(long));
  long Q[2][2][64]={{{0}}}; /* [class][interior=0/full=1][sum d^2 mod b] */
  long C3[2][2][64]={{{0}}}; /* cubes */
  long EN[2][64]={{0}};       /* enemy (1,-3,3,-1) on local 1..4 of middle */
  long cnt[2]={0,0};
  long target=((long)b*(b-1)/2)%(b-1);
  for(u128 n=1;n<N;n++){
    u128 s=n*n, c=s*n;
    /* quick prune: digits(n^2)+digits(n^3) must equal b */
    if(ndig(s,b)+ndig(c,b)!=b) continue;
    long r=(long)(n%(u128)(b-1));
    int cls = ((r*r%(b-1))*((r+1)%(b-1))%(b-1))==target;
    int d[64]; u128 t=c/pw[L];
    for(int i=0;i<L;i++){d[i]=(int)(t%b); t/=b;}
    long idx=0; int qi=0,qf=0,ci=0,cf=0;
    for(int i=0;i<L;i++){int q=d[i]*d[i]%b, cu=q*d[i]%b; qf=(qf+q)%b; cf=(cf+cu)%b;
      if(i>=1&&i<=L-2){qi=(qi+q)%b; ci=(ci+cu)%b; idx=idx*b+d[i];}}
    int en=0; if(L-2>=4){int cc[4]={1,b-3,3,b-1}; for(int j=0;j<4;j++) en=(en+cc[j]*(d[1+j]*d[1+j]%b))%b;}
    for(int k=0;k<2;k++){ if(k==1&&!cls) break;
      cnt[k]++; H[k][idx]++; Q[k][0][qi]++; Q[k][1][qf]++; C3[k][0][ci]++; C3[k][1][cf]++; EN[k][en]++; }
  }
  const char*nm[2]={"I_b","A_b"};
  for(int k=0;k<2;k++){
    double Nr=(double)cnt[k];
    printf("b=%d L=%d interior m=%d class %s roots=%ld  N^-1/2=%.3e  b^-m/2=%.3e b^-L/2=%.3e\n",b,L,m,nm[k],cnt[k],1/sqrt(Nr),pow(b,-m/2.0),pow(b,-L/2.0));
    const char* lab[5]={"quad interior","quad full-middle","cube interior","cube full-middle","enemy(1,-3,3,-1)"};
    for(int t5=0;t5<5;t5++){ if(t5==4&&L-2<4) continue;
      long*h = t5==0?Q[k][0]:t5==1?Q[k][1]:t5==2?C3[k][0]:t5==3?C3[k][1]:EN[k];
      double mx=0; int am=0;
      for(int cc=1;cc<b;cc++){ double complex z=0; for(int v=0;v<b;v++) z+=h[v]*cexp(2*M_PI*I*(double)cc*v/b); double a=cabs(z)/Nr; if(a>mx){mx=a;am=cc;} }
      printf("  %-18s max_c |avg| = %.3e (c=%d)\n",lab[t5],mx,am);
    }
    /* random coefficient vectors on interior digits, quadratic */
    srand(12345+k); double mx=0;
    for(int it=0;it<300;it++){ int cv[64]; for(int i=0;i<m;i++) cv[i]=1+rand()%(b-1);
      double complex z=0;
      for(long id=0;id<nt;id++){ if(!H[k][id]) continue; long x=id; int ph=0;
        for(int i=m-1;i>=0;i--){int dd=x%b; x/=b; ph=(ph+cv[i]*(dd*dd%b))%b;}
        z+=H[k][id]*cexp(2*M_PI*I*ph/b);} double a=cabs(z)/Nr; if(a>mx)mx=a; }
    printf("  random quad vectors (300) max |avg| = %.3e\n",mx);
    /* TV distance of interior tuple from uniform */
    double tv=0; for(long id=0;id<nt;id++) tv+=fabs(H[k][id]/Nr-1.0/nt); tv/=2;
    printf("  TV(interior tuple, uniform) = %.3e  (pure-noise scale ~ %.3e)\n",tv, 0.4*sqrt(nt/Nr));
  }
  return 0;
}
