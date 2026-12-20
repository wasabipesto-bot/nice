/* PR 108, referee A: own implementation of the finite part (enumeration + collision certificates).
 * Written from the mathematics; the contributed verify.cpp was read, not run or copied.
 *
 * Usage:  o8a run  LO HI WORKER NWORKERS OUTPREFIX   (primes LO <= P < HI, blocks of 10^6 with index % NW == W)
 *         o8a digits m x       (selftest: prints direct digits for comparison with a brute-force reference)
 *         o8a enum  P          (prints every instance (Q,t,y) found for prime P, for brute-force comparison)
 *         o8a cert P E         (for prime P and an arbitrary window parameter E: try certificates for all instances;
 *                               prints x, end, hit/none — for comparison with exact ends at small P)
 *
 * Digits (all exact, from first principles; b = m+1, b^n = (1+m)^n):
 *  high, square, digit j>=1 after the point of x^2/m^2:  floor(b*N/m^2), N = x^2 * b^(j-1) mod m^2
 *  high, cube,   digit j>=1 after the point of x^3/m^3:  floor(b*N/m^3), N = x^3 * b^(j-1) mod m^3
 *  low:  for 0<R<Q, gcd(Q,b)=1, digit j>=0 of the b-adic -R/Q is floor(b*N/Q), N = R*b^-(j+1) mod Q
 *        cube: -x^3/m^3 directly (R = x^3);  square: x^2/m^2 = 1 + (-(m^2-x^2)/m^2): add 1 at the bottom.
 *  b^n mod m^3 = 1 + n m + C(n,2) m^2 ;  b^-n mod m^3 = 1 - n m + n(n+1)/2 m^2.
 * Windows used (subsets of the definitions of [C12], XII2 §0):
 *  low end J >= E  => square positions 2..E-3 and cube positions 0..E-1 pairwise distinct (low E digits distinct)
 *  high end K >= E => square positions 2..E-3, cube positions 3..E-4 (after the point) distinct (z2<=1, z3<=2)
 * E = ceil(2997P/5000).
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

typedef unsigned __int128 u128;
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

#define DIE(...) do { fprintf(stderr, __VA_ARGS__); fprintf(stderr, "\n"); exit(3); } while (0)
#define REQUIRE(c) do { if (!(c)) DIE("REQUIRE failed line %d: %s", __LINE__, #c); } while (0)

static u64 gcdu(u64 a, u64 b) { while (b) { u64 t = a % b; a = b; b = t; } return a; }

/* ---------------- direct digit functions ---------------- */
static u64 sq_high(u64 m, u64 x, u64 j) {           /* j >= 1 */
    u64 M2 = m * m;
    u64 x2 = x * x;                                  /* x < m < 2^31 */
    u64 t = (u64)(((u128)((j - 1) % m) * (x2 % m)) % m);
    u128 N = ((u128)x2 + (u128)m * t) % M2;
    return (u64)(((u128)(m + 1) * N) / M2);
}
static u64 cube_high(u64 m, u64 x, u64 j) {         /* j >= 1 */
    u64 M2 = m * m; u128 M3 = (u128)M2 * m;
    u128 X = (u128)x * x * x;
    u64 n = j - 1;
    u64 Xm2 = (u64)(X % M2), Xm = (u64)(X % m);
    u64 c2 = n ? n * (n - 1) / 2 : 0;               /* C(n,2) */
    u128 t1 = (u128)m * (u64)(((u128)Xm2 * (n % M2)) % M2);
    u128 t2 = (u128)M2 * (u64)(((u128)Xm * (c2 % m)) % m);
    u128 N = (X + t1 + t2) % M3;
    return (u64)(((u128)(m + 1) * N) / M3);
}
/* digit j of the b-adic -R/m^2, 0 < R < m^2 */
static u64 negsq_low(u64 m, u64 R, u64 j) {
    u64 M2 = m * m, n = j + 1;
    u64 w = (u64)(((u128)(n % m) * (R % m)) % m);
    u128 N = ((u128)R + M2 - (u128)m * w) % M2;
    return (u64)(((u128)(m + 1) * N) / M2);
}
static u64 cube_low(u64 m, u64 x, u64 j) {          /* digit j of -x^3/m^3 */
    u64 M2 = m * m; u128 M3 = (u128)M2 * m;
    u128 X = (u128)x * x * x;
    u64 n = j + 1;
    u64 Xm2 = (u64)(X % M2), Xm = (u64)(X % m);
    u64 tri = (u64)(((u128)n * (n + 1)) / 2);
    u128 t1 = (u128)m * (u64)(((u128)Xm2 * (n % M2)) % M2);
    u128 t2 = (u128)M2 * (u64)(((u128)Xm * (tri % m)) % m);
    u128 N = (X + M3 - t1 + t2) % M3;
    return (u64)(((u128)(m + 1) * N) / M3);
}
/* square low digits: x^2/m^2 = 1 - R/m^2. carry extent c = first index with negsq digit != m. */
static u64 sq_low_carry(u64 m, u64 x) {
    u64 R = m * m - x * x, c = 0;
    while (negsq_low(m, R, c) == m) c++;
    return c;
}
static u64 sq_low(u64 m, u64 x, u64 j) {
    u64 R = m * m - x * x;
    u64 c = sq_low_carry(m, x);
    if (j < c) return 0;
    u64 d = negsq_low(m, R, j);
    return j == c ? d + 1 : d;
}

