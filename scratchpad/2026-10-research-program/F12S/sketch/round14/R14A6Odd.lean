import R14Defs
import R12C0Cube
import R14A0T
import R14A6Theta

/-!
# Round 14, leg A6 (`R14A6Odd`): TD (5): odd `r`

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A6 `inv_odd14` (TD (5)): for odd `r` the frequency is `h = j·m/K`, `N = j/gcd(j, K/d)`, and `|N·Z|ₘ ≤ 83`
(`d = 1, 8`), `≤ 31` (`d = 3`). From `cube_bounds` (third bound, `θ = ‖NZ/m‖`; `t = 0` when `θ = 0`) and A6a
with `R = r ≤ 3` -/
theorem inv_odd14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk14 (kfst14 d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T41 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kg14 d ∧ |t| ≤ Bodd14 d ∧ (m : ℤ) ∣ (Ng14 d j : ℤ) * Z - t := by
  sorry

end F12S.R14
