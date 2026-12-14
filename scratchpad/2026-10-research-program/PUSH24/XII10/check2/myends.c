/* myends.c -- check2 (independent checker of XII-10).  Own code, written from the definitions of [C12]:
 *   J(x): largest v with the low v digits of the b-adic x^2/m^2 and of the b-adic -x^3/m^3 2v distinct values;
 *   K(x): largest u with the digits z2+1..u-3 after the point of (x/m)^2 and z3+1..u-4 of (x/m)^3 distinct
 *         (z2, z3 = numbers of leading zero digits after the point).
 * Digits (derived here, validated against big integers by mycheck.py):
 *   real digit j >= 1 of A/D (0 < A < D, D = m^e, b = m + 1):  floor(b R / D), R = A b^(j-1) mod D;
 *   b-adic digit k >= 0 of -A/D:                                 floor(b R / D), R = A b^-(k+1) mod D;
 *   b-adic x^2/m^2 = 1 + (-(m^2 - x^2)/m^2): the digits of -(m^2-x^2)/m^2 plus one at digit 0 (carry flagged).
 * R is kept in base m (digits r0, r1[, r2]); multiplying by b = 1 + m or by b^-1 = 1 - m + m^2 (mod m^3) only
 * shifts these digits, so everything is 64-bit.  floor(bR/m^2) = q + [q + r >= m] for R = q m + r;
 * floor(bR/m^3) = r2 + [r1 + r2 >= m  or  (r1 + r2 == m - 1 and r0 + r1 >= m)].
 *
 * Input lines:   M MODE      MODE = c41 (class (4;+-1) of 3 | x), res (XII-9's R(m): 5 + 27 classes),
 *                            or  "M list x1 x2 ..." (given digits).   Base b = 9M + 1, m = 9M.
 * Output: per digit  "D M x cls J K"  (cls = q0:t or Q0:tau for 3 !| x), per base "B M E n maxJ maxK long".
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef uint64_t u64; typedef int64_t i64; typedef unsigned __int128 u128;

static u64 *bm; static u64 bmsize; static u64 *touched; static u64 ntouched, captouched;
static int seen_insert(u64 v) {           /* returns 1 if v was already present */
    u64 w = v >> 6, bit = 1ULL << (v & 63);
    if (bm[w] & bit) return 1;
    bm[w] |= bit;
    if (ntouched == captouched) { captouched = captouched * 2 + 1024; touched = realloc(touched, captouched * 8); }
    touched[ntouched++] = w; return 0;
}
static void seen_clear(void) { for (u64 i = 0; i < ntouched; i++) bm[touched[i]] = 0; ntouched = 0; }

static u64 mulmod(u64 a, u64 b, u64 n) { if (n < (1ULL << 32)) return a * b % n; return (u64)((u128)a * b % n); }

typedef struct { u64 q, r; } sq_t;           /* R = q m + r  (mod m^2) */
typedef struct { u64 r0, r1, r2; } cb_t;     /* R = r0 + r1 m + r2 m^2 (mod m^3) */
static u64 M_, m_;
static inline u64 sq_digit(sq_t s) { return s.q + (s.q + s.r >= m_); }
static inline u64 cb_digit(cb_t c) { u64 S = c.r1 + c.r2; return c.r2 + (S >= m_ || (S == m_ - 1 && c.r0 + c.r1 >= m_)); }
static inline void sq_mul_b(sq_t *s) { s->q += s->r; if (s->q >= m_) s->q -= m_; }            /* R (1+m) */
static inline void sq_mul_binv(sq_t *s) { s->q = s->q >= s->r ? s->q - s->r : s->q + m_ - s->r; } /* R (1-m) */
static inline void cb_mul_b(cb_t *c) {                                                          /* R (1+m) */
    u64 t1 = c->r1 + c->r0, car = 0; if (t1 >= m_) { t1 -= m_; car = 1; }
    u64 t2 = c->r2 + c->r1 + car; t2 %= m_; c->r1 = t1; c->r2 = t2;
}
static inline void cb_mul_binv(cb_t *c) {                                                       /* R (1-m+m^2) */
    i64 t1 = (i64)c->r1 - (i64)c->r0, bor = 0; if (t1 < 0) { t1 += m_; bor = 1; }
    i64 t2 = (i64)c->r2 - (i64)c->r1 + (i64)c->r0 - bor; t2 %= (i64)m_; if (t2 < 0) t2 += m_;
    c->r1 = (u64)t1; c->r2 = (u64)t2;
}
static sq_t sq_from(u128 R) { sq_t s; s.q = (u64)(R / m_); s.r = (u64)(R % m_); return s; }
static cb_t cb_from(u128 R) { cb_t c; c.r0 = (u64)(R % m_); R /= m_; c.r1 = (u64)(R % m_); c.r2 = (u64)(R / m_); return c; }

