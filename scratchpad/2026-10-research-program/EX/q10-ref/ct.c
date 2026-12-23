/* Referee test of (CT_K) of Q-CUBES-TWOSIDED.md at small b (independent code).
   Delta := W^-1 sum_{r,s} w_r w_s (B_{r,s} - D_{r,s}),  same window functions F at the four corners
   (F, conj F, conj F, F at h = 0, r, u, r+u), square weight w(n) = prod_c G^(c)(square window of n+h_c).
   B: direct.  D: E over V mod b^l3 of the translated corners, computed by a digit/carry transfer matrix
   over v (V' = v b^mu + z0, pieces in z0); validated against brute force over V (mode check).
   Usage: ct b L D family seed [sweeps restarts]
     family: 0 ones | 1 digit characters | 2 quadratic phases (cube window) | 3 random unimodular (cube)
             4 random unimodular (cube+square) | 5 random half-set indicators (cube) | 6 two random cube positions
             7 adversary (coordinate ascent on |Delta|, cube+square, unimodular values) | 9 brute-force check of D
   Build: cc -O2 -o ct ct.c -lm                                                                                   */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>
typedef __int128 i128; typedef long long ll; typedef double complex cx;
static unsigned long long rs = 0x9E3779B97F4A7C15ULL;
static double ur(void){ rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return (rs >> 11) * (1.0/9007199254740992.0); }
static ll ipow(ll b, int e){ ll r = 1; while (e-- > 0) r *= b; return r; }

int b, L, D, mu, l3, l2, Wc, Ws; ll bmu, M3, M2, Rr, S0, N0, Jlo, Jhi; i128 Bl3;
cx *phi, *psi;                      /* phi[i*b+d] cube window, psi[i*b+d] square window */
int npairs; ll *pr, *pss; double *pw;   /* pairs */
/* elements */
int Ne; int *epair; unsigned char *Xd, *Yd, *Ed; int *enp; double *epw;   /* Ed: 3 pieces x 3 corners x Wc */
double Wtot;

static void digits(i128 x, int k, unsigned char *out){ for (int j = 0; j < k; j++){ out[j] = (unsigned char)(x % b); x /= b; } }

static void build(void){
  npairs = 0; pr = malloc(sizeof(ll)*4096); pss = malloc(sizeof(ll)*4096); pw = malloc(sizeof(double)*4096); Wtot = 0;
  for (ll r = 1; r < Rr; r++) for (ll s = -(S0-1); s <= S0-1; s++){ if (!s) continue;
    pr[npairs] = r; pss[npairs] = s; pw[npairs] = (1.0 - (double)r/Rr) * (1.0 - (double)llabs(s)/S0); Wtot += pw[npairs]; npairs++; }
  ll cap = (ll)npairs * N0; Xd = malloc(cap*4*Wc); Yd = malloc(cap*4*Ws); Ed = malloc(cap*9*Wc);
  epair = malloc(sizeof(int)*cap); enp = malloc(sizeof(int)*cap); epw = malloc(sizeof(double)*cap*3); Ne = 0;
  for (int p = 0; p < npairs; p++){
    ll r = pr[p], u = pss[p]*bmu; ll h[4] = {0, r, u, r+u};
    ll lo = Jlo, hi = Jhi; for (int c = 0; c < 4; c++){ if (Jlo - h[c] > lo) lo = Jlo - h[c]; if (Jhi - h[c] < hi) hi = Jhi - h[c]; }
    for (ll n = lo; n < hi; n++){
      i128 nn = n, n3 = nn*nn*nn; int e = Ne++;
      epair[e] = p;
      for (int c = 0; c < 4; c++){ i128 m = nn + h[c]; i128 c3 = m*m*m, c2 = m*m;
        digits((c3 / bmu) % M3, Wc, Xd + (ll)e*4*Wc + c*Wc);
        digits((c2 / bmu) % M2, Ws, Yd + (ll)e*4*Ws + c*Ws); }
      /* translate: corner c reads v + floor((z0 + E'_c)/b^mu) mod M3, E'_c = ((n+h_c)^3 - n^3) mod b^l3 */
      i128 q[4]; ll rho[4];
      for (int c = 0; c < 4; c++){ i128 m = nn + h[c]; i128 E = m*m*m - n3; E %= Bl3; if (E < 0) E += Bl3; q[c] = E / bmu; rho[c] = (ll)(E % bmu); }
      /* thresholds in z0: corner c gets +1 when z0 >= bmu - rho_c (rho_c > 0) */
      ll th[5]; int nt = 0; th[nt++] = 0; for (int c = 1; c < 4; c++) if (rho[c] > 0) th[nt++] = bmu - rho[c]; th[nt++] = bmu;
      for (int i = 0; i < nt; i++) for (int j = i+1; j < nt; j++) if (th[j] < th[i]){ ll t = th[i]; th[i] = th[j]; th[j] = t; }
      int k = 0;
      for (int i = 0; i + 1 < nt; i++){ if (th[i+1] == th[i]) continue; ll z0 = th[i];
        for (int c = 1; c < 4; c++){ i128 v = q[c] + ((rho[c] > 0 && z0 >= bmu - rho[c]) ? 1 : 0); v %= M3;
          digits(v, Wc, Ed + (ll)e*9*Wc + (k*3 + c-1)*Wc); }
        epw[(ll)e*3 + k] = (double)(th[i+1] - th[i]) / (double)bmu; k++; }
      enp[e] = k;
    } }
}

