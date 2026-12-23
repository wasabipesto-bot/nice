/* Referee's determinant modulo primes p < 2^31 (own code). stdin: "m np" then np primes, then m*m integers (row major).
   stdout: det mod p_i in [0, p_i) for each prime, one per line. Gaussian elimination with row swaps, uint64 arithmetic. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static uint64_t pw(uint64_t a, uint64_t e, uint64_t p){uint64_t r=1;a%=p;while(e){if(e&1)r=r*a%p;a=a*a%p;e>>=1;}return r;}
int main(void){
  int m,np; if(scanf("%d %d",&m,&np)!=2) return 1;
  uint64_t *ps=malloc(sizeof(uint64_t)*np); for(int i=0;i<np;i++) if(scanf("%llu",(unsigned long long*)&ps[i])!=1) return 1;
  long long *M=malloc(sizeof(long long)*(size_t)m*m); for(size_t i=0;i<(size_t)m*m;i++) if(scanf("%lld",&M[i])!=1) return 1;
  uint64_t *a=malloc(sizeof(uint64_t)*(size_t)m*m);
  for(int q=0;q<np;q++){
    uint64_t p=ps[q];
    for(size_t i=0;i<(size_t)m*m;i++){long long x=M[i]%(long long)p; if(x<0)x+=p; a[i]=(uint64_t)x;}
    uint64_t det=1;
    for(int c=0;c<m;c++){
      int piv=-1; for(int r=c;r<m;r++) if(a[(size_t)r*m+c]){piv=r;break;}
      if(piv<0){det=0;break;}
      if(piv!=c){ for(int j=0;j<m;j++){uint64_t t=a[(size_t)c*m+j];a[(size_t)c*m+j]=a[(size_t)piv*m+j];a[(size_t)piv*m+j]=t;} det=(p-det)%p; }
      uint64_t d=a[(size_t)c*m+c]; det=det*d%p; uint64_t inv=pw(d,p-2,p);
      uint64_t *rc=a+(size_t)c*m;
      for(int r=c+1;r<m;r++){
        uint64_t *rr=a+(size_t)r*m; uint64_t x=rr[c]; if(!x) continue;
        uint64_t f=(p - x*inv%p)%p;      /* rr += f*rc */
        for(int j=c;j<m;j++) rr[j]=(rr[j]+f*rc[j])%p;
      }
    }
    printf("%llu\n",(unsigned long long)det);
  }
  return 0;
}
