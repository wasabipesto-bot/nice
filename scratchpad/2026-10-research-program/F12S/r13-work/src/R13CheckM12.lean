import R13Defs
import R13M1Kernel

/-!
# Round 13, check file of leg M12 (`R13CheckM12`)

The frozen types of M1 `x1_I_le_one` and M2 `sub_kernel`, copied from `sketch/round13/R13Layer.lean`, closed by
the leg's theorems. Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named
hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R13.CheckM12

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

example (z : ℝ) : x1_I z ≤ 1 := F12S.R13.x1_I_le_one z

example {B : ℝ} (hB : 1 ≤ B) (Δ : ℝ) (Hs : Finset ℤ)
    (hHs : ∀ n : ℤ, n ∉ Hs → Fmin ((n : ℝ) / B) = 0) :
    (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ B ∧
      ((∀ v : ℤ, 1 / 2 ≤ |B * (v : ℝ) - Δ|) →
        (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ 0) :=
  F12S.R13.sub_kernel hB Δ Hs hHs

end F12S.R13.CheckM12

#print axioms F12S.R13.x1_I_le_one
#print axioms F12S.R13.sub_kernel
