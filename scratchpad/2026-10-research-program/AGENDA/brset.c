/* brset.c: the proved digit set of a block-reset root from its lane constants (LINE-A-STEP1.md, section 5).
   Input: the parameter file written by "br.py export" (p, m, s, E, L, b; three cube thirds; two square halves).
   For every used position it evaluates the digit formula of C6A Lemma 3.2 (canonical base-p digits X0, X1, X2):
     cube:   X1 = (W1 + r X0) mod p, X2 = (w0 + lam i + r W1 + C(r,2) X0 + floor((W1 + r X0)/p)) mod p,
             digit = X2 + [X1 + X2 >= p] + [X1 + X2 = p - 1 and X0 + X1 >= p]
     square: X1 = (y0 + i step + r X0) mod p, digit = X1 + [X0 + X1 >= p]   (half 1: X1 = 0 not used)
   and reports: used positions and distinct digits per family, G = |union|, the structural exterior
   |S0 + S1 + T0 + T2|, the exterior of conjecture 3 (all of n^2, and n^3 outside positions [L, 2L)), and for the
   middle third [L, 2L) of the cube: used positions, distinct digits, and how many used middle positions carry a
   digit of the exterior set.
   Usage: brset params.txt [g [R]]    g = 0: no search; R = 0: all g x g shifts; R > 0: shifts ix, iy in [-R, R],
                                      shift = p ix / g. The search rotates bitmaps (T0 by x, T2 by y, T1 by -x-y):
                                      a search aid, exact only up to carries and the wrap; re-run br.py at the
                                      shifted phases for exact numbers.
          brset params.txt lean       four bitmaps only (no per-family counts, no search).
   One process. Memory: 8 bitmaps of b bits (11 with a search, 4 in lean mode). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64;
static u64 p, m, s, E, L, b, NW;
static inline void setb(u64 *B, u64 x){ B[x>>6] |= 1ULL<<(x&63); }
static inline int getb(const u64 *B, u64 x){ return (B[x>>6]>>(x&63))&1; }
static u64 popc(const u64 *B){ u64 c=0; for(u64 i=0;i<NW;i++) c+=__builtin_popcountll(B[i]); return c; }
static void rot(u64 *dst, const u64 *src, u64 sh){
  u64 w = (sh>>6) % NW, r = sh & 63;
  memset(dst,0,NW*8);
  for(u64 i=0;i<NW;i++){
    u64 j=i+w; if(j>=NW) j-=NW;
    if(r==0){ dst[j]|=src[i]; continue; }
    u64 j2=j+1; if(j2>=NW) j2-=NW;
    dst[j] |= src[i]<<r; dst[j2] |= src[i]>>(64-r);
  }
}
static u64 cX0[3], cW1[3], cw0[3], clam[3]; static char *cexcl[3];
/* mode 0: set the digits of third a into FAM and, at exterior positions, into EXT; count used and exterior positions.
   mode 1: middle positions only: set into MID, count those whose digit lies in EXT. */
