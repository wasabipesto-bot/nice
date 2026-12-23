/* Referee checks of Theorem A's Fourier and Weyl steps (Q-CUBES.md §2), item 1 and 7.
   Part 1: for b, k, a band [a, a+w) of n^e (e = 2 or 3), a progression P_s = {t + Q m : m < X},
   Q = (b-1) b^k, random factors phi_s on the band:
     - computes E_J Gamma directly from the digits;
     - computes Gamma_hat(h) for every h mod B = b^(a+w) from Lemma 1 (i),(ii) (product formula, kappa);
     - checks that Gamma_hat(h) = 0 whenever 1 < q_h <= b^a (Lemma 1 (iv));
     - checks E_J Gamma = sum_h Gamma_hat(h) S_J(h) (Fourier inversion, Step 3);
     - for every h != 0 with Gamma_hat(h) != 0: the reduced denominator q of the leading
       coefficient h Q^e / B satisfies q >= q_h b^(-e k) and |S_J(h)| <= Lemma 3 (e=3) / Lemma 4 (e=2)
       with exact tau* and exact q6 / q2; prints the worst ratio.
   Part 2: Lemma 3 and Lemma 4 against exact sums for many (p, sigma, a', X, beta, gamma), tau* exact.
   Usage: ./fw */
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>

typedef unsigned __int128 u128;
static double complex ee(double x) { return cexp(2.0 * M_PI * I * x); }
static long long gcdll(long long a, long long b) { while (b) { long long t = a % b; a = b; b = t; } return a < 0 ? -a : a; }
static double urand(void) { return rand() / (RAND_MAX + 1.0); }
static int *TAU; static int TAUN;
static int *TAUMAX;
static int taustar(long long X) { long long lim = X * X - 1; if (lim < 1) return 1; if (lim > TAUN) { fprintf(stderr, "tau range\n"); exit(1); } return TAUMAX[lim]; }

static double lemma3(long long q, long long X) { long long q6 = q / gcdll(q, 6); int ts = taustar(X);
  return pow(8.0 * ts * (1 + log((double)q6)) * (1.0 / q6 + 3.0 / X + (double)q6 / ((double)X * X * X)), 0.25); }
static double lemma4(long long q, long long X) { long long q2 = q / gcdll(q, 2);
  return sqrt(5.0 * (1 + log((double)q2)) * (1.0 / q2 + 1.0 / X + (double)q2 / ((double)X * X))); }

static void part1(int b, int p, int e, int k, int a, int w, long long X, long long t0) {
  long long bk = 1; for (int i = 0; i < k; i++) bk *= b;
  long long Q = (long long)(b - 1) * bk;
  long long ba = 1; for (int i = 0; i < a; i++) ba *= b;
  long long bw = 1; for (int i = 0; i < w; i++) bw *= b;
  long long B = ba * bw;
  double complex phi[8][64];
  for (int s = 0; s < w; s++) for (int d = 0; d < b; d++) phi[s][d] = urand() * ee(urand());
  double complex mu = 1; for (int s = 0; s < w; s++) { double complex m = 0; for (int d = 0; d < b; d++) m += phi[s][d]; mu *= m / b; }
  /* direct E_J Gamma; also store n^e mod B */
  long long *y = malloc(sizeof(long long) * X); double complex EG = 0;
  for (long long m = 0; m < X; m++) { u128 n = (u128)(t0 + Q * m); u128 v = n; for (int i = 1; i < e; i++) v *= n;
    y[m] = (long long)(v % (u128)B); long long vv = y[m] / ba; double complex g = 1;
    for (int s = 0; s < w; s++) { g *= phi[s][vv % b]; vv /= b; } EG += g; }
  EG /= X;
  double complex sum = 0; long long zero_viol = 0, den_viol = 0, nonzero = 0; double worst = 0, maxS = 0;
  for (long long h = 0; h < B; h++) {
    /* Gamma_hat(h) = G_hat(h mod b^w) kappa(h), G_hat = prod_s phi_s_hat(h b^s / b^w) */
    long long hw = h % bw; double complex G = 1; long long bs = 1;
    for (int s = 0; s < w; s++) { double complex f = 0; for (int d = 0; d < b; d++) f += phi[s][d] * ee(-(double)((hw * bs) % bw) * d / bw); G *= f / b; bs *= b; }
    double complex kap; if (h % B == 0) kap = 1; else { double complex r = ee(-(double)h / B); kap = (1 - cpow(r, ba)) / (ba * (1 - r)); }
    double complex Gh = G * kap;
    long long qh = B / gcdll(h, B);
    if (qh > 1 && qh <= ba && cabs(Gh) > 1e-9) zero_viol++;
    double complex S = 0; for (long long m = 0; m < X; m++) S += ee((double)((__int128)h * y[m] % B) / B); S /= X;
    sum += Gh * S;
    if (h != 0 && cabs(Gh) > 1e-9) {
      nonzero++;
      /* leading coefficient h Q^e / B reduced */
      u128 Qe = 1; for (int i = 0; i < e; i++) Qe = Qe * (u128)Q % (u128)B;
      long long num = (long long)((u128)h * Qe % (u128)B); long long q = B / gcdll(num, B);
      double lb = (double)qh; for (int i = 0; i < e * k; i++) lb /= b;
      if ((double)q < lb - 1e-9) den_viol++;
      double bound = (e == 3) ? lemma3(q, X) : lemma4(q, X);
      if (cabs(S) / bound > worst) worst = cabs(S) / bound;
      if (cabs(S) > maxS) maxS = cabs(S);
    }
  }
  printf("b=%d e=%d k=%d band=[%d,%d) X=%lld: |E_J Gamma - sum| = %.2e, |E_J Gamma - mu| = %.4f, nonzero freqs %lld, "
         "kappa-zero violations %lld, denominator violations %lld, max|S_J| = %.4f, max |S_J|/Weyl bound = %.4f\n",
         b, e, k, a, a + w, X, cabs(EG - sum), cabs(EG - mu), nonzero, zero_viol, den_viol, maxS, worst);
  free(y);
}

