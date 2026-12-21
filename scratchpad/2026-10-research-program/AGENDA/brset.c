/* brset.c: the proved digit set of a block-reset root from its lane constants (LINE-A-STEP1.md, section 5).
   Input: the parameter file written by "br.py export" (p, m, s, E, L, b; three cube thirds; two square halves).
   For every used position it evaluates the digit formula of C6A Lemma 3.2 (canonical base-p digits X0, X1, X2):
     cube:   X1 = (W1 + r X0) mod p, X2 = (w0 + lam i + r W1 + C(r,2) X0 + floor((W1 + r X0)/p)) mod p,
             digit = X2 + [X1 + X2 >= p] + [X1 + X2 = p - 1 and X0 + X1 >= p]
     square: X1 = (y0 + i step + r X0) mod p, digit = X1 + [X0 + X1 >= p]   (half 1: X1 = 0 not used)
   and reports: used positions and distinct digits per family, G = |union|, the structural exterior
   |S0 + S1 + T0 + T2|, and the exterior of conjecture 3 (all of n^2, n^3 outside positions [L, 2L)).
   With a second argument g > 0 it also searches the phases: T0 shifted by x, T2 by y, T1 by -x-y over a g x g grid
   (bitmap rotations: a search aid, exact only up to carries and the wrap; re-run br.py at the shifted phases).
   Usage: brset params.txt [g]        One process, memory 5 bitmaps of b bits. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint64_t u64;
static u64 p, m, s, E, L, b, NW;
static inline void setb(u64 *B, u64 x){ B[x>>6] |= 1ULL<<(x&63); }
static u64 popc(const u64 *B){ u64 c=0; for(u64 i=0;i<NW;i++) c+=__builtin_popcountll(B[i]); return c; }
/* dst = rotation of src by sh bits (towards higher values), modulo b = 64 NW bits */
static void rot(u64 *dst, const u64 *src, u64 sh){
  u64 w = (sh>>6) % NW, r = sh & 63;
  if(r==0){ for(u64 i=0;i<NW;i++){ u64 j=i+w; if(j>=NW) j-=NW; dst[j]=src[i]; } return; }
  for(u64 i=0;i<NW;i++){
    u64 j=i+w; if(j>=NW) j-=NW; u64 j2=j+1; if(j2>=NW) j2-=NW;
    dst[j]  = 0; }
  for(u64 i=0;i<NW;i++){
    u64 j=i+w; if(j>=NW) j-=NW; u64 j2=j+1; if(j2>=NW) j2-=NW;
    dst[j]  |= src[i]<<r; dst[j2] |= src[i]>>(64-r); }
}
int main(int argc, char **argv){
  if(argc<2){ fprintf(stderr,"usage: brset params [grid]\n"); return 2; }
  FILE *f=fopen(argv[1],"r"); if(!f){ perror("params"); return 2; }
  int grid = argc>2 ? atoi(argv[2]) : 0;
  char key[32];
  if(fscanf(f," p %lu m %lu s %lu E %lu L %lu b %lu",&p,&m,&s,&E,&L,&b)!=6){ fprintf(stderr,"bad header\n"); return 2; }
  NW = (b+63)/64;
  u64 *T[3], *S[2], *EXT, *ALL;
  for(int a=0;a<3;a++) T[a]=calloc(NW,8);
  for(int h=0;h<2;h++) S[h]=calloc(NW,8);
  EXT=calloc(NW,8); ALL=calloc(NW,8);
  if(!T[0]||!T[1]||!T[2]||!S[0]||!S[1]||!EXT||!ALL){ fprintf(stderr,"memory\n"); return 2; }
  u64 usedT[3]={0,0,0}, usedS[2]={0,0}, extpos=0;
  char *excl = malloc(m);
  for(int line=0; line<5; line++){
    if(fscanf(f," %31s",key)!=1){ fprintf(stderr,"short file\n"); return 2; }
    if(!strcmp(key,"cube")){
      int a; u64 X0,W1,w0,lam; int nx;
      if(fscanf(f," %d %lu %lu %lu %lu %d",&a,&X0,&W1,&w0,&lam,&nx)!=6) return 2;
      memset(excl,0,m); for(int i=0;i<nx;i++){ u64 r; if(fscanf(f," %lu",&r)!=1) return 2; excl[r]=1; }
      for(u64 r=0;r<m;r++){
        if(excl[r]) continue;
        u64 t1 = W1 + r*X0; u64 X1 = t1 % p, cy = t1 / p;
        u64 c2 = (r*(r-1)/2) % p;
        u64 base = (w0 + (r*W1)%p + (c2*X0)%p + cy) % p;
        int extra = (X0 + X1 >= p);
        u64 X2 = base;
        u64 y = 3*E - (u64)a*s*m - 1 - r;          /* position at block 0; decreases by m per block */
        for(u64 i=0;i<s;i++){
          u64 d = X2 + (X1 + X2 >= p) + ((X1 + X2 == p-1) && extra);
          setb(T[a], d);
          if(y < L || y >= 2*L){ setb(EXT, d); extpos++; }
          X2 += lam; if(X2 >= p) X2 -= p;
          y -= m;
        }
        usedT[a] += s;
      }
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
  u64 cT[3], cS[2];
  for(int a=0;a<3;a++) cT[a]=popc(T[a]);
  for(int h=0;h<2;h++) cS[h]=popc(S[h]);
  for(u64 i=0;i<NW;i++) ALL[i]=T[0][i]|T[1][i]|T[2][i]|S[0][i]|S[1][i];
  u64 G=popc(ALL);
  u64 *SQ=calloc(NW,8), *TMP=calloc(NW,8);
  for(u64 i=0;i<NW;i++) SQ[i]=S[0][i]|S[1][i];
  u64 cSQ=popc(SQ);
  for(u64 i=0;i<NW;i++) TMP[i]=SQ[i]|T[0][i]|T[2][i];
  u64 sext=popc(TMP);
  for(u64 i=0;i<NW;i++) TMP[i]=T[0][i]|T[1][i]|T[2][i];
  u64 cube=popc(TMP);
  u64 gext=popc(EXT);
  printf("b %lu p %lu m %lu s %lu E %lu L %lu\n",b,p,m,s,E,L);
  printf("used T0 %lu T1 %lu T2 %lu S0 %lu S1 %lu total %lu (%.5f b)\n",usedT[0],usedT[1],usedT[2],usedS[0],usedS[1],
         usedT[0]+usedT[1]+usedT[2]+usedS[0]+usedS[1],(double)(usedT[0]+usedT[1]+usedT[2]+usedS[0]+usedS[1])/b);
  printf("distinct T0 %lu T1 %lu T2 %lu S0 %lu S1 %lu squares %lu cube %lu\n",cT[0],cT[1],cT[2],cS[0],cS[1],cSQ,cube);
  printf("G %lu G/b %.6f\n",G,(double)G/b);
  printf("structural_exterior |S0+S1+T0+T2| %lu /b %.6f  (of %lu used positions: %.6f)\n",sext,(double)sext/b,
         usedT[0]+usedT[2]+usedS[0]+usedS[1],(double)sext/(usedT[0]+usedT[2]+usedS[0]+usedS[1]));
  printf("exterior_conj3 used_positions %lu distinct %lu /b %.6f /(b-L) %.6f\n",extpos,gext,(double)gext/b,(double)gext/(b-L));
  if(grid>0){
    u64 *R0=calloc(NW,8), *R1=calloc(NW,8), *R2=calloc(NW,8);
    u64 bestG=0,bgx=0,bgy=0,bestE=0,bex=0,bey=0,bestEG=0;
    for(int ix=0; ix<grid; ix++){
      u64 sx=(u64)((__uint128_t)p*ix/grid);
      rot(R0,T[0],sx);
      for(int iy=0; iy<grid; iy++){
        u64 sy=(u64)((__uint128_t)p*iy/grid);
        u64 sd=(2*p - sx - sy) % p;
        rot(R2,T[2],sy); rot(R1,T[1],sd);
        u64 ce=0, cg=0;
        for(u64 i=0;i<NW;i++){ u64 e=SQ[i]|R0[i]|R2[i]; ce+=__builtin_popcountll(e); cg+=__builtin_popcountll(e|R1[i]); }
        if(cg>bestG){bestG=cg;bgx=ix;bgy=iy;}
        if(ce>bestE || (ce==bestE && cg>bestEG)){bestE=ce;bex=ix;bey=iy;bestEG=cg;}
      }
    }
    printf("search grid %d: best G %lu (%.6f b) at shift a %lu/%d c %lu/%d ; best structural exterior %lu (%.6f b) with G %lu (%.6f b) at a %lu/%d c %lu/%d\n",
           grid,bestG,(double)bestG/b,bgx,grid,bgy,grid,bestE,(double)bestE/b,bestEG,(double)bestEG/b,bex,grid,bey,grid);
  }
  return 0;
}