static cx dp(const unsigned char *e2, const unsigned char *e3, const unsigned char *e4){
  cx a[8] = {0}, o[8]; a[0] = 1;
  for (int j = 0; j < Wc; j++){ memset(o, 0, sizeof o); const cx *f = phi + j*b;
    for (int s = 0; s < 8; s++){ if (a[s] == 0) continue; int k2 = (s>>2)&1, k3 = (s>>1)&1, k4 = s&1;
      for (int v = 0; v < b; v++){ int t2 = v + e2[j] + k2, t3 = v + e3[j] + k3, t4 = v + e4[j] + k4;
        int d2 = t2 >= b ? t2-b : t2, d3 = t3 >= b ? t3-b : t3, d4 = t4 >= b ? t4-b : t4;
        int ns = ((t2>=b)<<2) | ((t3>=b)<<1) | (t4>=b);
        o[ns] += a[s] * f[v] * conj(f[d2]) * conj(f[d3]) * f[d4]; } }
    for (int s = 0; s < 8; s++) a[s] = o[s] / b; }
  cx t = 0; for (int s = 0; s < 8; s++) t += a[s]; return t;
}

double lastB, lastD, lastPt;  cx lastBc, lastDc;
static cx eval(void){
  cx *sb = calloc(npairs, sizeof(cx)), *sd = calloc(npairs, sizeof(cx));
  for (int e = 0; e < Ne; e++){
    cx w = 1, pb = 1;
    for (int c = 0; c < 4; c++){ const unsigned char *y = Yd + (ll)e*4*Ws + c*Ws, *x = Xd + (ll)e*4*Wc + c*Wc;
      cx gy = 1, fx = 1; for (int i = 0; i < Ws; i++) gy *= psi[i*b + y[i]]; for (int i = 0; i < Wc; i++) fx *= phi[i*b + x[i]];
      if (c == 1 || c == 2){ gy = conj(gy); fx = conj(fx); } w *= gy; pb *= fx; }
    cx pd = 0; for (int k = 0; k < enp[e]; k++){ const unsigned char *E = Ed + (ll)e*9*Wc + k*3*Wc; pd += epw[(ll)e*3+k] * dp(E, E + Wc, E + 2*Wc); }
    sb[epair[e]] += w * pb; sd[epair[e]] += w * pd; }
  cx del = 0, B = 0, Dd = 0; double pt = 0;
  for (int p = 0; p < npairs; p++){ cx bb = sb[p]/N0, dd = sd[p]/N0; del += pw[p]*(bb-dd); B += pw[p]*bb; Dd += pw[p]*dd; if (cabs(bb-dd) > pt) pt = cabs(bb-dd); }
  free(sb); free(sd); lastBc = B/Wtot; lastDc = Dd/Wtot; lastB = cabs(lastBc); lastD = cabs(lastDc); lastPt = pt; return del / Wtot;
}

static cx brute_D(int e){   /* E_V prod_c F^(c)( floor(((n+h_c)^3 + V)/b^mu) mod M3 ), no weight */
  int p = epair[e]; ll r = pr[p], u = pss[p]*bmu; ll h[4] = {0, r, u, r+u};
  /* recover n from Xd is awkward: recompute n by scanning elements of this pair */
  int first = e; while (first > 0 && epair[first-1] == p) first--;
  ll lo = Jlo; for (int c = 0; c < 4; c++) if (Jlo - h[c] > lo) lo = Jlo - h[c];
  ll n = lo + (e - first); i128 nn = n; cx acc = 0; unsigned char dg[64];
  for (i128 V = 0; V < Bl3; V++){ cx pr_ = 1;
    for (int c = 0; c < 4; c++){ i128 m = nn + h[c]; i128 x = ((m*m*m + V) % Bl3) / bmu % M3; digits(x, Wc, dg);
      cx f = 1; for (int i = 0; i < Wc; i++) f *= phi[i*b + dg[i]]; if (c == 1 || c == 2) f = conj(f); pr_ *= f; }
    acc += pr_; }
  return acc / (double)Bl3;
}

