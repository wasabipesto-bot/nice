# PR 128, referee A: first notes (written after the statements, before reading the proofs in detail)

Statements to be checked (from NOTES.md and the theorem headers):

- `lemmaA`: for every m > 0, x, integers ε, a, j, real F, t with m | a·x² − g·j (g = gcd(m, x²)),
  F − εx²/m = t + g·j, u := {{F/m} + εx²/m}, −u ≤ t < 1 − u and 1/b ≤ u < 1 − 1/b (b = m + 1):
  ⌊b·{F/m}⌋ = ⌊b·{x²(ε + m·a)/m²}⌋. Refuted by any such (m, x, ε, a, j, F, t) with different digits.
  Paper (XII15 Lemma A) is the case F = F(k), ε = ±1, a ≡ R·j′ (mod M), with the square digit identified with the
  actual digit of (x/m)² resp. x²/m². Expect it stronger (arbitrary real F, divisibility in place of a congruence).
- `corollaryA`: digits differ ⟹ ∃ integer i, |u + t/2 − i| ≤ |t|/2 + 1/b. Paper assumes −1 < t < 1; Lean none.
- `long`: m > 440, 1 ≤ x < m, F12S.Long (m+1) x ⟹ g ≤ 10 and a window (ε, A, lo, hi) with ≥ ⌈m/10⌉ − 6 cube
  positions, the square digits at A … A + E − 5 injective and different from every cube digit D(k), k ∈ [lo, hi].
  Paper: Lemma B(a)–(c). Check that the windows are B's (they are existential in `long`: weaker than B(a)).
- `Window.forbidden`: Corollary A at an address lifted from an interior point Rj/M of the arc (B(d)).

Weak points expected: (1) that `square` really is the actual square digit at the paper's address (high: j = a + 1;
low: κ = a − 1, κ ≥ 2, the b | x² carry at κ = 1); (2) that the definitions used are the package's, not copies;
(3) whether the full package (full Mathlib, more imports, more names in scope) elaborates the same proofs
(simp sets, name clashes such as `Window`, `phase`, `digit`, `M`); (4) Corollary A is weaker than (i) ∧ (ii): a chain
use that needs "(i) and (ii) cannot both hold" must come from `lemmaA` + `Window.disjoint`, not from `forbidden`.

Small exact tests: referee B's item. I compile and audit statements; I add a Lean file deriving test (1) of
`unit-residuals/PROOF.md` from the contributed theorems.
