/* fam6.c -- data checks for the level-6 argument of P1T-EVEN.md, b = 2q (q prime), tree to depth 7.
   Usage: fam6 b [b ...]
   Counts T_1..T_7 (new digits by the identity d2 = c + 2rt, d3 = c' + 3r^2 t mod b; the identity itself was checked
   against direct products in tree5's mode D). For every parent p at depth 5 with p = 0 mod 4 (the children of Y_4):
   - tau-units: children t and t+q of p have the same survival and the same (Pi2, Pi3) (Step 1 at depth 5);
   - Lb <= L at every member (depth 6), Lb = the Step-2 value at level 6 (Lemma 6');
   - Phi_p = sum over members of (Lb - 12), per tau, recorded per class (type, w_p, x_p, y_p): count, min Phi, min N.
   For every grandparent g at depth 4 with g = 0 mod 4 (Y_4): tau-units of its children (survival, parities) and
   counts per (r0, w_g, x_g, y_g) for the theta_g check n_{0y} = n_{1y}.
   Output: a summary line, then lines "CLS d w x y count minPhi minN" (d = 0 for plain, i.e. ord >= 12). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
static u64 b, q, pw[10];
static long long T[10];
static int ordq[4096];
static long long lbviol=0, s1viol=0, s1gviol=0, fams=0;
static long long cnt[13][11][2][2], minphi[13][11][2][2], minN[13][11][2][2];
static long long (*ng)[7][4];
static int isprime(u64 n){ if(n<2) return 0; for(u64 d=2; d*d<=n; d++) if(n%d==0) return 0; return 1; }
static int Lb(int i, int o, int P2, int P3, int d){
  int e = 2*i - o;
  if(P2 != P3) return 2*(e>o? e:o);
  int u = (P2==0)? e : o;
  if(u >= 3){ if(d >= 2 && d < 2*i && (u-1) % d == 0) return 2*u; return 2*(u+1); }
  if(u == 2) return 6;
  if(d == 1) return u==1? 4 : 0;
  return 2;
}
static int letters(u64 sq, u64 cu, int k, int *let){
  for(int j=0;j<k;j++){ let[j]=(int)(sq%b); sq/=b; let[k+j]=(int)(cu%b); cu/=b; }
  for(int a=0;a<2*k;a++) for(int c=a+1;c<2*k;c++) if(let[a]==let[c]) return 0;
  return 1;
}
static int children(u64 r, int k, const int *let, int *surv){
  static unsigned char used[4096]; int ch=0;
  for(int a=0;a<2*k;a++) used[let[a]]=1;
  u64 M = pw[k+1];
  u128 sq=(u128)r*r%M, cu=sq*r%M;
  int c=(int)((u64)sq/pw[k]), c3=(int)((u64)cu/pw[k]);
  int a2=(int)((2*(u128)r)%b), a3=(int)((3*((u128)r*r%b))%b);
  int d2=c, d3=c3;
  for(u64 t=0;t<b;t++){
    int ok = d2!=d3 && !used[d2] && !used[d3];
    if(surv) surv[t]=ok;
    ch+=ok;
    d2+=a2; if(d2>=(int)b) d2-=b;
    d3+=a3; if(d3>=(int)b) d3-=b;
  }
  for(int a=0;a<2*k;a++) used[let[a]]=0;
  return ch;
}
static void pars(u64 r, int k, int *P2, int *P3){   /* parities of digit k of r^2, r^3 (r least residue) */
  u128 a=(u128)r*r%pw[k+1], c=a*r%pw[k+1];
  *P2=(int)(((u64)a/pw[k])&1); *P3=(int)(((u64)c/pw[k])&1);
}
static int dcode(u64 r0){ u64 s=r0/2; int d=ordq[(3*s)%q]; return d>=12? 0 : d; }