/* exact J and K of x (stop at cap: returns cap if no repeat before) */
static void ends(u64 x, u64 cap, u64 *J, u64 *K, int *carryflag) {
    u128 m2 = (u128)m_ * m_;
    u128 x2 = (u128)x * x;                      /* < m^2 */
    u128 x3 = x2 * x;                           /* < m^3 (m < 2^41) */
    /* low end.  square: digits of -(m^2-x^2)/m^2, R_k = A' b^-(k+1);  cube: R_k = x^3 b^-(k+1) mod m^3 */
    sq_t s = sq_from(m2 - x2); sq_mul_binv(&s);
    cb_t c = cb_from(x3); cb_mul_binv(&c);
    u64 v; int carry = 0;
    for (v = 0; v < cap; v++) {
        u64 ds = sq_digit(s);
        if (v == 0) { if (ds == m_) { carry = 1; ds = 0; } else ds += 1; }
        else if (carry) { if (ds == m_) ds = 0; else { ds += 1; carry = 0; } }
        u64 dc = cb_digit(c);
        if (seen_insert(ds)) break;
        if (seen_insert(dc)) break;
        sq_mul_binv(&s); cb_mul_binv(&c);
    }
    *J = v; seen_clear(); *carryflag = carry;
    /* high end.  real digit j: R = A b^(j-1) */
    sq_t S = sq_from(x2); cb_t Cc = cb_from(x3);
    u64 z2 = 0, z3 = 0;
    { sq_t t = S; while (sq_digit(t) == 0) { z2++; sq_mul_b(&t); } }
    { cb_t t = Cc; while (cb_digit(t) == 0) { z3++; cb_mul_b(&t); } }
    /* position pointers: next square digit index js (starting at z2+1), cube jc (z3+1) */
    sq_t ps = S; for (u64 i = 1; i < z2 + 1; i++) sq_mul_b(&ps);
    cb_t pc = Cc; for (u64 i = 1; i < z3 + 1; i++) cb_mul_b(&pc);
    u64 u; int brk = 0;
    for (u = 1; u <= cap && !brk; u++) {
        if (u >= 3 && u - 3 >= z2 + 1) { if (seen_insert(sq_digit(ps))) { brk = 1; break; } sq_mul_b(&ps); }
        if (u >= 4 && u - 4 >= z3 + 1) { if (seen_insert(cb_digit(pc))) { brk = 1; break; } cb_mul_b(&pc); }
    }
    *K = brk ? u - 1 : cap; seen_clear();
}

/* class labels */
static const int T1_2[] = {7, 11, 25, 29, 43, 47, 61, 65, 79, 83, 97};
static const int T1_4[] = {5, 13, 23, 31, 41, 49, 59, 67, 77, 85};
static const int T1_8[] = {1, 17, 19, 35, 37, 53};
static i64 gcdl(i64 a, i64 b) { if (a < 0) a = -a; if (b < 0) b = -b; while (b) { i64 t = a % b; a = b; b = t; } return a; }
static int in(const int *a, int n, i64 v) { for (int i = 0; i < n; i++) if (a[i] == v) return 1; return 0; }

