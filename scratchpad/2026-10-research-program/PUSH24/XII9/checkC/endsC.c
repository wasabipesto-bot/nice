/* Referee C: enumerate R(m) and K9(m) digits for m = 9M by brute force over x,
   and find the first digit collision on the low (J) and high (K) side, cut C = ceil(0.0885 m). */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef long long ll; typedef unsigned long long ull;
static ll gcdl(ll a, ll b){ if(a<0)a=-a; if(b<0)b=-b; while(b){ll t=a%b;a=b;b=t;} return a; }
static ull M, m, b, m2; static u128 m3;
static unsigned *stamp; static unsigned curst = 0;
static ll modp(i128 a, i128 n){ i128 r = a % n; if (r < 0) r += n; return (ll)r; }
/* cube digit D(k) = floor(b * N / m^3), N = X C(k,2) m^2 + X k m + X mod m^3 */
static ull Dk(ull X, ll k){
  ll Xm = X % m; ull Xm2 = (ull)(X % m2);
  i128 ck = (i128)k*(k-1)/2;
  ll c1 = modp(ck, m);
  ll t1 = (ll)(((u128)Xm * (ull)c1) % m);
  ll km2 = modp(k, m2);
  ull t2 = (ull)(((u128)Xm2 * (ull)km2) % m2);
  u128 N = ((u128)t1*m2 + (u128)t2*m + (u128)X) % m3;
  return (ull)(((u128)b * N) / m3);
}
/* high square digit j>=1 of (a/m)^2: floor(b*((A + (j-1)A m) mod m^2)/m^2), A = a^2 */
static ull Sh(ull A, ll j){ ull Am2 = A % m2; ull r = (ull)(((u128)(A % m) * (ull)((j-1) % (ll)m)) % m) * m; r = (ull)(((u128)Am2 + r) % m2); return (ull)(((u128)b*r)/m2); }
/* low digits of -R/m^2, R = m^2 - c^2: e_j = floor(b*((R(1-(j+1)m)) mod m^2)/m^2) */
static ull El(ull R, ll j){ ll t = modp((i128)1 - (i128)(j+1)*(ll)m, m2); ull r = (ull)(((u128)R * (ull)t) % m2); return (ull)(((u128)b*r)/m2); }
static int seen(ull v){ if (stamp[v]==curst) return 1; stamp[v]=curst; return 0; }
/* low: return first v with collision among square low digits 0..v-1 of c^2/m^2 and cube D(-1..-v); C+1 if none up to C */
static ll lowend(ull c, ll C){
  curst++; ull X = (ull)((u128)c*c*c); ull R = m2 - c*c;
  /* square digits of c^2/m^2 = 1 + (-R/m^2): add 1 with carry */
  int carry = 1;
  for (ll v = 1; v <= C; v++){
    ull s = El(R, v-1);
    if (carry){ if (s == b-1){ s = 0; } else { s += 1; carry = 0; } }
    if (seen(s)) return v;
    if (seen(Dk(X, -v))) return v;
  }
  return C+1;
}
/* high: first u with collision among square j in [z2+1,u-3], cube j in [z3+1,u-4] (cube digit j = D(j-1)) */
static ll highend(ull a, ll C){
  curst++; ull X = (ull)((u128)a*a*a); ull A = a*a;
  ll z2 = 0; while (Sh(A, z2+1) == 0) z2++;
  ll z3 = 0; while (Dk(X, z3) == 0) z3++;
  for (ll u = 1; u <= C; u++){
    ll js = u-3, jc = u-4;
    if (js >= z2+1 && seen(Sh(A, js))) return u;
    if (jc >= z3+1 && seen(Dk(X, jc-1))) return u;
  }
  return C+1;
}
static int isprime(ull n){ if(n<2)return 0; for(ull i=2;i*i<=n;i++) if(n%i==0) return 0; return 1; }
int main(int argc, char **argv){
  int verbose = argc > 2;
  FILE *f = fopen(argv[1], "r"); ull MM;
  stamp = calloc(17000000ULL, sizeof(unsigned));
  while (fscanf(f, "%llu", &MM) == 1){
    M = MM; m = 9*M; b = m+1; m2 = m*m; m3 = (u128)m2*m;
    if (!isprime(M)) { printf("NOTPRIME %llu\n", M); continue; }
    ll C = (ll)((177*(ull)m + 1999)/2000);
    ll t9[] = {2,-3, 2,3, 4,1, 4,-1, 4,3, 4,-3, 6,3, 6,-3, 8,1, 8,-1};
    int T2[] = {7,11,25,29,43,47,61,65,79,83,97}, T4[] = {5,13,23,31,41,49,59,67,77,85}, T8[] = {1,17,19,35,37,53};
    ll nR = 0, nK = 0, nKlong = 0; double worstL = 0, worstH = 0; ull wl = 0, wh = 0; ll longR = 0;
    ull sumR = 0;
    for (ull x = 1; x < m; x++){
      if (x % M == 0) continue;
      int inR = 0, inK = 0;
      if (x % 3 == 0){
        ull xp = x/3, N3 = 3*M; ull y = (ull)(((u128)xp*xp % N3) * xp % N3);
        for (int i = 0; i < 10; i++){ ll q = t9[2*i], t = t9[2*i+1];
          i128 d = (i128)q*y - t; if (d % (i128)N3 == 0){ ll a = (ll)(d / (i128)N3); if (gcdl(a,q)==1) inR = 1; } }
        for (int s = -1; s <= 1; s += 2){ i128 d = (i128)2*y - s; if (d % (i128)N3 == 0){ ll a = (ll)(d/(i128)N3); if (gcdl(a,2)==1) inK = 1; } }
      } else {
        ull X0 = (ull)(((u128)x*x % m) * x % m);
        for (int s = -1; s <= 1; s += 2){
          for (int i = 0; i < 11; i++){ i128 d = (i128)2*X0 - s*T2[i]; if (d % (i128)m == 0 && gcdl((ll)(d/(i128)m),2)==1) inR = 1; }
          for (int i = 0; i < 10; i++){ i128 d = (i128)4*X0 - s*T4[i]; if (d % (i128)m == 0 && gcdl((ll)(d/(i128)m),4)==1) inR = 1; }
          for (int i = 0; i < 6; i++){ i128 d = (i128)8*X0 - s*T8[i]; if (d % (i128)m == 0 && gcdl((ll)(d/(i128)m),8)==1) inR = 1; }
        }
      }
      if (inK && inR) printf("BOTH %llu %llu\n", M, x);
      if (!inR && !inK) continue;
      ll lo = lowend(x, C), hi = highend(x, C);
      if (inR){ nR++; sumR += x;
        if (lo > C || hi > C) { longR++; printf("LONG_R M=%llu x=%llu lo=%lld hi=%lld\n", M, x, lo, hi); }
        if ((double)lo/m > worstL){ worstL = (double)lo/m; wl = x; }
        if ((double)hi/m > worstH){ worstH = (double)hi/m; wh = x; } }
      if (inK){ nK++; if (lo > C || hi > C) nKlong++; }
      if (verbose) printf("  x=%llu R=%d K=%d lo=%lld hi=%lld\n", x, inR, inK, lo, hi);
    }
    printf("M=%llu C=%lld nR=%lld sumR=%llu longR=%lld worstLow=%.5f(x=%llu) worstHigh=%.5f(x=%llu) nK9=%lld K9long=%lld\n",
           M, C, nR, sumR, longR, worstL, wl, worstH, wh, nK, nKlong);
    fflush(stdout);
  }
  return 0;
}
