/* Gap-digit union for the c6c2 construction from exported prefix residues (orbit digits, windows excluded).
   Reads: k m s E L V / W[3s] / W2[2s] (decimal, < p^3 < 2^96). Flags per value: 1 square, 2/4/8 cube thirds. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned __int128 u128;
static u128 rd(void){ char buf[64]; if(scanf("%63s",buf)!=1){fprintf(stderr,"read\n");exit(1);} u128 x=0; for(char*c=buf;*c;c++) x=x*10+(*c-'0'); return x; }
int main(void){
  long k,m,s,E,L,V; if(scanf("%ld %ld %ld %ld %ld %ld",&k,&m,&s,&E,&L,&V)!=6) return 1;
  unsigned long long b=1ULL<<k; u128 p=b-1, M3=p*p*p, M2=p*p; const int WX=getenv("WX")?atoi(getenv("WX")):8;
  u128 *W=malloc(sizeof(u128)*3*s), *W2=malloc(sizeof(u128)*2*s);
  for(long i=0;i<3*s;i++) W[i]=rd(); for(long i=0;i<2*s;i++) W2[i]=rd();
  long cubelen=3*L+8, sqlen=2*L+8;
  unsigned char *badc=calloc(cubelen,1), *bads=calloc(sqlen,1);
  for(long t=0;t<=3*s;t++) for(int d=0;d<WX;d++) badc[t*m+d]=1;
  for(long t=0;t<=2*s;t++) for(int d=0;d<WX;d++) bads[t*m+d]=1;
  long hd=L-3;
  for(long j=0;j<=2*E;j+=m) for(int d=0;d<WX;d++) if(hd+j+d<cubelen) badc[hd+j+d]=1;
  for(long j=0;j<=E;j+=m) for(int d=0;d<WX;d++){ if(2*hd+j+d<cubelen) badc[2*hd+j+d]=1; if(hd+j+d<sqlen) bads[hd+j+d]=1; }
  unsigned char *fl=calloc(b,1); long np[3]={0,0,0}, nps=0;
  for(long t=0;t<3*s;t++){ int a=t/s; u128 x=W[t]; long hi=3*E-t*m;
    for(long r=0;r<m;r++){ long pos=hi-1-r; u128 y=x<<k; unsigned long long dg=(unsigned long long)(y/M3); x=y%M3;
      if(badc[pos]) continue; np[a]++; fl[dg]|=(unsigned char)(2<<a); } }
  for(long t=0;t<2*s;t++){ u128 x=W2[t]; long hi=2*E-t*m;
    for(long r=0;r<m;r++){ long pos=hi-1-r; u128 y=x<<k; unsigned long long dg=(unsigned long long)(y/M2); x=y%M2;
      if(bads[pos]) continue; nps++; fl[dg]|=1; } }
  long cs=0,cc=0,ov=0,un=0,ct[3]={0,0,0};
  for(unsigned long long v=0;v<b;v++){ unsigned char f=fl[v]; if(!f) continue; un++; if(f&1) cs++; if(f&14) cc++; if((f&1)&&(f&14)) ov++; for(int a=0;a<3;a++) if(f&(2<<a)) ct[a]++; }
  printf("k=%ld m=%ld s=%ld E/L=%.4f m/s=%.4f V/s=%.4f | used: square %.4f cube %.4f\n",k,m,s,(double)E/L,(double)m/s,(double)V/s,(double)nps/b,(double)(np[0]+np[1]+np[2])/b);
  printf("  per third distinct/positions: %.4f %.4f %.4f | cube distinct %.4f square distinct %.4f overlap %.4f\n",(double)ct[0]/np[0],(double)ct[1]/np[1],(double)ct[2]/np[2],(double)cc/b,(double)cs/b,(double)ov/b);
  if(getenv("BANDS")){ int NB=360; long occ[4][360]; memset(occ,0,sizeof occ);
    for(unsigned long long v=0;v<b;v++){ unsigned char f=fl[v]; int bin=(int)((unsigned __int128)v*NB/b); if(f&1) occ[0][bin]++; for(int a=0;a<3;a++) if(f&(2<<a)) occ[a+1][bin]++; }
    for(int q=0;q<4;q++){ printf("BAND%d",q); for(int i=0;i<NB;i++) printf(" %.3f",(double)occ[q][i]*NB/b); printf("\n"); } }
  printf("  GAP UNION |S0 u C0|/b = %.5f  (lower bound for D/b)\n",(double)un/b);
  return 0; }