/* ---------------- modular arithmetic mod P (< 2^31) ---------------- */
static u64 mulm(u64 a, u64 b, u64 p) { return (a * b) % p; }
static u64 powm(u64 a, u64 e, u64 p) { u64 r = 1 % p; a %= p; while (e) { if (e & 1) r = mulm(r, a, p); a = mulm(a, a, p); e >>= 1; } return r; }
static u64 invm(u64 a, u64 p) { return powm(a, p - 2, p); }     /* p prime */
static i64 inv_mod_general(i64 a, i64 n) {         /* a invertible mod n */
    i64 r0 = n, r1 = ((a % n) + n) % n, s0 = 0, s1 = 1;
    while (r1) { i64 q = r0 / r1, t = r0 - q * r1; r0 = r1; r1 = t; t = s0 - q * s1; s0 = s1; s1 = t; }
    REQUIRE(r0 == 1);
    return ((s0 % n) + n) % n;
}

/* per-prime cube-root context */
typedef struct { u64 p; int e; u64 d, z, zinv, w1, u3; } CubeCtx;
static void cube_ctx(CubeCtx *C, u64 p) {
    C->p = p;
    if (p % 3 == 2) { C->e = 0; return; }
    u64 d = p - 1; int e = 0;
    while (d % 3 == 0) { d /= 3; e++; }
    C->d = d; C->e = e;
    u64 h = 2;
    while (powm(h, (p - 1) / 3, p) == 1) h++;       /* h a non-cube */
    C->z = powm(h, d, p);                           /* generator of the 3-Sylow subgroup (order 3^e) */
    C->zinv = invm(C->z, p);
    u64 w1 = C->z; for (int i = 0; i < e - 1; i++) w1 = powm(w1, 3, p);
    C->w1 = w1;                                     /* primitive cube root of unity */
    REQUIRE(w1 != 1 && powm(w1, 3, p) == 1);
    /* u3 = 3^-1 mod d (d coprime to 3); d may be 1 */
    C->u3 = d == 1 ? 0 : (u64)inv_mod_general(3, (i64)d);
}
/* all roots of r^3 = c mod p (c != 0); returns count, certified: each root cubed, distinct; absence by Euler */
static int cube_roots(const CubeCtx *C, u64 c, u64 out[3]) {
    u64 p = C->p;
    if (p % 3 == 2) {
        u64 r = powm(c, (2 * p - 1) / 3, p);
        REQUIRE(powm(r, 3, p) == c);
        out[0] = r; return 1;
    }
    if (powm(c, (p - 1) / 3, p) != 1) return 0;     /* not a cube: r^3=c would give c^((p-1)/3)=r^(p-1)=1 */
    u64 d = C->d; int e = C->e;
    u64 r0 = powm(c, C->u3, p);                     /* r0^3 = c * c^(3u-1), 3u-1 = 0 mod d */
    u64 err = mulm(powm(r0, 3, p), invm(c, p), p);  /* in the 3-Sylow subgroup */
    /* discrete log of err base z: err = z^L, 0 <= L < 3^e */
    u64 L = 0, pw = 1, cur = err;                   /* cur = err * z^-L */
    for (int i = 0; i < e; i++) {
        u64 g = cur; for (int k = 0; k < e - 1 - i; k++) g = powm(g, 3, p);
        int digit;
        if (g == 1) digit = 0; else if (g == C->w1) digit = 1; else if (g == mulm(C->w1, C->w1, p)) digit = 2;
        else DIE("dlog failed p=%llu", (unsigned long long)p);
        if (digit) { L += digit * pw; for (int k = 0; k < digit; k++) { u64 zp = powm(C->zinv, pw, p); cur = mulm(cur, zp, p); } }
        pw *= 3;
    }
    REQUIRE(cur == 1);
    REQUIRE(L % 3 == 0);
    u64 s = powm(C->zinv, L / 3, p);                /* s^3 = z^-L = err^-1 */
    u64 r = mulm(r0, s, p);
    (void)d;
    out[0] = r; out[1] = mulm(r, C->w1, p); out[2] = mulm(out[1], C->w1, p);
    for (int i = 0; i < 3; i++) { REQUIRE(powm(out[i], 3, p) == c); for (int k = 0; k < i; k++) REQUIRE(out[i] != out[k]); }
    return 3;
}

