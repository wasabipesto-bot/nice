/* ctx.c -- Q12: numerical adversary for (CT_K) (EX/Q-CUBES-TWOSIDED.md section 5.1) at small b.
   Statistic: Delta = Omega^-1 sum_{r,s} w_r w_s (B_{r,s} - D_{r,s}), same window functions at the 4 corners
   (conj at corners 2,3), square weight included, J = [b^(L-1), b^L).
   D: exact via digit/carry transfer matrix over the common translate (pieces = the carry bit kappa).
   Gradient: analytic Wirtinger gradient of |Delta|^2 (prefix/suffix products for B and W, forward/backward for D).

   Usage: ctx b L D mode seed [args]
     mode check            : brute-force D vs DP, B identity (x1+q+kappa), rho3=0, rho4=rho2, gradient vs finite diff
     mode refrep F         : referee-RNG replica of his family F (1,2,3,4,6) with his seeding -> |Delta|
     mode fams             : the structured families of PROTOCOL.md section 3 (classes 2-5), seed = family seed
     mode adv NR IT NULL OUT [startfile]: Adam ascent, NR restarts, IT iterations, NULL 0/1, dump best to OUT
     mode evalf FILE NULL  : evaluate a dumped family; per-position ablation
   Build: cc -O2 -o ctx ctx.c -lm                                                                              */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <complex.h>
typedef __int128 i128; typedef long long ll; typedef double complex cx;

static int b, L, D, mu, l3, l2, Wc, Ws;
static ll bmu, M3, M2, Bl3, R, S0, N0, Jlo, Jhi;
static int npairs; static ll *pr, *ps; static double *pw, Wtot;
static ll Ne;
static unsigned char *Xd, *Xn, *Yd, *Ad;   /* Ad: addend digits, 2 kappa x 3 corners x Wc */
static double *ecoef, *pk1;                 /* pk1 = P(kappa=1) for the translate */
static unsigned char *kap; static int *epair;
static cx *phi, *psi;                       /* phi[j*b+d], psi[j*b+d] */

/* referee-compatible xorshift (for refrep only) */
static unsigned long long rs = 0x9E3779B97F4A7C15ULL;
static double ur(void){ rs ^= rs << 13; rs ^= rs >> 7; rs ^= rs << 17; return (rs >> 11) * (1.0/9007199254740992.0); }
/* my own generator: splitmix64 */
static unsigned long long sm;
static unsigned long long sm64(void){ unsigned long long z = (sm += 0x9E3779B97F4A7C15ULL); z = (z ^ (z>>30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z>>27)) * 0x94D049BB133111EBULL; return z ^ (z>>31); }
static double u01(void){ return (sm64() >> 11) * (1.0/9007199254740992.0); }

static ll ipow(ll x, int e){ ll r = 1; while (e-- > 0) r *= x; return r; }
static void digits(i128 x, int k, unsigned char *o){ for (int j = 0; j < k; j++){ o[j] = (unsigned char)(x % b); x /= b; } }
static i128 md(i128 x, i128 m){ x %= m; if (x < 0) x += m; return x; }

static int NULLKIND = 1;   /* 1: independent x per element; 2: one x per n, shared by all pairs (as n^3 is) */
static void build(unsigned long long nullseed){
  npairs = 0; int cap = (int)(2*R*S0); pr = malloc(sizeof(ll)*cap); ps = malloc(sizeof(ll)*cap); pw = malloc(sizeof(double)*cap); Wtot = 0;
  for (ll r = 1; r < R; r++) for (ll s = -(S0-1); s <= S0-1; s++){ if (!s) continue;
    pr[npairs] = r; ps[npairs] = s; pw[npairs] = (1.0 - (double)r/R)*(1.0 - (double)llabs(s)/S0); Wtot += pw[npairs]; npairs++; }
  ll capE = (ll)npairs * N0;
  Xd = malloc(capE*4*Wc); Xn = malloc(capE*4*Wc); Yd = malloc(capE*4*Ws); Ad = malloc(capE*6*Wc);
  ecoef = malloc(sizeof(double)*capE); pk1 = malloc(sizeof(double)*capE); kap = malloc(capE); epair = malloc(sizeof(int)*capE);
  sm = nullseed * 0xD1B54A32D192ED03ULL + 12345;
  Ne = 0; int bad = 0;
  for (int p = 0; p < npairs; p++){
    ll h[4] = {0, pr[p], ps[p]*bmu, pr[p] + ps[p]*bmu};
    ll lo = Jlo, hi = Jhi; for (int c = 0; c < 4; c++){ if (Jlo - h[c] > lo) lo = Jlo - h[c]; if (Jhi - h[c] < hi) hi = Jhi - h[c]; }
    for (ll n = lo; n < hi; n++){
      ll e = Ne++; i128 nn = n, n3 = nn*nn*nn;
      epair[e] = p; ecoef[e] = pw[p] / ((double)N0 * Wtot);
      i128 q[4]; ll rho[4];
      for (int c = 0; c < 4; c++){ i128 m = nn + h[c]; i128 m3 = m*m*m, m2 = m*m;
        digits((m3 / bmu) % M3, Wc, Xd + e*4*Wc + c*Wc);
        digits((m2 / bmu) % M2, Ws, Yd + e*4*Ws + c*Ws);
        i128 E = md(m3 - n3, Bl3); q[c] = E / bmu; rho[c] = (ll)(E % bmu); }
      if (rho[0] != 0 || rho[2] != 0 || rho[3] != rho[1]) bad++;
      ll z = (ll)(n3 % bmu);
      kap[e] = (rho[1] > 0 && z >= bmu - rho[1]) ? 1 : 0;
      pk1[e] = rho[1] > 0 ? (double)rho[1] / (double)bmu : 0.0;
      for (int k = 0; k < 2; k++) for (int c = 1; c < 4; c++){
        i128 v = q[c] + ((k && c != 2) ? 1 : 0); v %= M3;     /* corners 2 and 4 (c=1,3) take kappa */
        digits(v, Wc, Ad + e*6*Wc + (k*3 + c-1)*Wc); }
      /* null: x uniform mod b^l3 in place of n^3 */
      i128 x;
      if (NULLKIND == 2){ unsigned long long z = (unsigned long long)n * 0x9E3779B97F4A7C15ULL ^ (nullseed * 0xBF58476D1CE4E5B9ULL);
        z = (z ^ (z>>30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z>>27)) * 0x94D049BB133111EBULL; z ^= z >> 31; x = (i128)(z % (unsigned long long)Bl3); }
      else x = (i128)(sm64() % (unsigned long long)Bl3);
      for (int c = 0; c < 4; c++){ i128 E = md((nn+h[c])*(nn+h[c])*(nn+h[c]) - n3, Bl3); digits(((x + E) / bmu) % M3, Wc, Xn + e*4*Wc + c*Wc); }
    } }
  if (bad) fprintf(stderr, "WARNING rho pattern violated in %d elements\n", bad);
}

