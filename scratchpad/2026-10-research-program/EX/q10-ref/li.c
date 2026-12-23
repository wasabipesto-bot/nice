/* Referee check of Lemma I of Q-CUBES-TWOSIDED.md at H >= 156 (independent code).
   Gamma = H^3 sum_a p(a)^2, p = law of a(n,z) = (floor((z + E_c(n))/b^(mu+varpi)) mod H)_(c=2,3,4), computed exactly
   (for fixed n the z-law has <= 4 atoms).  W(j,k,l) = E_n e(jY + kZ + lC).  Checks:
     (F)  Gamma <= (pi^2 H/(4(N_F+1)))^3 * sum Fejer-weighted |W|^2  and  Gamma <= (13 pi^2/4)^3 sum |W|^2
     (W0) j=k=0!=l: |W| <= T/(12 X |l|) when 12 N_F |rs| < T
     (W1) j=0!=k : |W|^2 <= 5(1+ln q_k)(2/q_k + 1/X + q_k/X^2)
     (W2) j!=0   : Lemma G.
   Usage: li b L D r s h  (all varpi with varpi + h <= window length)          Build: cc -O2 -o li li.c -lm   */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#include <string.h>
typedef __int128 i128; typedef long long ll; typedef double complex cx;
static ll ipow(ll b, int e){ ll r = 1; while (e-- > 0) r *= b; return r; }
static ll gcdll(ll a, ll b){ if (a < 0) a = -a; if (b < 0) b = -b; while (b){ ll t = a % b; a = b; b = t; } return a; }
static i128 md(i128 a, i128 m){ a %= m; if (a < 0) a += m; return a; }

