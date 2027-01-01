/* S2L-A1 test T3: the primitive dyadic levels (Case B) in an exact complete-modulus toy.
   Toy: n uniform mod b^K; the two words are the K low digits of n^2 and of n^3 (positions 0..K-1);
   bottom = positions < w, remaining guard = [w, G), core = [G, K). Test F = prod_{j,i} f_{j,i}(digit_i(n^j)).
   Frequencies t = k/b^K with l-adic depth <= w and 2-adic depth x. Level d = x - w. Case B = levels d > G - w.
   C_B(F) = sum over Case-B frequency pairs of hat(Phi_2) hat(Phi_3) E_n e(t_2 n^2 + t_3 n^3)
          = E_n[Phi_2^(K) Phi_3^(K)] - E_n[Phi_2^(G) Phi_3^(G)],  Phi^(x)(X) = E[Phi(X') | X' = X mod 2^x l^w].
   (In the true setting the model's share of a Case-B coefficient is below H^4 B b^(-W); the toy has no model.)
   Per level d: C_d = E^(w+d) - E^(w+d-1) (exact, by a digit dynamic programme), and for d <= dchain the chain:
     S_d   = sum_{a prim} mid(a) core(a) E2(a)      (must equal C_d: the bottom orthogonality (35), signed)
     abs_d = sum_{a prim} |mid core E2|             (>= |C_d|)
     lvl_d = 2.2 * 2^(-(d-2w)_+/4) * sum_{a prim} |mid|   (the bound used in Part 3 with |core| <= 1; >= abs_d)
     lift_d = the dyadic-lift bound (22) for sum_a |mid| (>= sum_a |mid|).
   Usage: t3_toy b w Gmin Gmax W dchain families   (K = G + W; families: letters of ABbCDPQR) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <complex.h>
typedef double complex cx;
#define KM 40
#define BM 64
static int b, ell, w, G, K;
static cx f[2][KM][BM];
static int phased[2][KM];
static cx *T2, *T3, *U;
static unsigned long long rng = 88172645463325252ULL;
static double urand(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return (rng >> 11) * (1.0/9007199254740992.0); }
static cx ex(double x) { return cexp(2*M_PI*I*x); }
static long ipow(long a, int e) { long r = 1; while (e-- > 0) r *= a; return r; }

static void setall(double beta) { for (int j = 0; j < 2; j++) for (int i = 0; i < K; i++) { for (int z = 0; z < b; z++) f[j][i][z] = ex(beta*z); phased[j][i] = 1; } }
static void setphase(int j, int i, double x) { for (int z = 0; z < b; z++) f[j][i][z] = ex(x*z); phased[j][i] = 1; }
/* x_i = c b^i / 2^h mod 1, exactly */
static double dyad(long c, int i, int h) { long m = 1L << h, r = c % m; for (int k = 0; k < i; k++) r = r * b % m; return (double)r / m; }

/* build test (family, idx); return 0 when idx is out of range */
static int build(char fam, int idx) {
  if (fam == 'A') { /* common beta, T empty */
    int n1 = 256, n2 = b - 1; if (idx >= n1 + n2) return 0;
    setall(idx < n1 ? idx/256.0 : (double)(idx - n1)/(b - 1)); return 1; }
  if (fam == 'B' || fam == 'b') { /* chi = 1; T = {G-2,G-1,G} (B) or {G-1,G} (b) on the square: masks e(c b^i z/2^(G+1)) */
    long c = 2L*idx + 1; if (c >= (1L << (G+1)) || idx >= 512 || G < 2) return 0;
    setall(0.0); for (int i = (fam == 'B' ? G-2 : G-1); i <= G; i++) setphase(0, i, dyad(c, i, G+1));
    for (int i = (fam == 'B' ? G-2 : G-1); i <= G; i++) phased[0][i] = 0; /* counted as exceptional */
    return 1; }
  if (fam == 'C') { /* common beta = k/32 with the three witness masks, c in {1,3,5,7,-1} */
    if (idx >= 160 || G < 2) return 0; int k = idx / 5; long cs[5] = {1, 3, 5, 7, (1L << (G+1)) - 1}; long c = cs[idx % 5];
    setall(k/32.0); for (int i = G-2; i <= G; i++) { setphase(0, i, dyad(c, i, G+1)); phased[0][i] = 0; } return 1; }
  if (fam == 'D') { /* random: common beta, t = 1..3 exceptional positions in [0, G] of either word, random unimodular masks */
    if (idx >= 400) return 0; setall(urand()); int t = 1 + idx % 3;
    for (int s = 0; s < t; s++) { int j = urand() < 0.5 ? 0 : 1; int i = (int)(urand()*(G+1)); if (i >= K) i = K-1;
      for (int z = 0; z < b; z++) f[j][i][z] = ex(urand()); phased[j][i] = 0; }
    return 1; }
  if (fam == 'P') { /* per-position (outside the class): e(-n^2/2^F) built on the square, F = G+2 */
    if (idx > 0) return 0; int F = G + 2; setall(0.0); for (int i = 0; i < F && i < K; i++) setphase(0, i, 1.0 - dyad(1, i, F)); return 1; }
  if (fam == 'Q') { /* per-position (outside the class): e(-n^3/2^F) built on the cube, F = G+2, G+3 */
    if (idx > 1) return 0; int F = G + 2 + idx; setall(0.0); for (int i = 0; i < F && i < K; i++) setphase(1, i, 1.0 - dyad(1, i, F)); return 1; }
  if (fam == 'R') { /* per-position (outside the class): every guard atom = 1 at one level-(G-w+1) frequency pair a* */
    if (idx >= 6) return 0; int d = G - w + 1; long as[6][2] = {{1,0},{0,1},{1,1},{1,3},{3,1},{1,(1L<<d)-1}};
    setall(0.0); long ab[2] = {as[idx][0] % (1L << d), as[idx][1] % (1L << d)};
    for (int j = 0; j < 2; j++) for (int i = 0; i < G && i < K; i++) { /* b^i t with t = a/(2^d b^w): dyadic for i >= w */
      double x; if (i >= w) x = dyad(ab[j], i - w, d); else x = 0.0; setphase(j, i, x); }
    return 1; }
  return 0;
}

