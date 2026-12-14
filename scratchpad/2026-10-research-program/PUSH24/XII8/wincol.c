/* XII-8: exhibit the collision asserted by Theorem 3 (PROOF.md) from the exact digits of n^2 and n^3.
 *
 *   cc -O2 -o wincol wincol.c ;  ./wincol < in.txt > out.txt
 *
 * Input lines:  b a c u v clo     (n = [a]^u [c]^v in base b; clo = lower exponent of the designated cube segment)
 * Windows (PROOF.md, Theorem 2): w = min(u, v), T1 = (w - 3)/2, T2 = (max(u, v) - 3)/2 (integer divisions);
 *   cube window   = positions clo + 4, ..., clo + 4 + 2 T1 - 2          of n^3;
 *   square window = positions L + v + 3, ..., L + v + 3 + 2 T2 - 2      of n^2 if u >= v,
 *                   positions 3, ..., 3 + 2 T2 - 2                      of n^2 if u < v.
 * Digits: the exact recurrence of PUSH24/XII6/bridge.c (copied), with its self-check.
 * Output per word:
 *   V b a c u v clo T1 T2 shared sqdup kc ks val
 * shared = number of distinct values of the cube window that occur in the square window; sqdup = number of
 * repeated values inside the square window; (kc, ks, val) = one witness: digit kc of n^3 = digit ks of n^2 = val
 * (0 0 0 when shared = 0).
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef __int128 i128;
typedef uint64_t u64;
typedef int64_t i64;

typedef struct { i64 e; i128 c; } term_t;
static int add_term(term_t *T, int n, i64 e, i128 c) {
    for (int i = 0; i < n; i++) if (T[i].e == e) { T[i].c += c; return n; }
    T[n].e = e; T[n].c = c; return n + 1;
}
static i128 floordiv(i128 a, i128 b) { i128 q = a / b; if ((a % b != 0) && ((a < 0) != (b < 0))) q--; return q; }

static int power_digits(u64 b, u64 L, u64 a, u64 c, u64 v, int deg, uint32_t *out) {
    term_t P[3] = { { (i64)L, (i128)a }, { (i64)v, -((i128)a - (i128)c) }, { 0, -(i128)c } };
    term_t T[32]; int n = 0;
    if (deg == 2) {
        for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) n = add_term(T, n, P[i].e + P[j].e, P[i].c * P[j].c);
    } else {
        for (int i = 0; i < 3; i++) for (int j = 0; j < 3; j++) for (int k = 0; k < 3; k++)
            n = add_term(T, n, P[i].e + P[j].e + P[k].e, -(P[i].c * P[j].c * P[k].c));
    }
    u64 len = deg * L, extra = 4;
    i128 W = 0, Dd = 0, S0 = 0, carry = 0, bb = (i128)b;
    for (u64 t = 0; t < len + extra; t++) {
        if (t > 0) { if (deg == 2) W += S0; else { W += Dd; Dd += S0; } }
        for (int i = 0; i < n; i++) if ((u64)T[i].e == t) { W += T[i].c; if (deg == 3) Dd += 2 * T[i].c; S0 += T[i].c; }
        i128 tot = W + carry, qq = floordiv(tot, bb);
        u64 d = (u64)(tot - qq * bb); carry = qq;
        if (t < len) out[t] = (uint32_t)d;
        else if (d != 0) return 0;
    }
    if (S0 != 0) return 0;
    if (deg == 3 && Dd != 0) return 0;
    if (carry * (bb - 1) != W) return 0;
    return 1;
}

int main(void) {
    u64 b, a, c, u, v, clo; size_t cap = 0, bcap = 0;
    uint32_t *d2 = NULL, *d3 = NULL, *pos2 = NULL, *st3 = NULL;
    while (scanf("%llu %llu %llu %llu %llu %llu", (unsigned long long *)&b, (unsigned long long *)&a, (unsigned long long *)&c,
                 (unsigned long long *)&u, (unsigned long long *)&v, (unsigned long long *)&clo) == 6) {
        u64 L = u + v, w = u < v ? u : v, W = u < v ? v : u;
        u64 T1 = (w - 3) / 2, T2 = (W - 3) / 2;
        if (cap < 3 * L + 8) { cap = 3 * L + 8; d2 = realloc(d2, 4 * cap); d3 = realloc(d3, 4 * cap); }
        if (bcap < b + 1) { bcap = b + 1; free(pos2); free(st3); pos2 = calloc(bcap, 4); st3 = calloc(bcap, 4); }
        if (!power_digits(b, L, a, c, v, 2, d2) || !power_digits(b, L, a, c, v, 3, d3)) { printf("BAD %llu\n", (unsigned long long)b); return 1; }
        u64 slo = (u >= v) ? L + v + 3 : 3, shi = slo + 2 * T2 - 1;       /* [slo, shi) */
        u64 klo = clo + 4, khi = klo + 2 * T1 - 1;                         /* [klo, khi) */
        if (shi > 2 * L - 1 || khi > clo + w) { printf("RANGE %llu\n", (unsigned long long)b); return 1; }
        u64 sqdup = 0, shared = 0, kc = 0, ks = 0, val = 0;
        for (u64 i = slo; i < shi; i++) { if (pos2[d2[i]]) sqdup++; else pos2[d2[i]] = (uint32_t)(i + 1); }
        for (u64 i = klo; i < khi; i++) {
            uint32_t x = d3[i];
            if (st3[x]) continue;
            st3[x] = 1;
            if (pos2[x]) { if (!shared) { kc = i; ks = pos2[x] - 1; val = x; } shared++; }
        }
        printf("V %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu %llu\n", (unsigned long long)b, (unsigned long long)a,
               (unsigned long long)c, (unsigned long long)u, (unsigned long long)v, (unsigned long long)clo, (unsigned long long)T1,
               (unsigned long long)T2, (unsigned long long)shared, (unsigned long long)sqdup, (unsigned long long)kc,
               (unsigned long long)ks, (unsigned long long)val);
        for (u64 i = slo; i < shi; i++) pos2[d2[i]] = 0;
        for (u64 i = klo; i < khi; i++) st3[d3[i]] = 0;
    }
    return 0;
}
