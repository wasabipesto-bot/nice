/* Referee B, PR 96: exact ends J, K from the definitions of [C12] (XII15 §1), own code.
   Digits by long division / b-adic division with 128-bit integers (valid for m < ~5e8).
   Modes:
     ends m x            -> J K
     all m               -> every x with J or K >= ceil(m/10): "E b x J|K value"
     count m capsfile    -> per (g,d): #digits, #branch(i), #branch(ii), #(ii) and not (i); then exact ends
                            of every (ii)-not-(i) digit (up to a limit) and of a sample of (i) digits.
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

static unsigned char *seen; static u64 seen_n;
static uint32_t *touched; static u64 ntouched;
static void clear_seen(void){ for(u64 i=0;i<ntouched;i++) seen[touched[i]]=0; ntouched=0; }
static int mark(u64 v){ if(seen[v]) return 1; seen[v]=1; touched[ntouched++]=(uint32_t)v; return 0; }

/* K(x): largest u <= L-1 with digits z2+1..u-3 of (x/m)^2 and z3+1..u-4 of (x/m)^3 distinct; >= 7. */
static u64 Kend(u64 m, u64 x, u64 L){
  u64 b=m+1; u128 m2=(u128)m*m, m3=m2*m;
  u128 rs=(u128)x*x, rc=(u128)x*x*x;   /* remainders: digit j = floor(b*r/den) */
  /* find z2, z3 (leading zero digits) and then stream */
  u64 sidx=0, cidx=0; /* number of digits produced so far */
  int z2=-1,z3=-1;
  /* we need digit index i (1-based). produce lazily */
  u64 K=0; u64 u;
  /* precompute z2,z3 */
  { u128 r=rs; int z=0; for(;;){ r*=b; u128 dg=r/m2; r%=m2; if(dg) break; z++; } z2=z; }
  { u128 r=rc; int z=0; for(;;){ r*=b; u128 dg=r/m3; r%=m3; if(dg) break; z++; } z3=z; }
  clear_seen();
  u128 r2=rs, r3=rc;
  for(u=1; u<=L-1; u++){
    int col=0;
    /* square digit index u-3 if >= z2+1 */
    if((i64)u-3 >= (i64)z2+1){
      while(sidx < u-3){ r2*=b; u64 dg=(u64)(r2/m2); r2%=m2; sidx++; if(sidx==u-3){ if(mark(dg)) col=1; } }
    }
    if(!col && (i64)u-4 >= (i64)z3+1){
      while(cidx < u-4){ r3*=b; u64 dg=(u64)(r3/m3); r3%=m3; cidx++; if(cidx==u-4){ if(mark(dg)) col=1; } }
    }
    if(col) break;
  }
  K=u-1; if(K>L-1) K=L-1; if(K<7) K=7;
  clear_seen();
  return K;
}
/* b-adic digits of A/D, D = m^k (D ≡ (-1)^k mod b). */
static u64 Jend(u64 m, u64 x, u64 L){
  u64 b=m+1; i128 D2=(i128)m*m, D3=D2*m;
  i128 A2=(i128)x*x, A3=-((i128)x*x*x);
  clear_seen();
  u64 v;
  for(v=1; v<=L-1; v++){
    /* digit v-1 of each */
    i128 t=A2%(i128)b; if(t<0) t+=b; u64 d2=(u64)t;          /* D2^{-1} = 1 mod b */
    A2=(A2-(i128)d2*D2)/(i128)b;
    t=A3%(i128)b; if(t<0) t+=b; t=((i128)b-t)%(i128)b; u64 d3=(u64)t;   /* D3^{-1} = -1 mod b */
    A3=(A3-(i128)d3*D3)/(i128)b;
    if(mark(d2)) break;
    if(mark(d3)) break;
  }
  clear_seen();
  u64 J=v-1; if(J>L-1) J=L-1; return J;
}
static u64 gcdu(u64 a,u64 b){ while(b){u64 t=a%b;a=b;b=t;} return a; }