static void cube_pass(int a, int mode, u64 *FAM, u64 *EXT, u64 *MID, u64 *used, u64 *extpos, u64 *midpos, u64 *midin){
  u64 X0=cX0[a], W1=cW1[a], w0=cw0[a], lam=clam[a];
  for(u64 r=0;r<m;r++){
    if(cexcl[a][r]) continue;
    u64 t1 = W1 + r*X0; u64 X1 = t1 % p, cy = t1 / p;
    u64 c2 = (r*(r-1)/2) % p;
    u64 X2 = (w0 + (r*W1)%p + (c2*X0)%p + cy) % p;
    int extra = (X0 + X1 >= p);
    u64 y = 3*E - (u64)a*s*m - 1 - r;
    for(u64 i=0;i<s;i++){
      u64 d = X2 + (X1 + X2 >= p) + ((X1 + X2 == p-1) && extra);
      int ext = (y < L || y >= 2*L);
      if(mode==0){ setb(FAM,d); if(ext){ setb(EXT,d); (*extpos)++; } }
      else if(!ext){ setb(MID,d); (*midpos)++; if(getb(EXT,d)) (*midin)++; }
      X2 += lam; if(X2 >= p) X2 -= p;
      y -= m;
    }
    if(mode==0) *used += s;
  }
}
int main(int argc, char **argv){
  if(argc<2){ fprintf(stderr,"usage: brset params [grid [R] | lean]\n"); return 2; }
  FILE *f=fopen(argv[1],"r"); if(!f){ perror("params"); return 2; }
  int lean = (argc>2 && !strcmp(argv[2],"lean"));
  int grid = (argc>2 && !lean) ? atoi(argv[2]) : 0;
  int R = argc>3 ? atoi(argv[3]) : 0;
  char key[32];
  if(fscanf(f," p %lu m %lu s %lu E %lu L %lu b %lu",&p,&m,&s,&E,&L,&b)!=6){ fprintf(stderr,"bad header\n"); return 2; }
  NW = (b+63)/64;
  u64 *T[3], *S[2], *EXT, *ALL, *MID;
  EXT=calloc(NW,8); ALL=calloc(NW,8); MID=calloc(NW,8);
  if(lean){ u64 *SX=calloc(NW,8); T[0]=T[2]=S[0]=S[1]=SX; T[1]=ALL; }
  else { for(int a=0;a<3;a++) T[a]=calloc(NW,8); for(int h=0;h<2;h++) S[h]=calloc(NW,8); }
  if(!T[0]||!T[1]||!T[2]||!S[0]||!S[1]||!EXT||!ALL||!MID){ fprintf(stderr,"memory\n"); return 2; }
  u64 usedT[3]={0,0,0}, usedS[2]={0,0}, extpos=0, midpos=0, midin=0;
  char *excl = malloc(m);
  for(int line=0; line<5; line++){
    if(fscanf(f," %31s",key)!=1){ fprintf(stderr,"short file\n"); return 2; }
    if(!strcmp(key,"cube")){
      int a; int nx;
      if(fscanf(f," %d",&a)!=1) return 2;
      if(fscanf(f," %lu %lu %lu %lu %d",&cX0[a],&cW1[a],&cw0[a],&clam[a],&nx)!=5) return 2;
      cexcl[a]=calloc(m,1); for(int i=0;i<nx;i++){ u64 r; if(fscanf(f," %lu",&r)!=1) return 2; cexcl[a][r]=1; }
    } else if(!strcmp(key,"square")){
      int h; u64 X0,y0,step; int nx;
      if(fscanf(f," %d %lu %lu %lu %d",&h,&X0,&y0,&step,&nx)!=5) return 2;
      memset(excl,0,m); for(int i=0;i<nx;i++){ u64 r; if(fscanf(f," %lu",&r)!=1) return 2; excl[r]=1; }
      u64 yy = y0;
      for(u64 i=0;i<s;i++){
        u64 X1 = yy;
        for(u64 r=0;r<m;r++){
          if(!excl[r] && !(h==1 && X1==0)){
            u64 d = X1 + (X0 + X1 >= p);
            setb(S[h], d); setb(EXT, d); usedS[h]++; extpos++;
          }
          X1 += X0; if(X1 >= p) X1 -= p;
        }
        yy += step; if(yy >= p) yy -= p;
      }
    } else { fprintf(stderr,"unknown key %s\n",key); return 2; }
  }
  fclose(f);
  for(int a=0;a<3;a++) cube_pass(a,0,T[a],EXT,MID,&usedT[a],&extpos,&midpos,&midin);
  for(int a=0;a<3;a++) cube_pass(a,1,T[a],EXT,MID,&usedT[a],&extpos,&midpos,&midin);
  u64 used=usedT[0]+usedT[1]+usedT[2]+usedS[0]+usedS[1];
  u64 usedext=usedT[0]+usedT[2]+usedS[0]+usedS[1];
  printf("b %lu p %lu m %lu s %lu E %lu L %lu\n",b,p,m,s,E,L);
  printf("used T0 %lu T1 %lu T2 %lu S0 %lu S1 %lu total %lu (%.5f b)\n",usedT[0],usedT[1],usedT[2],usedS[0],usedS[1],used,(double)used/b);
  u64 G, sext, gext=popc(EXT);
  if(lean){
    for(u64 i=0;i<NW;i++) ALL[i]|=T[0][i];
    G=popc(ALL); sext=popc(T[0]);
  } else {
    printf("distinct T0 %lu T1 %lu T2 %lu S0 %lu S1 %lu\n",popc(T[0]),popc(T[1]),popc(T[2]),popc(S[0]),popc(S[1]));
    G=0; sext=0;
    for(u64 i=0;i<NW;i++){ u64 e=T[0][i]|T[2][i]|S[0][i]|S[1][i]; sext+=__builtin_popcountll(e); G+=__builtin_popcountll(e|T[1][i]); }
  }
  printf("G %lu G/b %.6f G/used %.6f\n",G,(double)G/b,(double)G/used);
  printf("structural_exterior |S0+S1+T0+T2| %lu /b %.6f  (of %lu used positions: %.6f)\n",sext,(double)sext/b,usedext,(double)sext/usedext);
  printf("exterior_conj3 used_positions %lu distinct %lu /b %.6f /(b-L) %.6f\n",extpos,gext,(double)gext/b,(double)gext/(b-L));
  printf("middle_conj3 used_positions %lu (of L = %lu) distinct %lu ; with a digit of the exterior set %lu (%.6f of used middle positions)\n",
         midpos,L,popc(MID),midin,midpos?(double)midin/midpos:0.0);
  if(grid>0 && !lean){
    u64 *SQ=calloc(NW,8), *R0=calloc(NW,8), *R1=calloc(NW,8), *R2=calloc(NW,8);
    for(u64 i=0;i<NW;i++) SQ[i]=S[0][i]|S[1][i];
    u64 bestG=0,bestE=0,bestEG=0; long bgx=0,bgy=0,bex=0,bey=0;
    int lo = R>0 ? -R : 0, hi = R>0 ? R+1 : grid;
    for(int ix=lo; ix<hi; ix++){
      u64 sx=(u64)((__uint128_t)p*(u64)((ix%grid+grid)%grid)/grid);
      rot(R0,T[0],sx);
      for(int iy=lo; iy<hi; iy++){
        u64 sy=(u64)((__uint128_t)p*(u64)((iy%grid+grid)%grid)/grid);
        u64 sd=(2*p - sx - sy) % p;
        rot(R2,T[2],sy); rot(R1,T[1],sd);
        u64 ce=0, cg=0;
        for(u64 i=0;i<NW;i++){ u64 e=SQ[i]|R0[i]|R2[i]; ce+=__builtin_popcountll(e); cg+=__builtin_popcountll(e|R1[i]); }
        if(cg>bestG){bestG=cg;bgx=ix;bgy=iy;}
        if(ce>bestE || (ce==bestE && cg>bestEG)){bestE=ce;bex=ix;bey=iy;bestEG=cg;}
      }
    }
    printf("search grid %d window %d: best G %lu (%.6f b) at shift a %ld/%d c %ld/%d ; best structural exterior %lu (%.6f b) with G %lu (%.6f b) at a %ld/%d c %ld/%d\n",
           grid,R,bestG,(double)bestG/b,bgx,grid,bgy,grid,bestE,(double)bestE/b,bestEG,(double)bestEG/b,bex,grid,bey,grid);
  }
  return 0;
}
