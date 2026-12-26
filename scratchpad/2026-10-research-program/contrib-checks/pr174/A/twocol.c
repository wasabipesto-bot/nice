/* PR 174 referee A: largest two-column fibre m2(b,s) = max over y<y' of the largest set of x in [B,bB)
   sharing both window digits, from the definition of (W*) at e = 1. For s = 1 also tests the explicit
   one-digit count of NOTES §3: when T > sqrt(b), m <= b + 3b^2/T^2 + 36 b (tau(t1)+tau(t2)).
   usage: twocol s bmin bmax */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128;
static long gcdl(long a, long b){ while(b){ long t=a%b; a=b; b=t;} return a; }
static long tau(long n){ long c=0; for(long d=1; d*d<=n; d++) if(n%d==0) c += (d*d==n)?1:2; return c; }
int main(int argc, char **argv){
  int s = atoi(argv[1]); long bmin = atol(argv[2]), bmax = atol(argv[3]);
  for(long b=bmin; b<=bmax; b++){
    long B=1; for(int i=0;i<s;i++) B*=b;
    long nx = (b-1)*B;                     /* x = B .. bB-1 */
    unsigned *dig = malloc(sizeof(unsigned)*(size_t)B*nx);
    u128 den = (u128)b*B*B;
    for(long y=0;y<B;y++) for(long i=0;i<nx;i++){
      u128 v = (u128)(B+i)*B + y; v = v*v*v; dig[(size_t)y*nx+i] = (unsigned)((v/den) % B);
    }
    unsigned *cnt = calloc((size_t)B*B, sizeof(unsigned));
    long best=0, by=0, by2=0, viol=0, tested=0; double worst=0; /* worst = max m/explicit bound */
    for(long y=0;y<B;y++) for(long y2=y+1;y2<B;y2++){
      unsigned *d1=dig+(size_t)y*nx, *d2=dig+(size_t)y2*nx; long mx=0;
      for(long i=0;i<nx;i++){ unsigned c = ++cnt[(size_t)d1[i]*B+d2[i]]; if(c>mx) mx=c; }
      for(long i=0;i<nx;i++) cnt[(size_t)d1[i]*B+d2[i]]=0;
      if(mx>best){best=mx; by=y; by2=y2;}
      if(s==1){
        long t1=b/gcdl(y,b), t2=b/gcdl(y2,b), T=t1/gcdl(t1,t2)*t2;
        if(T*T>b){ double E = b + 3.0*b*b/((double)T*T) + 36.0*b*(tau(t1)+tau(t2));
          tested++; if(mx>E) viol++; if(mx/E>worst) worst=mx/E; }
      }
    }
    printf("s=%d b=%ld B=%ld m2=%ld at y=%ld,%ld  m2/B=%.4f m2/(b^.25 B)=%.4f",
      s,b,B,best,by,by2,(double)best/B,(double)best/(B*pow((double)b,0.25)));
    if(s==1) printf("  explicit§3: pairs=%ld viol=%ld max m/E=%.4f",tested,viol,worst);
    printf("\n"); fflush(stdout);
    free(dig); free(cnt);
  }
  return 0;
}
