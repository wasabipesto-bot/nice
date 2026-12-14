/* Referee A (PR4): direct DFT of label sets on Z/b.
   input : b nblocks thr ; then per block: kind N ; N labels
   output: per block "B idx kind N W" then "h re im" for |coef|>=thr (coef = b^-1 sum e(-h d/b))
           then "F W" and the coefficients of f = 1 - sum(kind 0 blocks) with |coef|>=thr.        */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
int main(void){
  long b,nb; double thr;
  if(scanf("%ld %ld %lf",&b,&nb,&thr)!=3) return 1;
  double *cs=malloc(sizeof(double)*b),*sn=malloc(sizeof(double)*b);
  for(long t=0;t<b;t++){ cs[t]=cos(2*M_PI*(double)t/b); sn[t]=-sin(2*M_PI*(double)t/b); }
  double *fre=calloc(b,sizeof(double)),*fim=calloc(b,sizeof(double));
  double *qre=calloc(b,sizeof(double)),*qim=calloc(b,sizeof(double));
  double *re=malloc(sizeof(double)*b),*im=malloc(sizeof(double)*b);
  fre[0]=1.0;
  for(long B=0;B<nb;B++){
    long kind,N; if(scanf("%ld %ld",&kind,&N)!=2) return 2;
    long *d=malloc(sizeof(long)*N),*ix=malloc(sizeof(long)*N);
    for(long i=0;i<N;i++){ if(scanf("%ld",&d[i])!=1) return 3; d[i]%=b; ix[i]=0; }
    double W=0;
    for(long h=0;h<b;h++){
      double sr=0,si=0;
      for(long i=0;i<N;i++){ sr+=cs[ix[i]]; si+=sn[ix[i]]; ix[i]+=d[i]; if(ix[i]>=b) ix[i]-=b; }
      sr/=b; si/=b; re[h]=sr; im[h]=si; W+=sqrt(sr*sr+si*si);
      if(kind==0){ fre[h]-=sr; fim[h]-=si; } else { qre[h]+=sr; qim[h]+=si; }
    }
    printf("B %ld %ld %ld %.9g\n",B,kind,N,W);
    for(long h=0;h<b;h++){ double a=sqrt(re[h]*re[h]+im[h]*im[h]); if(a>=thr) printf("%ld %.12g %.12g\n",h,re[h],im[h]); }
    free(d); free(ix);
  }
  double W=0; for(long h=0;h<b;h++) W+=sqrt(fre[h]*fre[h]+fim[h]*fim[h]);
  printf("F %.9g\n",W);
  for(long h=0;h<b;h++){ double a=sqrt(fre[h]*fre[h]+fim[h]*fim[h]); if(a>=thr) printf("%ld %.12g %.12g\n",h,fre[h],fim[h]); }
  W=0; for(long h=0;h<b;h++) W+=sqrt(qre[h]*qre[h]+qim[h]*qim[h]);
  printf("Q %.9g\n",W);
  for(long h=0;h<b;h++){ double a=sqrt(qre[h]*qre[h]+qim[h]*qim[h]); if(a>=thr) printf("%ld %.12g %.12g\n",h,qre[h],qim[h]); }
  printf("END\n");
  return 0;
}
