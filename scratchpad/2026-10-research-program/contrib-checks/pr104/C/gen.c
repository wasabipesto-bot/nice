/* Referee C (pr104): classify every digit 1..m-1 of one base as the chain does, and print a selection
   "m x label" for the ends program. Own code.
   unit:     U1 (x = +-1 + a m/h, h <= 231), U2 (x = +-2 + a m/h, h <= 159), USQ (x^2 = +-N mod m, N <= 5), UR (random)
   non-unit: relation Q X/g = m A + u, gcd(Q,A) = 1, 1 <= Q <= 64, 1 <= t = |u| <= 300 (the box of C12.67);
             CLS (eleven classes), RES (three residual triples), TAB (in the C12.68 table, not CLS/RES),
             BOX (in the box, not in the table), NR (no relation in the box, random), ROW (g,d outside the 7 rows) */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128; typedef __int128 i128; typedef uint64_t u64; typedef int64_t i64;
static u64 gcd(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }

struct row { int g, d, step, n; int bnd[12]; };
static struct row rows[] = {
  {3,3,3,3,{24,15,9}}, {4,4,2,4,{28,22,16,10}}, {4,8,2,4,{30,24,18,10}},
  {7,7,7,8,{28,21,21,14,14,7,7,7}}, {8,8,8,8,{24,24,16,16,16,8,8,8}},
  {9,9,3,10,{27,24,21,18,18,15,12,9,9,6}}, {9,27,3,11,{42,36,33,30,27,24,21,15,12,9,6}} };
static int eleven[11][3] = {{3,1,3},{4,1,2},{4,1,4},{4,2,4},{7,1,7},{8,1,8},{9,1,3},{9,1,6},{9,2,3},{9,2,6},{9,3,3}};
static int resid[3][3] = {{3,1,6},{4,1,6},{9,4,3}};

