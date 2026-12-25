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
  -- `0 ≤ R` is not needed: `R < 0` makes `R * √R = 0` and contradicts `0 < γ ≤ U`
  have _hR0' := hR0
  have hM0 : 0 < M := by linarith [show (0 : ℝ) < 3 * 2 ^ 23 by norm_num]
  have hT0 : 0 < T := by nlinarith
  have hs0 : 0 < Real.sin (π * θ) := by
    apply Real.sin_pos_of_pos_of_lt_pi (mul_pos Real.pi_pos hθ0)
    nlinarith [Real.pi_pos]
  have hsq : √R ≤ 20 := by
    calc √R ≤ √400 := Real.sqrt_le_sqrt (by linarith)
      _ = 20 := by rw [show (400 : ℝ) = 20 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have hRsq : R * √R ≤ 384 * 20 := mul_le_mul hR hsq (Real.sqrt_nonneg _) (by norm_num)
  have hmain : γ * (T ^ 2 * Real.sin (π * θ) ^ 2) ≤ R * √R := by
    have h1 := hU.trans hb
    rwa [le_div_iff₀ (mul_pos (pow_pos hT0 2) (pow_pos hs0 2))] at h1
  have hJ := c5_jordan hθ0.le hθ1
  have hTM : (4199 / 100000 * M) ^ 2 ≤ T ^ 2 := pow_le_pow_left₀ (by positivity) hT 2
  have hθ3 : θ ≤ 1 / 1000 := by
    by_contra hc
    have hc' : 1 / 1000 < θ := not_le.mp hc
    have h1 : (2 / 1000 : ℝ) ^ 2 ≤ Real.sin (π * θ) ^ 2 := pow_le_pow_left₀ (by norm_num) (by linarith) 2
    have h2 : (4199 / 100000 * (3 * 2 ^ 23) : ℝ) ^ 2 ≤ T ^ 2 :=
      pow_le_pow_left₀ (by norm_num) (by linarith) 2
    have h3 : 442 / 10000 * ((4199 / 100000 * (3 * 2 ^ 23) : ℝ) ^ 2 * (2 / 1000 : ℝ) ^ 2) ≤
        γ * (T ^ 2 * Real.sin (π * θ) ^ 2) :=
      mul_le_mul hγ (mul_le_mul h2 h1 (by norm_num) (by positivity)) (by positivity) (by linarith)
    norm_num at h3
    linarith
  have h314 := c5_sin314 hθ0 hθ3
  have hst2 : (4199 / 100000 * M) ^ 2 * (314 / 100 * θ) ^ 2 ≤ T ^ 2 * Real.sin (π * θ) ^ 2 :=
    mul_le_mul hTM (pow_le_pow_left₀ (by positivity) h314 2) (by positivity) (by positivity)
  refine ⟨hθ3, le_trans ?_ hmain⟩
  have e : (314 / 100 * (4199 / 100000) * (M * θ)) ^ 2 = (4199 / 100000 * M) ^ 2 * (314 / 100 * θ) ^ 2 := by
    ring
  rw [e]
  exact mul_le_mul_of_nonneg_left hst2 (by linarith)

end F12S.R14
