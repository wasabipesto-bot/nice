import DigitSumLow

open DigitSum Polynomial

#print axioms DigitSum.dy_kbest
#print axioms DigitSum.digit_sum_local_limit_pow2_best
#print axioms DigitSum.digit_sum_local_limit_gaussian_pow2_best
#check @DigitSum.dy_kbest
#check @DigitSum.digit_sum_local_limit_pow2_best
#check @DigitSum.digit_sum_local_limit_gaussian_pow2_best

-- same type as the k = 4 corollary except the bound (conclusion identical)
example (d b : ℕ) (hdb : (d = 2 ∧ 2 ^ 40 ≤ b) ∨ (d = 3 ∧ 2 ^ 237 ≤ b) ∨ (d = 4 ∧ 2 ^ 1190 ≤ b))
    (hdb' : (d = 2 ∧ 2 ^ 28 ≤ b) ∨ (d = 3 ∧ 2 ^ 166 ≤ b) ∨ (d = 4 ∧ 2 ^ 848 ≤ b))
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) : True := by
  have h1 : type_of% (digit_sum_local_limit_pow2 d b hdb P hdeg hlead hpos C hC) :=
    digit_sum_local_limit_pow2_best d b hdb' P hdeg hlead hpos C hC
  have h2 : type_of% (digit_sum_local_limit_gaussian_pow2 d b hdb P hdeg hlead hpos C hC) :=
    digit_sum_local_limit_gaussian_pow2_best d b hdb' P hdeg hlead hpos C hC
  trivial

-- instances: non-power-of-two bases just above the bounds
example : True := by
  have := dy_kbest 2 (2 ^ 28 + 1) (Or.inl ⟨rfl, by norm_num⟩)
  have := dy_kbest 3 (3 * 2 ^ 166) (Or.inr (Or.inl ⟨rfl, Nat.le_mul_of_pos_left _ (by norm_num)⟩))
  have := dy_kbest 4 (2 ^ 848 + 7) (Or.inr (Or.inr ⟨rfl, Nat.le_add_right _ _⟩))
  trivial

example : ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits (2 ^ 28 + 1) ((C 3 * X ^ 2 + X + C 5 : ℤ[X]).eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen (2 ^ 28 + 1) w| ≤ (1 / 2) * ((2 ^ 28 + 1 : ℕ) : ℝ) * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits (2 ^ 28 + 1) ((C 3 * X ^ 2 + X + C 5 : ℤ[X]).eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP (2 ^ 28 + 1) (C 3 * X ^ 2 + X + C 5) s * U (2 ^ 28 + 1) w s|
          ≤ (1 / 100) * (m * RP (2 ^ 28 + 1) (C 3 * X ^ 2 + X + C 5) s * U (2 ^ 28 + 1) w s) := by
  have hdeg : (C 3 * X ^ 2 + X + C 5 : ℤ[X]).natDegree = 2 := by compute_degree!
  have hlead : 0 < (C 3 * X ^ 2 + X + C 5 : ℤ[X]).leadingCoeff := by
    rw [leadingCoeff, hdeg]; simp [coeff_X]
  have hpos : ∀ n : ℕ, 0 ≤ (C 3 * X ^ 2 + X + C 5 : ℤ[X]).eval (n : ℤ) := by
    intro n; simp; positivity
  exact digit_sum_local_limit_pow2_best 2 (2 ^ 28 + 1) (Or.inl ⟨rfl, by norm_num⟩) _ hdeg hlead hpos
    (1 / 2) (by norm_num) (1 / 100) (by norm_num)
