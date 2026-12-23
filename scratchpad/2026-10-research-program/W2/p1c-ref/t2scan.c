/* Referee: exact T_1, T_2 by direct enumeration of n mod b^2 (full arithmetic), ratio T_2/((b-2)T_1).
   usage: t2scan B1 B2   prints "b T1 T2 ratio prime?" */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef uint64_t u64;
static int isprime(int n){ if(n<2) return 0; for(int d=2;d*d<=n;d++) if(n%d==0) return 0; return 1; }
int main(int argc,char**argv){
  int B1=atoi(argv[1]), B2=atoi(argv[2]);
  for(int b=B1;b<=B2;b++){
    u64 B=(u64)b*b, T1=0, T2=0;
    for(u64 r0=0;r0<(u64)b;r0++){
      u64 s0=(r0*r0)%b, c0=(s0*r0)%b; if(s0==c0) continue; T1++;
      for(u64 t=0;t<(u64)b;t++){
        u64 n=r0+t*b; u64 sq=(n*n)%B; u64 cu=((sq*n)%B);
        u64 a0=sq%b,a1=sq/b,c0_=cu%b,c1=cu/b;
        if(a0==a1||a0==c0_||a0==c1||a1==c0_||a1==c1||c0_==c1) continue; T2++;
      }
    }
    printf("%d %llu %llu %.6f %d\n",b,(unsigned long long)T1,(unsigned long long)T2,(double)T2/((double)(b-2)*T1),isprime(b));
  }
  return 0;
}
