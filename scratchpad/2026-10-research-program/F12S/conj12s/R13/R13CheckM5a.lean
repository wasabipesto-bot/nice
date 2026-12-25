import R13Defs
import R13M5Sub

/-!
# Round 13, check file of leg M5a (`R13CheckM5a`)

The frozen type of M5a `med_sub`, copied from `sketch/round13/R13Layer.lean`, closed by the leg's theorem. Part
of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R13.CheckM5a

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {m n k T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hnk : n * k = m) (s ℓ a₀ : ℤ)
    (hg : Int.gcd s (m : ℤ) ∣ k) (I J : Finset ℕ) (hI : I ⊆ Finset.range T) (hJ : J ⊆ Finset.range T)
    (hIc : I.card = (T + 1) / 2) (hJc : J.card = (T + 1) / 2) (Hs : Finset ℤ)
    (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        (‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
          ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖) ≤
      2 * (cg (Int.gcd s (m : ℤ)) : ℝ) * ((Int.gcd s (m : ℤ) : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) :=
  F12S.R13.med_sub hm hT hnk s ℓ a₀ hg I J hI hJ hIc hJc Hs hHs

end F12S.R13.CheckM5a

#print axioms F12S.R13.med_sub
