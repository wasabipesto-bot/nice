/* ref3.c -- referee's own count for W2/P1T-LEVEL3.md (level 3, b = 2q).
   Usage: ref3 MODE b [b ...]     MODE = D (direct 128-bit products for every grandchild)
                                         I (grandchild residues by exact incremental addition mod b^4)
   For each b: enumerates the depth-2 nodes P < b^2, their children r = P + t b^2 (depth-3 nodes),
   and for each depth-3 node its children r + u b^3, u < b (L = b - #children).
   Prints T3, T4, unit/even split, sums, the parity bound Lb (the report's Step 2, re-implemented here),
   and, when b = 2q with q prime, every family check of the report's Steps 1-5.
   For b = 2Q with Q = q^2 it reports Lemma-6 failures (even node, Pi2 = Pi3, u = 2, L < 6) and prints one. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned long long u64;
typedef unsigned __int128 u128;

static int isprime(long n){ if(n<2) return 0; for(long d=2; d*d<=n; d++) if(n%d==0) return 0; return 1; }

static int digits_ok(u64 sq, u64 cu, u64 b, int k, int *let){ /* low k digits of sq and cu, pairwise distinct */
  for(int j=0;j<k;j++){ let[j]=(int)(sq%b); sq/=b; let[k+j]=(int)(cu%b); cu/=b; }
  for(int a=0;a<2*k;a++) for(int c=a+1;c<2*k;c++) if(let[a]==let[c]) return 0;
  return 1;
}

