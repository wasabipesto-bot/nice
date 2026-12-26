/* (30,2): prefixes with equal windows at columns 4, 548, 629; class sizes. */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned __int128 u128;
static int cmp(const void*a,const void*b){ const long*x=a,*y=b; for(int i=0;i<3;i++){ if(x[i]<y[i]) return -1; if(x[i]>y[i]) return 1;} return 0; }
int main(void){ long b=30,B=900,N=29*900; long cols[3]={4,548,629}; u128 D=(u128)b*B*B;
  long *t=malloc(sizeof(long)*4*N);
  for(long i=0;i<N;i++){ for(int c=0;c<3;c++){ u128 n=(u128)(B+i)*B+cols[c]; t[4*i+c]=(long)(((n*n*n)/D)%B);} t[4*i+3]=B+i; }
  qsort(t,N,4*sizeof(long),cmp);
  long best=0, ncl=0; long i=0; while(i<N){ long j=i; while(j+1<N && cmp(t+4*i,t+4*(j+1))==0) j++; long sz=j-i+1;
    if(sz>=2){ ncl++; if(ncl<=5){ printf("class size %ld, prefixes:",sz); for(long k=i;k<=j;k++) printf(" %ld",t[4*k+3]); printf("\n"); } }
    if(sz>best) best=sz; i=j+1; }
  printf("ex30: classes with >=2 prefixes: %ld ; largest %ld\n",ncl,best);
  return 0; }