/* scratch */
static cx *Gp1, *Gp2, *Gs1, *Gs2;   /* dDelta/dz, dDelta/dzbar for phi and psi */
static cx lastB, lastD, lastDs, lastDc; static double lastPt;

/* evaluate Delta (and gradient pieces if g) ; usenull selects base points */
static cx *Dcache; static int dfresh = 1;   /* dfresh=1: compute D (and its gradient); 0: use cached D, no D gradient */
static cx evalg(int usenull, int g){
  int m1 = 4*Wc, m2 = 4*Ws;
  cx pf[4*40+1], sf[4*40+1], pg[4*20+1], sg[4*20+1], a[4*40], aw[4*20]; int slot[4*40], sslot[4*20], cj[4*40], scj[4*20];
  static cx val[2][40][8][16]; static unsigned char nsT[2][40][8][16];
  cx alpha[41][8], beta[41][8];
  cx *sb = calloc(npairs, sizeof(cx)), *sd = calloc(npairs, sizeof(cx));
  cx Dl = 0, Bs = 0, Ds = 0, Dsk = 0;
  if (g){ memset(Gp1, 0, sizeof(cx)*Wc*b); memset(Gp2, 0, sizeof(cx)*Wc*b); memset(Gs1, 0, sizeof(cx)*Ws*b); memset(Gs2, 0, sizeof(cx)*Ws*b); }
  unsigned char *XX = usenull ? Xn : Xd;
  for (ll e = 0; e < Ne; e++){
    const unsigned char *x = XX + e*4*Wc, *y = Yd + e*4*Ws;
    for (int c = 0; c < 4; c++){ int cc = (c == 1 || c == 2);
      for (int i = 0; i < Wc; i++){ int t = c*Wc + i; slot[t] = i*b + x[c*Wc+i]; cj[t] = cc; a[t] = cc ? conj(phi[slot[t]]) : phi[slot[t]]; }
      for (int i = 0; i < Ws; i++){ int t = c*Ws + i; sslot[t] = i*b + y[c*Ws+i]; scj[t] = cc; aw[t] = cc ? conj(psi[sslot[t]]) : psi[sslot[t]]; } }
    pf[0] = 1; for (int t = 0; t < m1; t++) pf[t+1] = pf[t]*a[t];
    pg[0] = 1; for (int t = 0; t < m2; t++) pg[t+1] = pg[t]*aw[t];
    cx P = pf[m1], W = pg[m2];
    /* D: dp for kappa = 0, 1 */
    cx dpk[2] = {0, 0}; int nk = pk1[e] > 0 ? 2 : 1;
    for (int k = 0; k < nk && dfresh; k++){
      const unsigned char *e2 = Ad + e*6*Wc + k*3*Wc, *e3 = e2 + Wc, *e4 = e3 + Wc;
      for (int s = 0; s < 8; s++) alpha[0][s] = 0; alpha[0][0] = 1;
      for (int j = 0; j < Wc; j++){ const cx *f = phi + j*b;
        for (int s = 0; s < 8; s++) alpha[j+1][s] = 0;
        for (int s = 0; s < 8; s++){ int k2 = (s>>2)&1, k3 = (s>>1)&1, k4 = s&1;
          for (int v = 0; v < b; v++){ int t2 = v + e2[j] + k2, t3 = v + e3[j] + k3, t4 = v + e4[j] + k4;
            int d2 = t2 >= b ? t2-b : t2, d3 = t3 >= b ? t3-b : t3, d4 = t4 >= b ? t4-b : t4;
            int ns = ((t2>=b)<<2) | ((t3>=b)<<1) | (t4>=b);
            cx vv = f[v]*conj(f[d2])*conj(f[d3])*f[d4] / b; val[k][j][s][v] = vv; nsT[k][j][s][v] = (unsigned char)ns;
            if (alpha[j][s] != 0) alpha[j+1][ns] += alpha[j][s]*vv; } } }
      cx t = 0; for (int s = 0; s < 8; s++) t += alpha[Wc][s]; dpk[k] = t;
      if (g){
        for (int s = 0; s < 8; s++) beta[Wc][s] = 1;
        for (int j = Wc-1; j >= 0; j--) for (int s = 0; s < 8; s++){ cx acc = 0; for (int v = 0; v < b; v++) acc += val[k][j][s][v]*beta[j+1][nsT[k][j][s][v]]; beta[j][s] = acc; }
        double pwk = (nk == 1) ? 1.0 : (k ? pk1[e] : 1.0 - pk1[e]);
        cx K = -ecoef[e]*W*pwk;
        for (int j = 0; j < Wc; j++){ const cx *f = phi + j*b;
          for (int s = 0; s < 8; s++){ if (alpha[j][s] == 0) continue; int k2 = (s>>2)&1, k3 = (s>>1)&1, k4 = s&1;
            for (int v = 0; v < b; v++){ int t2 = v + e2[j] + k2, t3 = v + e3[j] + k3, t4 = v + e4[j] + k4;
              int d2 = t2 >= b ? t2-b : t2, d3 = t3 >= b ? t3-b : t3, d4 = t4 >= b ? t4-b : t4;
              cx om = K*alpha[j][s]*beta[j+1][nsT[k][j][s][v]] / b;
              cx f1 = f[v], c2 = conj(f[d2]), c3 = conj(f[d3]), f4 = f[d4];
              Gp1[j*b+v] += om*c2*c3*f4; Gp1[j*b+d4] += om*f1*c2*c3;
              Gp2[j*b+d2] += om*f1*c3*f4; Gp2[j*b+d3] += om*f1*c2*f4; } } } }
    }
    cx Dfull, Dcond;
    if (dfresh){ Dfull = (nk == 1) ? dpk[0] : (1.0 - pk1[e])*dpk[0] + pk1[e]*dpk[1]; Dcond = dpk[kap[e]]; Dcache[2*e] = Dfull; Dcache[2*e+1] = Dcond; }
    else { Dfull = Dcache[2*e]; Dcond = Dcache[2*e+1]; }
    cx term = ecoef[e]*W*(P - Dfull);
    Dl += term; Bs += ecoef[e]*W*P; Ds += ecoef[e]*W*Dfull; Dsk += ecoef[e]*W*Dcond;
    sb[epair[e]] += W*P; sd[epair[e]] += W*Dfull;
    if (g){
      sf[m1] = 1; for (int t = m1-1; t >= 0; t--) sf[t] = sf[t+1]*a[t];
      sg[m2] = 1; for (int t = m2-1; t >= 0; t--) sg[t] = sg[t+1]*aw[t];
      cx KB = ecoef[e]*W, KW = ecoef[e]*(P - Dfull);
      for (int t = 0; t < m1; t++){ cx loo = pf[t]*sf[t+1]*KB; if (cj[t]) Gp2[slot[t]] += loo; else Gp1[slot[t]] += loo; }
      for (int t = 0; t < m2; t++){ cx loo = pg[t]*sg[t+1]*KW; if (scj[t]) Gs2[sslot[t]] += loo; else Gs1[sslot[t]] += loo; }
    }
  }
  double pt = 0; for (int p = 0; p < npairs; p++){ double d = cabs(sb[p]-sd[p])/N0; if (d > pt) pt = d; }
  free(sb); free(sd);
  lastB = Bs; lastD = Ds; lastDs = Bs - Dsk; lastDc = Dsk - Ds; lastPt = pt;
  return Dl;
}

