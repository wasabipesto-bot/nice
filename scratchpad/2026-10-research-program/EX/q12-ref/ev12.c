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
unsigned char *Xn; int usenull = 0, havenull = 0; unsigned long long nullseed = 0;

static void digits(i128 x, int k, unsigned char *out){ for (int j = 0; j < k; j++){ out[j] = (unsigned char)(x % b); x /= b; } }

static void build(void){
  npairs = 0; pr = malloc(sizeof(ll)*4096); pss = malloc(sizeof(ll)*4096); pw = malloc(sizeof(double)*4096); Wtot = 0;
  for (ll r = 1; r < Rr; r++) for (ll s = -(S0-1); s <= S0-1; s++){ if (!s) continue;
    pr[npairs] = r; pss[npairs] = s; pw[npairs] = (1.0 - (double)r/Rr) * (1.0 - (double)llabs(s)/S0); Wtot += pw[npairs]; npairs++; }
  ll cap = (ll)npairs * N0; Xd = malloc(cap*4*Wc); Yd = malloc(cap*4*Ws); Ed = malloc(cap*9*Wc); if (havenull) Xn = malloc(cap*4*Wc);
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
      if (havenull){   /* null 2 as in the author's description: one x per n from a 64-bit hash of (n, nullseed), x mod b^l3 replaces n^3 */
        unsigned long long z = (unsigned long long)n * 0x9E3779B97F4A7C15ULL ^ (nullseed * 0xBF58476D1CE4E5B9ULL);
        z = (z ^ (z>>30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z>>27)) * 0x94D049BB133111EBULL; z ^= z >> 31;
        i128 x = (i128)(z % (unsigned long long)Bl3);
        for (int c = 0; c < 4; c++){ i128 m = nn + h[c]; i128 E = m*m*m - n3; E %= Bl3; if (E < 0) E += Bl3;
          digits(((x + E) / bmu) % M3, Wc, Xn + (ll)e*4*Wc + c*Wc); }
      }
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
    for (int c = 0; c < 4; c++){ const unsigned char *y = Yd + (ll)e*4*Ws + c*Ws, *x = (usenull ? Xn : Xd) + (ll)e*4*Wc + c*Wc;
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

static void ones(void){ for (int i = 0; i < Wc*b; i++) phi[i] = 1; for (int i = 0; i < Ws*b; i++) psi[i] = 1; }
static int loadfam(const char *path){
  FILE *f = fopen(path, "r"); if (!f) return 0; char line[65536];
  ones();
  while (fgets(line, sizeof line, f)){
    char kind[8]; int j, off; if (line[0] == '#') continue;
    if (sscanf(line, "%7s %d%n", kind, &j, &off) < 2) continue;
    cx *arr = !strcmp(kind, "phi") ? phi : (!strcmp(kind, "psi") ? psi : NULL); if (!arr) continue;
    char *p = line + off;
    for (int d = 0; d < b; d++){ double re, im; int k; if (sscanf(p, "%lf %lf%n", &re, &im, &k) < 2) return 0; p += k; arr[j*b + d] = re + I*im; } }
  fclose(f); return 1;
}
int main(int argc, char **argv){
  /* usage: ev12 b L D set            : indicators of all digit sets at window positions 0, 1 and the top one, psi = 1
            ev12 b L D file PATH [NS]  : evaluate a stored family; with NS, also on null 2 seeded NS            */
  b = atoi(argv[1]); L = atoi(argv[2]); D = atoi(argv[3]); const char *mode = argv[4];
  mu = L - D - 3; l3 = 2*L + 4*D; l2 = L + 4*D; Wc = l3 - mu; Ws = l2 - mu; bmu = ipow(b, mu); M3 = ipow(b, Wc); M2 = ipow(b, Ws);
  Bl3 = 1; for (int j = 0; j < l3; j++) Bl3 *= b; Rr = ipow(b, D); S0 = Rr; Jlo = ipow(b, L-1); Jhi = ipow(b, L); N0 = Jhi - Jlo;
  phi = malloc(sizeof(cx)*Wc*b); psi = malloc(sizeof(cx)*Ws*b);
  if (!strcmp(mode, "file") && argc > 6){ havenull = 1; nullseed = strtoull(argv[6], 0, 10); }
  build();
  printf("# ev12 b=%d L=%d D=%d mu=%d Wc=%d Ws=%d elems=%d pairs=%d mode=%s\n", b, L, D, mu, Wc, Ws, Ne, npairs, mode);
  if (!strcmp(mode, "set")){
    double best = 0; int bp = -1, bm = -1; int pos[3] = {0, 1, Wc-1};
    for (int pi = 0; pi < 3; pi++) for (int mask = 1; mask < (1 << b) - 1; mask++){
      ones(); for (int d = 0; d < b; d++) phi[pos[pi]*b + d] = (mask >> d) & 1;
      cx del = eval(); double a = cabs(del);
      printf("set pos=%d mask=%d |Delta|=%.6e avgB=%.4e avgD=%.4e\n", pos[pi], mask, a, lastB, lastD); fflush(stdout);
      if (a > best){ best = a; bp = pos[pi]; bm = mask; } }
    printf("SETBEST b=%d L=%d D=%d pos=%d mask=%d |Delta|=%.6e\n", b, L, D, bp, bm, best); return 0; }
  if (!strcmp(mode, "file")){
    if (!loadfam(argv[5])){ fprintf(stderr, "load failed\n"); return 1; }
    usenull = 0; cx d = eval(); printf("FILE %s real |Delta|=%.9e avgB=%.6e avgD=%.6e\n", argv[5], cabs(d), lastB, lastD);
    if (havenull){ usenull = 1; cx dn = eval(); printf("FILE %s null2(seed %llu) |Delta|=%.9e avgB=%.6e avgD=%.6e\n", argv[5], nullseed, cabs(dn), lastB, lastD); }
    return 0; }
  return 1;
}
