/* r1_cubic.c -- referee check of Lemma 9 (complete cubic sums mod p^k).
   S = p^-k sum_{m mod p^k} e((A m^3 + C m^2 + E m)/p^k).
   Reports, per (p,k):
     max |S| p^(k/4) over (p!|A or p!|C), split: p!|A ; p|A,p!|C,v(A)=1 ; p|A,p!|C,v(A)>=2
     max |S| with p|A, p|C, p!|E (Lemma 9(ii): must be 0)
     mutants: max |S| p^(k/3) and p^(k/2) over (p!|A or p!|C)
   For p = 2, A is normalised to 0 or 2^v (m -> u m, u odd, u^3 runs over all units mod 2^k).
   For p odd, A runs over all residues.
   Usage: r1_cubic p kmax */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static int val(long x, int p, int k){ if(x==0) return k; int v=0; while(x%p==0){x/=p;v++; if(v>=k) return k;} return v; }
int main(int argc,char**argv){
  int p=atoi(argv[1]), kmax=atoi(argv[2]);
  for(int k=1;k<=kmax;k++){
    long M=1; for(int i=0;i<k;i++) M*=p;
    double *cs=malloc(sizeof(double)*M), *sn=malloc(sizeof(double)*M);
    for(long j=0;j<M;j++){ cs[j]=cos(2*M_PI*(double)j/M); sn[j]=sin(2*M_PI*(double)j/M); }
    long *P=malloc(sizeof(long)*M);
    double mA=0,mA1=0,mA2=0,mzero=0,m3=0,m2=0; long argA[3]={0,0,0};
    long nA = (p==2)? k+1 : M;
    for(long ia=0; ia<nA; ia++){
      long A = (p==2)? (ia==0?0:(1L<<(ia-1))) : ia;
      int vA=val(A,p,k);
      for(long C=0;C<M;C++){
        int vC=val(C,p,k);
        for(long m=0;m<M;m++){ long mm=m%M; P[m]=( (A*((mm*mm)%M)%M)*mm + C*((mm*mm)%M) )%M; }
        for(long E=0;E<M;E++){
          int vE=val(E,p,k);
          int casei = (vA==0 || vC==0);
          int caseii = (vA>0 && vC>0 && vE==0);
          if(!casei && !caseii) continue;
          double re=0,im=0; long ph;
          for(long m=0;m<M;m++){ ph=(P[m]+E*m)%M; re+=cs[ph]; im+=sn[ph]; }
          double s=sqrt(re*re+im*im)/M;
          if(caseii){ if(s>mzero) mzero=s; continue; }
          double r4=s*pow(p,k/4.0);
          if(vA==0){ if(r4>mA){mA=r4;argA[0]=A;argA[1]=C;argA[2]=E;} }
          else if(vA==1){ if(r4>mA1) mA1=r4; }
          else { if(r4>mA2) mA2=r4; }
          double r3=s*pow(p,k/3.0), r2=s*pow(p,k/2.0);
          if(r3>m3) m3=r3; if(r2>m2) m2=r2;
        }
      }
    }
    printf("p=%d k=%d  max|S|p^(k/4): p!|A %.4f (A,C,E)=(%ld,%ld,%ld) | p|A,p!|C,v(A)=1 %.4f | v(A)>=2 %.4f || case(ii) max|S| %.2e || mutants max|S|p^(k/3) %.4f  max|S|p^(k/2) %.4f\n",
      p,k,mA,argA[0],argA[1],argA[2],mA1,mA2,mzero,m3,m2);
    fflush(stdout);
    free(cs);free(sn);free(P);
  }
  return 0;
}