/* Phi^(K,w) table for word j: T[s] = M * (1/b^K) sum over digit strings with sum z_i b^i = s mod M of prod f */
static void dp(int j, long M, cx *T) {
  memset(T, 0, M*sizeof(cx)); T[0] = 1; long bi = 1 % M;
  for (int i = 0; i < K; i++) {
    memset(U, 0, M*sizeof(cx));
    for (long s = 0; s < M; s++) { cx v = T[s]; if (v == 0) continue; v /= b; long t = s;
      for (int z = 0; z < b; z++) { U[t] += f[j][i][z]*v; t += bi; if (t >= M) t -= M; } }
    memcpy(T, U, M*sizeof(cx)); bi = bi * b % M;
  }
  for (long s = 0; s < M; s++) T[s] *= (double)M;
}
static cx Eprod(long M) { cx acc = 0; for (long n = 0; n < M; n++) { long n2 = n*n % M; long n3 = n2*n % M; acc += T2[n2]*T3[n3]; } return acc / (double)M; }

/* evaluate C_B and the levels; Cd[d] for d = x - w, x in (G, K] */
static cx evalB(long lw, cx *Cd) {
  long M = (1L << K) * lw; dp(0, M, T2); dp(1, M, T3);
  cx Ex[KM+1]; long Mx = M;
  for (int x = K; x >= G; x--) { Ex[x] = Eprod(Mx); if (x > G) { long h = Mx/2; for (long s = 0; s < h; s++) { T2[s] = 0.5*(T2[s] + T2[s+h]); T3[s] = 0.5*(T3[s] + T3[s+h]); } Mx = h; } }
  for (int x = G+1; x <= K; x++) Cd[x - w] = Ex[x] - Ex[x-1];
  return Ex[K] - Ex[G];
}