static void report(const char *tag, cx d){
  printf("%s b=%d L=%d D=%d |Delta|=%.6e avgB=%.4e avgD=%.4e |Dsamp|=%.4e |Dcarry|=%.4e maxpt=%.4e elems=%lld pairs=%d\n",
         tag, b, L, D, cabs(d), cabs(lastB), cabs(lastD), cabs(lastDs), cabs(lastDc), lastPt, Ne, npairs); fflush(stdout);
}

static void ones(void){ for (int i = 0; i < Wc*b; i++) phi[i] = 1; for (int i = 0; i < Ws*b; i++) psi[i] = 1; }
static void randu(void){ for (int i = 0; i < Wc*b; i++) phi[i] = cexp(2*M_PI*I*u01()); for (int i = 0; i < Ws*b; i++) psi[i] = cexp(2*M_PI*I*u01()); }

static void dump(const char *fn, double val){
  FILE *f = fopen(fn, "w"); if (!f) return;
  fprintf(f, "# b=%d L=%d D=%d Wc=%d Ws=%d |Delta|=%.9e\n", b, L, D, Wc, Ws, val);
  for (int j = 0; j < Wc; j++){ fprintf(f, "phi %d", j); for (int d = 0; d < b; d++) fprintf(f, " %.12f %.12f", creal(phi[j*b+d]), cimag(phi[j*b+d])); fprintf(f, "\n"); }
  for (int j = 0; j < Ws; j++){ fprintf(f, "psi %d", j); for (int d = 0; d < b; d++) fprintf(f, " %.12f %.12f", creal(psi[j*b+d]), cimag(psi[j*b+d])); fprintf(f, "\n"); }
  fclose(f);
}
static int load(const char *fn){
  FILE *f = fopen(fn, "r"); if (!f) return 0; char line[8192]; ones();
  while (fgets(line, sizeof line, f)){
    if (line[0] == '#') continue; char w[8]; int j, off; if (sscanf(line, "%7s %d%n", w, &j, &off) < 2) continue;
    char *p = line + off; cx *arr = strcmp(w, "phi") == 0 ? phi : psi;
    for (int d = 0; d < b; d++){ double re, im; int k; if (sscanf(p, "%lf %lf%n", &re, &im, &k) < 2) break; p += k; arr[j*b+d] = re + I*im; } }
  fclose(f); return 1;
}