/* ---------------- certificate search ---------------- */
typedef struct {
    u64 m, x, s, B, g, Mg, inv, E;
    u128 M3; u64 M2;
} Dig;

static void dig_init(Dig *D, u64 m, u64 x, u64 E) {
    D->m = m; D->x = x; D->E = E;
    u64 x2 = x * x; D->s = x2 % m; D->B = x2 / m;
    D->g = gcdu(D->s, m); D->Mg = m / D->g;
    D->inv = D->Mg == 1 ? 0 : (u64)inv_mod_general((i64)(D->s / D->g), (i64)D->Mg);
    D->M2 = m * m; D->M3 = (u128)D->M2 * m;
}
/* given cube digit z, the square position p in [2,E-3] with that square digit (0 if none) */
static u64 sq_pos_for(const Dig *D, u64 z, int high) {
    u64 m = D->m, s = D->s, u;
    if (high) {          /* y = u + [u >= m-s], u = B + (p-1)s mod m */
        if (z == m - s) return 0;
        u = z < m - s ? z : z - 1;
        u64 diff = (u + m - D->B % m) % m;          /* (p-1) s = diff mod m */
        if (diff % D->g) return 0;
        u64 q = (u64)(((u128)(diff / D->g) * D->inv) % D->Mg);   /* p-1 = q mod Mg */
        u64 p = q + 1; if (p < 2) p += D->Mg;
        return (p <= D->E - 3) ? p : 0;
    } else {             /* y = u + [u >= s], u = (p+1)s - B - 1 mod m */
        if (z == s) return 0;
        u = z < s ? z : z - 1;
        u64 diff = (u + D->B % m + 1) % m;          /* (p+1) s = diff mod m */
        if (diff % D->g) return 0;
        u64 q = (u64)(((u128)(diff / D->g) * D->inv) % D->Mg);   /* p+1 = q mod Mg */
        u64 p = (q + D->Mg - 1) % D->Mg;  if (p < 2) p += D->Mg;
        return (p <= D->E - 3) ? p : 0;
    }
}
/* scan cube positions j = j0, j0+1, ..., j0+len-1 ; N maintained as a*m^2 + f with f = qm + r */
static long scan_mismatch = -1;   /* test mode: >=0 => compare every scanned digit with the direct formula */
static int scan(const Dig *D, int high, u64 j0, u64 len, u64 *pp, u64 *pj) {
    u64 m = D->m, M2 = D->M2;
    u128 X = (u128)D->x * D->x * D->x;
    /* N_j: high: X b^(j-1) mod m^3 ; low: X b^-(j+1) mod m^3 (then digit of -X/m^3) */
    u128 N;
    {
        u64 Xm2 = (u64)(X % M2), Xm = (u64)(X % m);
        if (high) { u64 n = j0 - 1; u64 c2 = (u64)(((u128)n * (n ? n - 1 : 0)) / 2);
            u128 t1 = (u128)m * (u64)(((u128)Xm2 * (n % M2)) % M2);
            u128 t2 = (u128)M2 * (u64)(((u128)Xm * (c2 % m)) % m);
            N = (X + t1 + t2) % D->M3; }
        else { u64 n = j0 + 1; u64 tri = (u64)(((u128)n * (n + 1)) / 2);
            u128 t1 = (u128)m * (u64)(((u128)Xm2 * (n % M2)) % M2);
            u128 t2 = (u128)M2 * (u64)(((u128)Xm * (tri % m)) % m);
            N = (X + D->M3 - t1 + t2) % D->M3; }
    }
    u64 a = (u64)(N / M2), f = (u64)(N % M2);
    for (u64 i = 0; i < len; i++) {
        u64 z = a + (((u128)(m + 1) * f) >= ((u128)(m - a) * M2));
        if (scan_mismatch >= 0) { u64 dz = high ? cube_high(m, D->x, j0 + i) : cube_low(m, D->x, j0 + i); if (dz != z) scan_mismatch++;
            u64 pq = sq_pos_for(D, z, high);
            if (pq) { u64 sz = high ? sq_high(m, D->x, pq) : sq_low(m, D->x, pq); if (sz != z) scan_mismatch += 1000000; }
        } else {
            u64 p = sq_pos_for(D, z, high);
            if (p) { *pp = p; *pj = j0 + i; return 1; }
        }
        u64 q = f / m, r = f % m;
        if (high) {  /* N' = (a+q) m^2 + (q+r) m + r */
            u64 lo = q + r, carry = 0;
            if (lo >= m) { lo -= m; carry = 1; }
            f = lo * m + r;
            a = (a + q + carry) % m;
        } else {     /* N' = (a - q + r) m^2 + (q - r) m + r */
            i64 mid = (i64)q - (i64)r, borrow = 0;
            if (mid < 0) { mid += (i64)m; borrow = 1; }
            f = (u64)mid * m + r;
            a = (u64)(((i64)a - (i64)q + (i64)r - borrow + 2 * (i64)m) % (i64)m);
        }
    }
    return 0;
}
/* van der Corput order of segment starts across the cube window */
#define SEG 192
#define MAXSEG 4096
static int find_hit(const Dig *D, int high, u64 *pp, u64 *pj, int *segs) {
    u64 lo = high ? 3 : 0, hi = high ? D->E - 4 : D->E - 1;   /* cube positions, inclusive */
    u64 W = hi - lo + 1, seg = W < SEG ? W : SEG;
    for (int t = 0; t < MAXSEG; t++) {
        /* fraction = bit-reversal of t over 12 bits */
        unsigned v = (unsigned)t, rev = 0; for (int b = 0; b < 12; b++) { rev = (rev << 1) | (v & 1); v >>= 1; }
        u64 start = lo + (u64)(((u128)W * rev) >> 12);
        if (start + seg > hi + 1) start = hi + 1 - seg;
        if (scan(D, high, start, seg, pp, pj)) { *segs = t + 1; return 1; }
    }
    *segs = MAXSEG;
    return 0;
}
/* independent final check with the direct formulas */
static int final_check(const Dig *D, int high, u64 p, u64 j) {
    u64 E = D->E;
    if (p < 2 || p > E - 3) return 0;
    if (high) { if (j < 3 || j > E - 4) return 0; return sq_high(D->m, D->x, p) == cube_high(D->m, D->x, j); }
    else {
        if (j > E - 1) return 0;
        if (sq_low_carry(D->m, D->x) >= p) return 0;   /* p must lie above the bottom carry */
        return sq_low(D->m, D->x, p) == cube_low(D->m, D->x, j);
    }
}