static cx lastS;
static void chain(int d, long lw, double *S_err, double *absd, double *lvl, double *SL, double *liftb, double *maxE2) {
  long D = 1L << d; long bw = lw == 1 ? 1 : ipow(b, w);
  cx *mid[2], *cor[2];
  for (int j = 0; j < 2; j++) { mid[j] = malloc(D*sizeof(cx)); cor[j] = malloc(D*sizeof(cx));
    cx *atom = malloc(D*sizeof(cx));
    for (long a = 0; a < D; a++) { mid[j][a] = 1; cor[j][a] = 1; }
    for (int i = w; i < K; i++) {
      for (long c = 0; c < D; c++) { cx s = 0; for (int z = 0; z < b; z++) s += f[j][i][z]*ex(-(double)c*z/D); atom[c] = s/b; }
      for (long a = 0; a < D; a++) { long c = a; for (int k = w; k < i; k++) c = c * b % D; if (i < G) mid[j][a] *= atom[c]; else cor[j][a] *= atom[c]; }
    }
    free(atom); }
  /* E2(a2,a3) = E_{n mod b^w 2^d} g2 g3 e((a2 u + a3 v)/2^d) */
  cx *H = calloc(D*D, sizeof(cx)), *Hv = calloc(D*D, sizeof(cx));
  long N = bw * D;
  for (long n = 0; n < N; n++) {
    __int128 n2 = (__int128)n*n, n3 = n2*n;
    long z2 = (long)(n2 % bw), z3 = (long)(n3 % bw), u = (long)((n2 / bw) % D), v = (long)((n3 / bw) % D);
    cx g = 1; long y2 = z2, y3 = z3; for (int i = 0; i < w; i++) { g *= f[0][i][y2 % b]*f[1][i][y3 % b]; y2 /= b; y3 /= b; }
    H[u*D + v] += g;
  }
  cx *tw = malloc(D*sizeof(cx)); for (long r = 0; r < D; r++) tw[r] = ex((double)r/D);
  for (long u = 0; u < D; u++) for (long a3 = 0; a3 < D; a3++) { cx s = 0; for (long v = 0; v < D; v++) s += H[u*D+v]*tw[(a3*v) % D]; Hv[u*D+a3] = s; }
  cx S = 0; double ab = 0, sl = 0, mx = 0;
  for (long a2 = 0; a2 < D; a2++) for (long a3 = 0; a3 < D; a3++) {
    if (((a2 | a3) & 1) == 0) continue;
    cx e2 = 0; for (long u = 0; u < D; u++) e2 += Hv[u*D+a3]*tw[(a2*u) % D]; e2 /= (double)N;
    cx term = mid[0][a2]*cor[0][a2]*mid[1][a3]*cor[1][a3]*e2;
    S += term; ab += cabs(term); sl += cabs(mid[0][a2])*cabs(mid[1][a3]); if (cabs(e2) > mx) mx = cabs(e2);
  }
  /* lift bound (22) per word: positions w..G-1 (jj of them), fibres of size 2 for the first min(jj,d) */
  double lb = 1; int jj = G - w;
  for (int j = 0; j < 2; j++) { double p = pow(2.0, d > jj ? d - jj : 0); for (int r = 0; r < (jj < d ? jj : d); r++) p *= phased[j][w + r] ? 1 + sqrt(2.0)/b : sqrt(2.0); lb *= p; }
  *S_err = cabs(S); *absd = ab; *SL = sl; *liftb = lb; *maxE2 = mx; *lvl = 2.2*pow(2, -fmax(0, d - 2.0*w)/4)*sl;
  lastS = S; /* signed S_d, compared with C_d by the caller */
  free(H); free(Hv); free(tw); for (int j = 0; j < 2; j++) { free(mid[j]); free(cor[j]); }
}

int main(int argc, char **argv) {
  if (argc < 8) return 1;
  b = atoi(argv[1]); ell = b/2; w = atoi(argv[2]); int Gmin = atoi(argv[3]), Gmax = atoi(argv[4]), W = atoi(argv[5]), dchain = atoi(argv[6]);
  const char *fams = argv[7];
  long lw = ipow(ell, w);
  long Mmax = (1L << (Gmax + W)) * lw;
  T2 = malloc(Mmax*sizeof(cx)); T3 = malloc(Mmax*sizeof(cx)); U = malloc(Mmax*sizeof(cx));
  for (G = Gmin; G <= Gmax; G++) {
    K = G + W;
    for (const char *fp = fams; *fp; fp++) {
      char fam = *fp; double best = -1; int bidx = -1; int cnt = 0;
      cx Cd[KM+1], bestCd[KM+1];
      rng = 88172645463325252ULL ^ (unsigned long long)(b*1000 + G*10 + w);
      for (int idx = 0; ; idx++) {
        if (!build(fam, idx)) break; cnt++;
        cx cb = evalB(lw, Cd);
        if (cabs(cb) > best) { best = cabs(cb); bidx = idx; memcpy(bestCd, Cd, sizeof(Cd)); }
      }
      if (cnt == 0) continue;
      printf("b %d w %d G %d K %d fam %c n %d  max|C_B| %.4e  (x2^(G/2) %.3f)  idx %d\n", b, w, G, K, fam, cnt, best, best*pow(2, G/2.0), bidx);
      /* rebuild the argmax (family D uses the generator: replay) */
      rng = 88172645463325252ULL ^ (unsigned long long)(b*1000 + G*10 + w);
      for (int idx = 0; idx <= bidx; idx++) build(fam, idx);
      printf("   levels |C_d|:");
      for (int d = G - w + 1; d <= K - w; d++) printf(" d%d=%.2e", d, cabs(bestCd[d]));
      printf("\n");
      for (int d = G - w + 1; d <= K - w && d <= dchain; d++) {
        double se, ab, lv, sl, lb, mx; chain(d, lw, &se, &ab, &lv, &sl, &lb, &mx);
        double err = cabs(lastS - bestCd[d]);
        printf("   chain d=%d: |S_d-C_d| %.1e  |C_d| %.3e <= abs %.3e <= lvl %.3e  [%s]  sumL %.3f <= lift %.3f [%s]  maxE2 %.3f\n",
               d, err, cabs(bestCd[d]), ab, lv, (cabs(bestCd[d]) <= ab*(1+1e-9)+1e-13 && ab <= lv*(1+1e-9)) ? "OK" : "VIOLATED",
               sl, lb, sl <= lb*(1+1e-9) ? "OK" : "VIOLATED", mx);
      }
      fflush(stdout);
    }
  }
  return 0;
}
