import R14Defs
import R12C5Odd

/-!
# Round 14, leg A6a (`R14A6Theta`): TD §3, the inversion: the scalar step

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A6a `theta14` (TD §3, "Inversion", the scalar step): `sin(πθ) ≥ 2θ` gives `θ ≤ .001`, then
`sin(πθ) ≥ 3.14θ`. Sign conditions: `γ ≥ .0442 > 0`, `0 < θ ≤ 1/2`, `0 ≤ R`, `T ≥ .04199·M > 0` -/
theorem theta14 {U θ T M R γ : ℝ} (hγ : 442 / 10000 ≤ γ) (hU : γ ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 384) (hT : 4199 / 100000 * M ≤ T) (hM : 3 * 2 ^ 23 ≤ M) :
    θ ≤ 1 / 1000 ∧ γ * (314 / 100 * (4199 / 100000) * (M * θ)) ^ 2 ≤ R * √R := by
  sorry

end F12S.R14
