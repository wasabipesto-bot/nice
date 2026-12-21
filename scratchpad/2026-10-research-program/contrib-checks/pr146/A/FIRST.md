# PR 146 referee A: statement before the proof

Statement (NOTES §1, my words). For every b >= 2, p, q >= 0, a, s >= 0, H >= 1 there is an algorithm that
outputs the exact joint histogram of the pair (dig_b((a+sj)^2, p), dig_b((a+sj)^3, q)) over 0 <= j < H
(hence the collision count), using O(b * H^(1-delta) * poly(B)) operations, delta = 1/176400 (1/1008 if s = 1),
B = max bit length of a, s, H, b, b^(p+1), b^(q+1). The implied constant and the polynomial must be absolute
(uniform in b, p, q, a, s). General form: fixed list of blocks (e, p, w), e <= 3: cost O(sum b^w * H^(1-delta)
* poly(B)), delta = product of per-test factors 1/2, 1/42, 1/4200.

Model of computation: not stated in §1. Must be bit operations or word-RAM with poly(B) per arithmetic op.

What would refute it: a family (a, s, H) where the method's piece count is >= c * H (no saving), e.g. s with
s^2 or s^3 rational approximations very close to integers modulo b^(p+1) (s a multiple of a power of b: then
(a+sj)^e mod b^(p+1) may be periodic with tiny period: helps, not hurts); a step in the recursion whose cost
is not reduced when the leading coefficient's rational approximation is poor in BOTH regimes (Dirichlet
dichotomy failing); degree reduction cost not accounted for; histogram cost b per piece multiplied rather
than added.

Small exact tests: brute-force histograms vs a re-implementation are B's job; for A: recompute the exponent
recurrence; test any per-piece lemma (an affine/quadratic floor sum over a progression on which the digit is
constant) on small data.

Expected weakest points: (1) whether the joint test saving is the PRODUCT of the per-test factors (nested
recursion: within pieces of test 1, apply test 2) and whether the recursion depth/cost composition is proved;
(2) the "short step" (Dirichlet): for degree 3 the coefficient of j^3 is s^3/b^(q+1); finding a step r with
||r^3 s^3 / M|| small enough is a Weyl/Heilbronn-type statement, and the exponent 1/100 suggests a cited
Heilbronn-type exponent for cubes -- cited result must be exactly as used, effective, and with constant
independent of M; (3) uniformity in b: the "b" factor in front and poly(B) absorbing b^(p+1) bit lengths.