/* ---------------- enumeration ---------------- */
static const int QS[3] = {2, 4, 6};
static const int TS[7] = {2, 4, 6, 8, 10, 12, 14};   /* even |t| <= 17, t != 16; odd t impossible for even Q */
#define NROW 21                                        /* (Q,|t|) */
typedef struct {
    u64 posroots[NROW];       /* roots r of Q r^3 = +t mod P */
    u64 inst[NROW];           /* instances (both signs) passing congruence mod 8P and gcd(Q,A)=1 */
    u64 neg[NROW];            /* of which negative sign */
    u64 k8[NROW];             /* of which x in K8 (not tested) */
    u64 special[NROW];        /* of which s == 4 (tested too, counted separately) */
    u64 tested[NROW];         /* instances tested, s != 4, not in K8 */
    u64 g8[NROW];
    u64 cert[2];              /* certified ends (0 low, 1 high) */
    u64 nocert[2];
    u64 segsum[2]; int segmax[2];
    u64 primes, mod3_2;
    u64 firstP, lastP;
} Tot;

static int in_K8(u64 x, u64 m) {
    u64 x2 = x * x;
    if (gcdu(x2 % m, m) != 4) return 0;
    u64 M4 = 4 * m;
    u64 c = (u64)(((u128)x * x * x) % M4);
    return c == 8 || c == M4 - 8 || c == 24 || c == M4 - 24;
}

