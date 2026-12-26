/* Theorem S2' on the arc count it actually bounds: S2(delta,sigma) = max over theta0 of
   #{x in [B,pB) : ||f(x) - theta0|| < 1/B}, f(x) = 3 delta x (Bx + sigma)/(pB^2), exact integers.
   Every pair y < y' (delta = y'-y, sigma = y+y'). Needed constants and mutants. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
typedef unsigned __int128 u128;
static long gcdl(long a,long b){while(b){long t=a%b;a=b;b=t;}return a;}
static int cmp(const void*a,const void*b){unsigned long x=*(unsigned long*)a,y=*(unsigned long*)b;return x<y?-1:x>y;}
int main(int argc,char**argv){
  long p=atol(argv[1]); int s=atoi(argv[2]);
  long B=1; for(int i=0;i<s;i++) B*=p;
  long N=(p-1)*B; unsigned long D=(unsigned long)p*B*B;
  double gam=(p==2)?1+sqrt(2.0):1+1/sqrt((double)p), g=(p==2)?2:1, Cb=24.36*sqrt(g)*p/(p-1.0), sq=sqrt((double)p*B);
  unsigned long *r=malloc(sizeof(unsigned long)*2*N);
  long pairs=0,fail=0,fA=0,fB=0,fA2=0,fB2=0,maxS=0; double maxr=0,ra=0,rb=0; long ad=0,as_=0;
  for(long y=0;y<B;y++) for(long y2=y+1;y2<B;y2++){
    long d=y2-y, sg=y+y2;
    for(long i=0;i<N;i++){ u128 x=B+i; r[i]=(unsigned long)(((u128)3*d*x%D)*((x*B+sg)%D)%D); }
    qsort(r,N,sizeof(unsigned long),cmp);
    for(long i=0;i<N;i++) r[N+i]=r[i]+D;
    long best=0,j=0; for(long i=0;i<N;i++){ if(j<i) j=i; while(j+1<i+N && r[j+1]-r[i]<(unsigned long)(2*B)) j++; if(j-i+1>best) best=j-i+1; }
    long q=p*B/gcdl(3*d,p*B); double mainv=gam*N/sqrt((double)q);
    double bound=3.085*mainv+Cb*sq+6.169*p;
    pairs++; if(best>bound) fail++;
    if(best>Cb*sq+6.169*p) fA++;            /* C_a = 0 */
    if(best>3.085*mainv+6.169*p) fB++;       /* C_b = 0 */
    if(best>1.0*mainv+Cb*sq/4+6.169*p) fA2++;/* C_a -> 1, C_b -> C_b/4 */
    if(best>3.085*mainv+0.5*sq+6.169*p) fB2++; /* C_b -> 0.5 */
    double t=best/bound; if(t>maxr){maxr=t;ad=d;as_=best;}
    double t2=(best-Cb*sq-6.169*p)/mainv; if(t2>ra) ra=t2;
    double t3=(best-3.085*mainv-6.169*p)/sq; if(t3>rb) rb=t3;
    if(best>maxS) maxS=best;
  }
  printf("arc (%ld,%d) B=%ld N=%ld pairs=%ld fail=%ld maxratio=%.4f (delta=%ld S2=%ld) maxS2=%ld\n",p,s,B,N,pairs,fail,maxr,ad,as_,maxS);
  printf("  least Ca with Cb,p-term kept: %.4f ; least Cb with Ca,p-term kept: %.4f\n",ra,rb);
  printf("  mutants: Ca=0 fails %ld ; Cb=0 fails %ld ; (Ca=1,Cb/4) fails %ld ; Cb=0.5 fails %ld\n",fA,fB,fA2,fB2);
  return 0;
}
