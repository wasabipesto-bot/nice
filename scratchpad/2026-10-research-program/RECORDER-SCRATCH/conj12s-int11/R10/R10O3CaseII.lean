import R10O3Fin
import R10O3Ends

/-!
# Round 10, leg L14 (`R10O3CaseII`): O3 `odd_caseII` (FB §§3, 5; F §3.3 for the digits 1 and m − 1)

Case II, `x³ = 4PA + τ` with `τ` odd and `|τ| ≤ 121`, is impossible for an odd digit with an end `≥ Eodd P`:
* `x ∈ {1, m − 1}`: direct digit collisions from the concrete ends (`o3_ends`);
* otherwise, the window `Window.high`/`Window.low` with `T = ⌊(E − 5)/2⌋`, then the median step gives
  `|τ| ≤ 15` (`o3_tau15`), the separation `|i·s|ₘ ≥ 181` (`o3_sep`) and the sine weights (X4b, X5b, X1) give
  the contradiction `V(0)/2 > .3122 > .3086` (`o3_final`).
-/

namespace F12S.R10

open Real Finset F12S Lumen.Address

/-- O3 `odd_caseII` (FB §§3, 5, F §3.3 for the digits 1 and m − 1): case II is impossible -/
theorem odd_caseII {P x : ℕ} {A τ : ℤ} (hP : P.Prime) (hP4 : 4000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 4 * P)
    (hod : ¬ Even x) (hend : JGe (4 * P + 1) x (Eodd P) ∨ KGe (4 * P + 1) x (Eodd P))
    (hτ : Odd τ) (hτ1 : |τ| ≤ 121) (hrel : (x : ℤ) ^ 3 = 4 * P * A + τ) : False := by
  have hm : 2 ≤ 4 * P := by omega
  set E := Eodd P with hEdef
  have hEv : E = (3 * P + 9) / 10 - 150 := by rw [hEdef]; unfold Eodd cdiv; rfl
  have hE9 : 9 ≤ E := by omega
  set T := (E - 5) / 2 with hTdef
  have hT : 1 ≤ T := by omega
  have hTP : T ≤ P := by omega
  have hTb : 10 * (4 * P + 1) < 267 * T := by omega
  have h2T : 2 * T ≤ E - 5 := by omega
  by_cases hx : x = 1 ∨ x = 4 * P - 1
  · exact o3_ends (m := 4 * P) (by omega) hE9 hx hend
  · have hx' : x ≠ 1 ∧ x ≠ 4 * P - 1 := by omega
    rcases hend with hJ | hK
    · have W := Lumen.Address.low (m := 4 * P) hm hx1 hxm hJ
      have hlo : -(E : ℤ) ≤ -(T : ℤ) - T + 1 := by omega
      have hhi : -(T : ℤ) + T - 1 ≤ -1 := by omega
      have hA : (3 : ℤ) ≤ ((T : ℤ) + 2) - T + 1 := by omega
      have hA' : ((T : ℤ) + 2) + T - 1 ≤ 3 + E - 5 := by omega
      have h15 := o3_tau15 hP hP4 hx1 hxm hod hτ hτ1 hrel W (Or.inr rfl) hT hTP hTb hlo hhi hA hA'
      exact o3_final hP hP4 hx1 hxm hod hτ hτ1 h15 hrel hx' W (Or.inr rfl) hT hTP hTb hlo hhi hA hA'
    · have W := Lumen.Address.high (m := 4 * P) hm hx1 hxm (by omega) hK
      have hlo : (2 : ℤ) ≤ ((T : ℤ) + 1) - T + 1 := by omega
      have hhi : ((T : ℤ) + 1) + T - 1 ≤ (E : ℤ) - 5 := by omega
      have hA : (1 : ℤ) ≤ (T : ℤ) - T + 1 := by omega
      have hA' : (T : ℤ) + T - 1 ≤ 1 + E - 5 := by omega
      have h15 := o3_tau15 hP hP4 hx1 hxm hod hτ hτ1 hrel W (Or.inl rfl) hT hTP hTb hlo hhi hA hA'
      exact o3_final hP hP4 hx1 hxm hod hτ hτ1 h15 hrel hx' W (Or.inl rfl) hT hTP hTb hlo hhi hA hA'

end F12S.R10
