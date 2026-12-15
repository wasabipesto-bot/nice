/* referee C (XII-13): own exact ends J(x), K(x) in base b = m + 1 from the definitions of [C12].
   Digits: real digit j>=1 after the point of r/D (D = m^2 or m^3) is floor(b*V/D), V = r*b^(j-1) mod D,
   b^k = (1+m)^k = 1 + k m + C(k,2) m^2 (mod m^3), valid for every integer k.
   b-adic digit j>=0 of -r/D (0<r<D) is the real digit at position -j, i.e. V = r*b^(-j-1) mod D.
   b-adic x^2/m^2 = 1 + (-(m^2-x^2)/m^2): digits of the latter plus 1 with carry.
   Modes:
     all  M cap            : every digit 1..m-1, print "x J K" (cap: stop counting at cap; prints min(end,cap))
     scan M TAU            : classify every digit; probe every digit of every class (q;t) with |t|<=TAU (all q),
                             S digits ((1;t), 3|x, |t|<=6) to L-1, the others to E; plus every R-th other digit.
*/
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 i128; typedef unsigned __int128 u128; typedef long long ll;
static ll m, b, M;
static i128 m2, m3;
static i128 md(i128 a, i128 n){ a %= n; if (a < 0) a += n; return a; }
/* (1+m)^k mod m^3 as i128 */
static i128 powb3(ll k){ i128 K = k; i128 c2 = K*(K-1)/2; i128 r = 1 + md(K, m*(i128)m)*m + md(c2, m)*(i128)m*m; return md(r, m3); }
static i128 powb2(ll k){ i128 r = 1 + md((i128)k, m)*m; return md(r, m2); }
/* product mod m^3 of A, B < m^3 using base-m limbs */
static i128 mulm3(i128 A, i128 Bv){
  ll a0 = (ll)(A % m), a1 = (ll)((A / m) % m), a2 = (ll)(A / m / m);
  ll b0 = (ll)(Bv % m), b1 = (ll)((Bv / m) % m), b2 = (ll)(Bv / m / m);
  i128 c0 = (i128)a0*b0, c1 = (i128)a0*b1 + (i128)a1*b0, c2 = (i128)a0*b2 + (i128)a1*b1 + (i128)a2*b0;
  i128 r = md(c2, m)*(i128)m*m + md(c1, m*(i128)m)*m + c0; /* c1*m mod m^3 = (c1 mod m^2)*m */
  return md(r, m3);
}
static i128 mulm2(i128 A, i128 Bv){ /* A,B < m^2 */
  ll a0 = (ll)(A % m), a1 = (ll)(A / m), b0 = (ll)(Bv % m), b1 = (ll)(Bv / m);
  i128 r = (i128)a0*b0 + md((i128)a0*b1 + (i128)a1*b0, m)*m; return md(r, m2);
}
static ll x3r, x2r; static i128 X3, X2, R2; /* X3 = x^3 mod m^3 (= x^3), R2 = m^2 - x^2 */
static ll cube_real(ll j){ i128 V = mulm3(X3, powb3(j-1)); return (ll)((V*b)/m3); }      /* digit j after point of (x/m)^3, j any integer */
static ll sq_real(ll j){ i128 V = mulm2(X2, powb2(j-1)); return (ll)((V*b)/m2); }
static ll cube_badic(ll j){ return cube_real(-j); }   /* digit j>=0 of b-adic -x^3/m^3 */
static ll negsq_badic(ll j){ i128 V = mulm2(R2, powb2(-j-1)); return (ll)((V*b)/m2); }
static int sq_carry_len; /* number of low digits of -R2/m^2 equal to b-1 (carry chain) */
static ll sq_badic(ll p){
  ll d = negsq_badic(p);
  if (p < sq_carry_len) return 0;            /* b-1 + carry -> 0 */
  if (p == sq_carry_len) return d + 1;
  return d;
}
/* hash set */
static ll *hs; static ll hcap = 0, hcnt = 0; static ll *used; static ll nused;
static void hclear(void){ for (ll i = 0; i < nused; i++) hs[used[i]] = -1; nused = 0; hcnt = 0; }
static int hins(ll v); /* returns 1 if already present */
static void hgrow(void){
  ll oc = hcap; ll *oh = hs; ll on = nused; ll *ou = used;
  hcap = oc ? oc*2 : (1<<16); hs = malloc(hcap*sizeof(ll)); used = malloc(hcap*sizeof(ll));
  for (ll i = 0; i < hcap; i++) hs[i] = -1; nused = 0; hcnt = 0;
  for (ll i = 0; i < on; i++) hins(oh[ou[i]]);
  free(oh); free(ou);
}
static int hins(ll v){
  if (2*(hcnt+1) > hcap) hgrow();
  ll h = (ll)(((uint64_t)v * 0x9E3779B97F4A7C15ULL) >> 20) & (hcap-1);
  while (hs[h] != -1){ if (hs[h] == v) return 1; h = (h+1) & (hcap-1); }
  hs[h] = v; used[nused++] = h; hcnt++; return 0;
}
static void setx(ll x){
  X3 = (i128)x*x*x; X2 = (i128)x*x; R2 = m2 - X2;
  sq_carry_len = 0; while (negsq_badic(sq_carry_len) == b-1) sq_carry_len++;
}
/* J: largest v<=cap such that low v digits of both are 2v distinct */
static ll endJ(ll cap){
  hclear();
  for (ll v = 1; v <= cap; v++){
    if (hins(sq_badic(v-1))) return v-1;
    if (hins(cube_badic(v-1))) return v-1;
  }
  return cap;
}
static ll endK(ll cap){
  hclear();
  ll z2 = 0; while (sq_real(z2+1) == 0) z2++;
  ll z3 = 0; while (cube_real(z3+1) == 0) z3++;
  /* u = 7: sq z2+1..4, cube z3+1..3 */
  int bad = 0;
  for (ll j = z2+1; j <= 4; j++) if (hins(sq_real(j))) bad = 1;
  for (ll j = z3+1; j <= 3; j++) if (hins(cube_real(j))) bad = 1;
  if (bad) return 7;
  for (ll u = 8; u <= cap; u++){
    if (u-3 >= z2+1 && hins(sq_real(u-3))) return (u-1 < 7) ? 7 : u-1;
    if (u-4 >= z3+1 && hins(cube_real(u-4))) return (u-1 < 7) ? 7 : u-1;
  }
  return cap;
}
static ll gcdl(ll a, ll c){ if (a < 0) a = -a; if (c < 0) c = -c; while (c){ ll t = a % c; a = c; c = t; } return a; }
int main(int argc, char **argv){
  M = atoll(argv[2]); m = 3*M; b = m + 1; m2 = (i128)m*m; m3 = m2*m;
  ll L = (b + 4)/5, E = (7*m + 99)/100, U = (13*m + 99)/100;
  hgrow();
  if (!strcmp(argv[1], "all")){
    ll cap = atoll(argv[3]); if (cap > L-1) cap = L-1;
    for (ll x = 1; x < m; x++){ setx(x); ll J = endJ(cap), K = endK(cap); printf("%lld %lld %lld\n", x, J, K); }
    return 0;
  }
  if (!strcmp(argv[1], "one")){ /* one M x */
    ll x = atoll(argv[3]); setx(x); printf("%lld J %lld K %lld E %lld U %lld L %lld\n", x, endJ(L-1), endK(L-1), E, U, L); return 0; }
  /* scan */
  ll TAU = atoll(argv[3]); ll R = atoll(argv[4]); ll seed = 12345;
  ll nprobe = 0, nS = 0, nrand = 0, bad = 0; ll maxNon = 0, maxNonX = 0; double maxS = 0, maxK3 = 0;
  for (ll x = 1; x < m; x++){
    if (x % M == 0) continue;
    int inS = 0, inK3 = 0, sel = 0; int cq = 0; ll ct = 0;
    if (x % 3 == 0){
      ll xp = x/3; ll y = (ll)((3*(i128)xp*xp % M) * xp % M);
      for (int q = 1; q <= 5 && !cq; q++){
        ll v = q*y; ll t = v % M; if (t > M/2) t -= M; ll a = (v - t)/M;
        if (gcdl(a, q) == 1 && (t < 0 ? -t : t) <= TAU){ cq = q; ct = t; }
      }
      if (cq == 1 && ct >= -6 && ct <= 6){ inS = 1; if (ct == 1 || ct == -1) inK3 = 1; }
    } else {
      ll X0 = (ll)((i128)x*x % m * x % m);
      for (int q = 1; q <= 5 && !cq; q++){
        if (q == 3) continue;
        ll v = q*X0; ll t = v % m; if (t > m/2) t -= m; ll a = (v - t)/m;
        if (gcdl(a, q) == 1 && (t < 0 ? -t : t) <= TAU){ cq = q; ct = t; }
      }
    }
    if (cq) sel = 1;
    else { seed = seed*6364136223846793005LL + 1442695040888963407LL; if (R > 0 && ((uint64_t)seed >> 33) % R == 0){ sel = 2; nrand++; } }
    if (!sel) continue;
    setx(x);
    if (inS){
      ll J = endJ(L-1), K = endK(L-1); nS++;
      ll mx = J > K ? J : K; double f = (double)mx/m;
      if (inK3){ if (f > maxK3) maxK3 = f; if (mx > U-1) printf("K3>U-1 x=%lld J=%lld K=%lld\n", x, J, K); }
      else { if (f > maxS) maxS = f; if (mx > U-1){ bad++; printf("BAD S x=%lld J=%lld K=%lld U=%lld\n", x, J, K, U); } }
      if (mx > L-E){ bad++; printf("BAD S1 x=%lld J=%lld K=%lld L-E=%lld\n", x, J, K, L-E); }
    } else {
      ll J = endJ(E), K = endK(E); nprobe++;
      ll mx = J > K ? J : K;
      if (mx > maxNon){ maxNon = mx; maxNonX = x; }
      if (mx >= E){ bad++; printf("BAD x=%lld (q%d;%lld) J=%lld K=%lld E=%lld\n", x, cq, ct, J, K, E); }
    }
  }
  printf("M %lld E %lld probed %lld S %lld rand %lld maxnonS %lld (%.6f m, x=%lld) maxS %.5f maxK3 %.5f bad %lld\n",
         M, E, nprobe, nS, nrand, maxNon, (double)maxNon/m, maxNonX, maxS, maxK3, bad);
  return 0;
}
