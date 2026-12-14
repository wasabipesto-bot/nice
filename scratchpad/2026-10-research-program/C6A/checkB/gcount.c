/* Referee B: the proved digit set G of PROOF §3-4 position by position, plus per-third real injectivity of the
   pre-carry values and square injectivity.  Input (stdin): p s m a c d v0 v2 v1c h z J o  (all < 2^62).
   Memory: 3 bitmaps of b bits. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned long long u64; typedef __int128 i128;
static unsigned char *bm_new(u64 n){ unsigned char *x = calloc(n/8+1,1); if(!x){fprintf(stderr,"oom\n");exit(1);} return x; }
static int bm_set(unsigned char *x, u64 i){ int o = (x[i>>3]>>(i&7))&1; x[i>>3] |= (unsigned char)(1u<<(i&7)); return o; }
static u64 bm_count(unsigned char *x, u64 n){ u64 c=0; for(u64 i=0;i<n;i++) c += (x[i>>3]>>(i&7))&1; return c; }
static u64 md(i128 x, u64 p){ i128 r = x % (i128)p; if (r<0) r += p; return (u64)r; }
int main(void){
  u64 p,s,m,a,c,d,v0,v2,v1c,h,z,J,o;
  if (scanf("%llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu",&p,&s,&m,&a,&c,&d,&v0,&v2,&v1c,&h,&z,&J,&o)!=13) return 2;
  u64 b = p+1, rho = o % m, rho2 = (2*o) % m;
  unsigned char *all = bm_new(b+1), *Ym = bm_new(b+1), *Dm = bm_new(b+1), *Sq = bm_new(b+1);
  char *ex = malloc(m);
  u64 w1 = v1c + 1, totC = 0;
  for (int t=0;t<3;t++){
    memset(ex,0,m); int w=9;
    for (u64 r=m-w;r<m;r++) ex[r]=1;
    if (t<=1) for (int dd=0;dd<w;dd++) ex[md((i128)m-1-rho-dd,m)]=1;
    if (t==0) for (int dd=0;dd<w;dd++) ex[md((i128)m-1-rho2-dd,m)]=1;
    memset(Ym,0,b/8+1); memset(Dm,0,b/8+1);
    u64 N=0, dupY=0, dupD=0; i128 thmin=-1, thmax=-1;
    for (u64 r=0;r<m;r++){
      if (ex[r]) continue;
      i128 C2 = (i128)r*(r-1)/2; u64 x; i128 th; int lam;
      if (t==0){ x = md((i128)a + (i128)r*v0 + C2, p); th = (i128)p - v0 - r; lam=-2; }
      else if (t==2){ x = md((i128)c + (i128)r*v2 + C2, p); th = (i128)p - v2 - r; lam=1; }
      else { x = md((i128)d + (i128)r*w1 - 2*C2, p); th = (i128)p - v1c + 2*(i128)r - 1; lam=1; }
      if (thmin<0 || th<thmin) thmin=th; if (thmax<0 || th>thmax) thmax=th;
      for (u64 i=0;i<s;i++){
        u64 Y = md((i128)x + (i128)lam*(i128)i, p);
        u64 g = Y + ((i128)Y >= th ? 1 : 0);
        dupY += bm_set(Ym,Y); dupD += bm_set(Dm,g); bm_set(all,g); N++;
      }
    }
    totC += N;
    printf("third %d: N=%llu distinctY=%llu digits=%llu Theta=%lld injective=%d lemma5.2=%d\n", t, N, N-dupY, N-dupD,
           (long long)(thmax-thmin-1>0?thmax-thmin-1:0), dupY==0, (N-dupD) + (u64)(thmax-thmin-1>0?thmax-thmin-1:0) >= N - dupY);
  }
  u64 Cset = bm_count(all,b+1);
  /* square */
  u64 st = (m + 2*J*p)/3; u64 NS=0, dupS=0;
  for (int hh=0;hh<2;hh++){
    memset(ex,0,m); int w=6;
    for (u64 r=m-w;r<m;r++) ex[r]=1;
    if (hh==0) for (int dd=0;dd<w;dd++) ex[md((i128)m-1-rho-dd,m)]=1;
    u64 y10 = md((i128)2*z + (i128)(s-1)*st + m - 1, p);
    for (u64 i=0;i<s;i++){
      u64 y = hh==0 ? md((i128)2*h + (i128)i*st, p) : md((i128)y10 - (i128)i*st, p);
      for (u64 r=0;r<m;r++){
        if (ex[r]) continue;
        u64 X1 = hh==0 ? md((i128)y + r, p) : md((i128)y - r, p);
        u64 g;
        if (hh==0) g = (X1==p-1) ? p : X1; else { if (X1==0) continue; g = X1+1; }
        dupS += bm_set(Sq,g); bm_set(all,g); NS++;
      }
    }
  }
  u64 G = bm_count(all,b+1);
  u64 Sset = NS - dupS;
  printf("square: NS=%llu distinct=%llu injective=%d\n", NS, Sset, dupS==0);
  printf("G=%llu |C|=%llu |S|=%llu |S&C|=%llu NC=%llu G/b=%.6f 4G>=3b=%d\n", G, Cset, Sset, Cset+Sset-G, totC, (double)G/b, 4*G>=3*b);
  return 0;
}
