# PR 152 (window-ov), referee A: first reading

Note on order: the statement and the proof sit in one short file (`NOTES.md`); I read it once in full before
writing this, so this page is the statement as I reconstruct it, not a reading blind to the proof.

## The statement, with quantifiers

Fix the pinned definitions (`Statements.lean`, `Basic.lean`, upstream 2c578d2, hash of Statements.lean
4cea6a1a… equal on ivory and on eventeo): `rootLen b = ⌊(b+3)/5⌋`, `s = ⌊L/2⌋`, `B = b^s`,
`JoinInput b X Y` (distinct x with `b^(L−s−1) ≤ x < b^(L−s)`, distinct y < B), `joinWindow b x y` (digits of
`n³`, `n = xB + y`, at positions `L … L+s−1`), `A b` (length condition `len n² + len n³ = b`, `n < b^rootBound`,
and digit-sum condition mod b − 1).

Relative problem R(b, S): input b, X, Y with `JoinInput b X Y`, and a set S ⊆ {0,…,b−1} (here a function of b);
output every (x, y) ∈ X × Y with `xB + y ∈ A b` and `joinWindow b x y ∩ S = ∅`.
(The notes do not say whether S is input or a function of b; in the construction b determines d and hence S.)

Claim: for every d ≥ 1 there is an explicit b = b(d) = O(d²) (b ≡ 0 mod 30), explicit S = S(d) of d elements,
and maps u ↦ x(u), v ↦ y(v) on {0,1}^d, injective, computable in poly(d) bit operations, such that for ALL
u, v: (x(u), y(v)) is a legal JoinInput pair, x(u)B + y(v) ∈ A_b, gcd(n, b) = 1, and
`joinWindow ∩ S = ∅ ⇔ ⟨u,v⟩ = 0`. Consequently, under OVC (log-cost RAM), no algorithm for R with cost
poly(b)·(1 + M^(2−δ) + Z) for a fixed δ > 0.

Distance from conjecture 4: conj4's predicate has, in place of the fixed S, the pair-dependent list
`forcedDigits b x y` (bottom s digits of n², of n³, common tops of the interval ends' squares and cubes),
which must be Nodup and disjoint from the window.

Author's failure statement: for every pair of the construction, n² has 0 at positions 1 and 2, so
`forcedDigits` is not Nodup and `JoinPasses` is false for every pair.

## What would refute it

- one pair with ⟨u,v⟩ = 0 and a window digit in S, or ⟨u,v⟩ > 0 and no window digit in S;
- one pair with n ∉ A_b (length off by one at the bottom of the range, digit sum ≠ b − 1), or x outside
  `[b^(s−1), b^s)`, or two u giving the same x;
- d with f < 0, or s < 8d + 16 (then B ∤ x²), or 3 | c after the adjustment.

## Small exact tests

All pairs for d = 1 … 6 (64 × 64 at d = 6): n³ exactly, the window by the literal definition, A_b by the
literal `len`, all conditions of the Lean hypotheses of `full` with H, R computed by division.

## Where a proof of this shape is weakest

The carry analysis of y² + 3H (coefficient bounds, the cut of the Laurent expansion); and the step from the
relative to any statement about conjecture 4 (the forced digits are the whole difficulty).