int main(int argc, char **argv){
  if(argc<3){ fprintf(stderr,"usage\n"); return 1; }
  char mode=argv[1][0];
  for(int ai=2; ai<argc; ai++){
    u64 b=strtoull(argv[ai],0,10); u64 Q=b/2; long q=0; int is2q=0, is2q2=0;
    if(b%2==0 && isprime((long)Q) && Q>=5){ is2q=1; q=(long)Q; }
    else { long s=1; while((u64)(s*s)<Q) s++; if((u64)(s*s)==Q && isprime(s) && s>=5){ is2q2=1; q=s; } }
    u64 b2=b*b, b3=b2*b, b4=b3*b;
    int famok = is2q||is2q2; long Qt=(long)Q; long A = (famok? (Qt+1)/2 : 0); long cterm = is2q2? q : 0;
    /* totals */
    long long T2=0,T3=0,T4=0, units=0, R3=0, sLu=0, sLR=0, sLbR=0, Lbviol=0, unitviol=0;
    long long fam=0, step1viol=0, Nviol=0, capviol=0, phiviol=0, phiexact_viol=0, thetaviol=0, l6fail=0;
    long long emptysp=0; long long maxm11=0, capatt=0, maxm00=0;
    long long minr0sum=0; int haveminr0=0; long long negr0=0;
    /* per (r0, w1): n_xy and Phi sums */
    long long (*nxy)[3][4] = calloc(b, sizeof *nxy);
    long long *phir0 = calloc(b, sizeof(long long));
    long long (*phicls)[3] = calloc(b, sizeof *phicls);
    int printed_ex=0;
    int Wl[4], let3[6], let2b[4];
    for(u64 P=0; P<b2; P++){
      u64 Psq=(u64)(((u128)P*P)%b2), Pcu=(u64)(((u128)P*P%b2)*P%b2);
      if(!digits_ok(Psq,Pcu,b,2,Wl)) continue;
      T2++;
      int even = (P%2==0);
      /* parent parities (digit 2 of P^2, P^3; P least residue) */
      u64 Psq3=(u64)(((u128)P*P)%b3), Pcu3=(u64)(((u128)P*P%b3)*P%b3);
      int x=(int)((Psq3/b2)%2), y=(int)((Pcu3/b2)%2);
      u64 r0=P%b; long s=(long)(r0/2);
      int special = even && famok && ((3*s-1)%q==0);
      int w1 = (Wl[1]&1) + (Wl[3]&1);   /* letters: Wl[0]=s0, Wl[1]=s1, Wl[2]=k0, Wl[3]=k1 */
      /* theta check (even parents, 2q): P + 2q^2 mod b^2 same letters, x flipped, y kept */
      if(even && famok){
        u64 Pt=(P+2*Q*Q)%b2;
        u64 a=(u64)(((u128)Pt*Pt)%b2), c=(u64)(((u128)Pt*Pt%b2)*Pt%b2);
        int ok=digits_ok(a,c,b,2,let2b);
        u64 a3=(u64)(((u128)Pt*Pt)%b3), c3=(u64)(((u128)Pt*Pt%b3)*Pt%b3);
        int xt=(int)((a3/b2)%2), yt=(int)((c3/b2)%2);
        if(!ok || memcmp(let2b,Wl,sizeof Wl) || xt==x || yt!=y || Pt%b!=r0) thetaviol++;
        nxy[r0][w1][2*x+y]++;
      }
      /* family */
      int surv[4096]; int par[4096][2]; int Lbv[4096]; int letsv[4096][6];
      long long Nt=0;
      for(u64 t=0;t<b;t++){
        u64 r=P+t*b2;
        u64 sq3=(u64)(((u128)r*r)%b3), cu3=(u64)(((u128)r*r%b3)*r%b3);
        surv[t]=digits_ok(sq3,cu3,b,3,let3);
        if(!surv[t]) continue;
        memcpy(letsv[t],let3,sizeof let3);
        Nt++; T3++;
        u64 sq4=(u64)(((u128)r*r)%b4), cu4=(u64)(((u128)r*r%b4)*r%b4);
        int P2=(int)((sq4/b3)%2), P3=(int)((cu4/b3)%2);
        par[t][0]=P2; par[t][1]=P3;
        /* children */
        int ch=0;
        if(mode=='D'){
          for(u64 u=0;u<b;u++){
            u64 n=r+u*b3;
            u128 nn=(u128)n*n%b4; u128 nc=nn*n%b4;
            int d2=(int)((u64)nn/b3), d3=(int)((u64)nc/b3);
            if(d2==d3) continue;
            int bad=0; for(int j=0;j<6;j++) if(let3[j]==d2||let3[j]==d3){bad=1;break;}
            if(!bad) ch++;
          }
        } else {
          u64 inc2=(u64)(((u128)2*r%b4)*b3%b4), inc3=(u64)(((u128)3*r%b4*r%b4)*b3%b4);
          u64 nn=sq4, nc=cu4;
          for(u64 u=0;u<b;u++){
            int d2=(int)(nn/b3), d3=(int)(nc/b3);
            if(d2!=d3){ int bad=0; for(int j=0;j<6;j++) if(let3[j]==d2||let3[j]==d3){bad=1;break;} if(!bad) ch++; }
            nn+=inc2; if(nn>=b4) nn-=b4; nc+=inc3; if(nc>=b4) nc-=b4;
          }
        }
        T4+=ch; int L=(int)b-ch;
        if(!even){ units++; sLu+=L-6; if(L<6) unitviol++; Lbv[t]=0; continue; }
        R3++; sLR+=L-6;
        int o=0; for(int j=0;j<6;j++) o+=let3[j]&1; int e=6-o;
        int Lb;
        if(P2!=P3) Lb=2*(e>o?e:o);
        else { int uu=(P2==0? e:o);
          if(uu==2) Lb=6; else if(uu>=3) Lb=2*uu;
          else if(!special) Lb=2; else if(uu==1) Lb=4; else Lb=0; }
        if(famok){ Lbv[t]=Lb; sLbR+=Lb-6; if(Lb>L) Lbviol++; }
        /* Lemma 6 test (any b): even node, Pi2=Pi3, u=2, L<6 */
        { int uu=(P2==0? e:o); if(P2==P3 && uu==2 && L<6){ l6fail++;
            if(!printed_ex && is2q2){ printed_ex=1;
              printf("  L6-example b=%llu r=%llu letters(s0 s1 s2 k0 k1 k2)=%d %d %d %d %d %d Pi=(%d,%d) L=%d s=%llu\n",
                b,r,let3[0],let3[1],let3[2],let3[3],let3[4],let3[5],P2,P3,L,(u64)(r%b)/2); } } }
      }
      if(!(even && famok)) continue;
      fam++;
      /* Step 1: t and t+q */
      int N=0,m11=0,m00=0; long long Phi=0;
      for(long t=0;t<Qt;t++){
        if(surv[t]!=surv[t+Qt]) { step1viol++; continue; }
        if(!surv[t]) continue;
        if(memcmp(letsv[t],letsv[t+Qt],sizeof letsv[t]) || par[t][0]!=par[t+Qt][0] || par[t][1]!=par[t+Qt][1]
           || Lbv[t]!=Lbv[t+Qt]) step1viol++;
        N++; if(par[t][0]&&par[t][1]) m11++; if(!par[t][0]&&!par[t][1]) m00++;
        Phi+=Lbv[t]-6;
      }
      if(2*N!=Nt) step1viol++;
      /* E */
      int cx=0, cy=0; for(int j=0;j<4;j++){ if((Wl[j]&1)==x) cx++; if((Wl[j]&1)==y) cy++; }
      int E=cx+cy+((x==y)?(special? (int)cterm : 1):0);
      if(special && x==y && N==0) emptysp++;
      else if(N < Qt-E){ Nviol++; if(getenv("DBG")) printf("  Nviol P=%llu r0=%llu special=%d x=%d y=%d W=%d %d %d %d N=%d E=%d\n",P,r0,special,x,y,Wl[0],Wl[1],Wl[2],Wl[3],N,E); }
      if(m11>A || m00>A) capviol++;
      if(m11>maxm11) maxm11=m11;
      if(m00>maxm00) maxm00=m00;
      if(m11==A) capatt++;
      int o=w1+x+y; long long bnd; long long exact=-1; int has_exact=0;
      if(o==0){ if(!special){ bnd=6LL*(Qt-E)-10LL*A; exact=6LL*N-10LL*m11; } else { bnd=6LL*(Qt-E)-12LL*A; exact=6LL*N-12LL*m11; } has_exact=1; }
      else if(o==1){ if(!special){ bnd=4LL*(Qt-E)-8LL*A; exact=4LL*N-8LL*m11; } else { bnd=4LL*(Qt-E)-6LL*A; exact=4LL*N-6LL*m11; } has_exact=1; }
      else if(o==2){ bnd=2LL*(Qt-E)-2LL*A; if(bnd<0) bnd=0; }
      else if(o==3){ bnd=0; }
      else { bnd=2LL*(Qt-E)-2LL*A; if(bnd<0) bnd=0; }
      if(has_exact && exact!=Phi) phiexact_viol++;
      if(Phi<bnd && N!=0) phiviol++;
      if(o>=2 && Phi<0) phiviol++;
      phir0[r0]+=Phi; phicls[r0][w1]+=Phi;
    }
    if(famok){
      long long nyviol=0, combviol=0;
      for(u64 r0=0;r0<b;r0++){
        if(r0%2) continue;
        for(int w=0;w<3;w++){ long long *n=nxy[r0][w];
          if(n[0]!=n[2] || n[1]!=n[3]) nyviol++;
          long s=(long)(r0/2); int sp=((3*s-1)%q==0);
          long long comb;
          if(!sp){ if(w==0) comb=(Qt-79)*n[0]+(Qt-23)*n[3]; else if(w==1) comb=(Qt-41)*n[0]+(Qt-9)*n[1]; else comb=-1LL<<60; }
          else { if(w==0) comb=(Qt-73-6*cterm)*n[0]+(Qt-19)*n[1]; else comb=-1LL<<60; }
          if(phicls[r0][w]<comb) combviol++;
        }
        if(!haveminr0 || phir0[r0]<minr0sum){ minr0sum=phir0[r0]; haveminr0=1; }
        if(phir0[r0]<0) negr0++;
      }
      printf("b=%llu q=%ld T2=%lld T3=%lld T4=%lld excess6=%lld units=%lld sumLu=%lld R3=%lld sumLR3=%lld sumLbR3=%lld "
             "Lbviol=%lld unitL<6=%lld families=%lld step1viol=%lld Nviol=%lld capviol=%lld maxm11=%lld maxm00=%lld A=%ld m11=A_in=%lld "
             "phiviol=%lld phiexactviol=%lld thetaviol=%lld n0y!=n1y=%lld combviol=%lld negr0=%lld minr0Phi=%lld L6fail=%lld emptyspecial=%lld ok=%d\n",
             b,q,T2,T3,T4,(long long)(b-6)*T3-T4,units,sLu,R3,sLR,sLbR,Lbviol,unitviol,fam,step1viol,Nviol,capviol,maxm11,maxm00,A,capatt,
             phiviol,phiexact_viol,thetaviol,nyviol,combviol,negr0,minr0sum,l6fail,emptysp,(int)(T4<=(long long)(b-6)*T3));
    } else {
      printf("b=%llu T2=%lld T3=%lld T4=%lld excess6=%lld units=%lld sumLu=%lld R3even=%lld sumLeven=%lld L6fail=%lld ok=%d\n",
             b,T2,T3,T4,(long long)(b-6)*T3-T4,units,sLu,R3,sLR,l6fail,(int)(T4<=(long long)(b-6)*T3));
    }
    fflush(stdout);
    free(nxy); free(phir0); free(phicls);
  }
  return 0;
}
