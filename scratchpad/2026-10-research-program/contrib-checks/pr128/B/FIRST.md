# PR 128, referee B: first notes (written after reading the five Lean files once, before any test)

The Lean files are statements and proofs together, so this was not written before seeing the proofs; it was
written before any computation and before comparing with XII15 in detail.

What is claimed, in my words (b = m + 1, g = gcd(m, x²), M = m/g, u = {{F/m} + εx²/m}):

- `lemmaA`: for every m ≥ 1, every natural x, integers ε, a, j and reals F, t with m | a·x² − g·j,
  F − εx²/m = t + g·j, −u ≤ t < 1 − u and 1/b ≤ u < 1 − 1/b: ⌊b·{F/m}⌋ = ⌊b·{x²(ε + m·a)/m²}⌋.
- `corollaryA`: same first two hypotheses, and the two digits differ: then ‖u + t/2‖ ≤ |t|/2 + 1/b.
- Labels: the formula digits equal the true digits (cube both ends; high square at j = a + 1, a ≥ 0; low square
  at κ = a − 1 for 2 ≤ κ < v).
- Windows / `long` / `forbidden`: from the package's J ≥ E or K ≥ E (E ≥ 8 for K) the formula labels are disjoint
  and the square labels injective on explicit ranges; g(E − 4) ≤ m; g ≤ 10 at the bar when m > 440; the open arc.

What would refute: one exact instance (m, x, ε, a, j, t) meeting the hypotheses of `lemmaA` with different digits;
one (m, x, E) with J ≥ E or K ≥ E (E ≥ 8) where a cube label of the window equals a square label of the
address range, or two addresses carry equal square labels; a long end with g ≥ 11 at m > 440.

Tests: the boundary grid t ∈ (1/(m·b))ℤ (all four boundary equalities u = 1/b, u = 1 − 1/b, t = −u, t = 1 − u
fall on it), every digit of every base up to a few thousand for the windows at the full end, comparisons with
true digits computed by long division and by the b-adic recursion, and with `ends_small.out`.

Where I expect weakness: the low square formula at κ = 0, 1 and when b | x²; natural-number subtraction in
the ranges (E − 4, u − 2) for small E; the conversion from the address congruence to m | a x² − g j; whether the
existential in `long` still delivers what the chain needs.
