/* Audit of Theorem M (C4-M15 §5): thresholds in logarithms, long double.
   From the statements as verified in C4-M15-AUDIT.md (caps of Theorem SX, lo/hi of Theorem MR,
   T0 of Theorem L, A0 of Proposition I), K = 1000, exact c_p.
   Two criteria:
     A (the author's): B >= 171p, M_SX >= lo, hi >= T0.
     R (refined): every m in [1, top], top = min(N_x, 30B), lies in
        [1, max(Kp^(1/3), M_SX)] (trivial bound / SX) or [lo, hi] (MR) or [T0, inf) (L).
   Variant E: same as A but with the exact constants in place of the rounded ones.
   Output: per prime p <= 101 the covered s-intervals (scan to ln(pB) <= 1400), and the pinned
   prime bases with e = 1 (L = floor((b+3)/5) odd, s = floor(L/2), s >= 2) up to 3000. */
#include <stdio.h>
#include <math.h>
#include <string.h>

typedef long double R;
static const R PI = 3.14159265358979323846264338327950288L;
static R K;

static R cp(int p) {
  R g = (p == 2) ? 1.0L + sqrtl(2.0L) : 1.0L + 1.0L / sqrtl((R)p);
  if (p == 3) return (8.0L / 3.0L) * PI * PI * PI * PI * g * g;
  R f = (R)(p - 1) / p;
  return 2.0L * PI * PI * PI * PI * g * g * f * f;
}
static R lae(R a, R b) { R m = a > b ? a : b; return m + logl(expl(a - m) + expl(b - m)); }
static R mn(R a, R b) { return a < b ? a : b; }
static R mx(R a, R b) { return a > b ? a : b; }

/* exact-constant versions: c36 = sqrt(4*324.0?) etc. computed from first principles */
struct C { R c1, c2, c3, c4, c5, c7, lo3, lo4, lo5, lo6, hi2; };
static struct C rounded = {36.0L, 52.55L, 369.0L, 214.7L, 354.6L, 1111.6L, 3.205e9L, 9.885e6L, 7.074e17L, 1111.6L, 393.0L};
static struct C exact;

static void mkexact(void) {
  /* PC first-term coefficient 12^(1/3); second-term constant C2 = 33*4.79*sqrt(2/3) + 132 */
  R a1 = cbrtl(12.0L), C2 = 33.0L * 4.79L * sqrtl(2.0L / 3.0L) + 132.0L, C3 = 10.0L + 33.0L * 3.4L;
  R Uc = powl(3.0L * a1, 3.0L);           /* U = b tau^3 / (Uc B) */
  R Lc = powl(3.0L * C2, 2.0L);           /* L = Lc b B / tau^2  */
  exact.c1 = sqrtl(4.0L * Uc);            /* bB/U <= m/4 */
  exact.c2 = powl(2.0L * Lc * Uc, 0.2L);
  exact.c3 = 3.0L * C3;
  exact.c4 = cbrtl(16.0L * Lc);
  exact.c5 = powl(3.0L * Lc * Lc * Lc, 1.0L / 7.0L);
  exact.c7 = sqrtl(2.0L * Lc);
  /* MR: PC' constants: first 2*a1, second 33*4.79*sqrt(2/3)+132 (same C2), additive 18+33*3.4 */
  R Up = powl(3.0L * 2.0L * a1, 3.0L);    /* U = K^3 p B / (Up c_p m) */
  exact.lo3 = 2.0L * Lc * Up;
  exact.lo4 = 16.0L * Lc;
  exact.lo5 = 3.0L * Lc * Lc * Lc;
  exact.lo6 = sqrtl(2.0L * Lc);
  exact.hi2 = 3.0L * (18.0L + 33.0L * 3.4L);
}

struct V { R msx, lo, hi, T0, top, triv; int binding_sx, binding_lo, binding_hi; int b171; };

