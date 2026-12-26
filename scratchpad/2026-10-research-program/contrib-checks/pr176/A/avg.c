/* Exact averages over A_b of e(sum_{j in S} c_j d_{L+j}(n^3)^2 / b), from our definitions:
   L = ceil(b/5), I_b = {n : len(n^2)+len(n^3) = b}, A_b = {n in I_b : n^2(n+1) = b(b-1)/2 mod b-1}.
   For every S subset of [0,L) and every unit vector c on S (or K sampled units per axis, K>0),
   reports max |avg|, and avg at c = 1.  usage: avg b [K seed] */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
typedef unsigned __int128 u128;
static u128 PW[64]; static int KMAX; static int len(u128 x, int b){int k=0; while(k<=KMAX && PW[k]<=x) k++; return k;} /* PW[k]=b^k, k<=KMAX=3L+1 */
static int gcd(int a,int b){while(b){int t=a%b;a=b;b=t;}return a;}
int main(int argc,char**argv){
  int b=atoi(argv[1]); int K=argc>2?atoi(argv[2]):0; unsigned seed=argc>3?atoi(argv[3]):1;
  if(b>30) return 1;
  int L=(b+4)/5; long long N=1; for(int i=0;i<L;i++) N*=b; int d=b-1;
  KMAX=3*L+1; PW[0]=1; for(int i=1;i<=KMAX;i++) PW[i]=PW[i-1]*(u128)b;
  /* distinct squares mod b */
  int sqidx[256], sqval[256], q=0; for(int x=0;x<b;x++) sqidx[x]=-1;
  for(int x=0;x<b;x++){int s=x*x%b; if(sqidx[s]<0){sqidx[s]=q; sqval[q]=s; q++;}}
  /* output values per axis: 0 then units (all, or K sampled) */
  int outv[256], no=0; outv[no++]=0; int units[256],nu=0;
  for(int c=1;c<b;c++) if(gcd(c,b)==1) units[nu++]=c;
  if(K>0 && K<nu){ srand(seed); for(int i=nu-1;i>0;i--){int j=rand()%(i+1);int t=units[i];units[i]=units[j];units[j]=t;} nu=K; }
  for(int i=0;i<nu;i++) outv[no++]=units[i];
  long long QL=1; for(int i=0;i<L;i++) QL*=q;
  long long *H=calloc(QL,sizeof(long long)); long long A=0;
  long long target=((long long)b*(b-1)/2)%d;
  for(long long n=1;n<N;n++){
    u128 n2=(u128)n*n, n3=n2*n;
    if(len(n2,b)+len(n3,b)!=b) continue;
    long long r=n%d; if(((r*r%d)*((r+1)%d))%d!=target) continue;
    u128 t=n3; for(int i=0;i<L;i++) t/=b;   /* t = floor(n^3/N) */
    long long idx=0, mul=1;
    for(int j=0;j<L;j++){int dj=(int)(t%b); t/=b; idx+=mul*sqidx[dj*dj%b]; mul*=q;}
    H[idx]++; A++;
  }
  /* separable transform: axis j from q inputs to no outputs */
  long long cur=QL; double complex *X=malloc(sizeof(double complex)*QL);
  for(long long i=0;i<QL;i++) X[i]=H[i];
  int dims[16]; for(int j=0;j<L;j++) dims[j]=q;
  for(int ax=0;ax<L;ax++){
    long long inner=1; for(int j=0;j<ax;j++) inner*=dims[j];
    long long outer=1; for(int j=ax+1;j<L;j++) outer*=dims[j];
    long long nsz=inner*no*outer; double complex *Y=calloc(nsz,sizeof(double complex));
    for(long long o=0;o<outer;o++) for(int a=0;a<q;a++) for(long long i=0;i<inner;i++){
      double complex x=X[(o*q+a)*inner+i]; if(x==0) continue;
      for(int c=0;c<no;c++){ double ph=2*M_PI*(double)((long long)outv[c]*sqval[a]%b)/b;
        Y[(o*no+c)*inner+i]+=x*cexp(I*ph);} }
    free(X); X=Y; dims[ax]=no; cur=nsz;
  }
  int M=1<<L; double *mx=calloc(M,sizeof(double)); double *one=calloc(M,sizeof(double));
  for(long long id=0;id<cur;id++){ long long t=id; int mask=0, allone=1;
    for(int j=0;j<L;j++){int c=t%no; t/=no; if(c){mask|=1<<j; if(outv[c]!=1) allone=0;}}
    double v=cabs(X[id])/A; if(v>mx[mask]) mx[mask]=v; if(allone) one[mask]=v; }
  printf("b %d L %d |A_b| %lld units/axis %d ref 1/sqrt|A| %.3e\n",b,L,A,no-1,1/sqrt((double)A));
  for(int m=1;m<M;m++){ printf("S ");
    for(int j=0;j<L;j++) printf("%c",(m>>j)&1?'1':'0');
    printf(" |S| %d max %.4e c=1 %.4e\n",__builtin_popcount(m),mx[m],one[m]); }
  return 0;
}
