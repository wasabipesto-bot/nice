/* tree5.c -- referee's own counter for W2/P1T-LEVEL5.md (b = 2q, levels up to K-1).
   Usage: tree5 MODE K b [b ...]   MODE = D (every child's digits by direct 128-bit products) or
                                          F (new digits by the identity d2 = c + 2rt, d3 = c' + 3r^2 t mod b)
   Depth-first over the tree to depth K (K <= 6 typical). Prints T_1..T_K and, for each level i < K, the excess
   (b - 2i) T_i - T_{i+1}.  If K == 6 and b = 2q (q prime): level-5 family checks of Theorem F at every parent
   p in Y_4 (even, p = 0 mod 4): Step 1 (t, t+q), Lb <= L with Lb of Step 2 (Lemma 6'), N >= q - E, cap on the
   bad diagonal, Phi >= 2F (F = the report's family bound, re-implemented here), theta check by counts
   n_{0y} = n_{1y} per (r0, w), and the per-r0 sum of Phi. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;
static u64 b, q, pw[10]; static int K, isq; static char mode;
static long long T[10];
static int ordq[4096];            /* ord_q(3s) for s mod q */
/* level-5 family statistics */
static long long twocapviol=0, failfam=0, failviol=0, failmin=1LL<<60;
static long long fam=0, s1viol=0, lbviol=0, nviol=0, capviol=0, phiviol=0, emptysp=0, sumPhi=0;
static long long (*nxy)[9][4]; static long long *phir0;
static int isprime(u64 n){ if(n<2) return 0; for(u64 d=2; d*d<=n; d++) if(n%d==0) return 0; return 1; }

static int Lb(int i, int o, int P2, int P3, int d){      /* Step 2 of the report; d = ord_q(3s), 1 = special */
  int e = 2*i - o;
  if(P2 != P3) return 2*(e>o? e:o);
  int u = (P2==0)? e : o;
  if(u >= 3){ if(d >= 2 && (u-1) % d == 0) return 2*u; return 2*(u+1); }
  if(u == 2) return 6;
  if(d == 1) return u==1? 4 : 0;
  return 2;
}
static long long Fbound(int i, int d, int w, int x, int y){   /* Step 4: g(q - E) - max(0, g - vbad) A */
  long long A = (long long)(q+1)/2; int ev = 2*(i-1) - w;
  int E = (x==0? ev : w) + (y==0? ev : w) + ((x==y && d!=1)? 1 : 0);
  int o = w + x + y;
  int v00 = Lb(i,o,0,0,d) - 2*i, v11 = Lb(i,o,1,1,d) - 2*i, vm = Lb(i,o,0,1,d) - 2*i;
  int bad = v00<v11? v00:v11, oth = v00<v11? v11:v00, g = vm<oth? vm:oth;
  long long val = (long long)g*((long long)q - E) - (long long)(g-bad>0? g-bad:0)*A;
  if(d==1 && x==y && val>0) val=0;
  return val;
}