static void proj(cx *z, int n){ for (int i = 0; i < n; i++){ double m = cabs(z[i]); if (m > 1) z[i] /= m; } }

/* Adam ascent on |Delta|^2 ; returns best |Delta| and leaves best family in phi/psi */
static int UNIMOD = 1, DFREQ = 10;
static double adam(int usenull, int iters, double lr0){
  int n1 = Wc*b, n2 = Ws*b, n = n1 + n2;
  double *m = calloc(2*n, sizeof(double)), *v = calloc(2*n, sizeof(double));
  cx *bp = malloc(sizeof(cx)*n1), *bs = malloc(sizeof(cx)*n2); double best = -1;
  const double b1 = 0.9, b2 = 0.999, eps = 1e-12;
  for (int it = 1; it <= iters; it++){
    dfresh = (it % DFREQ == 1) || (DFREQ == 1) || (it > iters - 5);
    cx d = evalg(usenull, 1); double val = cabs(d);
    if (dfresh && val > best){ best = val; memcpy(bp, phi, sizeof(cx)*n1); memcpy(bs, psi, sizeof(cx)*n2); }
    double lr = lr0 * (0.1 + 0.9*0.5*(1 + cos(M_PI*(it-1)/iters)));
    for (int i = 0; i < n; i++){
      cx g1 = i < n1 ? Gp1[i] : Gs1[i-n1], g2 = i < n1 ? Gp2[i] : Gs2[i-n1];
      cx gr = conj(d)*g2 + d*conj(g1);           /* d|Delta|^2 / d zbar */
      cx *z = i < n1 ? &phi[i] : &psi[i-n1];
      if (UNIMOD){ /* angle parametrisation: df/dtheta = 2 Re(conj(gr) i z) */
        double gt = 2*creal(conj(gr)*I*(*z)); int k = 2*i; m[k] = b1*m[k] + (1-b1)*gt; v[k] = b2*v[k] + (1-b2)*gt*gt;
        double mh = m[k]/(1-pow(b1,it)), vh = v[k]/(1-pow(b2,it)); *z = (*z)*cexp(I*lr*mh/(sqrt(vh)+eps)); continue; }
      double gg[2] = {creal(gr), cimag(gr)};
      for (int t = 0; t < 2; t++){ int k = 2*i+t; m[k] = b1*m[k] + (1-b1)*gg[t]; v[k] = b2*v[k] + (1-b2)*gg[t]*gg[t];
        double mh = m[k]/(1-pow(b1,it)), vh = v[k]/(1-pow(b2,it)); gg[t] = lr*mh/(sqrt(vh)+eps); }
      *z += gg[0] + I*gg[1]; }
    proj(phi, n1); proj(psi, n2);
  }
  dfresh = 1; cx d = evalg(usenull, 0); if (cabs(d) > best){ best = cabs(d); memcpy(bp, phi, sizeof(cx)*n1); memcpy(bs, psi, sizeof(cx)*n2); }
  memcpy(phi, bp, sizeof(cx)*n1); memcpy(psi, bs, sizeof(cx)*n2);
  free(m); free(v); free(bp); free(bs); return best;
}

/* mean-field (first-order projection) family: F = proj(1 + t h), h = conj(G1)+G2 at F = 1 */
static double mf(int usenull, int setbest){
  ones(); evalg(usenull, 1);
  int n1 = Wc*b, n2 = Ws*b; cx *h = malloc(sizeof(cx)*(n1+n2)); double hm = 0;
  for (int i = 0; i < n1+n2; i++){ cx g1 = i < n1 ? Gp1[i] : Gs1[i-n1], g2 = i < n1 ? Gp2[i] : Gs2[i-n1]; h[i] = conj(g1) + g2; if (cabs(h[i]) > hm) hm = cabs(h[i]); }
  double tb = 0, best = -1;
  for (int k = 1; k <= 40; k++){ double t = 0.05*k;
    for (int i = 0; i < n1+n2; i++){ cx z = 1 + t*h[i]/hm; if (i < n1) phi[i] = z; else psi[i-n1] = z; }
    proj(phi, n1); proj(psi, n2); double val = cabs(evalg(usenull, 0)); if (val > best){ best = val; tb = t; } }
  if (setbest){ for (int i = 0; i < n1+n2; i++){ cx z = 1 + tb*h[i]/hm; if (i < n1) phi[i] = z; else psi[i-n1] = z; } proj(phi, n1); proj(psi, n2); }
  free(h); printf("  mf best t=%.2f\n", tb); return best;
}

static cx bruteD(ll e){   /* E_V prod_c F^(c)(floor(((n+h_c)^3+V)/b^mu) mod M3) * W, directly */
  int p = epair[e]; ll h[4] = {0, pr[p], ps[p]*bmu, pr[p]+ps[p]*bmu};
  ll first = e; while (first > 0 && epair[first-1] == p) first--;
  ll lo = Jlo; for (int c = 0; c < 4; c++) if (Jlo - h[c] > lo) lo = Jlo - h[c];
  i128 nn = lo + (e - first); cx acc = 0; unsigned char dg[64];
  for (ll V = 0; V < Bl3; V++){ cx pp = 1;
    for (int c = 0; c < 4; c++){ i128 m = nn + h[c]; digits(((m*m*m + V) % Bl3) / bmu % M3, Wc, dg);
      cx f = 1; for (int i = 0; i < Wc; i++) f *= phi[i*b + dg[i]]; if (c == 1 || c == 2) f = conj(f); pp *= f; }
    acc += pp; }
  return acc / (double)Bl3;
}

