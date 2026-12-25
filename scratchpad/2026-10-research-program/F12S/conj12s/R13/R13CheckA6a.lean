import R13Defs
import R13A6Theta

/-!
# Round 13, check file of leg A6a (`R13CheckA6a`)

The frozen type of A6a `theta13`, copied from `sketch/round13/R13Layer.lean`, closed by the leg's theorem. Part
of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R13.CheckA6a

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

example {U θ T M R γ : ℝ} (hγ : 221 / 10000 ≤ γ) (hU : γ ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 1024) (hT : 4439 / 100000 * M ≤ T) (hM : 9 * 2 ^ 21 ≤ M) :
    θ ≤ 1 / 1000 ∧ γ * (314 / 100 * (4439 / 100000) * (M * θ)) ^ 2 ≤ R * √R :=
  F12S.R13.theta13 hγ hU hb hθ0 hθ1 hR0 hR hT hM

end F12S.R13.CheckA6a

#print axioms F12S.R13.theta13
