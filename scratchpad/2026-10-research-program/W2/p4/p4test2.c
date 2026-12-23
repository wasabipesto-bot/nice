/* P4 small-base test (W2/p4).  For base b, over n in I_b (exhaustive or uniform sample):
 *   counts of each label among the b digits of n^2 and n^3;
 *   per label v: Pr(count_v = 0, 1, 2) and the same restricted to positions (top digit of n^2, n^3; last digit);
 *   for fixed label sets J: Pr(each label of J occurs exactly once), and exactly twice, against the multinomial
 *   model with b iid uniform digits; the same per residue class n mod (b-1).
 * Usage: p4test b exhaustive|sample N seed
 * Output is plain text.  A test, not a proof. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef unsigned __int128 u128;

static int B;
static int ndig(u128 x){ int l=0; while(x){ x/=B; l++; } return l; }
static int flen(u128 n){ return ndig(n*n)+ndig(n*n*n); }

static uint64_t s0=0x9E3779B97F4A7C15ULL;
static uint64_t rnd(void){ uint64_t z=(s0+=0x9E3779B97F4A7C15ULL); z=(z^(z>>30))*0xBF58476D1CE4E5B9ULL;
  z=(z^(z>>27))*0x94D049BB133111EBULL; return z^(z>>31); }

#define MAXJ 24
static int nJ=0; static int Jq[MAXJ]; static int Jlab[MAXJ][16]; static char Jname[MAXJ][32];
static double logmodel(int q,int mult){ /* ln P_b(each of q labels exactly mult times) */
  int M=q*mult; double r=lgamma(B+1.0)-lgamma(B-M+1.0)-q*lgamma(mult+1.0)-M*log((double)B)+(B-M)*log(1.0-(double)q/B);
  return r; }
static double logmodelg(int g,int q){ return lgamma(g+1.0)-lgamma(g-q+1.0)-q*log((double)B)+(g-q)*log(1.0-(double)q/B); }
static void addJ(const char*nm,int q,int*lab){ if(nJ>=MAXJ)return; strcpy(Jname[nJ],nm); Jq[nJ]=q;
  for(int i=0;i<q;i++)Jlab[nJ][i]=lab[i]; nJ++; }

