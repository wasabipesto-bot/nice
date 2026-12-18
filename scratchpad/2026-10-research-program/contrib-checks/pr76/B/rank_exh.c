/* Referee B, PR 76: exhaustive test of the rank lemma's divisibility.
   For every Z in [2, ZMAX], every set of k = 3 or 4 distinct integers a_1<...<a_k with
   a_1 in [-W, Z) (so letters may be negative or zero) and a_k - a_1 <= W:
     claim:  prod gcd(Z, a_i)  divides  Z * prod_{i<j} (a_j - a_i).
   Also records the maximum of 27*prod G / (Z * D^6) (k=4) and 4*prod G/(Z*D^3) (k=3), D = a_k - a_1,
   which the lemma says is <= 1.  Usage: rank_exh ZMAX W */
#include <stdio.h>
#include <stdlib.h>
typedef unsigned long long u64; typedef __int128 i128; typedef long long i64;
static u64 gcdu(u64 a, u64 b){ while(b){u64 t=a%b;a=b;b=t;} return a; }
static u64 gz(u64 Z, i64 a){ u64 x = a<0 ? (u64)(-a) : (u64)a; return gcdu(Z, x); }
int main(int argc, char**argv){
  u64 ZMAX = strtoull(argv[1],0,10); int W = atoi(argv[2]);
  u64 fails=0, tests3=0, tests4=0; double best3=0, best4=0; u64 bZ3=0,bZ4=0; i64 bA3[3],bA4[4];
  for(u64 Z=2; Z<=ZMAX; Z++){
    for(i64 a=-W; a<(i64)Z; a++){
      u64 g0=gz(Z,a);
      for(int d1=1; d1<=W; d1++) { u64 g1=gz(Z,a+d1);
        for(int d2=d1+1; d2<=W; d2++){ u64 g2=gz(Z,a+d2);
          /* k = 3 */
          { i128 V = (i128)d1*d2*(d2-d1); i128 P=(i128)g0*g1*g2; tests3++;
            if(((i128)Z*V) % P != 0){ fails++; if(fails<20) printf("FAIL3 Z=%llu a=%lld %d %d\n",Z,a,d1,d2);}
            double r = 4.0*(double)P/((double)Z*(double)d2*d2*d2); if(r>best3){best3=r;bZ3=Z;bA3[0]=a;bA3[1]=a+d1;bA3[2]=a+d2;} }
          for(int d3=d2+1; d3<=W; d3++){ u64 g3=gz(Z,a+d3);
            i128 V = (i128)d1*d2*d3*(d2-d1)*(d3-d1)*(d3-d2); i128 P=(i128)g0*g1*g2*g3; tests4++;
            if(((i128)Z*V) % P != 0){ fails++; if(fails<20) printf("FAIL4 Z=%llu a=%lld %d %d %d\n",Z,a,d1,d2,d3);}
            double D=d3; double r = 27.0*(double)P/((double)Z*D*D*D*D*D*D); if(r>best4){best4=r;bZ4=Z;bA4[0]=a;bA4[1]=a+d1;bA4[2]=a+d2;bA4[3]=a+d3;}
          }
        }
      }
    }
  }
  printf("ZMAX=%llu W=%d tests3=%llu tests4=%llu fails=%llu\n",ZMAX,W,tests3,tests4,fails);
  printf("max 4*G1G2G3/(Z D^3) = %.6f at Z=%llu letters %lld %lld %lld\n",best3,bZ3,bA3[0],bA3[1],bA3[2]);
  printf("max 27*G1..G4/(Z D^6) = %.6f at Z=%llu letters %lld %lld %lld %lld\n",best4,bZ4,bA4[0],bA4[1],bA4[2],bA4[3]);
  return 0;
}
