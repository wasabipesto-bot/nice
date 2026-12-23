/* P4T run B: sampled test of (TBA) at larger bases, with base-b digit arithmetic (no size limit).
 * Usage: tba_samp b N seed bounds_file [model]
 *   bounds_file: two lines, the base-b digits (most significant first, space separated) of A and of W = B - A,
 *   where I_b = [A, B) (written by bounds.py).  With "model", the b digits are iid uniform instead (control).
 * For each sample: digits of n^2 (l2 positions) and n^3 (l3), label sets J with m = 1 (E = each label of J once);
 * per position p: Np = #{digit_p in J}, NEp = #{E and digit_p in J}.  Output: plain text.  A test, not a proof. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
#define NJ 8
#define MAXB 256
#define MAXL 64
static uint64_t s0;
static uint64_t rnd(void){ uint64_t z=(s0+=0x9E3779B97F4A7C15ULL); z=(z^(z>>30))*0xBF58476D1CE4E5B9ULL;
  z=(z^(z>>27))*0x94D049BB133111EBULL; return z^(z>>31); }
static int b; static int Jq[NJ], Jl[NJ][8]; static char Jn[NJ][16];
static unsigned long long Np[NJ][MAXB], NEp[NJ][MAXB], NE[NJ];

static int rd(FILE*f,int*d){ int k=0; char line[8192]; if(!fgets(line,sizeof line,f))return 0; char*s=line; int v,c;
  while(sscanf(s,"%d%n",&v,&c)==1){ d[k++]=v; s+=c; } return k; }
/* little-endian digit arrays */
static int mul(const int*x,int nx,const int*y,int ny,int*z){ static uint64_t acc[3*MAXL+4]; int nz=nx+ny;
  memset(acc,0,sizeof(uint64_t)*(nz+1));
  for(int i=0;i<nx;i++){ uint64_t xi=x[i]; if(!xi)continue; for(int j=0;j<ny;j++) acc[i+j]+=xi*(uint64_t)y[j]; }
  uint64_t cy=0; for(int k=0;k<nz;k++){ uint64_t v=acc[k]+cy; z[k]=(int)(v%b); cy=v/b; }
  while(nz>0 && z[nz-1]==0)nz--; return nz; }

int main(int argc,char**argv){
  if(argc<5){ fprintf(stderr,"usage\n"); return 1; }
  b=atoi(argv[1]); unsigned long long N=strtoull(argv[2],0,10); s0=strtoull(argv[3],0,10)*0xD1B54A32D192ED03ULL+12345;
  int model=(argc>5 && !strcmp(argv[5],"model"));
  FILE*f=fopen(argv[4],"r"); int Ad[MAXL],Wd[MAXL]; int nA=rd(f,Ad), nW=rd(f,Wd); fclose(f);
  int A[MAXL],W[MAXL]; for(int i=0;i<nA;i++)A[i]=Ad[nA-1-i]; for(int i=0;i<nW;i++)W[i]=Wd[nW-1-i];
  int L=nA;
  int n2[2*MAXL+2], n3[3*MAXL+3], n[MAXL+1], r[MAXL];
  /* lengths from A */
  int l2=mul(A,L,A,L,n2), l3=mul(n2,l2,A,L,n3);
  printf("b=%d L=%d l2=%d l3=%d N=%llu mode=%s\n",b,L,l2,l3,N,model?"model":"roots");
  if(l2+l3!=b){ printf("length mismatch\n"); return 1; }
  uint64_t sv=s0; s0=777+b;
  for(int k=0;k<4;k++){ int q=2+2*k; int j=k; Jq[j]=q; for(int i=0;i<q;i++)Jl[j][i]=1+i; sprintf(Jn[j],"small%d",q); }
  for(int k=0;k<4;k++){ int q=2+2*k; int j=4+k; Jq[j]=q; int used[MAXB]={0};
    for(int i=0;i<q;i++){ int v; do v=(int)(rnd()%b); while(used[v]); used[v]=1; Jl[j][i]=v; } sprintf(Jn[j],"rand%d",q); }
  s0=sv;
  int dig[MAXB], ln[MAXB], lst[MAXB][MAXB];
  unsigned long long bad=0;
  for(unsigned long long it=0;it<N;it++){
    if(model){ for(int p=0;p<b;p++) dig[p]=(int)(rnd()%b); }
    else {
      for(;;){ /* r uniform in [0, W) by rejection, compared from the top */
        int lt=0; for(int i=nW-1;i>=0;i--){ r[i]=(int)(rnd()%b); }
        for(int i=nW-1;i>=0;i--){ if(r[i]<W[i]){lt=1;break;} if(r[i]>W[i])break; }
        if(lt)break; }
      int cy=0; for(int i=0;i<L;i++){ int v=A[i]+(i<nW?r[i]:0)+cy; n[i]=v%b; cy=v/b; }
      if(cy){ bad++; continue; }
      int a2=mul(n,L,n,L,n2), a3=mul(n2,a2,n,L,n3);
      if(a2!=l2||a3!=l3){ bad++; continue; }
      for(int t=0;t<l2;t++)dig[t]=n2[t]; for(int t=0;t<l3;t++)dig[l2+t]=n3[t];
    }
    memset(ln,0,sizeof(int)*b);
    for(int p=0;p<b;p++){ int v=dig[p]; lst[v][ln[v]++]=p; }
    for(int j=0;j<NJ;j++){
      int E=1; for(int i=0;i<Jq[j];i++) if(ln[Jl[j][i]]!=1){E=0;break;}
      if(E)NE[j]++;
      for(int i=0;i<Jq[j];i++){ int v=Jl[j][i]; for(int k=0;k<ln[v];k++){ int p=lst[v][k]; Np[j][p]++; if(E)NEp[j][p]++; } }
    }
  }
  printf("bad=%llu\n",bad);
  for(int j=0;j<NJ;j++){
    int q=Jq[j]; double lm=lgamma(b+1.0)-lgamma(b-q+1.0)-q*log((double)b)+(b-q)*log(1.0-(double)q/b);
    printf("J %s q=%d labels",Jn[j],q); for(int i=0;i<q;i++)printf(" %d",Jl[j][i]);
    printf(" | N=%llu NE=%llu PrE=%.6e Pmodel=%.6e ratio=%.4f\n",N-bad,NE[j],(double)NE[j]/(N-bad),exp(lm),(double)NE[j]/(N-bad)/exp(lm));
    for(int p=0;p<b;p++){ int e=p<l2?2:3, t=p<l2?p:p-l2, d=(p<l2?l2:l3)-t;
      printf("P %s e=%d t=%d dtop=%d Np=%llu NEp=%llu\n",Jn[j],e,t,d,Np[j][p],NEp[j][p]); }
  }
  return 0;
}