int main(int argc,char**argv){
  if(argc<3){fprintf(stderr,"usage\n");return 1;}
  B=atoi(argv[1]); int exh=(strcmp(argv[2],"exhaustive")==0);
  uint64_t N=0; if(!exh){ N=strtoull(argv[3],0,10); s0^=strtoull(argv[4],0,10)*0xD1B54A32D192ED03ULL; }
  int L=(B+3)/5; u128 P=1; for(int i=0;i<L-1;i++)P*=B; u128 Pb=P*B;
  /* binary search I_b = [lo,hi) */
  u128 a=P,c=Pb; while(a<c){ u128 m=a+(c-a)/2; if(flen(m)>=B)c=m; else a=m+1; } u128 lo=a;
  a=lo; c=Pb; while(a<c){ u128 m=a+(c-a)/2; if(flen(m)>=B+1)c=m; else a=m+1; } u128 hi=a;
  uint64_t size=(uint64_t)(hi-lo);
  printf("b=%d L=%d |I_b|=%llu lo=%llu mode=%s\n",B,L,(unsigned long long)size,(unsigned long long)lo,exh?"exhaustive":"sample");
  /* label sets */
  int lab[16];
  for(int q=2;q<=5;q+=1){ for(int i=0;i<q;i++)lab[i]=1+i; char nm[32]; sprintf(nm,"small{1..%d}",q); addJ(nm,q,lab); }
  for(int q=2;q<=4;q++){ for(int i=0;i<q;i++)lab[i]=i; char nm[32]; sprintf(nm,"zero{0..%d}",q-1); addJ(nm,q,lab); }
  for(int q=2;q<=4;q++){ for(int i=0;i<q;i++)lab[i]=B-1-i; char nm[32]; sprintf(nm,"high{b-%d..b-1}",q); addJ(nm,q,lab); }
  { uint64_t save=s0; s0=12345+B; int qs[4]={2,3,5,8};
    for(int k=0;k<4;k++){ int q=qs[k]; if(q>B/3)continue; int used[64]={0}; for(int i=0;i<q;i++){ int v; do v=(int)(rnd()%B); while(used[v]); used[v]=1; lab[i]=v; }
      char nm[32]; sprintf(nm,"rand%d",q); addJ(nm,q,lab); }
    s0=save; }
  int R=B-1;
  uint64_t *E1c=calloc((size_t)nJ*R,8), *E2c=calloc(nJ,8), *cls=calloc(R,8), *Vm=calloc(nJ,8), *Vt=calloc(nJ,8), *Vb=calloc(nJ,8);
  uint64_t c0[64]={0},c1[64]={0},c2[64]={0}, top2[64]={0}, top3[64]={0}, low2[64]={0}, low3[64]={0};
  uint64_t tot=0;
  uint64_t iters = exh? size : N;
  int ln2=ndig(lo*lo), ln3=ndig(lo*lo*lo);
  for(uint64_t it=0; it<iters; it++){
    u128 n; if(exh) n=lo+it; else { uint64_t r=rnd(); n=lo+(u128)(((u128)r*size)>>64); }
    u128 s=n*n, t=s*n; int cnt[64], cm[64], ct[64], cb[64]; memset(cnt,0,sizeof(cnt)); memset(cm,0,sizeof(cm)); memset(ct,0,sizeof(ct)); memset(cb,0,sizeof(cb));
    int d=0, last=0; int dg[256]; int nd;
    for(int pw=0;pw<2;pw++){ u128 x= pw? t: s; nd=0; while(x){ dg[nd++]=(int)(x%B); x/=B; }
      if(pw==0){ low2[dg[0]]++; top2[dg[nd-1]]++; } else { low3[dg[0]]++; top3[dg[nd-1]]++; }
      for(int i=0;i<nd;i++){ int v=dg[i]; cnt[v]++; int bot=(i<2), top=(i>=nd-2); if(!bot&&!top)cm[v]++; if(!top)ct[v]++; if(!bot)cb[v]++; } }
    (void)d;(void)last;
    int r=(int)(n%R); cls[r]++; tot++;
    for(int v=0;v<B;v++){ if(cnt[v]==0)c0[v]++; else if(cnt[v]==1)c1[v]++; else if(cnt[v]==2)c2[v]++; }
    for(int k=0;k<nJ;k++){ int ok1=1,ok2=1; for(int i=0;i<Jq[k];i++){ int cv=cnt[Jlab[k][i]]; if(cv!=1)ok1=0; if(cv!=2)ok2=0; }
      if(ok1)E1c[(size_t)k*R+r]++; if(ok2)E2c[k]++;
      int om=1,ot=1,ob=1; for(int i=0;i<Jq[k];i++){ int v=Jlab[k][i]; if(cm[v]!=1)om=0; if(ct[v]!=1)ot=0; if(cb[v]!=1)ob=0; }
      if(om)Vm[k]++; if(ot)Vt[k]++; if(ob)Vb[k]++; }
  }
  (void)ln2;(void)ln3;
  printf("N=%llu\n",(unsigned long long)tot);
  double p1=(double)B*0; (void)p1;
  double m0=exp((B)*log(1.0-1.0/B)), m1=exp(log((double)B)-log((double)B)+(B-1)*log(1.0-1.0/B)), m2=exp(lgamma(B+1.0)-lgamma(B-1.0)-log(2.0)-2*log((double)B)+(B-2)*log(1.0-1.0/B));
  printf("# per label v: ratio Pr(cnt=0)/model, Pr(cnt=1)/model, Pr(cnt=2)/model, Pr(top digit n^2=v)*b, Pr(top n^3=v)*b, Pr(last n^2=v)*b, Pr(last n^3=v)*b\n");
  printf("# model: P0=%.5f P1=%.5f P2=%.5f\n",m0,m1,m2);
  for(int v=0;v<B;v++) printf("lab %2d  %.4f %.4f %.4f   %.3f %.3f %.3f %.3f\n",v,(double)c0[v]/tot/m0,(double)c1[v]/tot/m1,(double)c2[v]/tot/m2,
     (double)top2[v]*B/tot,(double)top3[v]*B/tot,(double)low2[v]*B/tot,(double)low3[v]*B/tot);
  printf("# J tests: name q  count  emp  model  ratio  z  | per-class: classes-with-pop, chi2/df of class rates vs pooled, min..max class ratio  | exactly-twice: count ratio z\n");
  for(int k=0;k<nJ;k++){ int q=Jq[k]; uint64_t cntk=0; for(int r=0;r<R;r++)cntk+=E1c[(size_t)k*R+r];
    double pm=exp(logmodel(q,1)), pe=(double)cntk/tot; double z=(cntk-tot*pm)/sqrt(tot*pm*(1-pm));
    double chi=0; int df=0; double mn=1e9,mx=0; for(int r=0;r<R;r++){ if(cls[r]==0)continue; double ex=cls[r]*pe; if(ex<=0)continue;
      double o=(double)E1c[(size_t)k*R+r]; chi+=(o-ex)*(o-ex)/(ex*(1-pe)); df++; double rr=o/cls[r]/pm; if(rr<mn)mn=rr; if(rr>mx)mx=rr; }
    double pm2=exp(logmodel(q,2)); double z2=(E2c[k]-tot*pm2)/sqrt(tot*pm2*(1-pm2)+1e-300);
    printf("J %-16s q=%d  %10llu  %.6f %.6f  %.4f  %+7.2f  | %d %.2f %.3f..%.3f | %llu %.4f %+7.2f  labels:",Jname[k],q,(unsigned long long)cntk,pe,pm,pe/pm,z,
       df,df>1?chi/(df-1):0.0,mn,mx,(unsigned long long)E2c[k],(double)E2c[k]/tot/pm2,z2);
    for(int i=0;i<q;i++)printf(" %d",Jlab[k][i]); printf("\n"); }
  printf("# variants (exactly once): name  mid(b-8 pos) ratio z | notop(b-4) ratio z | nobot(b-4) ratio z\n");
  for(int k=0;k<nJ;k++){ int q=Jq[k]; double pm=exp(logmodelg(B-8,q)), pt=exp(logmodelg(B-4,q));
    double zm=(Vm[k]-tot*pm)/sqrt(tot*pm*(1-pm)), zt=(Vt[k]-tot*pt)/sqrt(tot*pt*(1-pt)), zb=(Vb[k]-tot*pt)/sqrt(tot*pt*(1-pt));
    printf("V %-16s  %.4f %+7.2f | %.4f %+7.2f | %.4f %+7.2f\n",Jname[k],Vm[k]/(tot*pm),zm,Vt[k]/(tot*pt),zt,Vb[k]/(tot*pt),zb); }
  return 0; }