static void visit(u64 r, int k){
  int let[20]; u128 sq=(u128)r*r%pw[k], cu=sq*r%pw[k];
  letters((u64)sq,(u64)cu,k,let);
  T[k]++;
  if(k == 6){ T[7] += children(r,k,let,NULL); return; }
  int surv[4096]; children(r,k,let,surv);
  if(k==4 && r%4==0){                 /* grandparent g in Y_4 */
    int x,y; pars(r,4,&x,&y);
    int w=0; for(int a=0;a<8;a++) if(a!=0 && a!=4) w+=let[a]&1;
    ng[r%b][w][2*x+y]++;
    for(u64 t=0;t<q;t++){
      if(surv[t]!=surv[t+q]) { s1gviol++; continue; }
      if(!surv[t]) continue;
      int a1,b1,a2,b2; pars(r+t*pw[4],5,&a1,&b1); pars(r+(t+q)*pw[4],5,&a2,&b2);
      if(a1!=a2||b1!=b2) s1gviol++;
    }
  }
  if(k==5 && r%4==0){                 /* parent p: members at depth 6 */
    int i=6, x, y; pars(r,5,&x,&y);
    int d=dcode(r%b); int dfull=ordq[(3*((r%b)/2))%q];
    int w=0; for(int a=0;a<10;a++) if(a!=0 && a!=5) w+=let[a]&1;
    int o=w+x+y; long long Phi=0; int N2=0; int P5[4096][2];
    for(u64 t=0;t<b;t++){
      if(!surv[t]) continue;
      u64 m=r+t*pw[5]; int let6[20];
      u128 a=(u128)m*m%pw[6], c=a*m%pw[6];
      letters((u64)a,(u64)c,6,let6);
      int P2,P3; pars(m,6,&P2,&P3); P5[t][0]=P2; P5[t][1]=P3;
      T[6]++;
      int ch=children(m,6,let6,NULL); T[7]+=ch;
      int L=(int)b-ch;
      int lb=Lb(i,o,P2,P3,dfull); if(lb>L && L<(int)b) lbviol++;
      Phi+=lb-12; N2++;
    }
    for(u64 t=0;t<q;t++){ if(surv[t]!=surv[t+q]) s1viol++; else if(surv[t] && (P5[t][0]!=P5[t+q][0]||P5[t][1]!=P5[t+q][1])) s1viol++; }
    fams++;
    long long ph=Phi/2; int N=N2/2;
    if(cnt[d][w][x][y]==0 || ph<minphi[d][w][x][y]) minphi[d][w][x][y]=ph;
    if(cnt[d][w][x][y]==0 || N<minN[d][w][x][y]) minN[d][w][x][y]=N;
    cnt[d][w][x][y]++;
    return;
  }
  for(u64 t=0;t<b;t++) if(surv[t]) visit(r+t*pw[k],k+1);
}
int main(int argc,char**argv){
  for(int ai=1; ai<argc; ai++){
    b=strtoull(argv[ai],0,10); q=b/2; if(!(b%2==0 && isprime(q) && q>=7)) continue;
    pw[0]=1; for(int j=1;j<=8;j++) pw[j]=pw[j-1]*b;
    memset(T,0,sizeof T); memset(cnt,0,sizeof cnt); lbviol=s1viol=s1gviol=fams=0;
    for(u64 a=0;a<q;a++){ ordq[a]=0; if(a==0) continue; u64 z=a; int k=1; while(z!=1){ z=z*a%q; k++; } ordq[a]=k; }
    ng=calloc(b,sizeof *ng);
    for(u64 r=0;r<b;r++){ int let[2]; if(letters((u64)(r*r%b),(u64)(r*r%b*r%b),1,let)) visit(r,1); }
    long long nyv=0; for(u64 r0=0;r0<b;r0++) for(int w=0;w<7;w++){ long long*n=ng[r0][w]; if(n[0]!=n[2]||n[1]!=n[3]) nyv++; }
    printf("b=%llu q=%llu",b,q); for(int j=1;j<=7;j++) printf(" T%d=%lld",j,T[j]);
    for(int i=1;i<7 && 2*i<(int)b;i++) printf(" exc%d=%lld",i,(long long)(b-2*i)*T[i]-T[i+1]);
    printf(" parents=%lld Lbviol=%lld s1viol=%lld s1gviol=%lld n0y!=n1y=%lld\n",fams,lbviol,s1viol,s1gviol,nyv);
    for(int d=0;d<13;d++) for(int w=0;w<11;w++) for(int x=0;x<2;x++) for(int y=0;y<2;y++) if(cnt[d][w][x][y])
      printf("CLS b=%llu d=%d w=%d x=%d y=%d count=%lld minPhi=%lld minN=%lld\n",b,d,w,x,y,cnt[d][w][x][y],minphi[d][w][x][y],minN[d][w][x][y]);
    fflush(stdout); free(ng);
  }
  return 0;
}
