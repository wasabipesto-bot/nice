/* aud.c -- auditor's own program for W3/C4-M17 (Theorem S2'', Corollary I'' core, the (30,2) example).
   Pinned definition at e = 1: B = b^s, prefixes x in [B, bB), columns y in [0, B),
   window W(x,y) = floor((xB+y)^3 / (b B^2)) mod B.  Exact integers (unsigned __int128).
   Modes:
     S b s          : every column pair: largest joint window class against S2'' with the TRUE q = bB/gcd(3d,bB)
                      and with the PRINTED q = bB/(theta*gcd_b(d)); counts pairs where the cap binds; mutant N/(2 sqrt q).
     G b s          : every closed (W*) rectangle (|X|>=2, |Y|>=1, X a full joint class over Y, Y all common columns),
                      for |Y|>=2: Gmin (min over pairs of gcd_b(diff)) against Gall (gcd_b of the gcd of all diffs).
     R b s y1 y2 .. : the joint classes of the given columns, largest class, and its closure (all common columns).
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

typedef unsigned __int128 u128;
static long b, s, B, NX;           /* NX = (b-1)B prefixes */
static unsigned *W;                /* W[(x-B)*B + y] */
static int np; static long pr[8];  /* primes of b */

static long gcdl(long a, long c){ while(c){ long t=a%c; a=c; c=t;} return a<0?-a:a; }
static long gcd_b(long n){ long r=1; for(int i=0;i<np;i++){ while(n%pr[i]==0){ n/=pr[i]; r*=pr[i]; } } return r; }

static void setup(void){
  long t=b; np=0; for(long p=2;p*p<=t;p++) if(t%p==0){ pr[np++]=p; while(t%p==0) t/=p; } if(t>1) pr[np++]=t;
  B=1; for(int i=0;i<s;i++) B*=b; NX=(b-1)*B;
  W=malloc(sizeof(unsigned)*NX*B); if(!W){ fprintf(stderr,"oom\n"); exit(1); }
  u128 den=(u128)b*B*B;
  for(long x=B;x<b*B;x++) for(long y=0;y<B;y++){
    u128 n=(u128)x*B+y; u128 c=n*n*n; W[(x-B)*B+y]=(unsigned)((c/den)%(u128)B);
  }
}
static double gstar(void){ double g=1; int even=0; for(int i=0;i<np;i++){ g*=1+1/sqrt((double)pr[i]); if(pr[i]==2) even=1; } return even? g*sqrt(2.0):g; }

static void modeS(void){
  int theta=(b%3==0)?3:1; double gs=gstar(); int gb=(b%2==0)?2:1;
  double Cb=24.36*sqrt((double)gb)*(double)b/(b-1);
  double err=Cb*sqrt((double)b*B)+6.169*b;
  long bB=b*B;
  int *cnt=calloc((size_t)B*B,sizeof(int)); long *touch=malloc(sizeof(long)*NX);
  long pairs=0, failT=0, failP=0, capb=0, mut=0; double worst=0; long wy=0,wd=0,wc=0; double wq=0;
  double worstP=0;
  for(long y=0;y<B;y++) for(long y2=y+1;y2<B;y2++){
    long d=y2-y; long nt=0, mx=0;
    for(long i=0;i<NX;i++){ long k=(long)W[i*B+y]*B+W[i*B+y2]; if(cnt[k]==0) touch[nt++]=k; int v=++cnt[k]; if(v>mx) mx=v; }
    for(long j=0;j<nt;j++) cnt[touch[j]]=0;
    pairs++;
    long g=gcdl(3*d,bB); double qt=(double)bB/g; double qp=(double)bB/((double)theta*gcd_b(d));
    if((double)theta*gcd_b(d)!=(double)g) capb++;
    double bt=3.085*gs*NX/sqrt(qt)+err, bp=3.085*gs*NX/sqrt(qp)+err;
    if(mx>bt) failT++; if(mx>bp) failP++;
    if(mx>NX/(2*sqrt(qt))) mut++;
    if(mx/bt>worst){ worst=mx/bt; wy=y; wd=d; wc=mx; wq=qt; }
    if(mx/bp>worstP) worstP=mx/bp;
  }
  printf("S b=%ld s=%ld B=%ld NX=%ld gamma*=%.5f Cb=%.4f pairs=%ld capbinds=%ld failTrueQ=%ld failPrintedQ=%ld worstTrue=%.5f (y=%ld d=%ld class=%ld q=%.0f) worstPrinted=%.5f mutantN/2sqrtq_fail=%ld\n",
         b,s,B,NX,gs,Cb,pairs,capb,failT,failP,worst,wy,wd,wc,wq,worstP,mut);
}