/* digits of the low k digits of sq and cu into let[0..2k) */
static int letters(u64 sq, u64 cu, int k, int *let){
  for(int j=0;j<k;j++){ let[j]=(int)(sq%b); sq/=b; let[k+j]=(int)(cu%b); cu/=b; }
  for(int a=0;a<2*k;a++) for(int c=a+1;c<2*k;c++) if(let[a]==let[c]) return 0;
  return 1;
}
/* count children of node r at depth k (letters let, 2k of them); also fill survivor list if want */
static int children(u64 r, int k, const int *let, int *surv){
  static unsigned char used[4096]; int ch=0;
  for(int a=0;a<2*k;a++) used[let[a]]=1;
  u64 M = pw[k+1];
  if(mode=='F'){
    u128 sq=(u128)r*r%M, cu=sq*r%M;
    int c=(int)((u64)sq/pw[k]), c3=(int)((u64)cu/pw[k]);
    int a2=(int)((2*(u128)r)%b), a3=(int)((3*((u128)r*r%b))%b);
    int d2=c, d3=c3;
    for(u64 t=0;t<b;t++){
      int ok = d2!=d3 && !used[d2] && !used[d3];
      if(surv) surv[t]=ok; ch+=ok;
      d2+=a2; if(d2>=(int)b) d2-=b; d3+=a3; if(d3>=(int)b) d3-=b;
    }
  } else {
    for(u64 t=0;t<b;t++){
      u64 n=r+t*pw[k]; u128 sq=(u128)n*n%M, cu=sq*n%M;
      int d2=(int)((u64)sq/pw[k]), d3=(int)((u64)cu/pw[k]);
      int ok = d2!=d3 && !used[d2] && !used[d3];
      if(surv) surv[t]=ok; ch+=ok;
    }
  }
  for(int a=0;a<2*k;a++) used[let[a]]=0;
  return ch;
}
static void visit(u64 r, int k){        /* r is a node at depth k (k >= 1) */
  int let[20]; u128 sq=(u128)r*r%pw[k], cu=sq*r%pw[k];
  letters((u64)sq,(u64)cu,k,let);
  T[k]++;
  if(k == K-1){ T[K] += children(r,k,let,NULL); return; }
  int surv[4096]; children(r,k,let,surv);
  int fam5 = (K==6 && isq && k==4 && r%4==0);
  if(!fam5){ for(u64 t=0;t<b;t++) if(surv[t]) visit(r+t*pw[k],5==k+1? k+1:k+1); return; }
  /* parent p = r in Y_4; members at depth 5 */
  int i=5; u64 r0=r%b; u64 s=r0/2; int d=ordq[(3*s)%q];
  int w=0; for(int a=0;a<8;a++) if(a!=0 && a!=4) w+=let[a]&1;
  u128 sq5=(u128)r*r%pw[5], cu5=sq5*r%pw[5];
  int x=(int)(((u64)sq5/pw[4])&1), y=(int)(((u64)cu5/pw[4])&1);
  long long Phi=0; int N2=0, mb=0; int L5[4096], P5[4096][2];
  int o = w + x + y;
  int v00 = Lb(i,o,0,0,d)-2*i, v11 = Lb(i,o,1,1,d)-2*i; int badpat = v00<v11? 0:3; /* 0 = (0,0), 3 = (1,1) */
  int mo=0;
  for(u64 t=0;t<b;t++){
    if(!surv[t]) continue;
    u64 m=r+t*pw[4]; int let5[20];
    u128 a=(u128)m*m%pw[6], c=a*m%pw[6];
    letters((u64)(a%pw[5]),(u64)(c%pw[5]),5,let5);
    int P2=(int)(((u64)a/pw[5])&1), P3=(int)(((u64)c/pw[5])&1);
    T[5]++;
    int ch = children(m,5,let5,NULL); T[6]+=ch;
    int L=(int)b-ch; L5[t]=L; P5[t][0]=P2; P5[t][1]=P3;
    int oo=0; for(int j=0;j<10;j++) oo+=let5[j]&1; if(oo!=o) s1viol++;
    int lb=Lb(i,o,P2,P3,d); if(lb>L && L<(int)b) lbviol++;
    Phi += lb-2*i; N2++; if(2*P2+P3==badpat) mb++; else if(2*P2+P3==3-badpat) mo++;
  }
  for(u64 t=0;t<q;t++){ if(surv[t]!=surv[t+q]) s1viol++; else if(surv[t] && (P5[t][0]!=P5[t+q][0]||P5[t][1]!=P5[t+q][1])) s1viol++; }
  fam++;
  int ev=8-w; int E=(x==0?ev:w)+(y==0?ev:w)+((x==y && d!=1)?1:0);
  int N=N2/2;
  if(d==1 && x==y && N==0) emptysp++; else if(N < (long long)q-E) nviol++;
  if(mb/2 > (int)(q+1)/2) capviol++;
  long long F=Fbound(i,d,w,x,y); if(Phi < 2*F) phiviol++;
  { /* referee's two-cap bound (both Lemma-8 caps on the bad diagonal's parities), per tau */
    long long A=(long long)(q+1)/2, Nt=N, b1=mb/2;
    int vb = badpat==0? v00:v11, vo = badpat==0? v11:v00, vm = Lb(i,o,0,1,d)-2*i;
    long long G;
    if(vo>=vm){ long long k=Nt+b1-2*A; if(k<0) k=0; G=(long long)vm*Nt+(long long)(vo-vm)*k+(long long)(vb-vm)*b1; }
    else { long long k=Nt-b1; if(k>A) k=A; G=(long long)vm*Nt+(long long)(vo-vm)*k+(long long)(vb-vm)*b1; }
    if(Phi/2 < G) twocapviol++;
    /* the four failing classes of Step 6 at i = 5: d = 3, (w,y) in {(3,1),(4,0),(4,1),(5,0)}, bad family o = 4 or 6 */
    if(d==3 && (o==4 || o==6) && ((w==3&&y==1)||(w==4)||(w==5&&y==0))){
      failfam++; long long bnd=(long long)q-4*E-3; if(Phi/2 < bnd) failviol++;
      if(Phi/2 - bnd < failmin) failmin=Phi/2-bnd; }
  }
  sumPhi+=Phi; nxy[r0][w][2*x+y]++; phir0[r0]+=Phi;
}
int main(int argc,char**argv){
  mode=argv[1][0]; K=atoi(argv[2]);
  for(int ai=3; ai<argc; ai++){
    b=strtoull(argv[ai],0,10); q=b/2; isq = (b%2==0 && isprime(q) && q>=5);
    pw[0]=1; for(int j=1;j<=K+1;j++) pw[j]=pw[j-1]*b;
    memset(T,0,sizeof T); fam=s1viol=lbviol=nviol=capviol=phiviol=emptysp=sumPhi=0; twocapviol=failfam=failviol=0; failmin=1LL<<60;
    if(isq){ for(u64 a=0;a<q;a++){ ordq[a]=0; if(a==0) continue; u64 z=a; int k=1; while(z!=1){ z=z*a%q; k++; } ordq[a]=k; } }
    nxy=calloc(b,sizeof *nxy); phir0=calloc(b,sizeof(long long));
    for(u64 r=0;r<b;r++){ int let[2]; if(letters((u64)(r*r%b),(u64)(r*r%b*r%b),1,let)) visit(r,1); }
    printf("b=%llu q=%llu mode=%c K=%d",b,isq?q:0,mode,K);
    for(int j=1;j<=K;j++) printf(" T%d=%lld",j,T[j]);
    for(int i=1;i<K && 2*i<(int)b;i++) printf(" exc%d=%lld",i,(long long)(b-2*i)*T[i]-T[i+1]);
    if(K==6 && isq){
      long long nyv=0, neg=0;
      for(u64 r0=0;r0<b;r0++){ for(int w=0;w<9;w++){ long long*n=nxy[r0][w]; if(n[0]!=n[2]||n[1]!=n[3]) nyv++; } if(phir0[r0]<0) neg++; }
      printf(" twocapviol=%lld failclassfam=%lld failviol=%lld min(Phi-(q-4E-3))=%lld",twocapviol,failfam,failviol,failfam?failmin:0);
      printf(" | L5fam: parents=%lld s1viol=%lld Lbviol=%lld Nviol=%lld emptyspecial=%lld capviol=%lld PhiltF=%lld n0y!=n1y=%lld negr0=%lld sumPhi=%lld",
             fam,s1viol,lbviol,nviol,emptysp,capviol,phiviol,nyv,neg,sumPhi);
    }
    printf("\n"); fflush(stdout); free(nxy); free(phir0);
  }
  return 0;
}
