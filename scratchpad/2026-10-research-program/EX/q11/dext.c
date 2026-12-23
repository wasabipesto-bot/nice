/* dext.c -- Q11 test of Lemma D' (Theorem D for the base-point translate and for the block translate).
   Setting of EX/Q-CUBES-TWOSIDED.md sections 2-3 at small b, D given, J = [b^(L-1), b^L).
   For every shift pair (r,s), every n in J(r,s):
     x = floor(n^3/b^mu) mod M3, z0 = n^3 mod b^mu, E_c = (n+h_c)^3 - n^3, a_c = floor((z0+E_c)/b^mu) mod M3.
     B     : prod_c F^(c)(x + a_c)        (checked against floor((n+h_c)^3/b^mu) mod M3 directly)
     Dnat  : E_v prod_c F^(c)(v + a_c)     (base point uniform, carry-in actual)       = A_mu of (67)
     Dorig : z uniform in [0,b^mu)         (base point and carry-in uniform)           = A_0 = the report's D
     DB    : only the h window digits [w, w+h) of the base point uniform, all else actual
   Theorem D bound 4(2+ln H) Gamma^(1/2) max|A1hat| with Gamma = H^3 sum p^2, p the law of
   (floor((z+E_c)/b^(mu+w)) mod H)_(c=2,3,4) under the joint law of (n, z) of each variant.
   Checked: E_n |inner(n)| <= bound (Theorem D holds for every weight |w(n)| <= 1, so for the worst one).
   Usage: dext b L D h fam seed      fam 0: block e(d^2/b) at corner functions, all else 1
                                     fam 1: block e(d^2/b), all else random unimodular
                                     fam 2: all random unimodular (control, no flat block)
   Build: cc -O2 -o dext dext.c -lm                                                              */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <complex.h>
typedef __int128 i128; typedef long long ll; typedef double complex cx;

static int b, L, D, mu, W, h, fam;
static ll bmu, M3, H;
static cx *phi;
static unsigned long long sm;
static unsigned long long sm64(void){ unsigned long long z = (sm += 0x9E3779B97F4A7C15ULL); z = (z ^ (z>>30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z>>27)) * 0x94D049BB133111EBULL; return z ^ (z>>31); }
static double u01(void){ return (sm64() >> 11) * (1.0/9007199254740992.0); }
static ll ipow(ll x, int e){ ll r = 1; while (e-- > 0) r *= x; return r; }
static i128 fdiv(i128 a, i128 m){ i128 q = a / m; if ((a % m) < 0) q--; return q; }
static i128 md(i128 a, i128 m){ a %= m; if (a < 0) a += m; return a; }

static cx Fval(ll x){ cx v = 1; for (int i = 0; i < W; i++){ v *= phi[i*b + (int)(x % b)]; x /= b; } return v; }
static cx box(ll x, const ll *a){ /* corners x + a_c mod M3, conj at 2,3 */
  cx f1 = Fval(x), f2 = Fval((ll)md((i128)x + a[1], M3)), f3 = Fval((ll)md((i128)x + a[2], M3)), f4 = Fval((ll)md((i128)x + a[3], M3));
  return f1 * conj(f2) * conj(f3) * f4; }
/* E_v prod_c F^(c)(v + a_c), digit DP with carries of corners 2,3,4 */
static cx dp(const ll *a){
  int g[3][64]; for (int c = 0; c < 3; c++){ ll y = a[c+1]; for (int i = 0; i < W; i++){ g[c][i] = (int)(y % b); y /= b; } }
  cx st[8], nx[8]; for (int k = 0; k < 8; k++) st[k] = 0; st[0] = 1;
  for (int i = 0; i < W; i++){
    for (int k = 0; k < 8; k++) nx[k] = 0;
    const cx *p = phi + i*b;
    for (int k = 0; k < 8; k++){ if (st[k] == 0) continue;
      for (int d = 0; d < b; d++){
        int s2 = d + g[0][i] + (k & 1), s3 = d + g[1][i] + ((k >> 1) & 1), s4 = d + g[2][i] + ((k >> 2) & 1);
        int nk = (s2 >= b) | ((s3 >= b) << 1) | ((s4 >= b) << 2);
        nx[nk] += st[k] * p[d] * conj(p[s2 % b]) * conj(p[s3 % b]) * p[s4 % b];
      } }
    for (int k = 0; k < 8; k++) st[k] = nx[k] / b;
  }
  cx t = 0; for (int k = 0; k < 8; k++) t += st[k]; return t; }