int main(int argc, char **argv){
  if (argc < 6){ fprintf(stderr, "usage: ctx b L D mode seed [args]\n"); return 1; }
  b = atoi(argv[1]); L = atoi(argv[2]); D = atoi(argv[3]); const char *mode = argv[4]; ll seed = atoll(argv[5]);
  mu = L - D - 3; if (mu < 0){ fprintf(stderr, "mu<0\n"); return 1; }
  l3 = 2*L + 4*D; l2 = L + 4*D; Wc = l3 - mu; Ws = l2 - mu;
  if (Wc > 40 || Ws > 20 || b > 16){ fprintf(stderr, "size\n"); return 1; }
  bmu = ipow(b, mu); M3 = ipow(b, Wc); M2 = ipow(b, Ws); Bl3 = ipow(b, l3); R = ipow(b, D); S0 = R;
  Jlo = ipow(b, L-1); Jhi = ipow(b, L); N0 = Jhi - Jlo;
  phi = malloc(sizeof(cx)*Wc*b); psi = malloc(sizeof(cx)*Ws*b);
  Gp1 = malloc(sizeof(cx)*Wc*b); Gp2 = malloc(sizeof(cx)*Wc*b); Gs1 = malloc(sizeof(cx)*Ws*b); Gs2 = malloc(sizeof(cx)*Ws*b);
  if (getenv("NULLKIND")) NULLKIND = atoi(getenv("NULLKIND"));
  build((unsigned long long)seed + 777);
  Dcache = malloc(sizeof(cx)*2*Ne); dfresh = 1;
  if (getenv("UNIMOD")) UNIMOD = atoi(getenv("UNIMOD")); if (getenv("DFREQ")) DFREQ = atoi(getenv("DFREQ"));
  double LR = getenv("LR") ? atof(getenv("LR")) : 0.05;
  sm = (unsigned long long)seed * 0x9E3779B97F4A7C15ULL + 1;
  printf("# ctx b=%d L=%d D=%d mode=%s seed=%lld mu=%d Wc=%d Ws=%d elems=%lld pairs=%d UNIMOD=%d DFREQ=%d LR=%g NULLKIND=%d\n", b, L, D, mode, seed, mu, Wc, Ws, Ne, npairs, UNIMOD, DFREQ, LR, NULLKIND);

  if (!strcmp(mode, "check")){
    /* B identity: X_c = x1 + q_c + kappa (c=2,4) mod M3 */
    ll badB = 0; unsigned char dg[64];
    for (ll e = 0; e < Ne; e += 1 + Ne/2000){
      /* rebuild x1 from corner-1 digits, add addend of kappa(n), compare */
      ll x1 = 0; for (int i = Wc-1; i >= 0; i--) x1 = x1*b + Xd[e*4*Wc + i];
      for (int c = 1; c < 4; c++){ ll a = 0; const unsigned char *ad = Ad + e*6*Wc + (kap[e]*3 + c-1)*Wc; for (int i = Wc-1; i >= 0; i--) a = a*b + ad[i];
        digits((x1 + a) % M3, Wc, dg); if (memcmp(dg, Xd + e*4*Wc + c*Wc, Wc)) badB++; } }
    printf("check B identity mismatches: %lld\n", badB);
    randu(); double worst = 0;
    for (int t = 0; t < 4; t++){ ll e = (ll)(u01()*Ne);
      /* DP value for element e with psi=1 */
      cx savepsi[400]; memcpy(savepsi, psi, sizeof(cx)*Ws*b); for (int i = 0; i < Ws*b; i++) psi[i] = 1;
      ll saveNe = Ne; double sc = ecoef[e];
      /* evaluate D of the single element via a one-element pass */
      unsigned char *X0 = Xd; (void)X0;
      cx dpv; { ll keep = Ne; Ne = 1;
        /* shift pointers to element e */
        unsigned char *sX = Xd, *sXn = Xn, *sY = Yd, *sA = Ad; double *sc_ = ecoef, *sp = pk1; unsigned char *sk = kap; int *se = epair;
        Xd += e*4*Wc; Xn += e*4*Wc; Yd += e*4*Ws; Ad += e*6*Wc; ecoef += e; pk1 += e; kap += e; epair += e;
        int savep = *epair; *epair = 0;
        evalg(0, 0); dpv = lastD / sc;
        *epair = savep; Xd = sX; Xn = sXn; Yd = sY; Ad = sA; ecoef = sc_; pk1 = sp; kap = sk; epair = se; Ne = keep; }
      cx bf = bruteD(e); double err = cabs(dpv - bf); if (err > worst) worst = err;
      printf("check elem %lld: DP %.12f%+.12fi brute %.12f%+.12fi\n", e, creal(dpv), cimag(dpv), creal(bf), cimag(bf));
      memcpy(psi, savepsi, sizeof(cx)*Ws*b); Ne = saveNe; }
    printf("check worst |DP-brute| = %.3e\n", worst);
    /* gradient check: f = |Delta|^2, directional derivative along random complex direction */
    randu(); for (int i = 0; i < Wc*b; i++) phi[i] *= 0.9; cx d0 = evalg(0, 1);
    int n1 = Wc*b, n2 = Ws*b; cx *dir = malloc(sizeof(cx)*(n1+n2)); double an = 0;
    for (int i = 0; i < n1+n2; i++){ dir[i] = (u01()-0.5) + I*(u01()-0.5);
      cx g1 = i < n1 ? Gp1[i] : Gs1[i-n1], g2 = i < n1 ? Gp2[i] : Gs2[i-n1]; cx gr = conj(d0)*g2 + d0*conj(g1);
      an += 2*creal(conj(gr)*dir[i]); }
    double hh = 1e-6; for (int i = 0; i < n1+n2; i++){ if (i < n1) phi[i] += hh*dir[i]; else psi[i-n1] += hh*dir[i]; }
    double fp = pow(cabs(evalg(0, 0)), 2);
    for (int i = 0; i < n1+n2; i++){ if (i < n1) phi[i] -= 2*hh*dir[i]; else psi[i-n1] -= 2*hh*dir[i]; }
    double fm = pow(cabs(evalg(0, 0)), 2);
    printf("check gradient: analytic %.10e finite-diff %.10e rel.err %.2e\n", an, (fp-fm)/(2*hh), fabs(an - (fp-fm)/(2*hh))/fabs(an));
    /* null identity check: E_x B_null = D for a fixed family is a statement in expectation; report one draw */
    randu(); cx dr = evalg(0, 0); report("check-real-randu", dr); cx dn = evalg(1, 0); report("check-null-randu", dn);
    return 0;
  }

  if (!strcmp(mode, "refrep")){
    int fam = argc > 6 ? atoi(argv[6]) : 3;
    rs ^= (unsigned long long)seed * 0x2545F4914F6CDD1DULL; for (int t = 0; t < 10; t++) ur();
    ones();
    if (fam == 1) for (int i = 0; i < Wc; i++){ double th = ur(); for (int d = 0; d < b; d++) phi[i*b+d] = cexp(2*M_PI*I*th*d); }
    if (fam == 2) for (int i = 0; i < Wc; i++){ int c; do c = 1 + (int)(ur()*(b-1)); while (c % b == 0); for (int d = 0; d < b; d++) phi[i*b+d] = cexp(2*M_PI*I*(double)((c*d*d) % b)/b); }
    if (fam == 3 || fam == 4) for (int i = 0; i < Wc*b; i++) phi[i] = cexp(2*M_PI*I*ur());
    if (fam == 4) for (int i = 0; i < Ws*b; i++) psi[i] = cexp(2*M_PI*I*ur());
    if (fam == 6) for (int t = 0; t < 2; t++){ int i = (int)(ur()*Wc); for (int d = 0; d < b; d++) phi[i*b+d] = cexp(2*M_PI*I*ur()); }
    char tag[64]; snprintf(tag, sizeof tag, "refrep fam=%d seed=%lld", fam, seed); report(tag, evalg(0, 0));
    return 0;
  }

  if (!strcmp(mode, "fams")){
    char tag[128]; cx d;
    ones(); d = evalg(0, 0); report("fam ones", d);
    ones(); for (int i = 0; i < Wc; i++){ double th = u01(); for (int dd = 0; dd < b; dd++) phi[i*b+dd] = cexp(2*M_PI*I*th*dd); } report("fam digitchar", evalg(0, 0));
    /* additive character of the window value, a random mod M3: phi_j(d) = e(a d b^j / M3); plus random psi */
    { ll a = (ll)(u01()*M3); ones(); for (int j = 0; j < Wc; j++){ i128 bj = ipow(b, j); for (int dd = 0; dd < b; dd++){ i128 num = ((i128)a * bj % M3) * dd % M3; phi[j*b+dd] = cexp(2*M_PI*I*(double)num/(double)M3); } }
      report("fam windowchar(psi=1)", evalg(0, 0));
      for (int i = 0; i < Ws*b; i++) psi[i] = cexp(2*M_PI*I*u01()); report("fam windowchar(psi random)", evalg(0, 0)); }
    /* character of the window value at real frequency theta (not a character of Z/M3) */
    { double th = u01(); ones(); for (int j = 0; j < Wc; j++) for (int dd = 0; dd < b; dd++) phi[j*b+dd] = cexp(2*M_PI*I*th*dd*pow(b, j - Wc + 2)); report("fam realchar-top2", evalg(0, 0)); }
    ones(); for (int i = 0; i < Wc; i++){ int c = 1 + (int)(u01()*(b-1)); for (int dd = 0; dd < b; dd++) phi[i*b+dd] = cexp(2*M_PI*I*(double)((c*dd*dd) % b)/b); } report("fam quadratic", evalg(0, 0));
    ones(); for (int i = 0; i < Wc*b; i++) phi[i] = cexp(2*M_PI*I*u01()); report("fam randu-cube", evalg(0, 0));
    randu(); report("fam randu-cube+square", evalg(0, 0));
    ones(); for (int i = 0; i < Wc; i++){ for (int dd = 0; dd < b; dd++) phi[i*b+dd] = 0; int k = 0; while (k < (b+1)/2){ int dd = (int)(u01()*b); if (phi[i*b+dd] == 0){ phi[i*b+dd] = 1; k++; } } } report("fam halfset", evalg(0, 0));
    int kmax = Wc < 4 ? Wc : 4;
    for (int k = 1; k <= kmax; k++){
      int starts[3] = {0, (Wc-k)/2, Wc-k}; const char *nm[3] = {"bottom", "middle", "top"};
      for (int w = 0; w < 3; w++){ ones(); for (int j = starts[w]; j < starts[w]+k; j++){ int dd0 = (int)(u01()*b); for (int dd = 0; dd < b; dd++) phi[j*b+dd] = dd == dd0; }
        snprintf(tag, sizeof tag, "fam cylinder k=%d %s", k, nm[w]); report(tag, evalg(0, 0)); }
      ones(); for (int j = 0; j < k; j++) for (int dd = 0; dd < b; dd++) phi[j*b+dd] = dd == b-1; snprintf(tag, sizeof tag, "fam carrychain k=%d", k); report(tag, evalg(0, 0));
      for (int w = 0; w < 3; w++){ ones(); for (int j = starts[w]; j < starts[w]+k; j++) for (int dd = 0; dd < b; dd++) phi[j*b+dd] = cexp(2*M_PI*I*u01());
        snprintf(tag, sizeof tag, "fam phases k=%d %s", k, nm[w]); report(tag, evalg(0, 0)); }
    }
    double v = mf(0, 1); report("fam meanfield", evalg(0, 0)); (void)v;
    double vn = mf(1, 1); report("fam meanfield-NULL", evalg(1, 0)); (void)vn;
    return 0;
  }

  if (!strcmp(mode, "adv")){
    int NR = atoi(argv[6]), IT = atoi(argv[7]), NUL = atoi(argv[8]); const char *out = argv[9];
    const char *start = argc > 10 ? argv[10] : NULL;
    double best = -1; cx *bp = malloc(sizeof(cx)*Wc*b), *bs = malloc(sizeof(cx)*Ws*b);
    for (int rr = 0; rr < NR; rr++){
      if (rr == 0 && start && !strcmp(start, "mf")) mf(NUL, 1);
      else if (rr == 0 && start){ if (!load(start)){ fprintf(stderr, "load fail\n"); return 1; } }
      else randu();
      double v = adam(NUL, IT, LR);
      cx d = evalg(NUL, 0); char tag[64]; snprintf(tag, sizeof tag, "adv restart=%d null=%d", rr, NUL); report(tag, d);
      if (v > best){ best = v; memcpy(bp, phi, sizeof(cx)*Wc*b); memcpy(bs, psi, sizeof(cx)*Ws*b); } }
    memcpy(phi, bp, sizeof(cx)*Wc*b); memcpy(psi, bs, sizeof(cx)*Ws*b);
    cx d = evalg(NUL, 0); char tag[64]; snprintf(tag, sizeof tag, "ADVBEST null=%d", NUL); report(tag, d);
    /* cross-evaluation: the same family on the other statistic */
    cx dx = evalg(!NUL, 0); snprintf(tag, sizeof tag, "  same family on null=%d", !NUL); report(tag, dx);
    evalg(NUL, 0); dump(out, cabs(d));
    return 0;
  }

  if (!strcmp(mode, "evalf")){
    int NUL = atoi(argv[7]); if (!load(argv[6])){ fprintf(stderr, "load fail\n"); return 1; }
    cx d0 = evalg(NUL, 0); report("evalf", d0);
    for (int j = 0; j < Wc + Ws; j++){ cx sv[16]; cx *arr = j < Wc ? phi + j*b : psi + (j-Wc)*b;
      memcpy(sv, arr, sizeof(cx)*b); for (int dd = 0; dd < b; dd++) arr[dd] = 1;
      cx d = evalg(NUL, 0); printf("ablate %s %d |Delta|=%.6e ratio=%.4f\n", j < Wc ? "cube" : "square", j < Wc ? j : j-Wc, cabs(d), cabs(d)/cabs(d0));
      memcpy(arr, sv, sizeof(cx)*b); }
    return 0;
  }

  if (!strcmp(mode, "pairs")){   /* structure of a dumped family: per-pair B-D, and the share of Delta by kappa, n mod b, top digit of n */
    int NUL = atoi(argv[7]); if (!load(argv[6])){ fprintf(stderr, "load fail\n"); return 1; }
    cx d0 = evalg(NUL, 0); report("pairs", d0); cx u = d0 / cabs(d0);
    /* recompute per-element terms (psi weight, P, D) */
    double byk[2] = {0, 0}, cntk[2] = {0, 0}, bymod[16] = {0}, cntmod[16] = {0}, bytop[16] = {0}, cnttop[16] = {0};
    cx *pbd = calloc(npairs, sizeof(cx));
    for (ll e = 0; e < Ne; e++){
      const unsigned char *x = (NUL ? Xn : Xd) + e*4*Wc, *y = Yd + e*4*Ws; cx P = 1, W = 1;
      for (int c = 0; c < 4; c++){ int cc = (c == 1 || c == 2); cx f = 1, gg = 1;
        for (int i = 0; i < Wc; i++) f *= phi[i*b + x[c*Wc+i]]; for (int i = 0; i < Ws; i++) gg *= psi[i*b + y[c*Ws+i]];
        if (cc){ f = conj(f); gg = conj(gg); } P *= f; W *= gg; }
      cx t = ecoef[e]*W*(P - Dcache[2*e]); double proj = creal(conj(u)*t);
      int p = epair[e]; ll h[4] = {0, pr[p], ps[p]*bmu, pr[p]+ps[p]*bmu}; (void)h;
      ll first = e; /* n from position in pair block */
      pbd[p] += W*(P - Dcache[2*e]) / (double)N0;
      byk[kap[e]] += proj; cntk[kap[e]] += ecoef[e];
      (void)first; }
    /* n mod b and top digit need n: recompute by walking pairs */
    ll e = 0;
    for (int p = 0; p < npairs; p++){ ll h[4] = {0, pr[p], ps[p]*bmu, pr[p]+ps[p]*bmu};
      ll lo = Jlo, hi = Jhi; for (int c = 0; c < 4; c++){ if (Jlo - h[c] > lo) lo = Jlo - h[c]; if (Jhi - h[c] < hi) hi = Jhi - h[c]; }
      for (ll n = lo; n < hi; n++, e++){
        const unsigned char *x = (NUL ? Xn : Xd) + e*4*Wc, *y = Yd + e*4*Ws; cx P = 1, W = 1;
        for (int c = 0; c < 4; c++){ int cc = (c == 1 || c == 2); cx f = 1, gg = 1;
          for (int i = 0; i < Wc; i++) f *= phi[i*b + x[c*Wc+i]]; for (int i = 0; i < Ws; i++) gg *= psi[i*b + y[c*Ws+i]];
          if (cc){ f = conj(f); gg = conj(gg); } P *= f; W *= gg; }
        double proj = creal(conj(u)*ecoef[e]*W*(P - Dcache[2*e]));
        bymod[n % b] += proj; cntmod[n % b] += ecoef[e]; int top = (int)(n / Jlo); bytop[top] += proj; cnttop[top] += ecoef[e]; } }
    printf("share of |Delta| (projection on its phase) by kappa: k=0 %.4f (mass %.4f)  k=1 %.4f (mass %.4f)\n", byk[0]/cabs(d0), cntk[0], byk[1]/cabs(d0), cntk[1]);
    printf("by n mod b:"); for (int i = 0; i < b; i++) printf(" %d:%.3f(%.3f)", i, bymod[i]/cabs(d0), cntmod[i]); printf("\n");
    printf("by top digit of n:"); for (int i = 1; i < b; i++) printf(" %d:%.3f(%.3f)", i, bytop[i]/cabs(d0), cnttop[i]); printf("\n");
    for (int p = 0; p < npairs; p++) printf("pair r=%lld s=%lld w=%.4f |B-D|=%.5e proj=%.5e\n", pr[p], ps[p], pw[p]/Wtot, cabs(pbd[p]), creal(conj(u)*pbd[p])*pw[p]/Wtot/cabs(d0));
    return 0;
  }

  if (!strcmp(mode, "cylscan")){   /* all digit patterns on the bottom k (and top k) window positions, k <= KMAX; real and null */
    int KMAX = atoi(argv[6]); const char *out = argv[7]; double best = -1; int bk = 0, bpat = 0, btop = 0;
    for (int top = 0; top < 2; top++) for (int k = 1; k <= KMAX; k++){
      int np = 1; for (int t = 0; t < k; t++) np *= b;
      for (int pat = 0; pat < np; pat++){
        ones(); int pp = pat;
        for (int t = 0; t < k; t++){ int j = top ? Wc - k + t : t; int d0 = pp % b; pp /= b; for (int dd = 0; dd < b; dd++) phi[j*b+dd] = dd == d0; }
        dfresh = 1; cx dr = evalg(0, 0); cx sB = lastB, sD = lastD, sDs = lastDs, sDc = lastDc; double spt = lastPt;
        dfresh = 0; cx dn = evalg(1, 0); dfresh = 1;
        printf("cyl %s k=%d pat=%d |Delta|=%.6e avgB=%.4e avgD=%.4e |Dsamp|=%.4e |Dcarry|=%.4e maxpt=%.4e | null |Delta|=%.6e\n",
               top ? "top" : "bottom", k, pat, cabs(dr), cabs(sB), cabs(sD), cabs(sDs), cabs(sDc), spt, cabs(dn));
        if (cabs(dr) > best){ best = cabs(dr); bk = k; bpat = pat; btop = top; } } }
    ones(); int pp = bpat; for (int t = 0; t < bk; t++){ int j = btop ? Wc - bk + t : t; int d0 = pp % b; pp /= b; for (int dd = 0; dd < b; dd++) phi[j*b+dd] = dd == d0; }
    dfresh = 1; cx d = evalg(0, 0); char tag[96]; snprintf(tag, sizeof tag, "CYLBEST %s k=%d pat=%d", btop ? "top" : "bottom", bk, bpat); report(tag, d);
    dump(out, cabs(d)); fflush(stdout);
    return 0;
  }

  if (!strcmp(mode, "setscan")){   /* phi_j = indicator of a digit set S at one window position (bottom 0,1 and top), all S */
    const char *out = argv[6]; double best = -1; int bj = 0, bS = 0;
    int pos[3] = {0, 1, Wc-1}; int maxsz = getenv("SETMAXSZ") ? atoi(getenv("SETMAXSZ")) : b - 1, npos = getenv("SETNPOS") ? atoi(getenv("SETNPOS")) : 3;
    for (int pi = 0; pi < npos; pi++) for (int S = 1; S < (1<<b) - 1; S++){
      if (__builtin_popcount(S) > maxsz) continue;
      int j = pos[pi]; ones(); for (int dd = 0; dd < b; dd++) phi[j*b+dd] = (S >> dd) & 1;
      dfresh = 1; cx dr = evalg(0, 0); cx sB = lastB, sD = lastD, sDs = lastDs, sDc = lastDc;
      dfresh = 0; cx dn = evalg(1, 0); dfresh = 1;
      printf("set pos=%d S=%d |Delta|=%.6e avgB=%.4e avgD=%.4e |Dsamp|=%.4e |Dcarry|=%.4e | null |Delta|=%.6e\n",
             j, S, cabs(dr), cabs(sB), cabs(sD), cabs(sDs), cabs(sDc), cabs(dn));
      if (cabs(dr) > best){ best = cabs(dr); bj = j; bS = S; } }
    ones(); for (int dd = 0; dd < b; dd++) phi[bj*b+dd] = (bS >> dd) & 1;
    dfresh = 1; cx d = evalg(0, 0); char tag[96]; snprintf(tag, sizeof tag, "SETBEST pos=%d S=%d", bj, bS); report(tag, d);
    dump(out, cabs(d)); return 0;
  }
  fprintf(stderr, "unknown mode\n"); return 1;
}
