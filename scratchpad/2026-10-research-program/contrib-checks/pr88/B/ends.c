/* Referee B, PR 88: exact low/high ends J(x), K(x) of a digit x in base b = m+1.
   Definitions ([C12] as quoted in XII15 §1):
   K(x): largest u <= L-1 (L = ceil(b/5)) such that the square digits at positions z2+1..u-3 after the
         point of (x/m)^2 and the cube digits at positions z3+1..u-4 of (x/m)^3 are pairwise distinct; K >= 7.
   J(x): largest v <= L-1 such that the low v b-adic digits of x^2/m^2 and of -x^3/m^3 are 2v distinct values.
   Digit generators (verified against long division / b-adic inversion by verify.py):
     high square digit j>=1: N=[q2+(j-1)s]_m, y=N+[N+s>=m]
     low  square digit k>=1: N=[(k+1)s-q2-1]_m, y=N+[N>=s]  (k=1: +1 mod b when b|x^2); digit 0 = x^2 mod b
     cube: G(k) = m^2 F(k) mod m^3, D(k) = floor(b G/m^3); high digit j>=1 = D(j-1), low digit j>=0 = D(-j-1).
   Input lines: "m x"; output: "m x J K".  m < 5e10. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
typedef uint64_t u64;

static uint8_t *bits = NULL; static u64 bitsz = 0;
static u64 *touched = NULL; static u64 ntouched = 0, tcap = 0;

static inline int test_set(u64 v) {
    u64 w = v >> 3; uint8_t msk = 1u << (v & 7);
    if (bits[w] & msk) return 1;
    bits[w] |= msk;
    if (ntouched == tcap) { tcap = tcap ? 2 * tcap : (1 << 20); touched = realloc(touched, tcap * sizeof(u64)); if (!touched) { perror("realloc"); exit(1);} }
    touched[ntouched++] = v; return 0;
}
static void clear_all(void) { for (u64 i = 0; i < ntouched; i++) bits[touched[i] >> 3] = 0; ntouched = 0; }

typedef struct { u64 m, b; u128 M2, M3; u64 e0, e1; u128 G; u64 c; } cube_t;
/* G(k) = X C(k,2) m^2 + X k m + X  mod m^3 ; Delta(k) = G(k+1)-G(k) = m (e0 + c(k) m), c(k) = (e1 + e0 k) mod m */
static void cube_init(cube_t *C, u64 m, u64 x, long k0) { /* k0 in {2,-1}: C(k0,2) = 1 */
    C->m = m; C->b = m + 1; C->M2 = (u128)m * m; C->M3 = C->M2 * m;
    u128 X = (u128)x * x % C->M3; X = X * x % C->M3; /* x < m so X < m^3 exactly, but keep mod */
    u128 X2 = X % C->M2; C->e0 = (u64)(X2 % m); C->e1 = (u64)(X2 / m);
    u64 Xm = (u64)(X % m);
    u128 G = X;
    G = (G + C->M2 * Xm) % C->M3;                  /* X m^2 */
    u128 t = (X2 * m) % C->M3;                     /* X m mod m^3 = m (X mod m^2) */
    if (k0 == 2) { G = (G + t) % C->M3; G = (G + t) % C->M3; }
    else { G = (G + C->M3 - t) % C->M3; }
    C->G = G;
    /* c(k0) = (e1 + e0 k0) mod m */
    if (k0 == 2) C->c = (u64)(((u128)C->e1 + 2 * (u128)C->e0) % m);
    else C->c = (C->e1 + m - C->e0) % m; /* c(-1) */
}
static inline u64 cube_digit(const cube_t *C) {
    u64 g2 = (u64)(C->G / C->M2); u128 r = C->G % C->M2;
    u128 T = (u128)g2 * C->M2 + (u128)(C->m + 1) * r;
    return g2 + (T >= C->M3 ? 1 : 0);
}
static inline void cube_up(cube_t *C) { /* k -> k+1 */
    u128 d = (u128)C->m * ((u128)C->e0 + (u128)C->c * C->m);
    C->G += d; if (C->G >= C->M3) C->G -= C->M3;
    C->c += C->e0; if (C->c >= C->m) C->c -= C->m;
}
static inline void cube_down(cube_t *C) { /* k -> k-1: c(k-1) = c(k)-e0, G(k-1) = G(k) - Delta(k-1) */
    C->c = (C->c >= C->e0) ? C->c - C->e0 : C->c + C->m - C->e0;
    u128 d = (u128)C->m * ((u128)C->e0 + (u128)C->c * C->m);
    C->G = (C->G >= d) ? C->G - d : C->G + C->M3 - d;
}