/* returns class string or NULL. mode 0 = c41, 1 = res */
static const char *classify(u64 x, int mode, char *buf) {
    if (x % M_ == 0) return NULL;
    if (x % 3 == 0) {
        u64 xp = x / 3, n3 = 3 * M_;
        u64 y = mulmod(mulmod(xp % n3, xp % n3, n3), xp % n3, n3);
        static const int Q[5] = {2, 4, 4, 6, 8}, Tt[5] = {3, 1, 3, 3, 1};
        for (int i = 0; i < 5; i++) {
            if (mode == 0 && !(Q[i] == 4 && Tt[i] == 1)) continue;
            for (int sg = -1; sg <= 1; sg += 2) {
                i64 t = sg * Tt[i];
                i64 num = (i64)Q[i] * (i64)y - t;
                if (num % (i64)n3) continue;
                i64 a = num / (i64)n3;
                if (gcdl(a, Q[i]) != 1) continue;
                sprintf(buf, "%d:%lld", Q[i], (long long)t); return buf;
            }
        }
        return NULL;
    }
    if (mode == 0) return NULL;
    u64 X0 = mulmod(mulmod(x, x, m_), x, m_);
    static const int Q1[3] = {2, 4, 8};
    for (int i = 0; i < 3; i++) {
        i64 qX = (i64)Q1[i] * (i64)X0;
        i64 r = qX % (i64)m_; if (r > (i64)(m_ / 2)) r -= (i64)m_;
        i64 ar = r < 0 ? -r : r;
        int ok = (Q1[i] == 2 && in(T1_2, 11, ar)) || (Q1[i] == 4 && in(T1_4, 10, ar)) || (Q1[i] == 8 && in(T1_8, 6, ar));
        if (!ok) continue;
        i64 a = (i64)((qX - r) / m_);
        if (gcdl(a, Q1[i]) != 1) continue;
        sprintf(buf, "Q%d:%lld", Q1[i], (long long)r); return buf;
    }
    return NULL;
}

int main(int argc, char **argv) {
    u64 cap_frac_num = argc > 1 ? strtoull(argv[1], 0, 10) : 0;  /* optional cap in units of m/1000 (0: L-1) */
    char line[1 << 16];
    while (fgets(line, sizeof line, stdin)) {
        char *p = line; M_ = strtoull(p, &p, 10); if (!M_) continue;
        while (*p == ' ') p++;
        int mode = !strncmp(p, "c41", 3) ? 0 : !strncmp(p, "res", 3) ? 1 : 2;
        m_ = 9 * M_; u64 b = m_ + 1;
        u64 E = (u64)(((u128)177 * m_ + 1999) / 2000);
        u64 L = (b + 4) / 5;
        u64 cap = cap_frac_num ? (u64)((u128)m_ * cap_frac_num / 1000) : L - 1;
        if (cap > L - 1) cap = L - 1;
        u64 need = (b >> 6) + 2;
        if (need > bmsize) { free(bm); bm = calloc(need, 8); bmsize = need; }
        u64 n = 0, maxJ = 0, maxK = 0, nlong = 0;
        char buf[64];
        u64 *xs = NULL; const char **cl = NULL; u64 nx = 0, capx = 0;
        if (mode == 2) {
            p += 4;
            while (1) { while (*p == ' ') p++; if (*p < '0' || *p > '9') break; u64 x = strtoull(p, &p, 10);
                if (nx == capx) { capx = capx * 2 + 16; xs = realloc(xs, capx * 8); }
                xs[nx++] = x; }
        } else {
            for (u64 x = 1; x < m_; x++) {
                if (mode == 0 && x % 3) continue;
                const char *c = classify(x, mode, buf);
                if (!c) continue;
                if (nx == capx) { capx = capx * 2 + 16; xs = realloc(xs, capx * 8); cl = realloc(cl, capx * sizeof(char *)); }
                xs[nx] = x; cl[nx] = strdup(c); nx++;
            }
        }
        for (u64 i = 0; i < nx; i++) {
            u64 J, K; int cf;
            ends(xs[i], cap, &J, &K, &cf);
            n++; if (J > maxJ) maxJ = J; if (K > maxK) maxK = K;
            if (J >= E || K >= E) nlong++;
            printf("D %llu %llu %s %llu %llu%s\n", (unsigned long long)M_, (unsigned long long)xs[i],
                   mode == 2 ? "-" : cl[i], (unsigned long long)J, (unsigned long long)K, cf ? " CARRY" : "");
        }
        printf("B %llu %llu %llu %llu %llu %llu\n", (unsigned long long)M_, (unsigned long long)E, (unsigned long long)n,
               (unsigned long long)maxJ, (unsigned long long)maxK, (unsigned long long)nlong);
        fflush(stdout);
        if (cl) { for (u64 i = 0; i < nx; i++) free((void *)cl[i]); free(cl); }
        free(xs);
    }
    printf("END\n");
    return 0;
}
