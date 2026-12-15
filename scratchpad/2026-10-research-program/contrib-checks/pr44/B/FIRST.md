# PR 44 referee B: first reading (before the proof)

Statement (my words). For every prime P with P >= 2,000,000, put b = 8P + 1. For every n whose base-b
representation is a^u c^v (digit a repeated u >= 1 times, then digit c repeated v >= 1 times, a != c, a >= 1),
n is not nice in base b, i.e. the base-b digits of n^2 followed by those of n^3 are not a permutation of
0..b-1. (P >= 2*10^8 is pull request 36; new range 2*10^6 <= P < 2*10^8.)

What refutes it: one prime P >= 2e6 and one (a, c, u, v) giving a nice n. Weaker refutations of the proof:
a lemma (digit-window formula, forced-length bound .6P-1029 < l, parity exclusion) failing on a real base.

Small exact tests possible: digit formulas of n^2 and n^3 for two-run n at small bases b = 8P+1 (P prime,
both P = 1 mod 3 and P = 2 mod 3) compared with exact big-integer arithmetic; the low/high end digit formulas
at the real size P ~ 2e6 computed by modular arithmetic (low end) and by exact rational leading parts
(high end); the numerical margins at P = 2,000,003 recomputed exactly; the least P where each margin closes.

Expected weak points: uniformity of the cited forced-length bounds (P >= P0(8) - is 2e6 >= P0(8)?); the case
P | Z in the cited XII8 Theorem 2; the cleared-denominator size budget of the quadratic identities; the
"half the narrower triangle" subtraction; a Fourier/character completion modulo 2P (composite modulus) that
needs only prime-modulus input; margins that close only above 2e6.
