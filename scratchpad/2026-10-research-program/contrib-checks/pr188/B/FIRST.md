# PR 188, referee B: the statement before the proof

For all integers b >= 210, s >= 2, with B = b^s; for all sets X of integers in [B, bB) and Y of integers in
[0, B) with n = |Y| >= 2: if for every y in Y the integer W(x, y) = floor((xB + y)^3 / (bB^2)) mod B takes one
value for all x in X, then m n <= 1000 b^(1/3) B, m = |X|.

Equivalently, with P_y(x) = (x + y/B)^3 / b: W = floor(B * frac(P_y(x))), so for each y the fractional parts
of P_y on X lie in one bin [w/B, (w+1)/B).

Refuted by: one (b, s, X, Y) with b >= 210, s >= 2, |Y| >= 2, all windows equal, m n > 1000 b^(1/3) B. At b = 210,
s = 2: 1000 b^(1/3) B ~ 2.62e8, while m <= 9,216,900; so a counterexample needs n >= 29 and in practice
hundreds of columns.

Small exact cases: the lemmas (two-column local counts, step uniqueness, the cell refinement, the rank gap, the
approximation, the grid count) have finite forms that can be tested at small b with s = 2, 3; the theorem
itself only at b >= 210 (b = 210, s = 2 is within reach for structured Y).

Expected weak points: constants that are tight (2.3 * 173.8 ~ 400, 281 vs 282); a bound with an exponent of b
that has to be negative but might not be (uniformity in b); the refinement "all but the last slope"; the use of
B >= b^2; cited local counts used outside their hypotheses.
