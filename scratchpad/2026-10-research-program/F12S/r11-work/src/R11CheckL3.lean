import R11Y1Cert

/-! Leg L3 check: Y1 `cert_cross` against its frozen statement (`sketch/round11/R11Layer.lean`), and its axioms. -/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

example : ∀ {m x E : ℕ} {ε A lo hi : ℤ} {F : ℤ → ℝ} (hm : 2 ≤ m) (hW : CrossWin m x E ε A F lo hi)
    {T : ℕ} (hT : 1 ≤ T) {k₀ : ℤ} (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi)
    (S : Finset ℤ) (hS : ∀ a ∈ S, A ≤ a ∧ a ≤ A + E - 5) (v : ℤ → ℝ) (hv : ∀ a, 0 ≤ v a)
    (hV1 : ∑ a ∈ S, v a ≤ 1),
    (∑ a ∈ S, v a) / 2 ≤
      (∑ h ∈ (Finset.Ioo (-2 * (m : ℤ)) (2 * m)).filter (fun h => h ≠ 0),
        Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ugen m F T k₀ h‖ * ‖Vsq m x ε S v h‖) + 8 / ((m : ℝ) + 1) ^ 3 :=
  @cert_cross

end F12S.R11

#print axioms F12S.R11.cert_cross
