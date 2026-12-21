/* lanepack.c: ideal lane packing for block-reset roots (model of C6A/PROOF.md section 7(a), generalised).
   Circle of N cells (= p). Five families, each of measure N/5:
     T0: q0 lanes of width N/(5 q0), anchors a + rho N/q0, extending in direction s0
     T2: q2 lanes of width N/(5 q2), anchors c + rho N/q2, extending in direction s2
     T1: q1 lanes of width N/(5 q1), anchors d + rho N/q1, d = -a-c (anchor identity, Lemma 2.4),
         direction s1 = -sign(s0/q0 + s2/q2); q1 = denominator of j0/q0 + j2/q2
     S0: 3 lanes of width N/15 at (2/3)(j0/q0) N + kappa N/3 (upwards)
     S1: 3 lanes of width N/15 at -(2/3)(j2/q2) N + kappa N/3 (upwards)
   Dense third 1 needs q1 |s0 q2 + s2 q0| = q0 q2.
   Output: best covered fraction over the phases (a, c), with the anchor identity (tied) and without (free d).
   Canonical C6A member: q0 = q2 = 12, j0 = j2 = 1, s0 = s2 = +1: expected 5/6. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#define MAXW 512
typedef struct { uint64_t w[MAXW]; } bs;
static int NW, N;
static long gcdl(long a, long b){ while(b){ long t=a%b; a=b; b=t;} return a<0?-a:a; }
static void setiv(bs *x, long lo, long len){ for(long t=0;t<len;t++){ long k=((lo+t)%N+N)%N; x->w[k>>6] |= 1ULL<<(k&63);} }
static int pc(const bs *x){ int c=0; for(int i=0;i<NW;i++) c+=__builtin_popcountll(x->w[i]); return c; }
int main(int argc, char **argv){
  int Q = argc>1 ? atoi(argv[1]) : 12;
  int verbose = argc>2 ? atoi(argv[2]) : 0;
  int q0lo = argc>3 ? atoi(argv[3]) : 1, lmax = argc>4 ? atoi(argv[4]) : 1000000, same = argc>5 ? atoi(argv[5]) : 0;
  printf("# q0 j0 s0 q2 j2 s2 q1 s1 N  S_overlap  best_tied  best_free_d  ext=best |S0+S1+T0+T2| (fractions of N; 0.8 = the four exterior families disjoint)\n");
  for(int q0=q0lo;q0<=Q;q0++) for(int q2=1;q2<=Q;q2++){
    long l = (long)q0*q2/gcdl(q0,q2);
    if(l>lmax) continue; if(same && q0!=q2) continue;
    N = 90*(int)l; NW = (N+63)/64; if(NW>MAXW) continue;
    for(int j0=(q0==1?0:1); j0<(q0==1?1:q0); j0++){ if(q0>1 && gcdl(j0,q0)!=1) continue;
    for(int j2=(q2==1?0:1); j2<(q2==1?1:q2); j2++){ if(q2>1 && gcdl(j2,q2)!=1) continue;
      long num = (long)j0*q2 + (long)j2*q0, den=(long)q0*q2; long g=gcdl(num,den); long q1 = den/(g?g:den); if(num==0) q1=1;
      for(int s0=-1;s0<=1;s0+=2) for(int s2=-1;s2<=1;s2+=2){
        long st = (long)s0*q2 + (long)s2*q0; if(st==0) continue;
        if(q1*labs(st) != den) continue;            /* dense third 1 */
        int s1 = st>0 ? -1 : 1;
        long w0=N/(5*q0), w2=N/(5*q2), w1=N/(5*q1), wS=N/15;
        bs S; memset(&S,0,sizeof S); bs S0b, S1b; memset(&S0b,0,sizeof S0b); memset(&S1b,0,sizeof S1b);
        long pS0 = (2L*j0*N)/(3L*q0), pS1 = -(2L*j2*N)/(3L*q2);
        for(int k=0;k<3;k++){ setiv(&S0b,pS0+k*(N/3),wS); setiv(&S1b,pS1+k*(N/3),wS); }
        for(int i=0;i<NW;i++) S.w[i]=S0b.w[i]|S1b.w[i];
        int sover = 2*3*(int)wS - pc(&S);
        long P0=N/q0, P2=N/q2, P1=N/q1;
        bs *T0=calloc(P0,sizeof(bs)), *T2=calloc(P2,sizeof(bs)), *T1=calloc(P1,sizeof(bs));
        for(long a=0;a<P0;a++) for(int r=0;r<q0;r++) setiv(&T0[a], (s0>0? a : a-w0) + r*P0, w0);
        for(long c=0;c<P2;c++) for(int r=0;r<q2;r++) setiv(&T2[c], (s2>0? c : c-w2) + r*P2, w2);
        for(long d=0;d<P1;d++) for(int r=0;r<q1;r++) setiv(&T1[d], (s1>0? d : d-w1) + r*P1, w1);
        int best=0, bestfree=0, bestext=0; long ba=0, bc=0;
        double work = (double)P0*P2*NW; int dofree = (work*P1 < 4e8);
        if(work*((double)l/q1) > 3e9){ printf("%d %d %+d %d %d %+d %ld %+d %d  skipped (size)\n",q0,j0,s0,q2,j2,s2,q1,s1,N); free(T0);free(T2);free(T1); continue; }
        long K = l;   /* shifts of a by multiples of N/l change d mod P1 */
        for(long a=0;a<P0;a++) for(long c=0;c<P2;c++){
          bs u; for(int i=0;i<NW;i++) u.w[i]=S.w[i]|T0[a].w[i]|T2[c].w[i];
          { int ce=pc(&u); if(ce>bestext) bestext=ce; }
          /* tied: d = -(a + c + t N/l) mod P1, t = 0..K-1 (a, c range over all lifts) */
          for(long t=0;t<K;t++){
            long d = ((-(a+c+t*(N/l)))%P1+P1)%P1; int cnt=0;
            for(int i=0;i<NW;i++) cnt+=__builtin_popcountll(u.w[i]|T1[d].w[i]);
            if(cnt>best){best=cnt;ba=a;bc=c;}
            if((t+1)*(N/l) % P1 == 0) break;
          }
          if(dofree) for(long d=0;d<P1;d++){ int cnt=0; for(int i=0;i<NW;i++) cnt+=__builtin_popcountll(u.w[i]|T1[d].w[i]); if(cnt>bestfree) bestfree=cnt; }
        }
        printf("%d %d %+d %d %d %+d %ld %+d %d  %.4f  %.5f  %.5f  ext=%.5f", q0,j0,s0,q2,j2,s2,q1,s1,N,(double)sover/N,(double)best/N,(double)bestfree/N,(double)bestext/N);
        if(verbose) printf("  a=%.5f c=%.5f", (double)ba/N, (double)bc/N);
        printf("\n"); fflush(stdout);
        free(T0); free(T2); free(T1);
      }
    }}
  }
  return 0;
}
