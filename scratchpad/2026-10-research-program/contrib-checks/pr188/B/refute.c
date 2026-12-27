/* Referee B, PR 188: refutation attempt at b = 210, s = 2 (B = 44100).
   Greedy: X starts as a structured prefix set; at each step every candidate column's largest fibre on X is
   computed; all columns constant on X are added at once; otherwise the column with the largest fibre is added and
   X is restricted to that fibre. Records max n*m/(b^(1/3) B) along the path. Exact integer windows:
   W(x,y) = (v^3 mod bB^3) div bB^2, v = xB + y (bB^3 < 2^63). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
#ifndef BASE
#define BASE 210
#endif
static const u64 b=BASE, B=(u64)BASE*BASE; /* s = 2 */ static u64 Q, D2; /* Q=bB^3, D2=bB^2 */
static inline unsigned Wd(u64 x, u64 y){ u64 v=x*B+y; u64 v2=(u64)((u128)v*v%Q); u64 c=(u64)((u128)v2*v%Q); return (unsigned)(c/D2); }
static double tB;
static u64 *X; static long nX; static unsigned *cnt; static unsigned *touch;
static char *used;
/* largest fibre of column y on X; returns size, *wbest = its window */
static long fibre(u64 y, unsigned *wbest){ long nt=0, best=0; unsigned wb=0;
  for(long i=0;i<nX;i++){ unsigned w=Wd(X[i],y); if(cnt[w]++==0) touch[nt++]=w; if(cnt[w]>best){best=cnt[w];wb=w;} }
  for(long k=0;k<nt;k++) cnt[touch[k]]=0; *wbest=wb; return best; }
static void restrict_to(u64 y, unsigned w){ long j=0; for(long i=0;i<nX;i++) if(Wd(X[i],y)==w) X[j++]=X[i]; nX=j; }
/* full-table phase for small X: uint16 table nX x B built by forward differences in y */
static unsigned short *Tab;
static void build_table(void){ Tab=malloc((size_t)nX*B*2);
  for(long i=0;i<nX;i++){ u64 v=X[i]*B; /* y=0 */
    u64 c0=(u64)((u128)((u128)v*v%Q)*v%Q);
    u64 v1=v+1, v2=v+2, v3=v+3;
    u64 c1=(u64)((u128)((u128)v1*v1%Q)*v1%Q), c2=(u64)((u128)((u128)v2*v2%Q)*v2%Q), c3=(u64)((u128)((u128)v3*v3%Q)*v3%Q);
    u64 d1=(c1+Q-c0)%Q, d2=(c2+2*(Q-c1)%Q+c0)%Q, d3=6%Q; (void)c3;
    u64 c=c0; for(u64 y=0;y<B;y++){ Tab[(size_t)i*B+y]=(unsigned short)(c/D2); c+=d1; if(c>=Q)c-=Q; d1+=d2; if(d1>=Q)d1-=Q; d2+=d3; if(d2>=Q)d2-=Q; } } }
