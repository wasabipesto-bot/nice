import LemmaC
/- Referee A, PR 124: statements, definitions and axioms of the contributed theorems. -/
set_option pp.proofs false
#check @Lumen.Fejer.lemmaC
#check @Lumen.Fejer.rho_le
#check @Lumen.Fejer.tent_identity
#print Lumen.Fejer.tent
#print Lumen.Fejer.phase
#print Lumen.Fejer.rho
#print WeylTop.ee
#check @F12.quad_diff
#check @F12.sum_ee_full_period
#print axioms Lumen.Fejer.lemmaC
#print axioms Lumen.Fejer.rho_le
#print axioms Lumen.Fejer.tent_identity

/-- The chain's form: Lemma C composed with `rho_le`. -/
theorem refA_chain_form (r T : ℕ) (hr : 0 < r) (ht : 0 < T) (a : ℤ) (ha : IsCoprime a (r : ℤ))
    (θ β γ : ℝ) (hθ : ∃ n : ℤ, θ = (a : ℝ) / r + n) (z : ℤ) :
    ‖Lumen.Fejer.tent T z (fun x => WeylTop.ee (Lumen.Fejer.phase θ β γ x))‖ ≤
      1 / Real.sqrt r + Real.sqrt r / T :=
  (Lumen.Fejer.lemmaC r T hr ht a ha θ β γ hθ z).trans (Lumen.Fejer.rho_le T r ht hr)
#print axioms refA_chain_form