static struct V eval(int p, int s, const struct C *c) {
  struct V v; R lp = logl((R)p), lB = s * lp, k = logl(K), lc = logl(cp(p));
  v.b171 = ((s - 1) * lp >= logl(171.0L));
  R caps[7] = {
    1.5L * k + 0.5L * (lp + lB) - logl(c->c1),
    k + lp / 3 + 0.6L * lB - logl(c->c2),
    k + lp / 3 + lB - logl(c->c3),
    k + (2.0L / 3) * lB - logl(c->c4),
    k + lp / 21 + (4.0L / 7) * lB - logl(c->c5),
    k + lp / 3 + lB - logl(4.0L * (8.0L * p / 3 + 2)),
    k + lB - lp / 6 - logl(c->c7)};
  v.msx = caps[0]; v.binding_sx = 0;
  for (int i = 1; i < 7; i++) if (caps[i] < v.msx) { v.msx = caps[i]; v.binding_sx = i; }
  /* A0 = N_x/floor(B/2) + 2 sqrt(N_x (9 + 6 ln(pB))) */
  R t1 = (p == 2) ? logl(2.0L) : logl(2.0L * (p - 1)) - log1pl(-expl(-lB));
  R t2 = logl(2.0L) + 0.5L * (logl((R)(p - 1)) + lB + logl(9.0L + 6.0L * (lp + lB)));
  R lA = logl(PI * PI / 2) + lae(t1, t2);
  R lT2 = 0.25L * (logl(4.0L / 3) + 2 * lc + 3 * lp + 3 * lB);
  v.T0 = mx(lA, lT2);
  R los[6] = {lA, logl(12.0L),
    logl(c->lo3) + 3 * lc + (4.0L / 3) * lp - 5 * k,
    logl(c->lo4) + 2 * lc + 2 * lp - 3 * k,
    (logl(c->lo5) + 6 * lc + (17.0L / 3) * lp + 2 * lB - 7 * k) / 5,
    logl(c->lo6) + lc + (7.0L / 6) * lp - k};
  v.lo = los[0]; v.binding_lo = 0;
  for (int i = 1; i < 6; i++) if (los[i] > v.lo) { v.lo = los[i]; v.binding_lo = i; }
  R his[3] = {v.T0, k + lp / 3 + lB - logl(c->hi2), k + lp / 3 + lB - logl(4.0L * (8.0L * p / 3 + 2))};
  v.hi = his[0]; v.binding_hi = 0;
  for (int i = 1; i < 3; i++) if (his[i] < v.hi) { v.hi = his[i]; v.binding_hi = i; }
  v.top = mn(logl((R)(p - 1)) + lB, logl(30.0L) + lB);
  v.triv = k + lp / 3;
  return v;
}
static int coverA(struct V v) { return v.b171 && v.msx >= v.lo && v.hi >= v.T0; }
static int coverR(struct V v) {
  R a = v.triv;
  if (v.b171) a = mx(a, v.msx);
  if (a >= v.top) return 1;
  if (v.T0 <= a) return 1;
  if (!v.b171) return 0;
  if (v.lo > a) return 0;
  return (v.hi >= v.T0 || v.hi >= v.top);
}
static int isprime(int n) { if (n < 2) return 0; for (int d = 2; d * d <= n; d++) if (n % d == 0) return 0; return 1; }

static void intervals(int p, const struct C *c, int which, char *out) {
  out[0] = 0; int smax = (int)(1400.0 / log((double)p)) - 1; int in = 0, start = 0; char buf[64];
  for (int s = 2; s <= smax; s++) {
    struct V v = eval(p, s, c); int cv = which == 0 ? coverA(v) : coverR(v);
    if (cv && !in) { in = 1; start = s; }
    if (!cv && in) { in = 0; sprintf(buf, "%d..%d ", start, s - 1); strcat(out, buf); }
  }
  if (in) { sprintf(buf, "%d..>=%d ", start, smax); strcat(out, buf); }
}

int main(void) {
  K = 1000.0L; mkexact();
  printf("exact constants: c1 %.4Lf c2 %.4Lf c3 %.4Lf c4 %.4Lf c5 %.4Lf c7 %.4Lf | lo3 %.6Le lo4 %.6Le lo5 %.6Le lo6 %.4Lf hi2 %.4Lf\n",
         exact.c1, exact.c2, exact.c3, exact.c4, exact.c5, exact.c7, exact.lo3, exact.lo4, exact.lo5, exact.lo6, exact.hi2);
  printf("c_p: 2 %.3Lf 3 %.3Lf 5 %.3Lf 7 %.3Lf 11 %.3Lf\n", cp(2), cp(3), cp(5), cp(7), cp(11));
  char A[4096], E[4096], Rr[4096];
  printf("\n# p | A: author's criterion, stated constants | E: author's criterion, exact constants | R: refined (top = min(N_x,30B), trivial m <= Kp^(1/3))\n");
  for (int p = 2; p <= 101; p++) if (isprime(p)) {
    intervals(p, &rounded, 0, A); intervals(p, &exact, 0, E); intervals(p, &rounded, 1, Rr);
    printf("%3d | %s| %s| %s\n", p, A, E, Rr);
  }
  /* boundary diagnostics: at the first covered s and the last, margins */
  printf("\n# margins (natural log) at the ends of the A-interval: msx-lo, hi-T0; binding entries\n");
  for (int p = 2; p <= 101; p++) if (isprime(p)) {
    int smax = (int)(1400.0 / log((double)p)) - 1, first = -1, last = -1;
    for (int s = 2; s <= smax; s++) if (coverA(eval(p, s, &rounded))) { if (first < 0) first = s; last = s; }
    if (first < 0) { printf("%3d none\n", p); continue; }
    int ss[4] = {first - 1, first, last, last + 1};
    printf("%3d", p);
    for (int i = 0; i < 4; i++) { if (ss[i] < 2 || ss[i] > smax) continue; struct V v = eval(p, ss[i], &rounded);
      printf("  s=%d: %.4Lf %.4Lf (sx%d lo%d hi%d)", ss[i], v.msx - v.lo, v.hi - v.T0, v.binding_sx + 1, v.binding_lo + 1, v.binding_hi + 1); }
    printf("\n");
  }
  printf("\n# pinned prime bases with e = 1, s >= 2, b <= 3000: b L s A E R\n");
  int nA = 0, nE = 0, nR = 0, tot = 0; R minpos = 1e9;
  for (int b = 2; b <= 3000; b++) if (isprime(b)) {
    int L = (b + 3) / 5, s = L / 2; if (L % 2 != 1 || s < 2) continue; tot++;
    struct V v = eval(b, s, &rounded), w = eval(b, s, &exact);
    int a = coverA(v), e = coverA(w), r = coverR(v); nA += a; nE += e; nR += r;
    printf("%d %d %d %d %d %d  msx-lo %.4Lf hi-T0 %.4Lf\n", b, L, s, a, e, r, v.msx - v.lo, v.hi - v.T0);
  }
  printf("total %d, covered A %d, E %d, R %d\n", tot, nA, nE, nR);
  return 0;
}