int main(int argc, char **argv){
  int b = atoi(argv[1]), L = atoi(argv[2]), D = atoi(argv[3]); ll r = atoll(argv[4]), s = atoll(argv[5]); int h = atoi(argv[6]);
  int mu = L - D - 3, l3 = 2*L + 4*D, Wn = l3 - mu; ll bmu = ipow(b, mu), u = s*bmu, H = ipow(b, h);
  ll Jlo = ipow(b, L-1), Jhi = ipow(b, L); ll hc[4] = {0, r, u, r+u};
  ll lo = Jlo, hi = Jhi; for (int c = 0; c < 4; c++){ if (Jlo - hc[c] > lo) lo = Jlo - hc[c]; if (Jhi - hc[c] < hi) hi = Jhi - hc[c]; }
  ll X = hi - lo; int NF = (int)(H/12) - 1;
  double *pa = malloc(sizeof(double)*H*H*H); double *y = malloc(sizeof(double)*X), *z = malloc(sizeof(double)*X), *cc = malloc(sizeof(double)*X);
  printf("# b=%d L=%d D=%d mu=%d r=%lld s=%lld h=%d H=%lld X=%lld N_F=%d window=%d\n", b, L, D, mu, r, s, h, H, X, NF, Wn);
  for (int varpi = 0; varpi + h <= Wn; varpi++){
    ll B = ipow(b, mu + varpi); i128 BT = (i128)B * H;     /* b^mu T */
    ll T = ipow(b, varpi + h);
    memset(pa, 0, sizeof(double)*H*H*H);
    for (ll n = lo; n < hi; n++){ i128 nn = n, n3 = nn*nn*nn; i128 E[4];
      for (int c = 0; c < 4; c++){ i128 m = nn + hc[c]; E[c] = m*m*m - n3; }
      /* atoms in z */
      ll th[5]; int nt = 0; th[nt++] = 0; ll rho[4]; i128 q[4];
      for (int c = 1; c < 4; c++){ i128 m = md(E[c], B); rho[c] = (ll)m; q[c] = (E[c] - m) / B; if (rho[c] > 0) th[nt++] = B - rho[c]; }
      th[nt++] = B;
      for (int i = 0; i < nt; i++) for (int j = i+1; j < nt; j++) if (th[j] < th[i]){ ll t = th[i]; th[i] = th[j]; th[j] = t; }
      for (int i = 0; i + 1 < nt; i++){ if (th[i+1] == th[i]) continue; ll z0 = th[i]; ll a[3];
        for (int c = 1; c < 4; c++) a[c-1] = (ll)md(q[c] + ((rho[c] > 0 && z0 >= B - rho[c]) ? 1 : 0), H);
        pa[(a[0]*H + a[1])*H + a[2]] += (double)(th[i+1] - th[i]) / (double)B; }
      ll idx = n - lo;
      y[idx] = (double)md(E[1], BT) / (double)BT; z[idx] = (double)md(E[2], BT) / (double)BT;
      cc[idx] = (double)md(E[3] - E[1] - E[2], BT) / (double)BT; }
    double sp2 = 0; for (ll i = 0; i < H*H*H; i++){ double p = pa[i] / X; sp2 += p*p; }
    double Gam = (double)H*H*H*sp2;
    double sumW2 = 0, sumF = 0, w0 = 0, w1 = 0, w2 = 0;
    int w0ok = (12.0*NF*llabs(r*s) < T);
    cx *ey = malloc(sizeof(cx)*X), *ez = malloc(sizeof(cx)*X), *ec = malloc(sizeof(cx)*X), *base = malloc(sizeof(cx)*X), *cur = malloc(sizeof(cx)*X);
    for (ll i = 0; i < X; i++){ ey[i] = cexp(2*M_PI*I*y[i]); ez[i] = cexp(2*M_PI*I*z[i]); ec[i] = cexp(2*M_PI*I*cc[i]); }
    for (int j = -NF; j <= NF; j++) for (int k = -NF; k <= NF; k++){
      for (ll i = 0; i < X; i++) base[i] = cexp(2*M_PI*I*(j*y[i] + k*z[i]));
      for (ll i = 0; i < X; i++){ cur[i] = base[i] * cpow(ec[i], -NF); }
      for (int l = -NF; l <= NF; l++){
        cx S = 0; for (ll i = 0; i < X; i++){ S += cur[i]; cur[i] *= ec[i]; }
        double W = cabs(S) / X; double W2 = W*W;
        sumW2 += W2; sumF += (1.0 - fabs(j)/(NF+1.0))*(1.0 - fabs(k)/(NF+1.0))*(1.0 - fabs(l)/(NF+1.0))*W2;
        if (j == 0 && k == 0 && l != 0 && w0ok){ double bd = (double)T/(12.0*X*abs(l)); if (W/bd > w0) w0 = W/bd; }
        if (j == 0 && k != 0){ ll g = gcdll(T, 3*k*s); double qk = (double)(T/g);
          double bd = 5*(1+log(qk))*(2/qk + 1.0/X + qk/((double)X*X)); if (W2/bd > w1) w1 = W2/bd; }
        if (j != 0){ double al = 3.0*j*r/((double)BT); ll g = gcdll(T, 3*k*s); double qq = (k == 0) ? 1 : (double)(T/g);
          double rho_ = 2*fabs(al)*X;
          double bd = (4*qq*rho_ + 1)*sqrt(2/qq)*(12 + 2.26/sqrt(fabs(al)) + 5.1*qq*(1+log(qq)))/X; if (W/bd > w2) w2 = W/bd; }
      } }
    double kF = M_PI*M_PI*H/(4.0*(NF+1)); double bF = kF*kF*kF*sumF, b13 = pow(13*M_PI*M_PI/4, 3)*sumW2;
    printf("varpi=%2d T=b^%d Gamma=%.5f  sum|W|^2=%.5f  Gamma/FejerBound=%.4e  Gamma/(33004 sum|W|^2)=%.4e  W0ok=%d max W0 ratio=%.4f  max W1 ratio=%.4f  max W2 ratio=%.4f\n",
           varpi, varpi + h, Gam, sumW2, Gam/bF, Gam/b13, w0ok, w0, w1, w2);
    fflush(stdout);
    free(ey); free(ez); free(ec); free(base); free(cur);
  }
  return 0;
}
