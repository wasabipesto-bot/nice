/* bal.c (tl2q-bp): exact tree at b = 2q to depth K. For every node of depth j:
   par = |u0 - u1| (used letters by parity), I2, I3 = I_h(S) of TL-2Q-PE Lemma C for the free set S
   (max over parity pi of sum over sibling pairs of |#S in class a mod 2^h - #S in class a+2^(h-1)|).
   Histograms per depth (tree), the same for a Monte-Carlo model (uniform random 2j-subset, NS samples),
   and, for nodes of depth J0, the number of descendants at depth K with the node's par, I2, I3.
   Usage: bal b K J0 NS seed. Independent program; shares no code with W3/tl2q. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef unsigned __int128 u128;
static int b, K, J0; static u128 pw[40];
static long long T[40]; static long long H[40][3][130];
static long long desc_count;
static int Ih(uint64_t used, int h){
  int best=0;
  for(int pi=0;pi<2;pi++){int s=0;
    for(int a=pi;a<(1<<(h-1));a+=2){int c1=0,c2=0;
      for(int x=0;x<b;x++){ if(used>>x&1) continue; int r=x&((1<<h)-1);
        if(r==a) c1++; else if(r==a+(1<<(h-1))) c2++; }
      s+=abs(c1-c2);} if(s>best) best=s;}
  return best;
}
static void stats(int j, uint64_t used, long long *h0, long long *h1, long long *h2){
  int u0=0,u1=0; for(int x=0;x<b;x++) if(used>>x&1){ if(x&1) u1++; else u0++; }
  int p=abs(u0-u1); if(p>129)p=129; h0[p]++;
  int i2=Ih(used,2); if(i2>129)i2=129; h1[i2]++;
  int i3=Ih(used,3); if(i3>129)i3=129; h2[i3]++;
}
static void dfs(int j, u128 N, uint64_t used){
  T[j]++; if(j>0) stats(j,used,H[j][0],H[j][1],H[j][2]);
  if(j==K){ desc_count++; return; }
  u128 M=pw[j+1];
  for(int t=0;t<b;t++){
    u128 n=N+(u128)t*pw[j];
    u128 s=(n*n)%M, c=(s*n)%M;
    int d2=(int)((s/pw[j])%b), d3=(int)((c/pw[j])%b);
    if(d2==d3) continue; if(used>>d2&1) continue; if(used>>d3&1) continue;
    uint64_t nu=used|(1ULL<<d2)|(1ULL<<d3);
    if(j+1==J0){ long long before=desc_count; dfs(j+1,n,nu);
      int u0=0,u1=0; for(int x=0;x<b;x++) if(nu>>x&1){ if(x&1)u1++; else u0++; }
      printf("D %d %d %d %lld\n",abs(u0-u1),Ih(nu,2),Ih(nu,3),desc_count-before); }
    else dfs(j+1,n,nu);
  }
}
int main(int argc,char**argv){
  b=atoi(argv[1]);K=atoi(argv[2]);J0=atoi(argv[3]);long NS=atol(argv[4]);srand(atoi(argv[5]));
  pw[0]=1; for(int i=1;i<40;i++) pw[i]=pw[i-1]*(u128)b;
  dfs(0,0,0);
  for(int j=1;j<=K;j++){
    printf("T %d %lld\n",j,T[j]);
    for(int k=0;k<3;k++){printf("HT %d %d",j,k); for(int v=0;v<130;v++) if(H[j][k][v]) printf(" %d:%lld",v,H[j][k][v]); printf("\n");}
  }
  /* model */
  for(int j=1;j<=K;j++){ long long hm[3][130]={{0}};
    for(long s=0;s<NS;s++){ int perm[64]; for(int x=0;x<b;x++) perm[x]=x;
      uint64_t used=0; for(int i=0;i<2*j;i++){ int r=i+rand()%(b-i); int tmp=perm[i];perm[i]=perm[r];perm[r]=tmp; used|=1ULL<<perm[i]; }
      stats(j,used,hm[0],hm[1],hm[2]); }
    for(int k=0;k<3;k++){printf("HM %d %d %ld",j,k,NS); for(int v=0;v<130;v++) if(hm[k][v]) printf(" %d:%lld",v,hm[k][v]); printf("\n");}
  }
  printf("END\n"); return 0;
}
