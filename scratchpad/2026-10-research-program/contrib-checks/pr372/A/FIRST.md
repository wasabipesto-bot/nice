# FIRST.md, referee A, pull request 372 (`long-portions`, claim 371)

Written from NOTES.md lines 1-74 and C4.38 §2.1, §2.4 only, before any Lean proof was read.

## The statements in my own words

Fix q in {3/2, 2/3}, a scale B > 0, G_B(x) = B(x/B)^q, d(a) = (3/10)(1 + 1/a) + 1/100.
A portion with integer labels P, Q is a pair of reals x <= y with P <= x <= y <= P + 1,
Q <= G_B(x), G_B(y) <= Q + 1, 2/3 <= G_B'(t) <= 1 for every t in [x, y], and y - x >= d(G_B'(x)).

(G) For every integer b >= 4: u = ceil(b(x - P)), v = floor(b(y - P)) satisfy 0 <= u <= v <= b and
v - u >= b d(a) - 2. If moreover b <= B, B/8 <= P, P + 1 <= B, bB >= 10000, then (u, v) is a cut
satisfying 368's `Cover` at scale bB (with reference z = x/B in [P/B, (P+1)/B], z^q in [Q/B, (Q+1)/B]).

(D) For each index i that 370's `fresh` keeps on this cut, with s_i the slow digit of 368, the child fast
span [X, Y) is a portion at scale bB with labels bP + i, bQ + s_i; i, s_i in [0, b), i != s_i, both outside
D and H; bx <= X, Y <= by (nested).

(C) `branching`: for natural T >= 60000, (32T^4)^5 <= b <= B, #D <= 3b/10, row origins P0, Q0 with
B/8 <= P0, P0 + n <= B (same for Q0, N), there exist E in [0, n), F in [0, N), 2T^2(#E + #F) <= B, such that
for every j outside E, k outside F, every long portion with labels P0 + j, Q0 + k, every K >= 1 and finite H with
K(a + 16/B) <= K - 1 and 1000(K + 2#H) <= b: at least 0.005b child indices with the properties (D).

## What would refute it

- (G): a portion where ceil/floor at an integral endpoint loses more than one unit per end, or v < u
  (needs y - x < 2/b roughly; excluded by y - x >= d(a) > 0.61 and b >= 4), or a unit [u, v) whose scaled
  slow image leaves [Q, Q+1] (slow monotonicity should prevent it), or the slope hypothesis of `Cover`
  at scale bB not implied by the one at scale B (G_{bB}(bt) = bG_B(t), G'_{bB}(bt) = G_B'(t): should hold).
- (D): the child span not satisfying the length condition y - x >= d at the new slope (this must come from
  368/370, not from here), or labels failing Q' <= G(X), G(Y) <= Q' + 1.
- (C): the order of quantifiers (E, F before portion, K, H) not matching the imported `survivors`;
  the hypothesis K(a + 16/B) <= K - 1 unsatisfiable for a near 1 (a <= 1, so a + 16/B <= 1 - 1/K needs
  a <= 1 - 1/K - 16/B: excludes slopes near 1: that is the "slope gap near the split", claim 373).

## Small exact cases

Cases at small b (b = 4..50) and rational portions for (G) and (D)'s geometry: ties with b(x - P) or
b(y - P) an integer; x = P, y = P + 1; both q; G evaluated exactly via integer powers (compare c^2 with d^3).
(C) has no content below b = (32 * 60000^4)^5 (about 10^107): not testable; test the inner statements.

## Where I expect weakness

The length of the children (the depth condition) and the slow digit's exact label s_i: is it floor of
bG(X) - bQ or of something at the reference point? The constant 0.005b must come entirely from 370's
`survivors`; check that every hypothesis of `survivors` is discharged, especially any hypothesis about the
cut being at a "successful" offset or the reference being at the cell's left end (here x need not be the
left end of the cell). The lower bound "v - u >= b d(a) - 2" vs whatever `Cover` asks (possibly a length in
units with d evaluated at a different slope).
