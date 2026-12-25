import R13Defs
import R13M3Count

/-!
# Round 13, check file of leg M3 (`R13CheckM3`)

The frozen type of M3 `sub_count`, copied from `sketch/round13/R13Layer.lean`, closed by the leg's theorem. Part
of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R13.CheckM3

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {m k T : ℕ} (hm : 2 ≤ m) (hk : k ∣ m) (s ℓ a₀ : ℤ) (hg : Int.gcd s (m : ℤ) ∣ k) (i : ℕ) :
    (((Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤
      (cg (Int.gcd s (m : ℤ)) : ℝ) * (1 + ((T : ℝ) - 1) * (Int.gcd s (m : ℤ) : ℝ) / k) :=
  F12S.R13.sub_count hm hk s ℓ a₀ hg i

end F12S.R13.CheckM3

#print axioms F12S.R13.sub_count