#define CAP 400
struct res { u64 x[CAP]; char lab[CAP][64]; u64 seen; };
static struct res cats[8]; /* 0 U1,1 U2,2 USQ,3 UR,4 CLS,5 RES,6 TAB,7 BOX ; NR and ROW below */
static struct res nr, rowo;
static u64 rng = 88172645463325252ULL;
static u64 rnd(void) { rng ^= rng << 13; rng ^= rng >> 7; rng ^= rng << 17; return rng; }
static void put(struct res *r, u64 x, const char *lab) {
  r->seen++;
  if (r->seen <= CAP) { r->x[r->seen-1] = x; snprintf(r->lab[r->seen-1], 64, "%s", lab); }
  else { u64 j = rnd() % r->seen; if (j < CAP) { r->x[j] = x; snprintf(r->lab[j], 64, "%s", lab); } }
}
int main(int argc, char **argv) {
  u64 m = strtoull(argv[1], 0, 10);
  const char *names[8] = {"U1","U2","USQ","UR","CLS","RES","TAB","BOX"};
  u64 counts[16] = {0};
  for (u64 x = 1; x < m; x++) {
    u64 x2m = (u64)((u128)x * x % m);
    u64 g = gcd(m, x2m);
    char lab[64];
    if (g == 1) {
      int done = 0;
      for (int Zs = -2; Zs <= 2; Zs++) { if (!Zs) continue;
        u64 diff = (u64)(((i128)x - Zs) % (i128)m + m) % m;
        u64 h = m / gcd(m, diff);
        int az = Zs < 0 ? -Zs : Zs;
        if ((az == 1 && h <= 231) || (az == 2 && h <= 159)) {
          snprintf(lab, 64, "%s Z=%d h=%lu", az == 1 ? "U1" : "U2", Zs, (unsigned long)h);
          put(&cats[az == 1 ? 0 : 1], x, lab); counts[az == 1 ? 0 : 1]++; done = 1; break; }
      }
      if (done) continue;
      i64 c = x2m > m / 2 ? (i64)x2m - (i64)m : (i64)x2m;
      if (c >= -5 && c <= 5) { snprintf(lab, 64, "USQ N=%ld", (long)c); put(&cats[2], x, lab); counts[2]++; continue; }
      if (rnd() % 4096 == 0) { put(&cats[3], x, "UR"); counts[3]++; }
      continue;
    }
    u128 X = (u128)x * x * x;
    u64 d = gcd(m, (u64)(X % m));
    int ri = -1; for (int i = 0; i < 7; i++) if (rows[i].g == (int)g && rows[i].d == (int)d) ri = i;
    u128 Xg = X / g; u64 Xgm = (u64)(Xg % m);
    int best = 99; int bQ = 0, bt = 0;
    for (int Q = 1; Q <= 64; Q++) {
      u64 P = (u64)((u128)Q * Xgm % m);
      i64 u = P > m / 2 ? (i64)P - (i64)m : (i64)P;
      i64 t = u < 0 ? -u : u;
      if (t < 1 || t > 300) continue;
      i128 A = ((i128)Q * (i128)Xg - u) / (i128)m;
      u64 Aa = (u64)(A < 0 ? -A : A);
      if (gcd((u64)Q, Aa) != 1) continue;
      int pr = 4; /* box */
      for (int i = 0; i < 11; i++) if (eleven[i][0]==(int)g && eleven[i][1]==Q && eleven[i][2]==t) pr = 1;
      for (int i = 0; i < 3; i++) if (resid[i][0]==(int)g && resid[i][1]==Q && resid[i][2]==t) pr = pr < 2 ? pr : 2;
      if (pr > 2 && ri >= 0) {
        struct row *r = &rows[ri];
        if ((Q <= r->n && t % r->step == 0 && t <= r->bnd[Q-1]) || (g == 4 && Q == 6 && t == 12)) pr = 3;
      }
      if (pr < best) { best = pr; bQ = Q; bt = (int)t; }
    }
    snprintf(lab, 64, "g=%lu d=%lu", (unsigned long)g, (unsigned long)d);
    char lab2[64];
    if (ri < 0) { snprintf(lab2, 64, "ROW %s Q=%d t=%d", lab, bQ, bt); put(&rowo, x, lab2); counts[9]++; continue; }
    if (best == 99) { if (rnd() % 64 == 0) { snprintf(lab2, 64, "NR %s", lab); put(&nr, x, lab2); } counts[8]++; continue; }
    int ci = best == 1 ? 4 : best == 2 ? 5 : best == 3 ? 6 : 7;
    snprintf(lab2, 64, "%s %s Q=%d t=%d", names[ci], lab, bQ, bt);
    put(&cats[ci], x, lab2); counts[ci]++;
  }
  fprintf(stderr, "m=%lu U1=%lu U2=%lu USQ=%lu UR(sampled)=%lu CLS=%lu RES=%lu TAB=%lu BOX=%lu NR=%lu ROW=%lu\n",
    (unsigned long)m, (unsigned long)counts[0], (unsigned long)counts[1], (unsigned long)counts[2], (unsigned long)counts[3],
    (unsigned long)counts[4], (unsigned long)counts[5], (unsigned long)counts[6], (unsigned long)counts[7],
    (unsigned long)counts[8], (unsigned long)counts[9]);
  for (int i = 0; i < 8; i++) { u64 n = cats[i].seen < CAP ? cats[i].seen : CAP;
    for (u64 j = 0; j < n; j++) printf("%lu %lu %s\n", (unsigned long)m, (unsigned long)cats[i].x[j], cats[i].lab[j]); }
  struct res *o[2] = {&nr, &rowo};
  for (int k = 0; k < 2; k++) { u64 n = o[k]->seen < CAP ? o[k]->seen : CAP;
    for (u64 j = 0; j < n; j++) printf("%lu %lu %s\n", (unsigned long)m, (unsigned long)o[k]->x[j], o[k]->lab[j]); }
  return 0;
}
