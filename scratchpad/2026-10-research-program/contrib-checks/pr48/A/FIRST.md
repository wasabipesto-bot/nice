# PR 48 referee A: statement before reading the proof (written 2026-12-15)

Statement. For every integer e >= 16, put m = 3^e, b = m + 1. There are no integers a, c, u, v with
0 < a <= m, 0 <= c <= m, a != c, u, v >= 1 such that n = [a]^u [c]^v (base b) is nice, i.e. the base-b digits of
n^2 and n^3 together contain each of 0, 1, ..., m exactly once. (Split: e >= 19 in writing, e = 16, 17, 18 by an
exhaustive finite computation.)

Inputs taken from earlier checked work: the [C12] reduction (u + v = L = ceil(b/5), u <= K(a), v <= J(c)) and the
digit forms of XII5 Lemmas 1-2 (square digits along an AP of step s = x^2 mod m; cube digits floor(b{F(k)/m})).

What would refute it: one nice two-run number in some base 3^e + 1, e >= 16; or (for the proof) a pair (a, c)
with K(a) + J(c) >= L in such a base that the proof's tables say cannot exist.

Small exact cases: compute J(x), K(x) for all x at e = 7..12 (and 16 if budget allows) by direct digit
evaluation; check the claimed long-end families (x = 2m/3 +- 3, J = m/9 + 1); check whether any end-passing pair
exists; recompute the residue tables mod 81 / 243 by brute force over all residues.

Expected weakest points: (i) the transfer of XII8 Lemmas 1-3 (written for b-1 with a large prime factor) to a
3-power modulus where gcd(x^2, m) can be large; (ii) division of the centre condition by 27 when the base is
3-adic -- invertibility of the coefficient mod 3^(e-3); (iii) uniformity in the window length (constants like
.0888 m vs m/9 + 4 vs m/5) and the e at which the inequalities first hold; (iv) the local mod-81/243 tables:
completeness of the enumeration over all four cube coefficients; (v) digit-sum mismatch mod 9 when the carry
structure of n^2 + n^3 mod m only gives information mod m (fine, since 9 | m).
