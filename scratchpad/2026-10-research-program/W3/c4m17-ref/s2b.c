/* Theorem S2'' at every column pair of base b, block s: the true q = bB/gcd(3d,bB) and the report's
   q_rep = bB/(theta*gcd_b(d)). mode 0: largest joint window class; mode 1: arc count
   max_theta0 #{x in [B,bB) : ||f(x)-theta0|| < 1/B}, f = 3d x(Bx+sigma)/(bB^2), exact integers. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef unsigned __int128 u128;
static long gcdl(long a,long b){while(b){long t=a%b;a=b;b=t;}return a;}
static int cmpu(const void*a,const void*b){unsigned long x=*(unsigned long*)a,y=*(unsigned long*)b;return x<y?-1:x>y;}
long b; int s; long B,N; long pr[8]; int np=0;
static long gcdb(long d){ long g=1; for(int i=0;i<np;i++) while(d%pr[i]==0){ d/=pr[i]; g*=pr[i]; } return g; }
int main(int argc,char**argv){
  b=atol(argv[1]); s=atoi(argv[2]); int mode=atoi(argv[3]);
  B=1; for(int i=0;i<s;i++) B*=b; N=(b-1)*B;
  { long t=b; for(long p=2;p<=t;p++) if(t%p==0){ pr[np++]=p; while(t%p==0) t/=p; } }
  double gam=1; int even=(b%2==0), th=(b%3==0)?3:1; for(int i=0;i<np;i++) gam*=1+1/sqrt((double)pr[i]); if(even) gam*=sqrt(2.0);
  double Cb=24.36*sqrt(even?2.0:1.0)*b/(b-1.0), sq=sqrt((double)b*B);
  unsigned short *W=NULL; unsigned long *r=NULL; long *ord=NULL,*start=NULL,*cnt=NULL,*pos=NULL,*touched=NULL;
  u128 D=(u128)b*B*B;
  if(mode==0){ W=malloc(sizeof(unsigned short)*(size_t)B*N);
    for(long y=0;y<B;y++) for(long i=0;i<N;i++){ u128 n=(u128)(B+i)*B+y; W[(size_t)y*N+i]=(unsigned short)(((n*n*n)/D)%B); }
    ord=malloc(sizeof(long)*N); start=malloc(sizeof(long)*(B+1)); pos=malloc(sizeof(long)*(B+1)); cnt=calloc(B,sizeof(long)); touched=malloc(sizeof(long)*N);
  } else r=malloc(sizeof(unsigned long)*2*N);
  long pairs=0,ft=0,fr=0,capb=0,bad=0,fMa=0,fCa0=0,fCb0=0,maxc=0; double mrt=0,mrr=0; long mrt_d=0,mrt_c=0;
  for(long y=0;y<B;y++){
    if(mode==0){ unsigned short *Wy=W+(size_t)y*N; memset(start,0,sizeof(long)*(B+1));
      for(long i=0;i<N;i++) start[Wy[i]+1]++; for(long v=0;v<B;v++) start[v+1]+=start[v];
      memcpy(pos,start,sizeof(long)*(B+1)); for(long i=0;i<N;i++) ord[pos[Wy[i]]++]=i; }
    for(long y2=y+1;y2<B;y2++){
      long d=y2-y, best=0;
      if(mode==0){ unsigned short *W2=W+(size_t)y2*N;
        for(long v=0;v<B;v++){ long a=start[v],e=start[v+1]; if(e-a<=best) continue; long nt=0;
          for(long j=a;j<e;j++){ long w2=W2[ord[j]]; if(cnt[w2]==0) touched[nt++]=w2; long c=++cnt[w2]; if(c>best) best=c; }
          for(long t=0;t<nt;t++) cnt[touched[t]]=0; }
      } else { long sg=y+y2;
        for(long i=0;i<N;i++){ u128 x=B+i; r[i]=(unsigned long)((((u128)3*d*x)%D)*((x*B+sg)%D)%D); }
        qsort(r,N,sizeof(unsigned long),cmpu); for(long i=0;i<N;i++) r[N+i]=r[i]+(unsigned long)D;
        long j=0; for(long i=0;i<N;i++){ if(j<i) j=i; while(j+1<i+N && r[j+1]-r[i]<(unsigned long)(2*B)) j++; if(j-i+1>best) best=j-i+1; } }
      long gt=gcdl(3*d,b*B); double qt=(double)(b*B/gt); double qr=(double)b*B/((double)th*gcdb(d));
      if(qr>qt*(1+1e-12)) bad++; if(qr<qt*(1-1e-12)) capb++;
      double bt=3.085*gam*N/sqrt(qt)+Cb*sq+6.169*b, br=3.085*gam*N/sqrt(qr)+Cb*sq+6.169*b;
      pairs++; if(best>bt) ft++; if(best>br) fr++;
      if(best>gam*N/(2*sqrt(qt))) fMa++;
      if(best>Cb*sq+6.169*b) fCa0++; if(best>3.085*gam*N/sqrt(qt)+6.169*b) fCb0++;
      if(best/bt>mrt){mrt=best/bt;mrt_d=d;mrt_c=best;} if(best/br>mrr) mrr=best/br; if(best>maxc) maxc=best;
    }
  }
  printf("%s (%ld,%d) B=%ld N=%ld gamma*=%.4f pairs=%ld | true q: fail %ld max %.4f (d=%ld cnt=%ld) | report q: fail %ld max %.4f | pairs with q_rep<q_true (a cap binds) %ld ; q_rep>q_true %ld | max count %ld\n",
    mode?"arc":"cls",b,s,B,N,gam,pairs,ft,mrt,mrt_d,mrt_c,fr,mrr,capb,bad,maxc);
  printf("   mutants: gammaN/(2sqrt q) alone fails %ld ; Ca=0 fails %ld ; Cb=0 fails %ld\n",fMa,fCa0,fCb0);
  return 0;
}
