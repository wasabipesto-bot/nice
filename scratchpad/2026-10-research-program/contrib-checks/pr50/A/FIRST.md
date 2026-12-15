# PR 50 referee A: before reading the proof

Statement (own words). For every integer j >= 29, put m = 4*3^j and b = m+1. There is no positive integer n
whose base-b digit string is [a]^u [c]^v (a run of u copies of digit a, then v copies of digit c; a != c,
u, v >= 1, a != 0 as leading digit) such that the digits of n^2 and n^3 in base b together are exactly
0,1,...,b-1, each once (n "nice"). Length L = u+v is then forced to ceil(b/5).

Refutation: one explicit pair (j >= 29, a, c, u, v) giving a nice n. Not testable at that size directly;
only the lemmas are testable on small j (b = 4*3^j+1, j = 2..10).

Small exact tests: (i) the label formula y_p = A0 + [l0 + p x^2]_m for square digits inside an end window, and
E <= m/g + 4 with g = gcd(x^2, m); (ii) the reflection/centre identities of §2 on real bases; (iii) the finite
local test of §5 modulo 6561 (76 pairs, 120 residues) recomputed from scratch; (iv) both orientations
(u > v and u < v).

Expected weakest points: the removal of the 2-part of the centre modulus (power-of-two cost is 4 here, fixed,
but gcd with 4 changes which digits are invertible); the frequency step (§3) where a uniform-in-j estimate is
claimed with explicit constants (j >= 29 should enter here as a comparison of 3^j with a polynomial or
exponential bound); §4 when exactly one digit is even; §5 local finite check and the reduction 6561 -> 2187.