/* closed rectangle enumeration */
static long nrect=0, nrect2=0, nexc=0, maxratio=1; static long exY[64]; static int exn=0; static long exX=0;
static char *inY;
static void process(long *X, long nx, char *Y){
  long ys[4096]; int ny=0; for(long y=0;y<B;y++) if(Y[y]){ if(ny<4096) ys[ny]=y; ny++; }
  nrect++; if(ny<2) return; nrect2++;
  if(ny>4096){ fprintf(stderr,"Y too large\n"); exit(1); }
  long ga=0; for(int i=1;i<ny;i++) ga=gcdl(ga,ys[i]-ys[0]); long Gall=gcd_b(ga);
  long Gmin=-1; for(int i=0;i<ny;i++) for(int j=i+1;j<ny;j++){ long g=gcd_b(ys[j]-ys[i]); if(Gmin<0||g<Gmin) Gmin=g; }
  if(Gmin!=Gall){ nexc++; if(Gmin/Gall>maxratio){ maxratio=Gmin/Gall; exn=ny<64?ny:64; for(int i=0;i<exn;i++) exY[i]=ys[i]; exX=nx; } }
}
static void dfs(long *X, long nx, char *Y, long start){
  long *bucket=malloc(sizeof(long)*nx); long *head=malloc(sizeof(long)*B); long *cnt=malloc(sizeof(long)*B);
  char *Y2=malloc(B);
  for(long c=start;c<B;c++){
    if(Y[c]) continue;
    memset(cnt,0,sizeof(long)*B);
    for(long i=0;i<nx;i++) cnt[W[(X[i]-B)*B+c]]++;
    long pos=0; for(long v=0;v<B;v++){ head[v]=pos; pos+=cnt[v]; }
    long *h2=malloc(sizeof(long)*B); memcpy(h2,head,sizeof(long)*B);
    for(long i=0;i<nx;i++){ long v=W[(X[i]-B)*B+c]; bucket[h2[v]++]=X[i]; }
    free(h2);
    for(long v=0;v<B;v++){
      if(cnt[v]<2) continue;
      long *C=bucket+head[v]; long nc=cnt[v];
      int ok=1;
      for(long y=0;y<B;y++){
        unsigned w0=W[(C[0]-B)*B+y]; char all=1;
        for(long i=1;i<nc;i++) if(W[(C[i]-B)*B+y]!=w0){ all=0; break; }
        Y2[y]=all;
        if(y<c && all!=Y[y]){ ok=0; break; }
      }
      if(!ok) continue;
      long *Cc=malloc(sizeof(long)*nc); memcpy(Cc,C,sizeof(long)*nc);
      process(Cc,nc,Y2);
      char *Y3=malloc(B); memcpy(Y3,Y2,B);
      dfs(Cc,nc,Y3,c+1);
      free(Y3); free(Cc);
    }
  }
  free(bucket); free(head); free(cnt); free(Y2);
}
static void modeG(void){
  long *X=malloc(sizeof(long)*NX); for(long i=0;i<NX;i++) X[i]=B+i;
  char *Y=calloc(B,1);
  dfs(X,NX,Y,0);
  printf("G b=%ld s=%ld omega=%d closed=%ld withY>=2=%ld Gmin!=Gall=%ld maxratio=%ld",b,s,np,nrect,nrect2,nexc,maxratio);
  if(nexc){ printf(" example |X|=%ld Y=",exX); for(int i=0;i<exn;i++) printf("%ld%s",exY[i],i+1<exn?",":""); }
  printf("\n");
}
typedef struct { unsigned long long k; long x; } KX;
static int cmpkx(const void*p,const void*q){ const KX*u=p,*v=q; return u->k<v->k?-1:u->k>v->k?1:(u->x<v->x?-1:1); }
static void modeR(int k, long *ys){
  long best=0; long bestx0=-1; long *cls=malloc(sizeof(long)*NX);
  /* group by joint window over ys via sorting keys */
  KX *a=malloc(sizeof(KX)*NX);
  for(long i=0;i<NX;i++){ unsigned long long key=0; for(int j=0;j<k;j++) key=key*(unsigned long long)B+W[i*B+ys[j]]; a[i].k=key; a[i].x=B+i; }
  /* simple counting via qsort */
  qsort(a,NX,sizeof(KX),cmpkx);
  long nclass2=0;
  for(long i=0;i<NX;){ long j=i; while(j<NX&&a[j].k==a[i].k) j++; if(j-i>=2) nclass2++; if(j-i>best){ best=j-i; bestx0=i; } i=j; }
  printf("R b=%ld s=%ld cols=",b,s); for(int j=0;j<k;j++) printf("%ld%s",ys[j],j+1<k?",":"");
  printf(" classes>=2:%ld largest=%ld X=",nclass2,best);
  for(long i=bestx0;i<bestx0+best;i++){ cls[i-bestx0]=a[i].x; printf("%ld%s",a[i].x,i+1<bestx0+best?",":""); }
  printf(" closure=");
  for(long y=0;y<B;y++){ unsigned w0=W[(cls[0]-B)*B+y]; int all=1; for(long i=1;i<best;i++) if(W[(cls[i]-B)*B+y]!=w0){all=0;break;} if(all) printf("%ld ",y); }
  /* every class of size >= 2: closure, report those whose closure equals the given set */
  long exact=0;
  for(long i=0;i<NX;){ long j=i; while(j<NX&&a[j].k==a[i].k) j++;
    if(j-i>=2){ long ncl=0; int eq=1; for(long y=0;y<B;y++){ unsigned w0=W[(a[i].x-B)*B+y]; int all=1; for(long t=i+1;t<j;t++) if(W[(a[t].x-B)*B+y]!=w0){all=0;break;} if(all){ ncl++; int in=0; for(int q=0;q<k;q++) if(ys[q]==y) in=1; if(!in) eq=0; } } if(ncl!=k) eq=0; if(eq) exact++; }
    i=j; }
  printf(" | classes(>=2) whose closure is exactly the given columns: %ld\n",exact);
}
int main(int argc,char**argv){
  if(argc<4){ fprintf(stderr,"usage\n"); return 1; }
  b=atol(argv[2]); s=atol(argv[3]); setup();
  if(argv[1][0]=='S') modeS();
  else if(argv[1][0]=='G') modeG();
  else { int k=argc-4; long ys[16]; for(int i=0;i<k;i++) ys[i]=atol(argv[4+i]); modeR(k,ys); }
  return 0;
}
