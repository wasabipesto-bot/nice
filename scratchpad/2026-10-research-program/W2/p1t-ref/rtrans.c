/* Referee's check of Lemma 3'(a),(b), Lemma 5 / Theorem B (translations) and Proposition D of W2/P1-CONJECTURE-T.md,
   on EVERY node at depth i, nodes found by direct enumeration of all r < b^i (no tree, no linear digit formula).
   usage: rtrans b Q i      (b = 2Q, Q = q or q^2, q >= 5 prime)
   Pi2(R) = parity of digit i of R^2, Pi3 likewise for R^3 (b even).                                           */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64;
static int b, Q, I; static u64 pw[32];
static unsigned char *isnode;
static void letters(u64 R, int *ds, int *dc){ /* low I digits of R^2, R^3 */
  u64 M=pw[I]; u64 r=R%M; u64 s=(r*r)%M, c=(s*r)%M;
  for(int j=0;j<I;j++){ ds[j]=(int)(s%b); dc[j]=(int)(c%b); s/=b; c/=b; }
}
static int isnd(u64 r){ int ds[16],dc[16]; letters(r,ds,dc);
  int a[32]; for(int j=0;j<I;j++){a[2*j]=ds[j];a[2*j+1]=dc[j];}
  for(int x=0;x<2*I;x++) for(int y=x+1;y<2*I;y++) if(a[x]==a[y]) return 0; return 1; }
