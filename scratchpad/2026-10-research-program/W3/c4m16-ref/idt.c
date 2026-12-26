/* Step 3 of Theorem S2': T_h directly against (1/q')sum_k what(beta+k/q') G(a,-k;q'),
   phases reduced exactly modulo 1 in integers; the intermediate claims; per-h bound and its mutant. */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
typedef __int128 i128;
static long gcdl(long a,long b){if(a<0)a=-a;while(b){long t=a%b;a=b;b=t;}return a;}
static double complex ephase(i128 num,i128 den){ i128 r=num%den; if(r<0) r+=den; double t=(double)r/(double)den; return cexp(2*M_PI*I*t); }
int main(int argc,char**argv){
  long p=atol(argv[1]); int s=atoi(argv[2]); long ymax=atol(argv[3]);
  long B=1; for(int i=0;i<s;i++) B*=p;
  long N=(p-1)*B, R=(N+3)/4, M=N+R-1, K=B/2; i128 D=(i128)p*B*B;
  long J0=B-R+1, J1=J0+M-1, X0=J0, X1=J1+R-1; long nx=X1-X0+1;
  double *w=malloc(sizeof(double)*nx); double Wsum=0;
  for(long x=X0;x<=X1;x++){ long c=0; for(long i=0;i<R;i++){ long z=x-i; if(z>=J0&&z<=J1) c++; } w[x-X0]=(double)c/R; Wsum+=w[x-X0]; }
  long cases=0,q1=0,q2=0,failG=0,failS=0,failT=0,failMut=0,failW=0; double maxdiff=0,maxrel=0,maxrT=0,maxrS=0,maxrG=0;
  for(long y=0;y<=ymax;y++) for(long d=1;y+d<B;d++){
    long sig=2*y+d; long q=p*B/gcdl(3*d,p*B);
    for(long h=1;h<K;h++){
      i128 A2=(i128)3*d*B*h, A1=(i128)3*d*sig*h; /* h f(x) = (A2 x^2 + A1 x)/D */
      double complex Td=0;
      for(long x=X0;x<=X1;x++){ i128 X=x; Td+=w[x-X0]*ephase(A2*X*X+A1*X,D); }
      long g=gcdl(h,q), qp=q/g; long gp=(qp%2==0)?2:1;
      long a=(long)(((i128)3*h*d*qp/(p*B))%qp);
      if(gcdl(a,qp)!=1 && qp>1){ printf("gcd(a,q') != 1 at d=%ld h=%ld\n",d,h); }
      i128 step=D/qp; double complex Tg=0; double sumabs=0;
      for(long k=0;k<qp;k++){
        i128 xin=A1+(i128)k*step; /* xi = xin/D */
        double complex wh=0; for(long x=X0;x<=X1;x++) wh+=w[x-X0]*ephase(xin*x,D);
        i128 r0=xin%D; if(r0<0) r0+=D; double xi=(double)r0/(double)D; double nrm=fmin(xi,1-xi);
        double wb = (nrm>0)? fmin(Wsum,1.0/(4*R*nrm*nrm)) : Wsum;
        if(cabs(wh)>wb*(1+1e-12)+1e-12) failW++;
        double complex G=0; for(long r=0;r<qp;r++) G+=ephase((i128)a*r*r-(i128)k*r,qp);
        double rg=cabs(G)/sqrt((double)gp*qp); if(rg>maxrG) maxrG=rg; if(rg>1+1e-9) failG++;
        Tg+=wh*G; sumabs+=cabs(wh);
      }
      Tg/=qp;
      double diff=cabs(Td-Tg); if(diff>maxdiff) maxdiff=diff; if(diff/Wsum>maxrel) maxrel=diff/Wsum;
      double Sb=Wsum+M_PI*M_PI*(double)qp*qp/(4.0*R); double rS=sumabs/Sb; if(rS>maxrS) maxrS=rS; if(rS>1+1e-12) failS++;
      double Tb=sqrt((double)gp/qp)*Sb; double rT=cabs(Td)/Tb; if(rT>maxrT) maxrT=rT; if(rT>1+1e-12) failT++;
      if(cabs(Td)>sqrt((double)gp/qp)*Wsum*(1+1e-12)) failMut++;
      cases++; if(qp==1) q1++; if(qp==2) q2++;
    }
  }
  printf("set (%ld,%d) y<=%ld B=%ld N=%ld R=%ld W=%.1f K=%ld cases=%ld (q'=1: %ld, q'=2: %ld)\n",p,s,ymax,B,N,R,Wsum,K,cases,q1,q2);
  printf("  identity: max|diff|=%.3e (relative to W %.3e)\n",maxdiff,maxrel);
  printf("  |G|<=sqrt(g'q'): fails %ld max ratio %.6f ; |what|<=min(W,1/(4R||xi||^2)): fails %ld\n",failG,maxrG,failW);
  printf("  sum_k|what|<=W+pi^2q'^2/(4R): fails %ld max ratio %.4f ; per-h bound: fails %ld max ratio %.4f ; mutant without q'^2 term: fails %ld\n",failS,maxrS,failT,maxrT,failMut);
  return 0;
}