static void setfam(int fam){
  for (int i = 0; i < Wc*b; i++) phi[i] = 1; for (int i = 0; i < Ws*b; i++) psi[i] = 1;
  if (fam == 1) for (int i = 0; i < Wc; i++){ double th = ur(); for (int d = 0; d < b; d++) phi[i*b+d] = cexp(2*M_PI*I*th*d); }
  if (fam == 2) for (int i = 0; i < Wc; i++){ int c; do c = 1 + (int)(ur()*(b-1)); while (c % b == 0); for (int d = 0; d < b; d++) phi[i*b+d] = cexp(2*M_PI*I*(double)((c*d*d) % b)/b); }
  if (fam == 3 || fam == 4 || fam == 7) for (int i = 0; i < Wc*b; i++) phi[i] = cexp(2*M_PI*I*ur());
  if (fam == 4 || fam == 7) for (int i = 0; i < Ws*b; i++) psi[i] = cexp(2*M_PI*I*ur());
  if (fam == 5) for (int i = 0; i < Wc; i++){ int k = 0; for (int d = 0; d < b; d++) phi[i*b+d] = 0;
      while (k < (b+1)/2){ int d = (int)(ur()*b); if (phi[i*b+d] == 0){ phi[i*b+d] = 1; k++; } } }
  if (fam == 6) for (int t = 0; t < 2; t++){ int i = (int)(ur()*Wc); for (int d = 0; d < b; d++) phi[i*b+d] = cexp(2*M_PI*I*ur()); }
}

int main(int argc, char **argv){
  if (argc < 6){ fprintf(stderr, "usage\n"); return 1; }
  b = atoi(argv[1]); L = atoi(argv[2]); D = atoi(argv[3]); int fam = atoi(argv[4]); rs ^= (unsigned long long)atoll(argv[5]) * 0x2545F4914F6CDD1DULL;
  int sweeps = argc > 6 ? atoi(argv[6]) : 3, restarts = argc > 7 ? atoi(argv[7]) : 2;
  mu = L - D - 3; if (mu < 0){ fprintf(stderr, "mu<0\n"); return 1; }
  l3 = 2*L + 4*D; l2 = L + 4*D; Wc = l3 - mu; Ws = l2 - mu; bmu = ipow(b, mu); M3 = ipow(b, Wc); M2 = ipow(b, Ws);
  Bl3 = 1; for (int j = 0; j < l3; j++) Bl3 *= b; Rr = ipow(b, D); S0 = Rr; Jlo = ipow(b, L-1); Jhi = ipow(b, L); N0 = Jhi - Jlo;
  phi = malloc(sizeof(cx)*Wc*b); psi = malloc(sizeof(cx)*Ws*b);
  build();
  for (int t = 0; t < 10; t++) ur();
  if (fam == 9){   /* brute-force validation of the transfer matrix on a few elements */
    setfam(3); double worst = 0;
    for (int t = 0; t < 6; t++){ int e = (int)(ur()*Ne); cx pd = 0;
      for (int k = 0; k < enp[e]; k++){ const unsigned char *E = Ed + (ll)e*9*Wc + k*3*Wc; pd += epw[(ll)e*3+k]*dp(E, E+Wc, E+2*Wc); }
      cx bf = brute_D(e); if (cabs(pd-bf) > worst) worst = cabs(pd-bf);
      printf("check b=%d L=%d D=%d elem %d: DP %.12f%+.12fi brute %.12f%+.12fi\n", b, L, D, e, creal(pd), cimag(pd), creal(bf), cimag(bf)); }
    printf("check worst |DP-brute| = %.3e\n", worst); return 0; }
  if (fam != 7){
    setfam(fam); cx d = eval();
    printf("b=%d L=%d D=%d fam=%d seed=%s pairs=%d elems=%d |Delta|=%.6e avgB=%.6e avgD=%.6e maxpt|B-D|=%.6e\n",
           b, L, D, fam, argv[5], npairs, Ne, cabs(d), lastB, lastD, lastPt);
    return 0; }
  /* adversary */
  double best = 0, bB = 0, bD = 0, bP = 0;
  for (int rr = 0; rr < restarts; rr++){
    setfam(7); cx d = eval(); double cur = cabs(d);
    for (int sw = 0; sw < sweeps; sw++){
      for (int v = 0; v < (Wc + Ws)*b; v++){
        cx *slot = v < Wc*b ? &phi[v] : &psi[v - Wc*b];
        cx val[5]; for (int k = 0; k < 5; k++){ *slot = cexp(2*M_PI*I*k/5.0); val[k] = eval(); }
        cx cf[5]; for (int m = -2; m <= 2; m++){ cx s = 0; for (int k = 0; k < 5; k++) s += val[k]*cexp(-2*M_PI*I*k*m/5.0); cf[m+2] = s/5.0; }
        double bt = 0, bv = -1; for (int g = 0; g < 720; g++){ double th = 2*M_PI*g/720.0; cx s = 0;
          for (int m = -2; m <= 2; m++) s += cf[m+2]*cexp(I*m*th); if (cabs(s) > bv){ bv = cabs(s); bt = th; } }
        *slot = cexp(I*bt); cur = bv; }
      cx dd = eval(); cur = cabs(dd);
      printf("  restart %d sweep %d |Delta|=%.6e avgB=%.4e avgD=%.4e maxpt=%.4e\n", rr, sw, cur, lastB, lastD, lastPt); fflush(stdout); }
    if (cur > best){ best = cur; bB = lastB; bD = lastD; bP = lastPt; } }
  printf("b=%d L=%d D=%d ADVERSARY best |Delta|=%.6e (avgB=%.4e avgD=%.4e maxpt=%.4e) pairs=%d elems=%d\n", b, L, D, best, bB, bD, bP, npairs, Ne);
  return 0;
}
