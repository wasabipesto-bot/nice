/* PR 126 referee B: exact tests of Lean `det_dvd`, `determinant`, `haxis`, `vaxis`, `collinear`, `off_axes`,
   `non_small`, plus a floating test of `pointwise`. Reads lines "m x Q R B1 BA BRUTE TENT" from stdin.
   x, R any int64 (negative allowed). Definitions as in Denominator.lean / Line.lean:
   numer = Q^2 (l + nR) x^3 ; den = m / gcd(numer, m) ; d = gcd(x^3, m) ; g = gcd(x^2, m);
   Small v  <=>  v != 0 and den*Q*|v| < sqrt(m/d)  <=>  v != 0 and d*den^2*Q^2*|v|^2 < m. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <complex.h>
#include <string.h>

typedef __int128 i128;
typedef int64_t i64;

static i64 md(i128 a, i64 m) { i128 r = a % m; if (r < 0) r += m; return (i64)r; }
static i64 gcd64(i64 a, i64 b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { i64 t = a % b; a = b; b = t; } return a; }

static i64 M_, X3m, Q2m, Rm, Q_;  /* m, x^3 mod m, Q^2 mod m, R mod m */
static i64 numer_mod(i64 l, i64 n) {   /* Q^2 (l + nR) x^3 mod m */
  i64 a = md((i128)l + (i128)md(n, M_) * Rm, M_);
  return md((i128)md((i128)a * Q2m, M_) * X3m, M_);
}
static i64 den(i64 l, i64 n) { i64 z = numer_mod(l, n); return M_ / gcd64(z, M_); }  /* gcd(0,m) = m */

static long long fails = 0, n_inst = 0, n_detdvd = 0, n_detbound = 0, n_hax = 0, n_vax = 0, n_vax_inst = 0,
  n_small = 0, n_small_inst = 0, n_multi_small = 0, n_offax_inst = 0, n_offax_small = 0, n_axis_small_condfail = 0,
  n_nonsmall = 0, n_tent = 0, n_brute = 0, max_small = 0;
static double best_det = 1e300, best_hax = 1e300, best_vax = 1e300, best_ns = 1e300, best_tent = 0;

static void FAIL(const char *what, i64 m, i64 x, i64 Q, i64 R, i64 a, i64 b, i64 c, i64 e) {
  fails++;
  if (fails < 200) printf("FAIL %s m=%lld x=%lld Q=%lld R=%lld : %lld %lld %lld %lld\n", what, (long long)m,
      (long long)x, (long long)Q, (long long)R, (long long)a, (long long)b, (long long)c, (long long)e);
}

typedef struct { i64 l, n; } V2;
static V2 *smallv; static long nsmall, capsmall;
static int is_small(i64 l, i64 n, i64 d) {
  if (l == 0 && n == 0) return 0;
  i64 r = den(l, n);
  i128 lhs = (i128)d * r * r * Q_ * Q_ * ((i128)l * l + (i128)n * n);
  return lhs < (i128)M_;
}
static void add_small(i64 l, i64 n) {
  for (long i = 0; i < nsmall; i++) if (smallv[i].l == l && smallv[i].n == n) return;
  if (nsmall == capsmall) { capsmall = capsmall ? 2 * capsmall : 64; smallv = realloc(smallv, capsmall * sizeof(V2)); }
  smallv[nsmall].l = l; smallv[nsmall].n = n; nsmall++;
}

/* enumerate all v with l + nR == 0 (mod K) and |v|^2 <= rho2 */
static void enum_lattice(i64 K, i64 R, i128 rho2, i64 d) {
  i64 b1l = K, b1n = 0, b2l = md(-(i128)R, K), b2n = 1;   /* basis: (K,0), (-R mod K, 1) */
  if (K == 1) { b1l = 1; b1n = 0; b2l = 0; b2n = 1; }
  for (;;) { /* Gauss reduction */
    i128 n1 = (i128)b1l * b1l + (i128)b1n * b1n, n2 = (i128)b2l * b2l + (i128)b2n * b2n;
    if (n2 < n1) { i64 t = b1l; b1l = b2l; b2l = t; t = b1n; b1n = b2n; b2n = t; i128 tt = n1; n1 = n2; n2 = tt; }
    i128 dot = (i128)b1l * b2l + (i128)b1n * b2n;
    double mu = (double)dot / (double)n1;
    if (fabs(mu) <= 0.5) break;   /* reduced (avoids the +-1/2 oscillation) */
    i64 q = (i64)llround(mu);
    b2l -= q * b1l; b2n -= q * b1n;
  }
  double n1 = (double)b1l * b1l + (double)b1n * b1n;
  double dot = (double)b1l * b2l + (double)b1n * b2n;
  double detv = fabs((double)b1l * b2n - (double)b1n * b2l);   /* = K */
  double rho = sqrt((double)rho2);
  i64 cmax = (i64)floor(rho * sqrt(n1) / detv) + 1;
  for (i64 c = -cmax; c <= cmax; c++) {
    double a0 = -c * dot / n1;
    double rem = (double)rho2 - (double)c * c * detv * detv / n1;
    double h = rem > 0 ? sqrt(rem / n1) : 0;
    i64 alo = (i64)floor(a0 - h) - 1, ahi = (i64)ceil(a0 + h) + 1;
    for (i64 a = alo; a <= ahi; a++) {
      i64 l = a * b1l + c * b2l, n = a * b1n + c * b2n;
      if ((i128)l * l + (i128)n * n > rho2) continue;
      if (is_small(l, n, d)) add_small(l, n);
    }
  }
}

