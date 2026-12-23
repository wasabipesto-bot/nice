/* rsign.c -- Q11 test of Lemma N2 (random signs off the attained window values break (CT)).
   g = 1 on V0 = { floor(m^3/b^mu) mod M3 : m in J }, independent signs +-1 elsewhere; the same g at the four corners;
   square weight 1. Computes, for several sign seeds: avg B, avg D (exact: D_{r,s} = N0^-1 sum_{n in J(r,s)} E_{z0,v} prod g),
   and the quantities of the second-moment bound: |V0|/M3, Pr(a_3 = 0 mod M3), Pr(a_4 = 0 mod M3), 4/M3.
   Usage: rsign b L D nseeds.   Build: cc -O2 -o rsign rsign.c -lm                                              */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
typedef __int128 i128; typedef long long ll;
static ll ipow(ll x, int e){ ll r = 1; while (e-- > 0) r *= x; return r; }
static i128 fdiv(i128 a, i128 m){ i128 q = a / m; if ((a % m) < 0) q--; return q; }
static i128 md(i128 a, i128 m){ a %= m; if (a < 0) a += m; return a; }
static unsigned long long sm;
static unsigned long long sm64(void){ unsigned long long z = (sm += 0x9E3779B97F4A7C15ULL); z = (z ^ (z>>30)) * 0xBF58476D1CE4E5B9ULL; z = (z ^ (z>>27)) * 0x94D049BB133111EBULL; return z ^ (z>>31); }
int main(int argc, char **argv){
  int b = atoi(argv[1]), L = atoi(argv[2]), D = atoi(argv[3]), ns = atoi(argv[4]);
  int mu = L - D - 3, W = L + 5*D + 3; ll bmu = ipow(b, mu), M3 = ipow(b, W), R = ipow(b, D), S0 = R, Jlo = ipow(b, L-1), Jhi = ipow(b, L), N0 = Jhi - Jlo;
  signed char *g = malloc(M3); unsigned char *inV = calloc(M3, 1);
  ll nV = 0; for (ll m = Jlo; m < Jhi; m++){ i128 mm = m; ll x = (ll)((mm*mm*mm / bmu) % M3); if (!inV[x]){ inV[x] = 1; nV++; } }
  printf("# rsign b=%d L=%d D=%d mu=%d W=%d M3=%lld N0=%lld |V0|=%lld |V0|/M3=%.3e\n", b, L, D, mu, W, M3, N0, nV, (double)nV/M3);
  /* offsets per (r,s,n): a_c for the two carry values; carry prob */
  for (int sd = 1; sd <= ns; sd++){
    sm = 1000003ULL * sd;
    for (ll v = 0; v < M3; v++) g[v] = inV[v] ? 1 : ((sm64() >> 63) ? 1 : -1);
    double Om = 0, avB = 0, avD = 0, pa3 = 0, pa4 = 0, mass = 0;
    for (ll r = 1; r < R; r++) for (ll s = -(S0-1); s <= S0-1; s++){ if (!s) continue;
      double w = (1.0 - (double)r/R) * (1.0 - (double)llabs(s)/S0); Om += w;
      ll hc[4] = {0, r, s*bmu, r + s*bmu}; ll lo = Jlo, hi = Jhi;
      for (int c = 0; c < 4; c++){ if (Jlo - hc[c] > lo) lo = Jlo - hc[c]; if (Jhi - hc[c] < hi) hi = Jhi - hc[c]; }
      double sB = 0, sD = 0, c3 = 0, c4 = 0;
      for (ll n = lo; n < hi; n++){
        i128 nn = n, n3 = nn*nn*nn; i128 E[4]; for (int c = 0; c < 4; c++){ i128 m = nn + hc[c]; E[c] = m*m*m - n3; }
        double pb = 1; for (int c = 0; c < 4; c++){ i128 m = nn + hc[c]; pb *= g[(ll)((m*m*m / bmu) % M3)]; } sB += pb;
        ll q[4]; for (int c = 0; c < 4; c++) q[c] = (ll)md(fdiv(E[c], bmu), M3);
        double p1 = (double)md(E[1], bmu) / (double)bmu;
        for (int k = 0; k < 2; k++){ double wk = k ? p1 : 1 - p1; if (wk == 0) continue;
          ll a2 = (q[1] + k) % M3, a3 = q[2], a4 = (q[3] + k) % M3; double acc = 0;
          for (ll v = 0; v < M3; v++){ ll y2 = v + a2; if (y2 >= M3) y2 -= M3; ll y3 = v + a3; if (y3 >= M3) y3 -= M3; ll y4 = v + a4; if (y4 >= M3) y4 -= M3;
            acc += g[v] * g[y2] * g[y3] * g[y4]; }
          sD += wk * acc / M3;
          if (a3 == 0) c3 += wk; if (a4 == 0) c4 += wk; }
      }
      avB += w * sB / N0; avD += w * sD / N0; pa3 += w * c3 / N0; pa4 += w * c4 / N0; mass += w * (double)(hi - lo) / N0;
    }
    printf("seed %d: avg B = %.6f  avg D = %.6f  avg(B-D) = %.6f  Pr(a3=0)=%.3e Pr(a4=0)=%.3e  bound beta=|V0|/M3+Pr(a3=0)+Pr(a4=0)+4/M3=%.3e sqrt=%.3e\n",
      sd, avB/Om, avD/Om, (avB-avD)/Om, pa3/Om, pa4/Om, (double)nV/M3 + pa3/Om + pa4/Om + 4.0/M3, sqrt((double)nV/M3 + pa3/Om + pa4/Om + 4.0/M3));
  }
  return 0;
}