/* ---------- branch classification ---------- */
static int rows[7][2]={{3,3},{4,4},{4,8},{7,7},{8,8},{9,9},{9,27}};
static int rowidx(u64 g,u64 d){ for(int i=0;i<7;i++) if((u64)rows[i][0]==g&&(u64)rows[i][1]==d) return i; return -1; }
static int capL[7][80],capN[7][80],capR[7][80],ncap[7];
static i64 modinv(i64 a,i64 mod){ i64 t=0,nt=1,r=mod,nr=((a%mod)+mod)%mod; while(nr){i64 q=r/nr,tmp=t-q*nt;t=nt;nt=tmp;tmp=r-q*nr;r=nr;nr=tmp;} if(r!=1) return -1; return (t%mod+mod)%mod; }
static int cmpu(const void*a,const void*b){ u64 x=*(u64*)a,y=*(u64*)b; return x<y?-1:x>y; }
/* branch (i): exists Q<=64 with |Q X mod+- gm| <= 300 g ; returns smallest |tau|/g found (or 0 if none) and Q */
static int branch1(u64 m,u64 x,u64 g,int *Qo,u64 *to){
  u64 gm=g*m; u64 c=(u64)(((u128)x*x%gm)*x%gm); u64 t=0;
  for(int Q=1;Q<=64;Q++){ t+=c; if(t>=gm) t-=gm; u64 a=t<gm-t?t:gm-t; if(a<=300*g){ *Qo=Q; *to=a/g; return 1; } }
  return 0;
}
/* exact r for pair (l,n): Z/gcd(Z, l u + n) */
static u64 rpair(u64 Z,u64 u,i64 l,i64 n){ i64 v=(i64)((u128)l*u%Z)+n; v%= (i64)Z; if(v<0) v+=Z; return Z/gcdu(Z,(u64)v); }
static int branch2_env(u64 Z,u64 u,int*lo,int*no,u64*ro){
  u64 best=0; for(int l=1;l<=7;l++) for(int n=-8;n<=8;n++){ if(!n||gcdu(l,n<0?-n:n)!=1) continue; u64 r=rpair(Z,u,l,n); if(r<=340&&(!best||r<best)){best=r;*lo=l;*no=n;} }
  *ro=best; return best!=0;
}
static int branch2_row(int ri,u64 Z,u64 u){
  for(int i=0;i<ncap[ri];i++) for(int sg=-1;sg<=1;sg+=2){ u64 r=rpair(Z,u,capL[ri][i],sg*capN[ri][i]); if(r<=(u64)capR[ri][i]) return 1; }
  return 0;
}

/* prefilter for (ii)-envelope: divisors D of Z with Z/D <= 340 and sorted targets u ≡ -n/l mod D */
typedef struct { u64 Z; int nd; u64 D[400]; u64 *tg[400]; int nt[400]; } PF;
static PF pfs[7]; static int npf=0;
static PF* getpf(u64 Z){
  for(int i=0;i<npf;i++) if(pfs[i].Z==Z) return &pfs[i];
  PF*p=&pfs[npf++]; p->Z=Z; p->nd=0;
  for(u64 r=1;r<=340;r++) if(Z%r==0){ u64 D=Z/r; int k=p->nd++; p->D[k]=D; p->tg[k]=malloc(sizeof(u64)*256); p->nt[k]=0;
    for(int l=1;l<=7;l++) for(int n=-8;n<=8;n++){ if(!n||gcdu(l,n<0?-n:n)!=1) continue; if(D==1){ p->tg[k][p->nt[k]++]=0; continue;}
      i64 li=modinv(l,(i64)D); if(li<0) continue; i64 t=(i64)((u128)((u64)(((-(i64)n)%(i64)D+(i64)D)%(i64)D))*(u64)li%D); p->tg[k][p->nt[k]++]=(u64)t; }
    qsort(p->tg[k],p->nt[k],sizeof(u64),cmpu); }
  return p;
}
static int prefilter(u64 Z,u64 u){ PF*p=getpf(Z); for(int k=0;k<p->nd;k++){ u64 v=u%p->D[k]; if(bsearch(&v,p->tg[k],p->nt[k],sizeof(u64),cmpu)) return 1; } return 0; }
int count_main(u64 m,const char*capsfile,u64 maxends){
  FILE*f=fopen(capsfile,"r"); int g,d,L,N,c; while(fscanf(f,"%d %d %d %d %d",&g,&d,&L,&N,&c)==5){int ri=rowidx(g,d); capL[ri][ncap[ri]]=L;capN[ri][ncap[ri]]=N;capR[ri][ncap[ri]]=c;ncap[ri]++;} fclose(f);
  u64 b=m+1,L5=(b+4)/5,E=(m+9)/10;
  u64 cnt[7]={0},c1[7]={0},c2env[7]={0},c2row[7]={0},c2not1env[7]={0},c2not1row[7]={0},other=0,nonunit=0;
  /* divisor-based prefilter per possible Z: Z takes at most 7 values; build target lists lazily */
  int rowonly=getenv("ROWONLY")!=0;
  u64 ends_done=0; u64 maxend[7]={0}; u64 nlong[7]={0};
  for(u64 x=1;x<m;x++){
    u64 gx=gcdu(m,x); if(gx==1) continue; nonunit++;
    u64 s=(u64)((u128)x*x%m); u64 gg=gcdu(m,s); u64 dd=gcdu(m,(u64)((u128)s*x%m));
    int ri=rowidx(gg,dd); if(ri<0){other++; continue;}
    cnt[ri]++;
    u64 Z=m/dd; u64 u=(u64)(((u128)x*x/gg)%Z);
    int Q; u64 tt; int b1=branch1(m,x,gg,&Q,&tt); if(b1) c1[ri]++;
    /* cheap prefilter for (ii): need gcd(Z, l u + n) >= Z/340 for some pair */
    int l,n; u64 r; int b2=prefilter(Z,u)?branch2_env(Z,u,&l,&n,&r):0;
    int b2r=b2?branch2_row(ri,Z,u):0;
    if(b2) c2env[ri]++; if(b2r) c2row[ri]++;
    if(b2&&!b1) c2not1env[ri]++; if(b2r&&!b1) c2not1row[ri]++;
    int want=(rowonly?b2r:b2)&&!b1&&ends_done<maxends;
    if(want){ ends_done++;
      u64 J=Jend(m,x,L5),K=Kend(m,x,L5); u64 mx=J>K?J:K; if(mx>maxend[ri]) maxend[ri]=mx;
      if(J>=E||K>=E){ nlong[ri]++; printf("LONG-IN-BRANCH-ii-NOT-i m=%llu x=%llu g=%llu d=%llu l=%d n=%d r=%llu J=%llu K=%llu E=%llu\n",(unsigned long long)m,(unsigned long long)x,(unsigned long long)gg,(unsigned long long)dd,l,n,(unsigned long long)r,(unsigned long long)J,(unsigned long long)K,(unsigned long long)E); fflush(stdout);} }
  }
  printf("m=%llu E=%llu nonunit=%llu other(g,d)=%llu ends_computed=%llu\n",(unsigned long long)m,(unsigned long long)E,(unsigned long long)nonunit,(unsigned long long)other,(unsigned long long)ends_done);
  for(int i=0;i<7;i++) if(cnt[i]) printf("  (g,d)=(%d,%d): digits %llu | (i) %llu | (ii)env %llu (ii)row %llu | (ii)env&!(i) %llu (ii)row&!(i) %llu | max end among (ii)env&!(i) %llu (=%.5f m), long %llu\n",rows[i][0],rows[i][1],(unsigned long long)cnt[i],(unsigned long long)c1[i],(unsigned long long)c2env[i],(unsigned long long)c2row[i],(unsigned long long)c2not1env[i],(unsigned long long)c2not1row[i],(unsigned long long)maxend[i],(double)maxend[i]/m,(unsigned long long)nlong[i]);
  return 0;
}
/* classify given digits (for data controls): prints g d branch1(Q,|tau|/g) branch2env(l,n,r) branch2row */
int classify_main(int argc,char**argv,const char*capsfile){
  FILE*f=fopen(capsfile,"r"); int g,d,L,N,c; while(fscanf(f,"%d %d %d %d %d",&g,&d,&L,&N,&c)==5){int ri=rowidx(g,d); capL[ri][ncap[ri]]=L;capN[ri][ncap[ri]]=N;capR[ri][ncap[ri]]=c;ncap[ri]++;} fclose(f);
  /* stdin: lines "m x" */
  unsigned long long mm,xx;
  while(scanf("%llu %llu",&mm,&xx)==2){ u64 m=mm,x=xx; u64 s=(u64)((u128)x*x%m); u64 gg=gcdu(m,s); u64 dd=gcdu(m,(u64)((u128)s*x%m));
    if(gg==1){ printf("%llu %llu unit\n",mm,xx); continue; }
    int Q=0; u64 tt=0; int b1=branch1(m,x,gg,&Q,&tt);
    u64 Z=m/dd; u64 u=(u64)(((u128)x*x/gg)%Z); int l=0,n=0; u64 r=0; int b2=branch2_env(Z,u,&l,&n,&r);
    int ri=rowidx(gg,dd); int b2r=(ri>=0&&b2)?branch2_row(ri,Z,u):-1;
    printf("%llu %llu g=%llu d=%llu i=%d Q=%d t=%llu iienv=%d l=%d n=%d r=%llu iirow=%d\n",mm,xx,(unsigned long long)gg,(unsigned long long)dd,b1,Q,(unsigned long long)tt,b2,l,n,(unsigned long long)r,b2r); }
  return 0;
}