int main(void) {
  TAUN = 4000000; TAU = calloc(TAUN + 1, sizeof(int));
  for (int d = 1; d <= TAUN; d++) for (int m = d; m <= TAUN; m += d) TAU[m]++;
  TAUMAX = calloc(TAUN + 1, sizeof(int)); TAUMAX[0] = 1; for (int v = 1; v <= TAUN; v++) TAUMAX[v] = TAU[v] > TAUMAX[v-1] ? TAU[v] : TAUMAX[v-1];
  srand(7);
  printf("Part 1 (Theorem A, Steps 3-4, exact)\n");
  part1(8, 2, 3, 1, 4, 2, 60, 5);
  part1(8, 2, 3, 0, 2, 3, 200, 3);
  part1(9, 3, 3, 1, 4, 2, 60, 7);
  part1(9, 3, 2, 1, 3, 2, 100, 4);
  part1(13, 13, 3, 1, 4, 1, 40, 11);
  part1(13, 13, 2, 1, 2, 2, 200, 6);
  part1(7, 7, 3, 0, 2, 3, 300, 1);
  part1(4, 2, 3, 1, 4, 3, 100, 9);
  printf("Part 2 (Lemma 3 / Lemma 4 vs exact sums)\n");
  int primes[] = {2, 3, 5, 7, 11};
  double w3 = 0, w4 = 0; long long cnt = 0;
  for (int pi = 0; pi < 5; pi++) { int p = primes[pi];
    for (long long q = p; q <= 200000; q *= p) {
      double Xs[] = {pow(q, 1.0 / 3), pow(q, 0.5), pow(q, 2.0 / 3), (double)q, 2.0 * q};
      for (int xi = 0; xi < 5; xi++) { long long X = (long long)Xs[xi]; if (X < 1 || X > 2000) continue;
        for (int tr = 0; tr < 40; tr++) {
          long long a1; if (tr == 0) a1 = 1; else { do a1 = 1 + rand() % q; while (a1 % p == 0 || a1 >= q); if (q == p && a1 == 0) a1 = 1; }
          if (gcdll(a1, q) != 1) continue;
          double be = tr < 2 ? 0 : urand(), ga = tr < 2 ? 0 : urand(); long long m0 = tr < 3 ? 0 : rand() % 1000;
          double complex S3 = 0, S2 = 0;
          for (long long m = m0; m < m0 + X; m++) { long long r3 = (long long)(((__int128)a1 * m % q * m % q * m) % q);
            long long r2 = (long long)(((__int128)a1 * m % q * m) % q);
            S3 += ee((double)r3 / q + be * m * m + ga * m); S2 += ee((double)r2 / q + ga * m); }
          double r3 = cabs(S3) / X / lemma3(q, X), r4 = cabs(S2) / X / lemma4(q, X);
          if (r3 > w3) w3 = r3; if (r4 > w4) w4 = r4; cnt++;
        } } } }
  printf("  %lld cases: max exact/Lemma3 = %.4f, max exact/Lemma4 = %.4f\n", cnt, w3, w4);
  return 0;
}