static FILE *flog, *fsamp;
static int enum_mode = 0;

static void do_instance(Tot *T, int row, u64 P, int Q, i64 tsigned, u64 y, i64 Egiven) {
    u64 m = 8 * P, x = 2 * y;
    u64 E = Egiven > 0 ? (u64)Egiven : (2997 * P + 4999) / 5000;
    if (enum_mode == 1) { printf("I %d %lld %llu\n", Q, (long long)tsigned, (unsigned long long)y); return; }
    if (in_K8(x, m)) { T->k8[row]++; return; }
    Dig D; dig_init(&D, m, x, E);
    REQUIRE(D.g == 4 || D.g == 8);
    if (D.g == 8) T->g8[row]++;
    int special = (D.s == 4);
    if (special) { T->special[row]++; REQUIRE(x == 4 * P - 2 || x == 4 * P + 2); }
    else T->tested[row]++;
    for (int high = 0; high <= 1; high++) {
        u64 p = 0, j = 0; int segs = 0;
        int ok = find_hit(&D, high, &p, &j, &segs) && final_check(&D, high, p, j);
        if (enum_mode == 2) { printf("C %llu %d %lld %llu %d %s %llu %llu\n", (unsigned long long)P, Q, (long long)tsigned,
                                     (unsigned long long)x, high, ok ? "hit" : "none", (unsigned long long)p, (unsigned long long)j); continue; }
        if (ok) { T->cert[high]++; T->segsum[high] += segs; if (segs > T->segmax[high]) T->segmax[high] = segs;
            if (fsamp && (segs > 64 || (P % 9973) == 1)) fprintf(fsamp, "%llu %d %lld %llu %d %llu %llu %d\n",
                (unsigned long long)P, Q, (long long)tsigned, (unsigned long long)x, high, (unsigned long long)p, (unsigned long long)j, segs); }
        else { T->nocert[high]++; fprintf(flog, "NOCERT P=%llu b=%llu Q=%d t=%lld x=%llu end=%s\n", (unsigned long long)P,
                (unsigned long long)(m + 1), Q, (long long)tsigned, (unsigned long long)x, high ? "high" : "low"); fflush(flog); }
    }
}

static void visit_prime(Tot *T, u64 P, i64 Egiven) {
    CubeCtx C; cube_ctx(&C, P);
    T->primes++; if (P % 3 == 2) T->mod3_2++;
    if (!T->firstP || P < T->firstP) T->firstP = P;
    if (P > T->lastP) T->lastP = P;
    u64 m = 8 * P;
    for (int qi = 0; qi < 3; qi++) for (int ti = 0; ti < 7; ti++) {
        int row = qi * 7 + ti, Q = QS[qi]; i64 t = TS[ti];
        u64 c = mulm(t % P, invm(Q, P), P);
        u64 roots[3]; int nr = cube_roots(&C, c, roots);
        T->posroots[row] += nr;
        for (int sg = 1; sg >= -1; sg -= 2) {
            for (int i = 0; i < nr; i++) {
                u64 r = sg > 0 ? roots[i] : P - roots[i];    /* (-r)^3 = -c */
                for (u64 y = r; y < 4 * P; y += P) {
                    i128 h = (i128)Q * y * y * y - (i128)(sg * t);
                    if (h % (i128)m != 0) continue;
                    i128 A = h / (i128)m;
                    i64 Ar = (i64)(A % Q); if (Ar < 0) Ar += Q;
                    if (gcdu((u64)Ar, (u64)Q) != 1) continue;
                    T->inst[row]++; if (sg < 0) T->neg[row]++;
                    do_instance(T, row, P, Q, sg * t, y, Egiven);
                }
            }
        }
    }
}

