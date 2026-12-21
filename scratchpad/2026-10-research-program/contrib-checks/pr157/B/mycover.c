/* PR 157 referee B: my own exact covering decision for keys (h, z, A, B, g) of shift-progressions (PR 144).
   Written from the definition (shift-progressions/NOTES.md "Covering test"; pr144/CHECK-B.md section 1), not from
   pr144/B/cover.c or pilot.cpp.

   Definition.  Direction d = +-1, band lo/T <= M/m <= (lo+1)/T, start range [st, sp], terms n = 0..159,
   a_n = n h + st, b_n = n h + sp, l = z^3 a_n(a_n-1) lo/(2MT), u = z^3 b_n(b_n+1)(lo+1)/(2MT),
   E = 3 D b_n + 3z + D + 1, F = z^3 b_n + 4D + 1, H = (E+50)/(DM), K = (E+F+2)/M,
   good q arc  [-d n B/h - l/D + H, -d n B/h - u/D + 1/10 - H)          (half-open, mod 1)
   bad  p arc  [-d n A/h - u - K,   -d n A/h - l + K + g/(2h)]           (closed, mod 1)
   terms with empty good arc or bad width >= 1 are dropped.  The leaf is covered iff for every real (p, q) some
   term has q in its good arc and p outside its bad arc.

   Algorithm (different from cover.c's): scale by Q = 2 h D M T (every endpoint an integer); sweep q over the
   sorted distinct good-arc endpoints maintaining the active set by add/remove events (the active set is
   constant on each [e_i, e_{i+1})); at each point intersect the active closed bad arcs EXPLICITLY as a list of
   closed intervals of [0, Q] (an arc through 0 is split and contains both coordinates 0 and Q), early exit on
   empty.  A nonempty intersection (or empty active set) is an uncovered (q, p): printed as a witness.

   Partition.  Instead of the coarse-to-fine recursion, the FINEST leaves are tested: T = 128, lo = 0..127
   (vacuous if (lo+1)*125 <= 2T), start pieces = the depth-3 bisection [a, c], [c+1, b], c = floor((a+b)/2),
   stopping at a single point, of [2, h/g + 1].  Since the arcs are monotone in the band and the start range
   (a finer leaf has a longer good arc and a shorter bad arc, fewer dropped terms), the recursion accepts iff
   every finest leaf is covered.

   Input lines "h z A B g"; output "h z A B g P+ P-" and, for each direction that fails, one witness line
   "W h z A B g d lo st sp q p Q".  */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef long long i64;
#define MM 16000000LL
#define NT 160

static i64 modQ(i64 x, i64 Q) { i64 r = x % Q; return r < 0 ? r + Q : r; }

typedef struct { i64 pos; int term; int add; } Ev;
static int evcmp(const void *x, const void *y) {
    const Ev *a = x, *b = y;
    return a->pos < b->pos ? -1 : a->pos > b->pos;
}

/* intersect list (lo[],hi[],k) with closed arc [s, s+w] (s in [0,Q), 0<=w<Q) into out; returns count */
static int isect(const i64 *lo, const i64 *hi, int k, i64 s, i64 w, i64 Q, i64 *olo, i64 *ohi) {
    i64 alo[2], ahi[2]; int na;
    if (s + w < Q) { alo[0] = s; ahi[0] = s + w; na = 1; }
    else { alo[0] = s; ahi[0] = Q; alo[1] = 0; ahi[1] = s + w - Q; na = 2; }
    int c = 0;
    for (int i = 0; i < k; i++)
        for (int j = 0; j < na; j++) {
            i64 L = lo[i] > alo[j] ? lo[i] : alo[j], R = hi[i] < ahi[j] ? hi[i] : ahi[j];
            if (L <= R) { olo[c] = L; ohi[c] = R; c++; }
        }
    return c;
}

