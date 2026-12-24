import R13Defs
import R13A6Odd

/-!
# Round 13, check file of leg A6 (`R13CheckA6`)

The frozen type of A6 `inv_odd`, copied from `sketch/round13/R13Layer.lean`, closed by the leg's theorem. Part
of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R13.CheckA6

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t :=
  F12S.R13.inv_odd hT hh1 hh2 hr1 hodd hcop hrel hU

end F12S.R13.CheckA6

#print axioms F12S.R13.inv_odd