static void setup(u64 m){ seen_n=m+2; seen=calloc(seen_n,1); touched=malloc(sizeof(uint32_t)*(2*((m+5)/5)+16)); ntouched=0; }

int main(int argc,char**argv){
  if(argc<3){fprintf(stderr,"usage\n");return 1;}
  if(!strcmp(argv[1],"classify")) return classify_main(argc,argv,argv[2]);
  u64 m=strtoull(argv[2],0,10); u64 b=m+1; u64 L=(b+4)/5; u64 E=(m+9)/10;
  setup(m);
  if(!strcmp(argv[1],"ends")){
    for(int i=3;i<argc;i++){ u64 x=strtoull(argv[i],0,10);
      u64 J=Jend(m,x,L),K=Kend(m,x,L);
      printf("m=%llu x=%llu J=%llu K=%llu E=%llu long=%d\n",(unsigned long long)m,(unsigned long long)x,(unsigned long long)J,(unsigned long long)K,(unsigned long long)E,(J>=E||K>=E)); }
    return 0;
  }
  if(!strcmp(argv[1],"all")){
    for(u64 x=1;x<m;x++){ u64 J=Jend(m,x,L),K=Kend(m,x,L);
      if(J>=E) printf("E %llu %llu J %llu\n",(unsigned long long)b,(unsigned long long)x,(unsigned long long)J);
      if(K>=E) printf("E %llu %llu K %llu\n",(unsigned long long)b,(unsigned long long)x,(unsigned long long)K); }
    return 0;
  }
  if(!strcmp(argv[1],"count")) return count_main(m,argv[3],argc>4?strtoull(argv[4],0,10):20000);
  return 1;
}
