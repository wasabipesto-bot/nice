# PR 88 (`two-lifts`), referee B: first notes

(Written after a first read of PROOF.md and NOTES.md, not before: a deviation from the brief's order, recorded in
the report.)

**Statement.** For every integer m ≥ 10⁹ (base b = m + 1, no condition on the factorisation of m, 5 | m allowed)
and every digit x with 1 ≤ x < m and gcd(x, m) = 1: J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉, where J, K are the [C12]
ends (definitions as quoted in XII15 §1, L = ⌈b/5⌉, K ≥ 7 by convention).

**What refutes it.** One pair (m, x), m ≥ 10⁹, x a unit, with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉.

**Tests.** Exact ends by my own digit code (verified against long division / b-adic inversion from the
definitions): at moduli 10⁹–10¹⁰ of awkward shapes, structured units (±1, ±2, ±3, ±4 + a·m/h; Q·x³ ≡ τ; the
ten directions L·x² ≡ ±c (mod m/h)); random units. Below the threshold: exhaustive small m (all units), and
the same structured families at 10⁷–10⁹.

**Expected weak points.** The exceptional directions near ±1, ±2 (hand-off to #84 and the progression of §4);
the zero case of (9) (only squares L, N); the use of M = 10⁹ in place of m inside the bounds (monotonicity);
the claim that the Fejér window and both lifts fit inside the cube window at both ends.
