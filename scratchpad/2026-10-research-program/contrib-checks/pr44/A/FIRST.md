# PR 44 referee A: first notes (written before reading the proof body)

Statement (own words): For every prime P >= 2,000,000, with b = 8P+1, there is no integer n whose base-b
representation is [a]^u [c]^v (u >= 1 copies of digit a followed by v >= 1 copies of digit c, a != c, digits in
[0,b), leading a != 0) such that the base-b digits of n^2 followed by those of n^3 are a permutation of 0..b-1
("nice"). The digit count forces u+v = L = ceil(b/5).

Refutation: one prime P >= 2e6 and one pair (a,c),(u,v) giving a nice n. Not testable directly at this size
(L ~ 3.2e6 digits) except via the necessary end conditions: the low/high digits of n^2, n^3 on the two runs.

Small exact tests possible: the "end" lemmas (squares and cubes of the lowest/highest digits of [a]^u[c]^v are
explicit formulas in a, c, b), the parity/odd-digit exclusion, the even-pair restriction of §2 (two quadratic
identities) on real bases 8P+1 with P ~ 2e6 (P = 2,000,003 is prime?), both orientations (which run is longer),
both signs, P = 1 mod 3 (nontrivial cube roots of 1 mod P) and P = 2 mod 3.

Expected weak points: (1) citation of XII8 Th.2 only under P not dividing some Z; the P | Z case. (2) Fourier
counts modulo 2P with non-prime modulus: mass at frequency P (parity character) must be handled for both window
widths. (3) Explicit numerical constants (W weights, 849/875 ratio) — margins at P = 2,000,003 may be tiny.
(4) "bounded" constants (P0(8), 1029 slack in XII14 Cor 8(a)) quietly depending on b.
