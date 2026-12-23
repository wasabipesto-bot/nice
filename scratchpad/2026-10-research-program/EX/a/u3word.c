/* U^3 (and U^4 for small M) norm on Z/b^k of the digit word F(y)=prod_{i<k} f(d_i(y)),
   f(d)=e(c d^2/b) (quadratic, Fourier-flat) or f = random unit phases (control).
   usage: u3word b k c mode(0 quad,1 random) do_u4 */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
int main(int argc,char**argv){
  int b=atoi(argv[1]),k=atoi(argv[2]),c=atoi(argv[3]),mode=atoi(argv[4]),u4=atoi(argv[5]);
  int M=1; for(int i=0;i<k;i++) M*=b;
  double complex f[64]; srand(7);
  for(int d=0;d<b;d++) f[d]= mode==0? cexp(2*M_PI*I*(double)((long)c*d*d%b)/b) : cexp(2*M_PI*I*(rand()/(double)RAND_MAX));
  /* Fourier sup of f on Z/b */
  double sup=0; for(int xi=0;xi<b;xi++){double complex z=0; for(int d=0;d<b;d++) z+=f[d]*cexp(-2*M_PI*I*(double)xi*d/b); if(cabs(z)/b>sup) sup=cabs(z)/b;}
  double complex *F=malloc(M*sizeof(double complex)),*g=malloc(M*sizeof(double complex)),*W=malloc(M*sizeof(double complex));
  for(int y=0;y<M;y++){double complex v=1; int t=y; for(int i=0;i<k;i++){v*=f[t%b]; t/=b;} F[y]=v;}
  for(int j=0;j<M;j++) W[j]=cexp(-2*M_PI*I*(double)j/M);
  #define U2_4(gg,res) { res=0; for(int xi=0;xi<M;xi++){ double complex z=0; long idx=0; for(int x=0;x<M;x++){ z+=gg[x]*W[idx]; idx+=xi; if(idx>=M) idx-=M;} double a=cabs(z)/M; res+=a*a*a*a; } }
  double s3=0;
  for(int h=0;h<M;h++){ for(int x=0;x<M;x++) g[x]=F[x]*conj(F[(x+h)%M]); double r; U2_4(g,r); s3+=r; }
  s3/=M; double u3=pow(s3,1.0/8);
  double r2; U2_4(F,r2);
  printf("b=%d k=%d M=%d c=%d mode=%s  fourier_sup(f)=%.4f  U2(F)=%.4f  U3(F)=%.4f",b,k,M,c,mode?"random":"quad",sup,pow(r2,.25),u3);
  if(u4){ double s4=0; for(int h1=0;h1<M;h1++) for(int h2=0;h2<M;h2++){ for(int x=0;x<M;x++){ g[x]=F[x]*conj(F[(x+h1)%M])*conj(F[(x+h2)%M])*F[(x+h1+h2)%M]; } double r; U2_4(g,r); s4+=r; }
    s4/=(double)M*M; printf("  U4(F)=%.4f",pow(s4,1.0/16)); }
  printf("\n"); return 0; }
