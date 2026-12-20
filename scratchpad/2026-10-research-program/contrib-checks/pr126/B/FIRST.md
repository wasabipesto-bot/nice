# PR 126, referee B: first notes (2026-12-20, ~14:20 UTC)

Read in this order: rules, brief, assignment, the three Lean files (statements and proofs together: they are short),
`NOTES.md`, then XII15 §0, §2–§4 and the uses of Corollary D in §7–§9.3.

What would refute a statement as formalised: one tuple (m > 0, x ∈ ℤ, Q > 0, R ∈ ℤ, v, w ∈ ℤ²) with
- `det_dvd`: (m/d) ∤ r(v)·r(w)·Q²·det(v, w);
- `determinant`: det ≠ 0 and m > d·Q²·r(v)·r(w)·|v|·|w|;
- `haxis`: l ≠ 0 and m > d·Q²·|l|·r(l, 0);
- `vaxis`: R·x² ≡ g (mod m), n ≠ 0 and m > g²·Q²·|n|·r(0, n);
- `collinear`: two small vectors with det ≠ 0;
- `off_axes`: the congruence, Q²d ≤ m, Q²g⁴ ≤ m·d and a small vector on an axis;
- `non_small`: v ≠ 0 not small and m > Q²·d·|v|²·r(v)² (the squared form of 1/√r ≤ √Q (d/m)^{1/4} √|v|).

Every test is exact integer arithmetic. Small vectors are enumerated exhaustively (all of ℤ², not a box) through
the lattices {l + nR ≡ 0 mod K_t}, K_t = m/gcd(m, t·Q²·x³), one for each divisor t of m; for m ≤ 120 this is
cross-checked against a brute-force box that contains every candidate.

Where I expect weakness: not in the arithmetic (the proofs are a few lines each) but in the statements: the zero
vector in (iv), the degenerate `line = 0` in `corollaryD`, the extra summability hypothesis, and whether the paper's
uses of Corollary D (§7 with an extra convex average over j; §8; §9.3) fit the Lean form.
