// f6x_brute.c: brute force over the formula digits of the seven families of GsetX k (BLUEPRINT-F6X, test J).
// Marks every formula digit in a bitmap of b = 2^k bits (in nseg passes over b/nseg bits each, to bound memory)
// and counts collisions per family. Expected: 0 collisions, |GsetX| = |Gset| + |IT00| + |IT23|.
// Input: the parameter file written by `f6x_check2.py X <k> <file>`.   cc -O2 -o f6x_brute f6x_brute.c
// usage: f6x_brute <paramfile> <nseg (power of 2)>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;

static u128 parse128(const char *s) { u128 x = 0; while (*s >= '0' && *s <= '9') x = x * 10 + (u128)(*s++ - '0'); return x; }

struct row { char name[8]; int fam; u64 r, y0; int lam; u128 l; u64 lo, hi, thr; };
static const char *FN[7] = {"S0", "S1", "T0", "T1", "T2", "T00", "T23"};

int main(int argc, char **argv) {
  if (argc < 3) return 2;
  FILE *f = fopen(argv[1], "r");
  if (!f) return 2;
  int nseg = atoi(argv[2]);
  int k; u64 p, m, s;
  if (fscanf(f, "%d %lu %lu %lu", &k, &p, &m, &s) != 4) return 3;
  u64 b = p + 1;
  u128 p2 = (u128)p * p, p3 = p2 * p;
  long nrows;
  if (fscanf(f, "%ld", &nrows) != 1) return 3;
  struct row *rows = malloc(nrows * sizeof *rows);
  for (long j = 0; j < nrows; j++) {
    char lbuf[80];
    if (fscanf(f, "%7s %lu %lu %d %79s %lu %lu", rows[j].name, &rows[j].r, &rows[j].y0, &rows[j].lam, lbuf,
               &rows[j].lo, &rows[j].hi) != 7) return 3;
    rows[j].l = parse128(lbuf);
    rows[j].fam = -1;
    for (int t = 2; t < 7; t++) if (!strcmp(rows[j].name, FN[t])) rows[j].fam = t;
    if (rows[j].fam < 0) return 4;
    // carry of cdig: p^3 <= p^2 Y + (p+1) l  <=>  Y >= thr
    u128 q = (u128)(p + 1) * rows[j].l;
    rows[j].thr = q >= p3 ? 0 : (u64)((p3 - q + p2 - 1) / p2);
  }
  u64 h2, st, y10; long nS;
  if (fscanf(f, "%lu %lu %lu %ld", &h2, &st, &y10, &nS) != 4) return 3;
  u64 *rS = malloc(nS * sizeof *rS);
  for (long j = 0; j < nS; j++) if (fscanf(f, "%lu", &rS[j]) != 1) return 3;
  u64 eG, e00, e23, ebound;
  if (fscanf(f, "%lu %lu %lu %lu", &eG, &e00, &e23, &ebound) != 4) return 3;
  fclose(f);

  u64 segsz = b / (u64)nseg;
  u64 nw = segsz / 64 + 1;
  u64 *bm = malloc(nw * 8);
  if (!bm) return 5;
  u64 n[7] = {0}, coll[7] = {0}, ncar[7] = {0}, distinct = 0, maxd = 0;
  for (int seg = 0; seg < nseg; seg++) {
    memset(bm, 0, nw * 8);
    u64 base = (u64)seg * segsz;
#define MARK(fam, d) do { u64 x = (d) - base; if (x < segsz) { u64 w = x >> 6, mk = 1ULL << (x & 63); \
      if (bm[w] & mk) coll[fam]++; else { bm[w] |= mk; distinct++; } } } while (0)
    // squares: per block i, the rows in increasing order
    u64 c0 = h2 % p, c1 = y10 % p;
    for (u64 i = 0; i < s; i++) {
      for (long j = 0; j < nS; j++) {
        u64 r = rS[j];
        u64 Y = c0 + r; if (Y >= p) Y -= p;
        u64 d = Y + (Y >= p - 1);                 // sdig p y 1: carry iff p^2 <= p Y + p + 1 iff Y >= p - 1
        if (seg == 0) { n[0]++; if (d > maxd) maxd = d; }
        MARK(0, d);
        u64 Z = c1 >= r ? c1 - r : c1 + p - r;
        u64 e = Z + (Z >= 1);                     // sdig p y (p-1): carry iff p^2 <= p Y + p^2 - 1 iff Y >= 1
        if (seg == 0) { n[1]++; if (e > maxd) maxd = e; }
        MARK(1, e);
      }
      c0 += st % p; if (c0 >= p) c0 -= p;
      c1 = c1 >= st % p ? c1 - st % p : c1 + p - st % p;
    }
    // cubes: per row, the blocks lo <= i < hi
    for (long j = 0; j < nrows; j++) {
      struct row *R = &rows[j];
      if (R->hi <= R->lo) continue;
      i128 y = ((i128)R->y0 + (i128)R->lam * (i128)R->lo) % (i128)p;
      if (y < 0) y += p;
      u64 Y = (u64)y, thr = R->thr;
      int fam = R->fam;
      for (u64 i = R->lo; i < R->hi; i++) {
        u64 d = Y + (Y >= thr);
        if (seg == 0) { n[fam]++; ncar[fam] += (Y >= thr); if (d > maxd) maxd = d; }
        MARK(fam, d);
        if (R->lam == 1) { Y++; if (Y == p) Y = 0; }
        else { Y = Y >= 2 ? Y - 2 : Y + p - 2; }   // lam = -2
      }
    }
  }
  u64 g = n[0] + n[1] + n[2] + n[3] + n[4], tc = 0;
  printf("k=%d b=%lu nseg=%d", k, b, nseg);
  for (int t = 0; t < 7; t++) { printf(" %s:n=%lu,coll=%lu", FN[t], n[t], coll[t]); tc += coll[t]; }
  int ok = tc == 0 && g == eG && n[5] == e00 && n[6] == e23 && distinct == eG + e00 + e23 && distinct >= ebound
           && maxd <= p && ncar[2] == 0 && ncar[5] == 0;   // third 0 never carries (F6A ph_T0, F6X ph_T00)
  int big = 4 * (u128)distinct >= 3 * (u128)b;
  printf(" |Gset|=%lu (expected %lu) |GsetX|=%lu (expected %lu) boundX=%lu 4|GsetX|-3b=%ld maxdigit<=p:%d %s\n",
         g, eG, distinct, eG + e00 + e23, ebound, (long)(4 * (i128)distinct - 3 * (i128)b), maxd <= p,
         ok ? "COUNT OK" : "COUNT FAIL");
  printf("   3b <= 4|GsetX|: %s   carries (cube digits with Y >= threshold): T0=%lu T1=%lu T2=%lu T00=%lu T23=%lu\n",
         big ? "yes" : "no", ncar[2], ncar[3], ncar[4], ncar[5], ncar[6]);
  return ok ? 0 : 1;
}