static int pi2(u64 R){ u64 M=pw[I+1]; u64 r=R%M; return (int)((((r*r)%M)/pw[I])&1); }
static int pi3(u64 R){ u64 M=pw[I+1]; u64 r=R%M; u64 s=(r*r)%M; return (int)((((s*r)%M)/pw[I])&1); }
static int mclass(u64 r){ u64 mask=(1ULL<<I)-1, rr=r&mask; if(rr==0) return I; int m=0; while(!((rr>>m)&1)) m++; return m; }
typedef struct { u64 w; int inR, p2, p3; } rec;
static int cmp(const void*a,const void*b2){ u64 x=((const rec*)a)->w, y=((const rec*)b2)->w; return x<y?-1:x>y; }
int main(int argc,char**argv){
  b=atoi(argv[1]); Q=atoi(argv[2]); I=atoi(argv[3]);
  pw[0]=1; for(int j=1;j<=2*I+2;j++) pw[j]=pw[j-1]*b;
  u64 N=pw[I]; isnode=calloc(N,1);
  u64 nn=0; for(u64 r=0;r<N;r++){ isnode[r]=(unsigned char)isnd(r); nn+=isnode[r]; }
  printf("b=%d Q=%d i=%d nodes=%llu\n",b,Q,I,(unsigned long long)nn);
  /* (A),(B): representative independence of Pi for even nodes; tau-reduction; L = 2|S u K u C| */
  u64 badA=0, badB=0, badL=0, even=0, unitbad=0;
  for(u64 r=0;r<N;r++){ if(!isnode[r]) continue;
    int ds[16],dc[16]; letters(r,ds,dc);
    int U[256]; memset(U,0,sizeof U); for(int j=0;j<I;j++){U[ds[j]]=1;U[dc[j]]=1;}
    u64 M=pw[I+1]; int d2[1024],d3[1024]; long ch=0;
    for(int t=0;t<b;t++){ u64 x=r+(u64)t*pw[I]; u64 s=(x*x)%M, c=(s*x)%M; d2[t]=(int)(s/pw[I]); d3[t]=(int)(c/pw[I]);
      if(d2[t]!=d3[t] && !U[d2[t]] && !U[d3[t]]) ch++; }
    long L=b-ch;
    if(r&1){ if(L<2*I) unitbad++; continue; }
    even++;
    if(pi2(r)!=pi2(r+pw[I]) || pi2(r)!=pi2(r+7*pw[I]) || pi3(r)!=pi3(r+pw[I]) || pi3(r)!=pi3(r+7*pw[I])) badA++;
    int P2=pi2(r), P3=pi3(r); int seen2[1024]={0}, seen3[1024]={0};
    for(int t=0;t<Q;t++){ if(d2[t]!=d2[t+Q]||d3[t]!=d3[t+Q]) badB++;
      if((d2[t]&1)!=P2 || (d3[t]&1)!=P3) badB++; if(seen2[d2[t]]++ || seen3[d3[t]]++) badB++; }
    int sk=0; for(int t=0;t<Q;t++) if(U[d2[t]]||U[d3[t]]||d2[t]==d3[t]) sk++;
    if(L!=2*sk) badL++;
  }
  printf(" even=%llu unitL<2i:%llu  repr-indep fails:%llu  tau-reduction fails:%llu  L!=2|SuKuC|:%llu\n",
    (unsigned long long)even,(unsigned long long)unitbad,(unsigned long long)badA,(unsigned long long)badB,(unsigned long long)badL);
  /* (C) translations, even I */
  if(I%2==0){
    for(int pass=0;pass<2;pass++){
      if(pass==1 && I!=4) break;
      u64 h; if(pass==0){ h=1ULL<<(I/2); for(int j=0;j<I;j++) h*=Q; } else { h=4; for(int j=0;j<4;j++) h*=Q; }
      h%=N;
      u64 cnt=0, notnode=0, difflet=0, noflip=0, otherflip=0, Lbad=0; long long sumdef=0, sumL=0;
      for(u64 r=0;r<N;r++){ if(!isnode[r]||(r&1)) continue;
        int m=mclass(r);
        if(pass==0 && m<I/2) continue; if(pass==1 && m!=1) continue;
        cnt++;
        u64 th=(r+h)%N;
        if(!isnode[th]){notnode++;continue;}
        int a1[16],c1[16],a2[16],c2[16]; letters(r,a1,c1); letters(th,a2,c2);
        if(memcmp(a1,a2,sizeof(int)*I)||memcmp(c1,c2,sizeof(int)*I)) difflet++;
        int f2=pi2(r),f3=pi3(r),g2=pi2(th),g3=pi3(th);
        if(pass==0){ if(f2==g2) noflip++; if(f3!=g3) otherflip++; }
        else { if(f3==g3) noflip++; if(f2!=g2) otherflip++; }
        if(mclass(th)!=m && !(pass==0 && mclass(th)>=I/2)) notnode+=1000000;
        int Pp = pass==0? f2 : f3; int f=0; for(int j=0;j<I;j++){ if((a1[j]&1)==Pp) f++; if((c1[j]&1)==Pp) f++; }
        sumdef += 2*f-2*I;
        /* L by direct children */
        int U[256]; memset(U,0,sizeof U); for(int j=0;j<I;j++){U[a1[j]]=1;U[c1[j]]=1;}
        u64 M=pw[I+1]; long ch=0;
        for(int t=0;t<b;t++){ u64 x=r+(u64)t*pw[I]; u64 s=(x*x)%M, c=(s*x)%M; int e2=(int)(s/pw[I]), e3=(int)(c/pw[I]);
          if(e2!=e3 && !U[e2] && !U[e3]) ch++; }
        long L=b-ch; if(L<2*f) Lbad++; sumL+=L;
      }
      printf(" %s h=%llu: members=%llu image-not-node/out-of-set=%llu letters-differ=%llu target-parity-not-flipped=%llu other-parity-flipped=%llu"
             " sum(2f-2i)=%lld L<2f:%llu sumL-2i*n=%lld\n", pass==0?"Y_i":"Z_4",(unsigned long long)h,(unsigned long long)cnt,
             (unsigned long long)notnode,(unsigned long long)difflet,(unsigned long long)noflip,(unsigned long long)otherflip,sumdef,
             (unsigned long long)Lbad,sumL-(long long)2*I*(long long)cnt);
    }
  }
  /* (D) Proposition D on R_i: i odd >=3: m >= (i-1)/2; i even >=6: m = i/2-1 */
  if((I%2==1 && I>=3) || (I%2==0 && I>=6)){
    rec *A=malloc(sizeof(rec)*nn); u64 k=0;
    for(u64 r=0;r<N;r++){ if(!isnode[r]) continue;
      int ds[16],dc[16]; letters(r,ds,dc); u64 w=0; for(int j=0;j<I;j++){ w=w*b+ds[j]; w=w*b+dc[j]; }
      int inR=0; if(!(r&1)){ int m=mclass(r); inR = (I%2==1)? (2*m>=I-1) : (m==I/2-1); }
      A[k].w=w; A[k].inR=inR; A[k].p2=pi2(r); A[k].p3=pi3(r); k++; }
    qsort(A,k,sizeof(rec),cmp);
    u64 groupsR=0, multi=0, mixed=0, parbad=0, nR=0;
    for(u64 x=0;x<k;){ u64 y=x; while(y<k && A[y].w==A[x].w) y++;
      int anyR=0, allR=1; for(u64 z=x;z<y;z++){ if(A[z].inR) anyR=1; else allR=0; }
      if(anyR){ groupsR++; nR+=y-x; if(y-x>1) multi++; if(!allR) mixed++;
        for(u64 z=x;z<y;z++) if(A[z].p2!=A[x].p2||A[z].p3!=A[x].p3) { parbad++; break; } }
      x=y; }
    printf(" PropD: R_i nodes=%llu letter-groups=%llu groups-with->1-node=%llu groups-mixing-R_i-and-other=%llu groups-with-parity-change=%llu\n",
      (unsigned long long)nR,(unsigned long long)groupsR,(unsigned long long)multi,(unsigned long long)mixed,(unsigned long long)parbad);
    free(A);
  }
  return 0;
}