/* returns 1 if covered; else 0 and witness (q, p) */
static int leaf(i64 h, i64 z, i64 A, i64 B, i64 g, int d, i64 lo, i64 T, i64 st, i64 sp, i64 *wq, i64 *wp, i64 *wQ) {
    const i64 D = z * z, Z3 = z * z * z, Q = 2 * h * D * MM * T, unit = 2 * D * MM * T; /* unit = Q/h */
    i64 gs[NT], gl[NT], bs[NT], bw[NT];
    int used[NT], cnt = 0;
    *wQ = Q;
    for (int n = 0; n < NT; n++) {
        i64 an = n * h + st, bn = n * h + sp;
        i64 E = 3 * D * bn + 3 * z + D + 1, F = Z3 * bn + 4 * D + 1;
        i64 lD = Z3 * an * (an - 1) * lo * h;          /* (l/D) Q */
        i64 uD = Z3 * bn * (bn + 1) * (lo + 1) * h;    /* (u/D) Q */
        i64 HQ = (E + 50) * 2 * h * T;                 /* H Q */
        i64 KQ = (E + F + 2) * 2 * h * D * T;          /* K Q */
        i64 tenth = Q / 10, half = g * D * MM * T;     /* Q/10, g Q/(2h) */
        i64 qa = -(i64)d * n * B * unit - lD + HQ, qb = -(i64)d * n * B * unit - uD + tenth - HQ;
        i64 pa = -(i64)d * n * A * unit - D * uD - KQ, pb = -(i64)d * n * A * unit - D * lD + KQ + half;
        if (qb - qa <= 0 || pb - pa >= Q) continue;
        gs[cnt] = modQ(qa, Q); gl[cnt] = qb - qa; bs[cnt] = modQ(pa, Q); bw[cnt] = pb - pa; cnt++;
    }
    if (cnt == 0) { *wq = 0; *wp = 0; return 0; }
    /* active set at q = 0 */
    int act[NT], na = 0, where[NT];
    for (int i = 0; i < cnt; i++) { used[i] = 0; where[i] = -1; }
    for (int i = 0; i < cnt; i++) if (modQ(0 - gs[i], Q) < gl[i]) { where[i] = na; act[na++] = i; }
    Ev ev[2 * NT]; int ne = 0;
    for (int i = 0; i < cnt; i++) {
        ev[ne].pos = gs[i]; ev[ne].term = i; ev[ne].add = 1; ne++;
        ev[ne].pos = modQ(gs[i] + gl[i], Q); ev[ne].term = i; ev[ne].add = 0; ne++;
    }
    qsort(ev, ne, sizeof(Ev), evcmp);
    static i64 l1[4 * NT], h1[4 * NT], l2[4 * NT], h2[4 * NT];
    int e = 0;
    i64 q = 0;
    for (;;) {
        /* events at q (q = 0 handled by the direct initial state) */
        if (q > 0)
            for (; e < ne && ev[e].pos == q; e++) {
                int i = ev[e].term;
                if (ev[e].add) { if (where[i] < 0) { where[i] = na; act[na++] = i; } }
                else if (where[i] >= 0) { int k = where[i], last = act[--na]; act[k] = last; where[last] = k; where[i] = -1; }
            }
        else while (e < ne && ev[e].pos == 0) e++;
        /* intersect active bad arcs */
        if (na == 0) { *wq = q; *wp = 0; return 0; }
        int k = 1; l1[0] = 0; h1[0] = Q;
        i64 *cl = l1, *ch = h1, *nl = l2, *nh = h2;
        for (int t = 0; t < na && k > 0; t++) {
            k = isect(cl, ch, k, bs[act[t]], bw[act[t]], Q, nl, nh);
            i64 *tl = cl, *th = ch; cl = nl; ch = nh; nl = tl; nh = th;
        }
        if (k > 0) { *wq = q; *wp = cl[0]; return 0; }
        if (e >= ne) break;
        q = ev[e].pos;
    }
    (void)used;
    return 1;
}

static int npieces;
static i64 pst[64], psp[64];
static void pieces(i64 a, i64 b, int dep) {
    if (dep == 0 || a == b) { pst[npieces] = a; psp[npieces] = b; npieces++; return; }
    i64 c = (a + b) / 2;
    pieces(a, c, dep - 1); pieces(c + 1, b, dep - 1);
}

int main(void) {
    i64 h, z, A, B, g;
    const i64 T = 128;
    i64 leaves = 0;
    while (scanf("%lld %lld %lld %lld %lld", &h, &z, &A, &B, &g) == 5) {
        npieces = 0; pieces(2, h / g + 1, 3);
        int res[2];
        for (int di = 0; di < 2; di++) {
            int d = di ? -1 : 1, ok = 1;
            for (i64 lo = 0; lo < T && ok; lo++) {
                if ((lo + 1) * 125 <= 2 * T) continue;
                for (int p = 0; p < npieces && ok; p++) {
                    i64 wq, wp, wQ;
                    leaves++;
                    if (!leaf(h, z, A, B, g, d, lo, T, pst[p], psp[p], &wq, &wp, &wQ)) {
                        ok = 0;
                        printf("W %lld %lld %lld %lld %lld %d %lld %lld %lld %lld %lld %lld\n", h, z, A, B, g, d, lo, pst[p], psp[p], wq, wp, wQ);
                    }
                }
            }
            res[di] = ok;
        }
        printf("%lld %lld %lld %lld %lld %d %d\n", h, z, A, B, g, res[0], res[1]);
        fflush(stdout);
    }
    fprintf(stderr, "leaves %lld\n", leaves);
    return 0;
}