static void add_tot(Tot *a, const Tot *b) {
    for (int i = 0; i < NROW; i++) { a->posroots[i] += b->posroots[i]; a->inst[i] += b->inst[i]; a->neg[i] += b->neg[i];
        a->k8[i] += b->k8[i]; a->special[i] += b->special[i]; a->tested[i] += b->tested[i]; a->g8[i] += b->g8[i]; }
    for (int h = 0; h < 2; h++) { a->cert[h] += b->cert[h]; a->nocert[h] += b->nocert[h]; a->segsum[h] += b->segsum[h];
        if (b->segmax[h] > a->segmax[h]) a->segmax[h] = b->segmax[h]; }
    a->primes += b->primes; a->mod3_2 += b->mod3_2;
    if (b->firstP && (!a->firstP || b->firstP < a->firstP)) a->firstP = b->firstP;
    if (b->lastP > a->lastP) a->lastP = b->lastP;
}
static void print_tot(FILE *f, const Tot *T) {
    fprintf(f, "primes %llu first %llu last %llu mod3_2 %llu\n", (unsigned long long)T->primes, (unsigned long long)T->firstP,
            (unsigned long long)T->lastP, (unsigned long long)T->mod3_2);
    fprintf(f, "Q t posroots inst neg k8 special tested g8\n");
    for (int i = 0; i < NROW; i++) fprintf(f, "%d %d %llu %llu %llu %llu %llu %llu %llu\n", QS[i / 7], TS[i % 7],
        (unsigned long long)T->posroots[i], (unsigned long long)T->inst[i], (unsigned long long)T->neg[i], (unsigned long long)T->k8[i],
        (unsigned long long)T->special[i], (unsigned long long)T->tested[i], (unsigned long long)T->g8[i]);
    fprintf(f, "cert_low %llu cert_high %llu nocert_low %llu nocert_high %llu segsum_low %llu segsum_high %llu segmax_low %d segmax_high %d\n",
        (unsigned long long)T->cert[0], (unsigned long long)T->cert[1], (unsigned long long)T->nocert[0], (unsigned long long)T->nocert[1],
        (unsigned long long)T->segsum[0], (unsigned long long)T->segsum[1], T->segmax[0], T->segmax[1]);
}

/* sieve of odd numbers below HI */
static unsigned char *sieve(u64 HI) {
    u64 n = HI / 2 + 1; unsigned char *c = calloc(n, 1); REQUIRE(c);
    for (u64 p = 3; p * p < HI; p += 2) if (!c[p / 2]) for (u64 q = p * p; q < HI; q += 2 * p) c[q / 2] = 1;
    return c;   /* c[k]==0 <=> 2k+1 prime (k>=1) */
}

