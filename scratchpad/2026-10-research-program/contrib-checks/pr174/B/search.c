/* Exact maximum of m*n over rectangles (X,Y) of (W*) at e=1, from the definition.
   W(x,y) = floor((xB+y)^3/(bB^2)) mod B, X in [B,bB), Y in [0,B), n>=2.
   usage: search b s   -> one line: b s B best m n bestx(m>=2) ratio_to_b^(1/3)B ratio_to_b^(4/3) maxclass2 maxagree X... | Y...
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;
static long b, s, B, NX, NW;
static uint32_t *W;            /* W[(x-B)*B + y] */
static u64 *Ymask0;            /* initial column mask for current pair */
static long best, bestm, bestn;
static long *bestX; static long bestXn; static u64 *bestY;
static long maxagree = 0;
static long *Xstack;

static int popc(const u64 *m){int c=0;for(long i=0;i<NW;i++)c+=__builtin_popcountll(m[i]);return c;}

/* agreement mask of anchor a and x, intersected with base */
static void agree(long a,long x,const u64 *base,u64 *out){
  const uint32_t *ra=W+(a-B)*B,*rx=W+(x-B)*B;
  for(long i=0;i<NW;i++){u64 bm=base[i],o=0;while(bm){int t=__builtin_ctzll(bm);long y=i*64+t;if(ra[y]==rx[y])o|=1ULL<<t;bm&=bm-1;}out[i]=o;}
}

static void rec(long a,const u64 *Y,int ny,long xc,long *cand,long nc,int depth){
  /* closure: candidates whose agreement covers Y join for free */
  u64 *tmp=malloc(NW*8); long *keep=malloc((nc+1)*sizeof(long)); long nk=0;
  long xc0=xc;
  for(long i=0;i<nc;i++){agree(a,cand[i],Y,tmp);int c=popc(tmp);
    if(c==ny){Xstack[xc++]=cand[i];} else if(c>=2) keep[nk++]=cand[i];}
  if(xc*(long)ny>best){best=xc*(long)ny;bestm=xc;bestn=ny;memcpy(bestX,Xstack,xc*sizeof(long));bestXn=xc;memcpy(bestY,Y,NW*8);}
  if((long)ny*(xc+nk)>best){
    u64 *ny2=malloc(NW*8); long *nc2=malloc((nk+1)*sizeof(long));
    for(long i=0;i<nk;i++){
      if((long)ny*(xc+nk-i)<=best)break;
      agree(a,keep[i],Y,ny2);int c2=popc(ny2);
      long m2=0;for(long j=i+1;j<nk;j++){agree(a,keep[j],ny2,tmp);if(popc(tmp)>=2)nc2[m2++]=keep[j];}
      Xstack[xc]=keep[i];
      rec(a,ny2,c2,xc+1,nc2,m2,depth+1);
    }
    free(ny2);free(nc2);
  }
  (void)xc0;free(tmp);free(keep);
}

int main(int argc,char**argv){
  b=atol(argv[1]); s=atol(argv[2]); B=1; for(int i=0;i<s;i++)B*=b;
  NX=(b-1)*B; NW=(B+63)/64;
  W=malloc(sizeof(uint32_t)*NX*B);
  u128 den=(u128)b*B*B;
  for(long x=B;x<b*B;x++)for(long y=0;y<B;y++){u128 N=(u128)x*B+y;u128 q=(N*N*N)/den;W[(x-B)*B+y]=(uint32_t)(q%(u128)B);}
  Ymask0=malloc(NW*8); bestY=calloc(NW,8); bestX=malloc(sizeof(long)*NX); Xstack=malloc(sizeof(long)*(NX+1));
  best=B;bestm=1;bestn=B;bestXn=0;
  long maxclass2=0;
  long nk=B*B; long *head=malloc(sizeof(long)*nk); long *nxt=malloc(sizeof(long)*NX);
  long *cls=malloc(sizeof(long)*NX); long *used=malloc(sizeof(long)*NX);
  for(long y1=0;y1<B;y1++)for(long y2=y1+1;y2<B;y2++){
    for(long i=0;i<NX;i++)head[(long)W[i*B+y1]*B+W[i*B+y2]]=-1;
    long nu=0;
    for(long i=NX-1;i>=0;i--){long k=(long)W[i*B+y1]*B+W[i*B+y2]; if(head[k]==-1)used[nu++]=k; nxt[i]=head[k];head[k]=i;}
    memset(Ymask0,0,NW*8); Ymask0[y1/64]|=1ULL<<(y1%64);
    for(long y=y2;y<B;y++)Ymask0[y/64]|=1ULL<<(y%64);
    for(long u=0;u<nu;u++){long k=used[u];long c=0;for(long i=head[k];i!=-1;i=nxt[i])cls[c++]=i+B;
      if(c>maxclass2)maxclass2=c;
      if(c<2)continue;
      /* cheap bound: at most c * |Ymask0| */
      long ny0=1+(B-y2);
      if(c*ny0<=best)continue;
      for(long ai=0;ai<c;ai++){
        if((c-ai)*ny0<=best)break;
        long a=cls[ai];
        u64 *tmp=malloc(NW*8);long *cand=malloc(sizeof(long)*c);long nc=0;
        for(long j=ai+1;j<c;j++){agree(a,cls[j],Ymask0,tmp);int pc=popc(tmp);if(pc>maxagree)maxagree=pc;if(pc>=2)cand[nc++]=cls[j];}
        Xstack[0]=a;
        rec(a,Ymask0,(int)ny0,1,cand,nc,0);
        free(tmp);free(cand);
      }
    }
  }
  double r1=best/(cbrt((double)b)*B), r2=best/pow((double)b,4.0/3.0);
  printf("b=%ld s=%ld B=%ld best=%ld m=%ld n=%ld r_b13B=%.4f r_b43=%.4f maxclass2=%ld maxagree=%ld X=",b,s,B,best,bestm,bestn,r1,r2,maxclass2,maxagree);
  for(long i=0;i<bestXn;i++)printf("%ld%s",bestX[i],i+1<bestXn?",":"");
  printf(" Y=");int first=1;
  if(bestXn>0)for(long y=0;y<B;y++)if(bestY[y/64]>>(y%64)&1){printf(first?"%ld":",%ld",y);first=0;}
  printf("\n");fflush(stdout);
  return 0;
}
