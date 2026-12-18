# PR 76 referee B: before reading the proof (written 2026-12-18 ~12:55 UTC)

Statement (i), local. For every integer m >= M = 9*10^12 (b = m+1), every digit x in 1..m-1:
 (a) if gcd(x, m) = 1 (unit) then J(x) < E and K(x) < E, E = ceil(m/10);
 (b) if 5 does not divide m and m is not 2 mod 4, and x is a non-unit with J(x) >= E or K(x) >= E, then
     (g, Q, t) is one of eleven triples, g = gcd(x^2, m), Q x^3 = g m A +- g t (Q <= 3);
 (c) hence XII16 Cor. 12 (no nice two-run word when H = part of m prime to 6 exceeds 10,560) for m >= M.
Statement (ii), synthesis. For every m >= M there is no nice two-run word, from (i) plus inputs.

Refutation would be: a modulus m >= M (or the formulas at M) where a unit digit has an end >= E; for the
four-rank lemma, integers Z, n, R, a set of 4 letters l+nR in a block of diameter <= L whose gcds with Z
have product > Z L^6/27 (or 3 with product > Z L^3/4).

Small exact tests: the rank lemma on all Z up to some bound with adversarial Z (primorials, CRT so that
consecutive letters share large factors, prime powers); the diagonal unit arithmetic x = e + j m/h.

Expected weakest: (1) the rank lemma's "Z supplies the gcd of the omitted letter" step and whether
G_i can be pairwise non-coprime (gcds overlap: product of gcds need not divide Z, only lcm does);
(2) the Q=1 r=5 diagonal with ratio 1.016: rigorous tails; (3) the synthesis cells: threshold
mismatches (inputs proved at 10^14 or with R >= 50,000H used at 9*10^12).