int main(int argc, char **argv) {
    if (argc >= 4 && !strcmp(argv[1], "digits")) {   /* o8a digits m x J : print first J digits of each kind */
        u64 m = strtoull(argv[2], 0, 10), x = strtoull(argv[3], 0, 10), J = strtoull(argv[4], 0, 10);
        printf("sqhigh"); for (u64 j = 1; j <= J; j++) printf(" %llu", (unsigned long long)sq_high(m, x, j)); printf("\n");
        printf("cubehigh"); for (u64 j = 1; j <= J; j++) printf(" %llu", (unsigned long long)cube_high(m, x, j)); printf("\n");
        printf("sqlow"); for (u64 j = 0; j < J; j++) printf(" %llu", (unsigned long long)sq_low(m, x, j)); printf("\n");
        printf("cubelow"); for (u64 j = 0; j < J; j++) printf(" %llu", (unsigned long long)cube_low(m, x, j)); printf("\n");
        return 0;
    }
    if (argc >= 5 && !strcmp(argv[1], "at")) {   /* o8a at m x j... : direct digits at given positions */
        u64 m = strtoull(argv[2], 0, 10), x = strtoull(argv[3], 0, 10);
        for (int i = 4; i < argc; i++) { u64 j = strtoull(argv[i], 0, 10);
            printf("%llu %llu %llu %llu %llu\n", (unsigned long long)j, (unsigned long long)sq_high(m, x, j), (unsigned long long)cube_high(m, x, j),
                   (unsigned long long)sq_low(m, x, j), (unsigned long long)cube_low(m, x, j)); }
        return 0;
    }
    if (argc >= 7 && !strcmp(argv[1], "scantest")) {   /* o8a scantest m x E j0 len : recurrence vs direct, both ends */
        u64 m = strtoull(argv[2], 0, 10), x = strtoull(argv[3], 0, 10), E = strtoull(argv[4], 0, 10);
        u64 j0 = strtoull(argv[5], 0, 10), len = strtoull(argv[6], 0, 10);
        Dig D; dig_init(&D, m, x, E); u64 p, j;
        for (int high = 0; high <= 1; high++) { scan_mismatch = 0; scan(&D, high, j0 + high, len, &p, &j);
            printf("scantest high=%d mismatches %ld\n", high, scan_mismatch); }
        return 0;
    }
    if (argc >= 3 && !strcmp(argv[1], "enum")) {
        enum_mode = 1; Tot T; memset(&T, 0, sizeof T);
        visit_prime(&T, strtoull(argv[2], 0, 10), 0); return 0;
    }
    if (argc >= 4 && !strcmp(argv[1], "cert")) {
        enum_mode = 2; Tot T; memset(&T, 0, sizeof T); flog = stderr;
        visit_prime(&T, strtoull(argv[2], 0, 10), strtoll(argv[3], 0, 10)); return 0;
    }
    if (argc >= 7 && !strcmp(argv[1], "run")) {
        u64 LO = strtoull(argv[2], 0, 10), HI = strtoull(argv[3], 0, 10);
        int W = atoi(argv[4]), NW = atoi(argv[5]); const char *pre = argv[6];
        char fn[512];
        snprintf(fn, sizeof fn, "%s.log", pre); flog = fopen(fn, "w"); REQUIRE(flog);
        snprintf(fn, sizeof fn, "%s.sample", pre); fsamp = fopen(fn, "w"); REQUIRE(fsamp);
        unsigned char *c = sieve(HI);
        Tot total; memset(&total, 0, sizeof total);
        time_t t0 = time(0);
        for (u64 blk = LO / 1000000; blk * 1000000 < HI; blk++) {
            if ((int)(blk % NW) != W) continue;
            Tot T; memset(&T, 0, sizeof T);
            u64 a = blk * 1000000 < LO ? LO : blk * 1000000, b = (blk + 1) * 1000000 > HI ? HI : (blk + 1) * 1000000;
            for (u64 P = a | 1; P < b; P += 2) if (P >= 3 && !c[P / 2]) visit_prime(&T, P, 0);
            add_tot(&total, &T);
            fprintf(flog, "BLOCK %llu [%llu,%llu) primes %llu tested %llu nocert %llu elapsed %lld\n", (unsigned long long)blk,
                (unsigned long long)a, (unsigned long long)b, (unsigned long long)T.primes,
                (unsigned long long)(T.cert[0] + T.nocert[0]), (unsigned long long)(T.nocert[0] + T.nocert[1]), (long long)(time(0) - t0));
            fflush(flog); fflush(fsamp);
        }
        snprintf(fn, sizeof fn, "%s.totals", pre); FILE *f = fopen(fn, "w"); REQUIRE(f);
        print_tot(f, &total); fprintf(f, "DONE elapsed %lld\n", (long long)(time(0) - t0)); fclose(f);
        fprintf(flog, "DONE\n"); fclose(flog); fclose(fsamp);
        return 0;
    }
    fprintf(stderr, "usage\n"); return 2;
}