/* law accumulation: value triple v[3] in Z/H, add prob */
static double *pacc;
static void addp(ll v2, ll v3, ll v4, double pr){ pacc[(v2 * H + v3) * H + v4] += pr; }
/* variable z uniform on [0, Z): value_c = base_c + [z >= th_c]; th_c in (0, Z] */
static void addthr(const ll *base, const ll *th, ll Z, double wt){
  ll cut[5] = {0, th[0], th[1], th[2], Z}; /* sort middle */
  for (int i = 1; i < 4; i++) for (int j = i+1; j < 4; j++) if (cut[j] < cut[i]){ ll t = cut[i]; cut[i] = cut[j]; cut[j] = t; }
  for (int sgm = 0; sgm < 4; sgm++){ ll lo = cut[sgm], hi = cut[sgm+1]; if (hi <= lo) continue;
    ll v[3]; for (int c = 0; c < 3; c++) v[c] = ((base[c] + (lo >= th[c])) % H + H) % H;
    addp(v[0], v[1], v[2], wt * (double)(hi - lo) / (double)Z); } }

int main(int argc, char **argv){
  if (argc < 7){ fprintf(stderr, "usage: dext b L D h fam seed\n"); return 1; }
  b = atoi(argv[1]); L = atoi(argv[2]); D = atoi(argv[3]); h = atoi(argv[4]); fam = atoi(argv[5]); sm = strtoull(argv[6], 0, 10) * 7919 + 17;
  mu = L - D - 3; W = L + 5*D + 3; if (mu < 0){ fprintf(stderr, "mu<0\n"); return 1; }
  bmu = ipow(b, mu); M3 = ipow(b, W); H = ipow(b, h);
  ll R = ipow(b, D), S0 = R, Jlo = ipow(b, L-1), Jhi = ipow(b, L), N0 = Jhi - Jlo;
  phi = malloc(sizeof(cx) * W * b); pacc = malloc(sizeof(double) * H * H * H);
  cx *phi_rand = malloc(sizeof(cx) * W * b);
  for (int i = 0; i < W*b; i++) phi_rand[i] = cexp(2*M_PI*I*u01());
  if (argc > 7){ /* brute-force check of dp() against the definition, a few n, first pair */
    for (int i = 0; i < W*b; i++) phi[i] = phi_rand[i];
    ll r = 1, s = 1, hc[4] = {0, 1, bmu, 1 + bmu}; double worstd = 0; (void)r; (void)s;
    for (ll n = Jlo; n < Jlo + 3; n++){ i128 nn = n, n3 = nn*nn*nn; i128 z0 = n3 % bmu; ll a[4];
      for (int c = 0; c < 4; c++){ i128 m = nn + hc[c]; a[c] = (ll)md(fdiv(z0 + (m*m*m - n3), bmu), M3); }
      cx bf = 0; for (ll v = 0; v < M3; v++) bf += box(v, a); bf /= M3;
      cx d = dp(a); if (cabs(bf - d) > worstd) worstd = cabs(bf - d); }
    printf("CHECK dp vs brute force over v (3 values of n, r=s=1): max |diff| = %.3e\n", worstd); return 0; }
  int npos = W - h + 1;
  double worst[3] = {0,0,0}; /* worst ratio |D|/bound over variants Dnat, Dorig, DB (flat block fams) */
  double sumW = 0;
  cx *avDB = calloc(npos, sizeof(cx)), *avB = calloc(npos, sizeof(cx)), *avDn = calloc(npos, sizeof(cx)), *avDo = calloc(npos, sizeof(cx));
  int checkfail = 0, carryfail = 0;
  printf("# dext b=%d L=%d D=%d mu=%d W=%d h=%d fam=%d seed=%s N0=%lld\n", b, L, D, mu, W, h, fam, argv[6], N0);
  for (int w0 = 0; w0 < npos; w0++){
    /* family: flat block at window digits [w0, w0+h) */
    for (int i = 0; i < W; i++) for (int d = 0; d < b; d++){
      cx v = (fam == 0) ? 1 : phi_rand[i*b + d];
      if (fam != 2 && i >= w0 && i < w0 + h) v = cexp(2*M_PI*I*(double)(d*d % b)/b);
      phi[i*b + d] = v; }
    /* max |A1hat| */
    double amax = 0;
    for (ll xi = 0; xi < H; xi++){ cx s = 0; for (ll t = 0; t < H; t++){ cx a = 1; ll y = t; for (int i = 0; i < h; i++){ a *= phi[(w0+i)*b + (int)(y % b)]; y /= b; } s += a * cexp(-2*M_PI*I*(double)(xi*t % H)/H); } s /= H; if (cabs(s) > amax) amax = cabs(s); }
    ll Bw = ipow(b, w0); i128 BB = (i128)bmu * Bw; /* b^(mu+w0) */
    for (ll r = 1; r < R; r++) for (ll s = -(S0-1); s <= S0-1; s++){ if (!s) continue;
      double wrs = (1.0 - (double)r/R) * (1.0 - (double)llabs(s)/S0);
      ll hc[4] = {0, r, s*bmu, r + s*bmu};
      ll lo = Jlo, hi = Jhi; for (int c = 0; c < 4; c++){ if (Jlo - hc[c] > lo) lo = Jlo - hc[c]; if (Jhi - hc[c] < hi) hi = Jhi - hc[c]; }
      ll nI = hi - lo; if (nI <= 0) continue;
      double sabs[3] = {0,0,0}; double G[3];
      cx sB = 0, sDn = 0, sDo = 0, sDB = 0;
      for (int var = 0; var < 3; var++){
        memset(pacc, 0, sizeof(double) * H * H * H);
        for (ll n = lo; n < hi; n++){
          i128 nn = n, n3 = nn*nn*nn; i128 E[4];
          for (int c = 0; c < 4; c++){ i128 m = nn + hc[c]; E[c] = m*m*m - n3; }
          if (var == 0){ /* Dnat: z = z0 + v0 b^mu, v0 uniform < b^w0 */
            ll A[3], base[3], th[3];
            i128 z0 = n3 % bmu;
            for (int c = 1; c < 4; c++){ i128 Ac = fdiv(z0 + E[c], bmu); i128 Am = md(Ac, Bw);
              base[c-1] = (ll)md(fdiv(Ac, Bw), H); th[c-1] = (Am == 0) ? Bw : Bw - (ll)Am; A[c-1] = 0; }
            addthr(base, th, Bw, 1.0 / nI);
          } else if (var == 1){ /* Dorig: z uniform on [0, b^(mu+w0)) */
            ll base[3], th[3];
            for (int c = 1; c < 4; c++){ i128 Em = md(E[c], BB); base[c-1] = (ll)md(fdiv(E[c], BB), H); th[c-1] = (Em == 0) ? (ll)BB : (ll)(BB - Em); }
            /* z range may exceed ll for big sizes; here BB fits */
            addthr(base, th, (ll)BB, 1.0 / nI);
          } else { /* DB: z = n^3 mod b^(mu+w0) actual */
            i128 z = n3 % BB; ll v[3];
            for (int c = 1; c < 4; c++) v[c-1] = (ll)md(fdiv(z + E[c], BB), H);
            addp(v[0], v[1], v[2], 1.0 / nI);
          }
          /* inner values */
          ll x = (ll)((n3 / bmu) % M3); i128 z0 = n3 % bmu; ll a[4], a0[4];
          for (int c = 0; c < 4; c++) a[c] = (ll)md(fdiv(z0 + E[c], bmu), M3);
          cx inner;
          if (var == 0){ inner = dp(a);
            { /* B, with direct check */
              cx bx = box(x, a); cx direct = 1;
              for (int c = 0; c < 4; c++){ i128 m = nn + hc[c]; ll X = (ll)((m*m*m / bmu) % M3); cx f = Fval(X); direct *= (c == 1 || c == 2) ? conj(f) : f; }
              if (cabs(bx - direct) > 1e-9) checkfail++;
              sB += bx; sDn += inner; }
          } else if (var == 1){
            ll rho2 = (ll)md(E[1], bmu), rho3 = (ll)md(E[2], bmu), rho4 = (ll)md(E[3], bmu);
            if (rho3 != 0 || rho4 != rho2) carryfail++;
            for (int c = 0; c < 4; c++) a0[c] = (ll)md(fdiv(E[c], bmu), M3);
            cx i0 = dp(a0); ll a1[4] = {a0[0], (ll)md((i128)a0[1] + 1, M3), a0[2], (ll)md((i128)a0[3] + 1, M3)};
            cx i1 = dp(a1); double p1 = (double)rho2 / (double)bmu;
            inner = (1 - p1) * i0 + p1 * i1;
            sDo += inner;
          } else {
            /* block digits [w0, w0+h) of x replaced by t */
            ll top = x / (Bw * H), low = x % Bw; cx acc = 0;
            for (ll t = 0; t < H; t++){ ll xp = (top * H + t) * Bw + low; acc += box(xp, a); }
            inner = acc / H; sDB += inner;
          }
          sabs[var] += cabs(inner);
        }
        double s2 = 0; for (ll i = 0; i < H*H*H; i++) s2 += pacc[i]*pacc[i];
        G[var] = (double)H*H*H * s2;
      }
      for (int var = 0; var < 3; var++){
        double bound = 4 * (2 + log((double)H)) * sqrt(G[var]) * amax;
        double ratio = (sabs[var] / nI) / bound;
        if (fam != 2 && ratio > worst[var]) worst[var] = ratio;
        printf("w=%d r=%lld s=%lld var=%s E|inner|=%.6f Gamma=%.4f maxA=%.5f bound=%.4f ratio=%.4f\n", w0, r, s,
               var == 0 ? "Dnat" : var == 1 ? "Dorig" : "DB", sabs[var]/nI, G[var], amax, bound, ratio);
      }
      avB[w0] += wrs * sB / N0; avDn[w0] += wrs * sDn / N0; avDo[w0] += wrs * sDo / N0; avDB[w0] += wrs * sDB / N0;
      if (w0 == 0) sumW += wrs;
    }
  }
  printf("SUMMARY b=%d L=%d D=%d h=%d fam=%d: worst ratio Dnat %.4f Dorig %.4f DB %.4f; box check failures %d; carry-identity failures %d\n",
         b, L, D, h, fam, worst[0], worst[1], worst[2], checkfail, carryfail);
  double m1=0,m2=0,m3=0,m4=0,m5=0;
  for (int w0 = 0; w0 < npos; w0++){
    double bdn = cabs(avB[w0]-avDn[w0])/sumW, dnd = cabs(avDn[w0]-avDo[w0])/sumW, bd = cabs(avB[w0]-avDo[w0])/sumW, bdb = cabs(avB[w0]-avDB[w0])/sumW;
    printf("AVG w=%d |B|=%.6f |Dnat|=%.6f |Dorig|=%.6f |DB|=%.6f |B-Dnat|=%.6f |Dnat-Dorig|=%.6f |B-Dorig|=%.6f |B-DB|=%.6f\n", w0,
      cabs(avB[w0])/sumW, cabs(avDn[w0])/sumW, cabs(avDo[w0])/sumW, cabs(avDB[w0])/sumW, bdn, dnd, bd, bdb);
    if (bdn>m1) m1=bdn; if (dnd>m2) m2=dnd; if (bd>m3) m3=bd; if (bdb>m4) m4=bdb; }
  printf("SUMMARY max over w: |B-Dnat| %.6f |Dnat-Dorig| %.6f |B-Dorig| %.6f |B-DB| %.6f\n", m1, m2, m3, m4); (void)m5;
  return 0;
}
