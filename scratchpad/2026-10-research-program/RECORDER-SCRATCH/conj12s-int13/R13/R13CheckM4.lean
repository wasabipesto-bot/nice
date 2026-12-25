import R13Defs
import R13M4Mass

/-!
# Round 13, check file of leg M4 (`R13CheckM4`)

The frozen type of M4 `sub_mass`, copied from `sketch/round13/R13Layer.lean`, closed by the leg's theorem. Part
of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R13.CheckM4

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

example {m n k : ℕ} (hm : 2 ≤ m) (hnk : n * k = m) (I : Finset ℕ) (α : ℕ → ℤ)
    (hα0 : ∀ i, 0 ≤ α i) (hαm : ∀ i, α i < m) (C : ℝ)
    (hC : ∀ i ∈ I, ((I.filter (fun i' : ℕ =>
        (α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨ (α i - α i' - 1) % (k : ℤ) = 0)).card : ℝ) ≤ C)
    (Hs : Finset ℤ) (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (α i : ℝ) / ((m : ℝ) + 1))‖ ^ 2 ≤
      ((m : ℝ) + 1) / n * (I.card * C) :=
  F12S.R13.sub_mass hm hnk I α hα0 hαm C hC Hs hHs

end F12S.R13.CheckM4

#print axioms F12S.R13.sub_mass
