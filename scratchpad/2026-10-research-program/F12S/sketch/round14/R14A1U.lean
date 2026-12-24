import R12C0Cube
import R12C4Even
import R14A0T
import R14A2Cost

/-!
# Round 14, leg A1 (`R14A1U`): TD §4.1: `|U| < u_k` for `r ≥ 2^k`

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A1 `ubound_r14` (TD §4.1, "the bound `|U| < u_k` holds whenever `r ≥ 2^k`"): from round 12's `cube_bounds`
(first bound for `r ≤ T`, decreasing in `r` there; second bound and `r ≤ m/d` for `r ≥ T`). The smallest
relative margin of the squared first bound is `7.8·10⁻⁶` at `k = 14` (`chain14.py`, D) -/
theorem ubound_r14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst14 d ≤ k) (hk' : k ≤ klst14 d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖ < uk14 k := by
  sorry

end F12S.R14
