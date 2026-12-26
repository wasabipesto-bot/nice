/* PR 164 referee B: exact loss split on the digit tree (own code).
   usage: loss i b1 b2 ...
   For each base b and level i: every residue r < b^i; live = 2i low digits of r^2, r^3 distinct.
   For live r and every z < b: child letters X = digit i of (r+b^i z)^2, Y = digit i of cube (computed
   directly from the full child, not from the affine formula), and the split
     hitX[p] / hitY[p] (p = 0..2i-1 old positions: 0..i-1 square digits, i..2i-1 cube digits),
     ov = both X and Y hit an old letter, xy = X == Y with both fresh, dead = child not live.
   Identity checked: dead = sum hitX + sum hitY - ov + xy.
   Also (i >= 2, all R, all g, untruncated): avg over t of g*[A == d mod g] vs 1 within g^2/b (NOTES §4),
   and the affine formula X = A + 2uz, Y = B + 3u^2 z against the direct digits (NOTES §2). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;
static u64 gcd(u64 a, u64 b){ while(b){u64 t=a%b;a=b;b=t;} return a; }

int main(int argc, char **argv){
  int i = atoi(argv[1]);
  for (int ai = 2; ai < argc; ai++){
    u64 b = strtoull(argv[ai],0,10);
    u64 bi=1; for(int k=0;k<i;k++) bi*=b;
    u64 M = bi*b*b; /* b^(i+2) is enough for digits 0..i */
    u64 bim1 = bi/b;
    int P = 2*i;
    double *hx = calloc(P,sizeof(double)), *hy = calloc(P,sizeof(double));
    double ov=0, xy=0, dead=0, live=0, Tn=0, affbad=0;
    double hxg1=0, hyg1=0; /* hits on live parents with g = 1 (the truncation actually used below b = 2^1000) */
    int *pos = malloc(sizeof(int)*b);
    unsigned char *dg = malloc(2*(i+1));
    /* per-R grid check */
    double worst_excess = -1e9; u64 nviol = 0;
    double *acc = calloc(2*P, sizeof(double)); /* per R: sum over t of g*[A==d mod g] for (word,pos) */
    for (u64 rr = 0; rr < bi; rr++){
      u64 R = (i>=2) ? rr / b : rr;      /* R outer, t inner */
      u64 t = (i>=2) ? rr % b : 0;
      u64 r = (i>=2) ? R + bim1*t : rr;
      if (i>=2 && t==0) memset(acc,0,sizeof(double)*2*P);
      u128 s = ((u128)r*r) % M, c = (s*(u128)r) % M;
      u128 s2=s, c2=c;
      for (int k=0;k<=i;k++){ dg[k]=(unsigned char)(s2%b); s2/=b; dg[i+1+k]=(unsigned char)(c2%b); c2/=b; }
      /* old letters: square digits 0..i-1 -> positions 0..i-1, cube digits 0..i-1 -> positions i..2i-1 */
      u64 old[64];
      for(int k=0;k<i;k++){ old[k]=dg[k]; old[i+k]=dg[i+1+k]; }
      u64 A = dg[i], B = dg[2*i+1];
      u64 u = r % b;
      u64 gX = gcd((2*u)%b, b), gY = gcd((3*u%b*u)%b, b);
      if (gX==0) gX=b; if (gY==0) gY=b;
      if (i>=2){
        for(int p=0;p<P;p++){
          acc[p]   += (double)gX * ((A % gX) == (old[p] % gX));
          acc[P+p] += (double)gY * ((B % gY) == (old[p] % gY));
        }
        if (t==b-1){
          for(int p=0;p<P;p++){
            double e1 = acc[p]/b - 1, e2 = acc[P+p]/b - 1;
            if (e1<0) e1=-e1; if (e2<0) e2=-e2;
            double x1 = e1 - (double)gX*gX/b, x2 = e2 - (double)gY*gY/b;
            if (x1>worst_excess) worst_excess=x1; if (x2>worst_excess) worst_excess=x2;
            if (x1>1e-12) nviol++; if (x2>1e-12) nviol++;
          }
        }
      }
      int ok=1;
      for(u64 v=0;v<b;v++) pos[v]=-1;
      for(int p=0;p<P;p++){ if(pos[old[p]]>=0) ok=0; pos[old[p]]=p; }
      if(!ok) continue;
      live++;
      for (u64 z=0; z<b; z++){
        u128 n = (u128)r + (u128)bi*z;
        u128 n2 = (n*n) % ((u128)bi*b), n3 = (n2*n) % ((u128)bi*b);
        u64 X = (u64)(n2 / bi), Y = (u64)(n3 / bi);
        if (X != (A + 2*u*z)%b || Y != (B + (3*u*u%b)*z)%b) affbad++;
        int px = pos[X], py = pos[Y];
        if (px>=0){ hx[px]++; if(gX==1) hxg1++; }
        if (py>=0){ hy[py]++; if(gY==1) hyg1++; }
        if (px>=0 && py>=0) ov++;
        if (px<0 && py<0 && X==Y) xy++;
        if (px>=0 || py>=0 || X==Y) dead++; else Tn++;
      }
    }
    double sx=0, sy=0, mn=1e9, mx=-1e9;
    for(int p=0;p<P;p++){ sx+=hx[p]; sy+=hy[p];
      double a=hx[p]/bi, c2=hy[p]/bi; if(a<mn)mn=a; if(c2<mn)mn=c2; if(a>mx)mx=a; if(c2>mx)mx=c2; }
    double id = sx+sy-ov+xy-dead;
    printf("i=%d b=%llu T_i=%.0f T_next=%.0f loss=%.0f loss/(4i b^i)=%.5f loss/((4i+1)T_i)=%.5f "
           "T_i/b^i=%.5f pair_min=%.4f pair_max=%.4f ov/b^i=%.4f xy/b^i=%.4f g1hits/b^i=%.4f id=%.0f affbad=%.0f",
           i,(unsigned long long)b,live,Tn,dead,dead/(4.0*i*bi),dead/((4.0*i+1)*live),live/bi,mn,mx,ov/bi,xy/bi,(hxg1+hyg1)/bi,id,affbad);
    if(i>=2) printf(" grid_worst_excess=%.3g grid_viol=%llu", worst_excess,(unsigned long long)nviol);
    printf("\n"); fflush(stdout);
    free(hx);free(hy);free(pos);free(dg);free(acc);
  }
  return 0;
}