int main(int argc,char**argv){
  Q=b*B*B*B; D2=b*B*B; tB=cbrt((double)BASE)*B;
  long q=atol(argv[1]), r=atol(argv[2]); const char *fam=argv[3]; long famM=argc>4?atol(argv[4]):0; long famY0=argc>5?atol(argv[5]):0;
  X=malloc(sizeof(u64)*(b-1)*B); nX=0; for(u64 x=B;x<b*B;x++) if((long)(x%q)==r) X[nX++]=x;
  cnt=calloc(B,4); touch=malloc(4*B); used=calloc(B,1);
  /* candidate columns while X is large */
  u64 *cand=malloc(8*B); long nc=0;
  for(u64 y=0;y<B;y++){ int ok=0;
    if(!strcmp(fam,"all")) ok=1;
    else if(!strcmp(fam,"near0")) ok = y<(u64)famM;
    else if(!strcmp(fam,"res")) ok = (long)(y%famM)==famY0;          /* one residue class */
    else if(!strcmp(fam,"smallden")){ u64 g=B, a=y; while(a){u64 t=g%a; g=a; a=t;} ok = (B/g)<=(u64)famM; } /* y/B = u/l, l<=famM */
    if(ok) cand[nc++]=y; }
  long n=0; double bestr=0; long bn=0,bm=0;
  printf("b=%d s=2 start q=%ld r=%ld fam=%s M=%ld y0=%ld |X|=%ld candidates=%ld\n",BASE,q,r,fam,famM,famY0,nX,nc); fflush(stdout);
  /* phase 1: candidate scans */
  while(nX>12000){ long bestf=-1; u64 by=0; unsigned bw=0; int added=0;
    for(long k=0;k<nc;k++){ u64 y=cand[k]; if(used[y]) continue; unsigned w; long f=fibre(y,&w);
      if(f==nX){ used[y]=1; n++; added++; continue; } if(f>bestf){bestf=f;by=y;bw=w;} }
    if(added){ double rr=(double)n*nX/tB; if(n>=2 && rr>bestr){bestr=rr;bn=n;bm=nX;} printf(" +%d constant columns: n=%ld m=%ld ratio=%.4f\n",added,n,nX,rr); }
    if(bestf<0) break;
    used[by]=1; n++; restrict_to(by,bw); double rr=(double)n*nX/tB; if(n>=2 && rr>bestr){bestr=rr;bn=n;bm=nX;}
    printf(" add y=%llu: n=%ld m=%ld ratio=%.4f\n",(unsigned long long)by,n,nX,rr); fflush(stdout); }
  /* phase 2: full table, every column */
  if(nX>12000) printf(" phase 2 skipped: |X|=%ld > 12000 after the candidate columns ran out\n",nX);
  if(nX>=2 && nX<=12000){ build_table(); { long bad=0; for(long i=0;i<nX;i+= (nX/50+1)) for(u64 y=0;y<B;y+=97) if(Tab[(size_t)i*B+y]!=Wd(X[i],y)) bad++; printf(" table self-check mismatches=%ld\n",bad); } long *idx=malloc(sizeof(long)*nX); long ni=nX; for(long i=0;i<nX;i++) idx[i]=i;
    while(ni>=2){ long bestf=-1; u64 by=0; unsigned bw=0; int added=0;
      for(u64 y=0;y<B;y++){ if(used[y]) continue; long nt=0,best=0; unsigned wb=0;
        for(long i=0;i<ni;i++){ unsigned w=Tab[(size_t)idx[i]*B+y]; if(cnt[w]++==0) touch[nt++]=w; if(cnt[w]>best){best=cnt[w];wb=w;} }
        for(long k=0;k<nt;k++) cnt[touch[k]]=0;
        if(best==ni){ used[y]=1; n++; added++; continue; } if(best>bestf){bestf=best;by=y;bw=wb;} }
      double rr=(double)n*ni/tB; if(n>=2 && rr>bestr){bestr=rr;bn=n;bm=ni;}
      printf(" table: +%d constant columns: n=%ld m=%ld ratio=%.4f\n",added,n,ni,rr);
      if(bestf<2) break;
      used[by]=1; n++; long j=0; for(long i=0;i<ni;i++) if(Tab[(size_t)idx[i]*B+by]==bw) idx[j++]=idx[i]; ni=j;
      rr=(double)n*ni/tB; if(n>=2 && rr>bestr){bestr=rr;bn=n;bm=ni;}
      printf(" table: add y=%llu: n=%ld m=%ld ratio=%.4f\n",(unsigned long long)by,n,ni,rr); fflush(stdout); } }
  printf("RESULT b=%d q=%ld r=%ld fam=%s M=%ld y0=%ld best ratio over n>=2, n*m/(t*B)=%.4f at n=%ld m=%ld\n",BASE,q,r,fam,famM,famY0,bestr,bn,bm);
  return 0; }
