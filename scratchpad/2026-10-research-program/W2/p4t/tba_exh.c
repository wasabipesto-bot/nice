/* P4T run A: exhaustive test of the averaged top-band statement (TBA) and its block-level proxy, small bases.
 * Compile per base: cc -O2 -DBB=<b> -o tba_<b> tba_exh.c -lm     (b <= 30; n^2 fits 64 bits, n^3 128 bits)
 * For every n in I_b: digits of n^2, n^3 (b positions); label sets J (m = 1: each label of J exactly once = E).
 * Position level:  Np[J][p] = #{digit_p in J},  NEp[J][p] = #{E and digit_p in J}.
 * Block level (H = top two digits of n): for tracked positions (top-distance 1..4 per power, two middle positions
 * per power), rho_H = Pr(E | digit_p in J, H)/Pr(E | H) over blocks with >= 30 expected events; summary only.
 * Output: plain text, see PROTOCOL.md.  A test, not a proof. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128;
#ifndef BB
#error define BB
#endif
#define NJ 12
#define NT 12

static int ndig(u128 x){ int l=0; while(x){ x/=BB; l++; } return l; }
static int flen(u128 n){ return ndig(n*n)+ndig(n*n*n); }
static uint64_t s0=0x9E3779B97F4A7C15ULL;
static uint64_t rnd(void){ uint64_t z=(s0+=0x9E3779B97F4A7C15ULL); z=(z^(z>>30))*0xBF58476D1CE4E5B9ULL;
  z=(z^(z>>27))*0x94D049BB133111EBULL; return z^(z>>31); }

static int Jq[NJ], Jl[NJ][8]; static char Jn[NJ][16];
static unsigned long long Np[NJ][BB], NEp[NJ][BB], NE[NJ];
static int cmpd(const void*a,const void*b){ double x=*(const double*)a,y=*(const double*)b; return (x>y)-(x<y); }

int main(void){
  int L=(BB+3)/5; u128 P=1; for(int i=0;i<L-1;i++)P*=BB; u128 Pb=P*BB;
  u128 a=P,c=Pb; while(a<c){ u128 m=a+(c-a)/2; if(flen(m)>=BB)c=m; else a=m+1; } u128 lo=a;
  a=lo; c=Pb; while(a<c){ u128 m=a+(c-a)/2; if(flen(m)>=BB+1)c=m; else a=m+1; } u128 hi=a;
  int l2=ndig(lo*lo), l3=ndig(lo*lo*lo);
  printf("b=%d L=%d |I_b|=%llu l2=%d l3=%d\n",BB,L,(unsigned long long)(hi-lo),l2,l3);
  if(l2+l3!=BB){ printf("length mismatch\n"); return 1; }
  /* label sets */
  for(int q=1;q<=6;q++){ int j=q-1; Jq[j]=q; for(int i=0;i<q;i++)Jl[j][i]=1+i; sprintf(Jn[j],"small%d",q); }
  s0=777+BB;
  for(int q=1;q<=6;q++){ int j=5+q; Jq[j]=q; int used[64]={0};
    for(int i=0;i<q;i++){ int v; do v=(int)(rnd()%BB); while(used[v]); used[v]=1; Jl[j][i]=v; } sprintf(Jn[j],"rand%d",q); }
  /* positions: p<l2 -> (2,p); p>=l2 -> (3,p-l2) */
  int trk[NT];  /* tracked positions */
  for(int d=1;d<=4;d++){ trk[d-1]=l2-d; trk[3+d]=l2+l3-d; }
  trk[8]=l2/2; trk[9]=l2/2-1; trk[10]=l2+l3/2; trk[11]=l2+l3/2-1;
  u128 bl=1; for(int i=0;i<L-2;i++)bl*=BB;            /* block size: top two digits of n */
  uint64_t H0=(uint64_t)(lo/bl), H1=(uint64_t)((hi-1)/bl); int nH=(int)(H1-H0+1);
  unsigned long long *NH=calloc(nH,8), *NEH=calloc((size_t)nH*NJ,8), *NpH=calloc((size_t)nH*NJ*NT,8), *NEpH=calloc((size_t)nH*NJ*NT,8);
  int K=0; uint64_t BK=1; while(BK<= (UINT64_MAX/BB)/2 && K<17){ BK*=BB; K++; }
  unsigned long long Ntot=0;
  int dig[BB]; int cnt[BB]; int lst[BB][BB]; int ln[BB];
  for(u128 n=lo;n<hi;n++){
    uint64_t x=(uint64_t)(n*n); for(int t=0;t<l2;t++){ dig[t]=(int)(x%BB); x/=BB; }
    u128 n3=n*n*n; uint64_t lo3=(uint64_t)(n3%BK), hi3=(uint64_t)(n3/BK);
    for(int t=0;t<K && t<l3;t++){ dig[l2+t]=(int)(lo3%BB); lo3/=BB; }
    for(int t=K;t<l3;t++){ dig[l2+t]=(int)(hi3%BB); hi3/=BB; }
    memset(ln,0,sizeof ln);
    for(int p=0;p<BB;p++){ int v=dig[p]; lst[v][ln[v]++]=p; }
    int hb=(int)((uint64_t)(n/bl)-H0); NH[hb]++; Ntot++;
    for(int j=0;j<NJ;j++){
      int E=1; for(int i=0;i<Jq[j];i++) if(ln[Jl[j][i]]!=1){E=0;break;}
      if(E){ NE[j]++; NEH[(size_t)hb*NJ+j]++; }
      for(int i=0;i<Jq[j];i++){ int v=Jl[j][i]; for(int k=0;k<ln[v];k++){ int p=lst[v][k]; Np[j][p]++; if(E)NEp[j][p]++; } }
      for(int k=0;k<NT;k++){ int v=dig[trk[k]]; int in=0; for(int i=0;i<Jq[j];i++) if(Jl[j][i]==v){in=1;break;}
        if(in){ size_t ix=((size_t)hb*NJ+j)*NT+k; NpH[ix]++; if(E)NEpH[ix]++; } }
    }
  }
  for(int j=0;j<NJ;j++){
    int q=Jq[j]; double lm=lgamma(BB+1.0)-lgamma(BB-q+1.0)-q*log((double)BB)+(BB-q)*log(1.0-(double)q/BB);
    printf("J %s q=%d labels",Jn[j],q); for(int i=0;i<q;i++)printf(" %d",Jl[j][i]);
    printf(" | N=%llu NE=%llu PrE=%.6e Pmodel=%.6e ratio=%.4f\n",Ntot,NE[j],(double)NE[j]/Ntot,exp(lm),(double)NE[j]/Ntot/exp(lm));
    for(int p=0;p<BB;p++){ int e=p<l2?2:3, t=p<l2?p:p-l2, d=(p<l2?l2:l3)-t;
      printf("P %s e=%d t=%d dtop=%d Np=%llu NEp=%llu\n",Jn[j],e,t,d,Np[j][p],NEp[j][p]); }
    for(int k=0;k<NT;k++){ int p=trk[k]; int e=p<l2?2:3, t=p<l2?p:p-l2, d=(p<l2?l2:l3)-t;
      double *r=malloc(sizeof(double)*nH); int nr=0; double zmax=0;
      for(int h=0;h<nH;h++){ size_t ix=((size_t)h*NJ+j)*NT+k; double pe=NH[h]?(double)NEH[(size_t)h*NJ+j]/NH[h]:0;
        double ex=NpH[ix]*pe; if(ex<30)continue; r[nr++]=NEpH[ix]/ex; double z=(NEpH[ix]-ex)/sqrt(ex*(1-pe)+1e-12); if(fabs(z)>fabs(zmax))zmax=z; }
      if(nr){ qsort(r,nr,sizeof(double),cmpd);
        printf("H %s e=%d t=%d dtop=%d blocks=%d med=%.3f p05=%.3f p95=%.3f min=%.3f max=%.3f zmax=%.1f\n",Jn[j],e,t,d,nr,
          r[nr/2],r[(int)(0.05*nr)],r[(int)(0.95*nr)],r[0],r[nr-1],zmax); }
      else printf("H %s e=%d t=%d dtop=%d blocks=0\n",Jn[j],e,t,d);
      free(r); }
  }
  return 0;
}
