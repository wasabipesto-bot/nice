/* PR 208 referee B: exact internal suffix count V on family-G-like bases.
   y = Q^s * eta, 0 <= eta < P^s.  E(y) = low s digits of y^2, y^3 (zeros included); W(y) = digits 2s..3s-1 of y^3.
   V = #{eta : E(y) has no repeat and no letter of E(y) is in W(y)};  Vn = #{eta : E(y) has no repeat}.
   Arithmetic: y^2 mod B = Q^s*(Q^s eta^2 mod P^s), y^3 mod B = Q^s*(Q^2s eta^3 mod P^s), floor(y^3/B^2) = floor(Q^s eta^3 / P^2s).
   Mode "check": also recomputes the three words from y directly with a small bignum for the first 2000 eta. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <sys/resource.h>
typedef unsigned __int128 u128;
typedef unsigned long long u64;

static u128 ipow(u64 b, int e) { u128 r = 1; while (e--) r *= b; return r; }
static void digs(u128 v, int b, int s, int *out) { for (int i = 0; i < s; i++) { out[i] = (int)(v % b); v /= b; } }

/* direct check with base-2^32 bignum: y^k as little-endian limbs, then digits by repeated division */
typedef struct { unsigned int d[64]; int n; } big;
static void bset(big *a, u128 v) { a->n = 0; while (v) { a->d[a->n++] = (unsigned)(v & 0xffffffffu); v >>= 32; } }
static void bmul(big *r, const big *a, const big *b) {
  u64 t[130]; memset(t, 0, sizeof t);
  for (int i = 0; i < a->n; i++) { u64 c = 0; for (int j = 0; j < b->n; j++) { u64 x = (u64)a->d[i]*b->d[j] + t[i+j] + c; t[i+j] = x & 0xffffffffu; c = x >> 32; } t[i+b->n] += c; }
  r->n = a->n + b->n; for (int i = 0; i < r->n; i++) r->d[i] = (unsigned)t[i]; while (r->n && !r->d[r->n-1]) r->n--; }
static unsigned bdiv(big *a, unsigned q) { u64 r = 0; for (int i = a->n-1; i >= 0; i--) { u64 x = (r << 32) | a->d[i]; a->d[i] = (unsigned)(x / q); r = x % q; } while (a->n && !a->d[a->n-1]) a->n--; return (unsigned)r; }
static void bdigits(const big *a0, int b, int from, int cnt, int *out) {
  big a = *a0; for (int i = 0; i < from + cnt; i++) { int r = a.n ? (int)bdiv(&a, b) : 0; if (i >= from) out[i-from] = r; } }

int main(int argc, char **argv) {
  struct rlimit rl = { 1000000000, 1000000000 }; setrlimit(RLIMIT_DATA, &rl); /* may be refused; the program allocates < 1 MB */
  if (argc < 4) { fprintf(stderr, "usage: b P Q [check]\n"); return 2; }
  int b = atoi(argv[1]), P = atoi(argv[2]), Q = atoi(argv[3]); int check = argc > 4; int mut = getenv("MUT") != NULL;
  int s = b / 10;
  double lg = s*log2((double)b) + 2*s*log2((double)P);
  if (lg > 126.5) { printf("b=%d P=%d Q=%d: skipped (overflow)\n", b, P, Q); return 0; }
  u128 Ps = ipow(P, s), Qs = ipow(Q, s), P2s = Ps*Ps;
  u64 ps = (u64)Ps;
  u64 qs = (u64)(Qs % Ps), q2s = (u64)((Qs % Ps) * (Qs % Ps) % Ps);
  u64 V = 0, Vn = 0, Vn0 = 0, bad = 0, nonzeroWin = 0;
  int e[64], w[64];
  for (u64 eta = 0; eta < ps; eta++) {
    u128 m2 = (u128)qs * ((u128)eta * eta % Ps) % Ps;
    u128 m3 = (u128)q2s * ((u128)eta * eta % Ps * eta % Ps) % Ps;
    digs(Qs * m2, b, s, e); digs(Qs * m3, b, s, e + s);
    u128 win = Qs * ((u128)eta * eta * eta) / (mut ? P2s / P : P2s);
    digs(win, b, s, w);
    if (check && eta < 2000) { /* direct */
      big y, y2, y3; int d2[64], d3[64], dw[64];
      bset(&y, Qs * eta); bmul(&y2, &y, &y); bmul(&y3, &y2, &y);
      bdigits(&y2, b, 0, s, d2); bdigits(&y3, b, 0, s, d3); bdigits(&y3, b, 2*s, s, dw);
      for (int i = 0; i < s; i++) if (d2[i] != e[i] || d3[i] != e[s+i] || dw[i] != w[i]) { bad++; break; }
    }
    unsigned char seen[256]; memset(seen, 0, b);
    int ok = 1;
    for (int i = 0; i < 2*s; i++) { if (seen[e[i]]) { ok = 0; break; } seen[e[i]] = 1; }
    if (!ok) continue;
    Vn++; if (!seen[0]) Vn0++;
    int okw = 1; for (int i = 0; i < s; i++) if (seen[w[i]]) { okw = 0; break; }
    if (okw) V++;
    if (win) nonzeroWin++;
  }
  /* uniform-letter model: 2s distinct letters, then s window letters each outside the 2s */
  double qn = 1; for (int i = 0; i < 2*s; i++) qn *= (double)(b - i) / b;
  double qw = pow(1.0 - 2.0*s/b, s);
  printf("b=%d P=%d Q=%d s=%d P^s=%llu  Vn=%llu (E nodup)  V=%llu  Vn/P^s=%.4g model %.4g (x(1-1/P)/(1-1/b): %.4g)  V/Vn=%.4g model %.4g  log_b V/s=%.3f%s\n",
         b, P, Q, s, (unsigned long long)ps, Vn, V, (double)Vn/ps, qn, qn*(1-1.0/P)/(1-1.0/b), Vn ? (double)V/Vn : 0, qw,
         V ? log((double)V)/log((double)b)/s : -1.0, check ? (bad ? "  DIRECT-CHECK FAILED" : "  direct check 2000 ok") : "");
  return 0;
}