static u64 endK(u64 m, u64 x, u64 Lm1) {
    u64 b = m + 1; u64 s = (u64)((u128)x * x % m), q2 = (u64)((u128)x * x / m);
    /* high square digits */
    u64 N = q2 % m; /* position 1 */
    /* compute leading zeros z2 */
    cube_t C; cube_init(&C, m, x, 2); /* D(2) = high cube digit 3; need digits 1,2 = D(0), D(1) */
    /* digits 1,2 of cube: D(0), D(1): compute separately by stepping from k=-1 */
    cube_t C0; cube_init(&C0, m, x, -1); cube_up(&C0); u64 c1 = cube_digit(&C0); cube_up(&C0); u64 c2 = cube_digit(&C0);
    cube_up(&C0); /* now at k=2 */
    if (C0.G != C.G || C0.c != C.c) { fprintf(stderr, "cube init mismatch m=%llu x=%llu\n", (unsigned long long)m, (unsigned long long)x); exit(2); }
    u64 y1 = N + ((N + s >= m) ? 1 : 0);
    u64 N2 = N + s; if (N2 >= m) N2 -= m; u64 y2 = N2 + ((N2 + s >= m) ? 1 : 0);
    int z2 = (y1 == 0) ? ((y2 == 0) ? 2 : 1) : 0;
    u64 c3 = cube_digit(&C);
    int z3 = (c1 == 0) ? ((c2 == 0) ? ((c3 == 0) ? 3 : 2) : 1) : 0;
    if (z2 > 1 || z3 > 2) { fprintf(stderr, "zeros z2=%d z3=%d m=%llu x=%llu\n", z2, z3, (unsigned long long)m, (unsigned long long)x); exit(2); }
    /* iterate u = 4,5,...: add square position u-3 (if >= z2+1), cube position u-4 (if >= z3+1) */
    u64 sqN = N; u64 sqpos = 1; /* sqN = N at position sqpos */
    u64 cpos = 1; cube_t Cc; cube_init(&Cc, m, x, -1); cube_up(&Cc); /* at k=0 -> cube position 1 */
    u64 K = 0; int coll = 0;
    for (u64 u = 4; u <= Lm1; u++) {
        u64 ps = u - 3; /* square position to add */
        while (sqpos < ps) { sqN += s; if (sqN >= m) sqN -= m; sqpos++; }
        if (ps >= (u64)z2 + 1) { u64 y = sqN + ((sqN + s >= m) ? 1 : 0); if (test_set(y)) { coll = 1; K = u - 1; break; } }
        u64 pc = u - 4;
        if (pc >= 1) { while (cpos < pc) { cube_up(&Cc); cpos++; }
            if (pc >= (u64)z3 + 1) { u64 d = cube_digit(&Cc); if (test_set(d)) { coll = 1; K = u - 1; break; } } }
    }
    if (!coll) K = Lm1;
    clear_all();
    if (K < 7) K = 7;
    return K;
}

static u64 endJ(u64 m, u64 x, u64 Lm1) {
    u64 b = m + 1; u64 s = (u64)((u128)x * x % m), q2 = (u64)((u128)x * x / m);
    u128 xx = (u128)x * x; int bdiv = (xx % b) == 0;
    cube_t C; cube_init(&C, m, x, -1); /* low cube digit 0 = D(-1) */
    /* low square: digit 0 = x^2 mod b; digit k>=1: N_k = [(k+1)s - q2 - 1]_m */
    u64 Nk = (u64)(((u128)2 * s + 2 * (u128)m - (q2 % m) - 1) % m); /* k=1 */
    u64 J = 0; int coll = 0;
    for (u64 v = 1; v <= Lm1; v++) {
        u64 k = v - 1; u64 y;
        if (k == 0) y = (u64)(xx % b);
        else { y = Nk + ((Nk >= s) ? 1 : 0); if (k == 1 && bdiv) y = (y + 1) % b; Nk += s; if (Nk >= m) Nk -= m; }
        if (test_set(y)) { coll = 1; J = v - 1; break; }
        if (k > 0) cube_down(&C);
        u64 d = cube_digit(&C);
        if (test_set(d)) { coll = 1; J = v - 1; break; }
    }
    if (!coll) J = Lm1;
    clear_all();
    return J;
}

int main(int argc, char **argv) {
    unsigned long long m, x; u64 curm = 0;
    char line[256];
    if (argc >= 4 && !strcmp(argv[1], "all")) { /* all units of every m in [M1,M2] with m % step == res */
        u64 M1 = strtoull(argv[2], 0, 10), M2 = strtoull(argv[3], 0, 10);
        u64 step = argc >= 6 ? strtoull(argv[4], 0, 10) : 1, res = argc >= 6 ? strtoull(argv[5], 0, 10) : 0;
        bits = calloc((M2 + 1) / 8 + 2, 1);
        for (u64 mm = M1; mm <= M2; mm++) {
            if (mm % step != res) continue;
            u64 b = mm + 1, L = (b + 4) / 5, Lm1 = L - 1, E = (mm + 9) / 10, best = 0, bx = 0, nl = 0;
            for (u64 xx = 1; xx < mm; xx++) {
                u64 a = xx, c = mm; while (c) { u64 t = a % c; a = c; c = t; }
                if (a != 1) continue;
                u64 J = endJ(mm, xx, Lm1), K = endK(mm, xx, Lm1);
                if (J >= E || K >= E) { printf("L %llu %llu %llu %llu\n", (unsigned long long)mm, (unsigned long long)xx, (unsigned long long)J, (unsigned long long)K); nl++; }
                u64 e = J > K ? J : K; if (e > best) { best = e; bx = xx; }
            }
            printf("S %llu %llu %llu %.6f %llu\n", (unsigned long long)mm, (unsigned long long)bx, (unsigned long long)best, (double)best / mm, (unsigned long long)nl);
            fflush(stdout);
        }
        return 0;
    }
    while (fgets(line, sizeof line, stdin)) {
        if (sscanf(line, "%llu %llu", &m, &x) != 2) { fputs(line, stdout); fflush(stdout); continue; }
        if (m != curm) {
            u64 need = (m + 1) / 8 + 1;
            if (need > bitsz) { free(bits); bits = calloc(need, 1); if (!bits) { perror("calloc"); return 1; } bitsz = need; }
            curm = m;
        }
        u64 b = m + 1, L = (b + 4) / 5, Lm1 = L - 1;
        u64 J = endJ(m, x, Lm1), K = endK(m, x, Lm1);
        printf("%llu %llu %llu %llu\n", m, x, (unsigned long long)J, (unsigned long long)K);
        fflush(stdout);
    }
    return 0;
}