static double phase_frac(i64 numz, i64 m, i64 nint, double beta, double gam, i64 i) {
  /* theta = numz/m + nint ; theta*C(i,2) mod 1 computed exactly in integers */
  i128 C = (i128)i * (i - 1) / 2;
  i64 a = md((i128)numz * md(C, m), m);  /* numz*C mod m */
  double p = (double)a / (double)m;      /* nint*C is an integer */
  double bi = beta * (double)i; bi -= floor(bi);
  double s = p + bi + gam; return s - floor(s);
}

int main(void) {
  i64 m, x, Q, R, B1, BA, BRUTE, TENT;
  srand48(12345);
  while (scanf("%lld %lld %lld %lld %lld %lld %lld %lld", (long long *)&m, (long long *)&x, (long long *)&Q,
               (long long *)&R, (long long *)&B1, (long long *)&BA, (long long *)&BRUTE, (long long *)&TENT) == 8) {
    n_inst++;
    M_ = m; Q_ = Q; Rm = md(R, m); Q2m = md((i128)Q * Q, m);
    i64 xm = md(x, m);
    X3m = md((i128)md((i128)xm * xm, m) * xm, m);
    i64 d = gcd64(X3m, m), g = gcd64(md((i128)xm * xm, m), m);
    i64 Kd = m / d;   /* red m (x^3) */
    int cong = md((i128)Rm * md((i128)xm * xm, m) - g, m) == 0;
    /* pairwise box tests */
    i64 nb = 2 * B1 + 1, nv = nb * nb;
    i64 *rv = malloc(nv * sizeof(i64));
    for (i64 i = 0; i < nv; i++) rv[i] = den(i / nb - B1, i % nb - B1);
    for (i64 i = 0; i < nv; i++) {
      i64 l1 = i / nb - B1, n1 = i % nb - B1;
      for (i64 j = i; j < nv; j++) {
        i64 l2 = j / nb - B1, n2 = j % nb - B1;
        i64 dt = l1 * n2 - l2 * n1;
        /* det_dvd: (m/d) | r r' Q^2 det */
        i64 prod = md((i128)md((i128)rv[i] * rv[j], Kd) * md((i128)Q * Q, Kd), Kd);
        if (md((i128)prod * md(dt, Kd), Kd) != 0) FAIL("det_dvd", m, x, Q, R, l1, n1, l2, n2);
        n_detdvd++;
        if (dt != 0) { /* determinant: m <= d Q^2 r r' |v||w| */
          i128 A = (i128)d * Q * Q * rv[i] * rv[j];
          i128 P = ((i128)l1 * l1 + (i128)n1 * n1) * ((i128)l2 * l2 + (i128)n2 * n2);
          double ratio = (double)A * sqrt((double)P) / (double)m;
          if (ratio < best_det) best_det = ratio;
          if (A < m && (i128)m * m > A * A * P) FAIL("determinant", m, x, Q, R, l1, n1, l2, n2);
          n_detbound++;
        }
      }
    }
    /* axis bounds */
    for (i64 t = -BA; t <= BA; t++) {
      if (t == 0) continue;
      i64 at = t < 0 ? -t : t;
      i128 h = (i128)d * Q * Q * at * den(t, 0);
      double rh = (double)h / m; if (rh < best_hax) best_hax = rh;
      if (h < m) FAIL("haxis", m, x, Q, R, t, 0, 0, 0);
      n_hax++;
      if (cong) {
        i128 v = (i128)g * g * Q * Q * at * den(0, t);
        double rv2 = (double)v / m; if (rv2 < best_vax) best_vax = rv2;
        if (v < m) FAIL("vaxis", m, x, Q, R, 0, t, 0, 0);
        n_vax++;
      }
    }
    if (cong) n_vax_inst++;
    /* exhaustive small vectors */
    nsmall = 0;
    for (i64 t = 1; (i128)t * t < m; t++) {
      if (m % t) continue;
      if ((i128)d * t * t * Q * Q >= m) continue;   /* r = t needs d t^2 Q^2 |v|^2 < m with |v| >= 1 */
      i64 K = m / gcd64(md((i128)md((i128)t * Q2m, m) * X3m, m), m);
      i128 rho2 = ((i128)m - 1) / ((i128)d * t * t * Q * Q);
      enum_lattice(K, Rm, rho2, d);
    }
    if (BRUTE > 0) { /* brute box cross-check of completeness */
      long cnt = 0;
      for (i64 l = -BRUTE; l <= BRUTE; l++) for (i64 n = -BRUTE; n <= BRUTE; n++)
        if (is_small(l, n, d)) {
          cnt++; int found = 0;
          for (long k = 0; k < nsmall; k++) if (smallv[k].l == l && smallv[k].n == n) { found = 1; break; }
          if (!found) FAIL("enum-incomplete", m, x, Q, R, l, n, 0, 0);
        }
      if (cnt != nsmall) FAIL("enum-count", m, x, Q, R, cnt, nsmall, 0, 0);
      n_brute++;
    }
    n_small += nsmall; if (nsmall) n_small_inst++; if (nsmall >= 2) n_multi_small++;
    if (nsmall > max_small) max_small = nsmall;
    for (long k = 1; k < nsmall; k++)
      if ((i128)smallv[0].l * smallv[k].n - (i128)smallv[k].l * smallv[0].n != 0)
        FAIL("collinear", m, x, Q, R, smallv[0].l, smallv[0].n, smallv[k].l, smallv[k].n);
    int axcond = cong && (i128)Q * Q * d <= m && (i128)Q * Q * g * g * g * g <= (i128)m * d;
    int axsmall = 0;
    for (long k = 0; k < nsmall; k++) if (smallv[k].l == 0 || smallv[k].n == 0) axsmall = 1;
    if (axcond) { n_offax_inst++; n_offax_small += nsmall; if (axsmall) FAIL("off_axes", m, x, Q, R, 0, 0, 0, 0); }
    else if (axsmall) n_axis_small_condfail++;
    /* non_small on the box: v != 0, not small => m <= Q^2 d |v|^2 r^2 */
    for (i64 i = 0; i < nv; i++) {
      i64 l = i / nb - B1, n = i % nb - B1;
      if (l == 0 && n == 0) continue;
      if (is_small(l, n, d)) continue;
      i128 rhs = (i128)Q * Q * d * ((i128)l * l + (i128)n * n) * rv[i] * rv[i];
      double rr = (double)rhs / m; if (rr < best_ns) best_ns = rr;
      if (rhs < m) FAIL("non_small", m, x, Q, R, l, n, 0, 0);
      /* real-valued form as in Lean */
      double L = 1.0 / sqrt((double)rv[i]);
      double F = sqrt((double)Q) * sqrt(sqrt((double)d / m)) * sqrt(sqrt((double)l * l + (double)n * n));
      if (L > F * (1 + 1e-12)) FAIL("non_small-real", m, x, Q, R, l, n, 0, 0);
      n_nonsmall++;
    }
    /* pointwise (Corollary D, one mode): |tent| <= factor*sqrt|v| + sqrt(m)/T off the line */
    if (TENT > 0) {
      i64 L0 = 1, N0 = 1; if (nsmall) { L0 = smallv[0].l; N0 = smallv[0].n; }
      static const i64 Ts[4] = {1, 5, 40, 300};
      for (i64 l = -TENT; l <= TENT; l++) for (i64 n = -TENT; n <= TENT; n++) {
        if (l == 0 && n == 0) continue;
        if (L0 * n - N0 * l == 0) continue;
        i64 numz = numer_mod(l, n);
        double fac = sqrt((double)Q) * sqrt(sqrt((double)d / m));
        for (int ti = 0; ti < 4; ti++) {
          i64 T = Ts[ti];
          i64 z = (i64)(drand48() * 200000) - 100000;
          double beta = drand48(), gam = drand48();
          double complex S = 0;
          for (i64 k = 1 - T; k <= T - 1; k++) {
            double w = (double)(T - (k < 0 ? -k : k)) / ((double)T * T);
            S += w * cexp(2 * M_PI * I * phase_frac(numz, m, 3, beta, gam, z + k));
          }
          double bound = fac * sqrt(sqrt((double)l * l + (double)n * n)) + sqrt((double)m) / T;
          double ratio = cabs(S) / bound; if (ratio > best_tent) best_tent = ratio;
          if (cabs(S) > bound + 1e-9) FAIL("pointwise", m, x, Q, R, l, n, T, 0);
          n_tent++;
        }
      }
    }
    free(rv);
  }
  printf("instances %lld\n", n_inst);
  printf("det_dvd pairs %lld ; determinant pairs (det!=0) %lld, min ratio d Q^2 r r' |v||w| / m = %.6f\n",
         n_detdvd, n_detbound, best_det);
  printf("haxis %lld, min ratio %.6f ; vaxis %lld in %lld instances with the congruence, min ratio %.6f\n",
         n_hax, best_hax, n_vax, n_vax_inst, best_vax);
  printf("small vectors (exhaustive) %lld in %lld instances; instances with >=2: %lld; max per instance %lld; brute-checked instances %lld\n",
         n_small, n_small_inst, n_multi_small, max_small, n_brute);
  printf("off_axes: %lld instances meet the hypotheses (%lld small vectors there); instances failing them with a small axis vector: %lld\n",
         n_offax_inst, n_offax_small, n_axis_small_condfail);
  printf("non_small %lld, min ratio Q^2 d |v|^2 r^2 / m = %.6f\n", n_nonsmall, best_ns);
  printf("pointwise %lld, max |tent|/bound = %.6f\n", n_tent, best_tent);
  printf("FAILURES %lld\n", fails);
  return 0;
}
