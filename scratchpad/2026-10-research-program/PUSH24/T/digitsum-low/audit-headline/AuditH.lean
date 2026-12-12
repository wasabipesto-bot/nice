import WeylLow
import DigitSumLow

open DigitSum

-- axioms of every TH theorem
#print axioms DigitSum.digit_sum_local_limit_written
#print axioms DigitSum.digit_sum_local_limit_low
#print axioms DigitSum.digit_sum_local_limit_dy
#print axioms DigitSum.digit_sum_local_limit_gaussian_written
#print axioms DigitSum.digit_sum_local_limit_gaussian_low
#print axioms DigitSum.digit_sum_local_limit_gaussian_dy
#print axioms DigitSum.low_C_written_large
#print axioms DigitSum.low_C_large
#print axioms DigitSum.low_C_dy_large
#print axioms DigitSum.dy_k4
#print axioms DigitSum.digit_sum_local_limit_pow2
#print axioms DigitSum.digit_sum_local_limit_gaussian_pow2
#print axioms DigitSum.range_large
#print axioms DigitSum.range_tendsto
#print axioms DigitSum.low_gaussian
#print axioms DigitSum.hK_mono
#print axioms DigitSum.b_ge4096
#print axioms DigitSum.low_headline_core
#print axioms DigitSum.low_local_limit_gen
#print axioms DigitSum.low_local_limit_gaussian_gen
#print axioms DigitSum.lowParams_D_le
#print axioms DigitSum.lowParams_W_le
#print axioms DigitSum.lowParamsD_D_le
#print axioms DigitSum.lowParamsD_W_le
-- the earlier audited ones, still clean
#print axioms DigitSum.low_C_written
#print axioms DigitSum.low_C
#print axioms DigitSum.low_C_dy
#print axioms DigitSum.digit_sum_local_limit
#print axioms DigitSum.digit_sum_local_limit_gaussian

set_option pp.parens true in
#check @DigitSum.digit_sum_local_limit_dy
set_option pp.parens true in
#check @DigitSum.digit_sum_local_limit_gaussian_dy
#check @DigitSum.digit_sum_local_limit_low
#check @DigitSum.digit_sum_local_limit_written
#check @DigitSum.digit_sum_local_limit_gaussian_low
#check @DigitSum.digit_sum_local_limit_gaussian_written
set_option pp.parens true in
#check @DigitSum.low_C_dy_large
#check @DigitSum.low_C_large
#check @DigitSum.low_C_written_large
set_option pp.parens true in
#check @DigitSum.digit_sum_local_limit_pow2
#check @DigitSum.digit_sum_local_limit_gaussian_pow2
#check @DigitSum.dy_k4
#check @DigitSum.digit_sum_local_limit
#check @DigitSum.digit_sum_local_limit_gaussian
#print DigitSum.cen
#print DigitSum.sig2
#print DigitSum.RP
#print DigitSum.U
#print DigitSum.height

/-- Statement identity: the stage-3 ε-form, with the hypothesis on b abstracted, is literally the exact
package's statement with `B0 d ≤ b` replaced. We check this by deriving one from the other's shape:
the conclusion types are definitionally (syntactically) equal. -/
example (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b) (k : ℕ) (hk : 2 ≤ k)
    (hK : (Real.log b + 4) ^ (k * gD d) ≤ (b : ℝ) ^ (k - 1))
    (hb3 : 5 * 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (P : Polynomial ℤ) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) : True := by
  have h1 := digit_sum_local_limit d hd b hb P hdeg hlead hpos C hC
  have h2 := digit_sum_local_limit_dy d hd k hk b hK hb3 P hdeg hlead hpos C hC
  -- same type, checked by `exact`
  have h3 : type_of% h1 := h2
  have h4 : type_of% (digit_sum_local_limit_gaussian d hd b hb P hdeg hlead hpos C hC) :=
    digit_sum_local_limit_gaussian_dy d hd k hk b hK hb3 P hdeg hlead hpos C hC
  trivial

-- generic: same conclusion type for any stage, as a `def`-free check without sorry
example (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (P : Polynomial ℤ) (C : ℝ) (k : ℕ) (hk : 2 ≤ k)
    (hK : (Real.log b + 4) ^ (k * gL d) ≤ (b : ℝ) ^ (k - 1))
    (hb2 : 2 ^ (2 * WeylLow.lowA d + WeylLow.lowC d + 4) ≤ b)
    (hK' : (Real.log b + 4) ^ (k * gE d) ≤ (b : ℝ) ^ (k - 1))
    (hb2' : 2 ^ (2 * WeylTop.expA d + WeylTop.expC d + 4) ≤ b)
    (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (hC : 0 ≤ C)
    (X : Prop) (hX : (∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s)) → X) : X ∧ X :=
  ⟨hX (digit_sum_local_limit_low d hd k hk b hK hb2 P hdeg hlead hpos C hC),
   hX (digit_sum_local_limit_written d hd k hk b hK' hb2' P hdeg hlead hpos C hC)⟩

-- the corollary instantiated: b = 2^40 + 1 (not a power of two), d = 2, P = X^2 + X + 41 (not monic-X^d)
example : True := by
  have := DigitSum.dy_k4 2 (2 ^ 40 + 1) (Or.inl ⟨rfl, by norm_num⟩)
  have := DigitSum.dy_k4 3 (3 ^ 150) (Or.inr (Or.inl ⟨rfl, by norm_num⟩))
  have := DigitSum.dy_k4 4 (3 * 2 ^ 1190) (Or.inr (Or.inr ⟨rfl, Nat.le_mul_of_pos_left _ (by norm_num)⟩))
  trivial

example : (Polynomial.X ^ 2 + Polynomial.X + Polynomial.C 41 : Polynomial ℤ).natDegree = 2 := by
  compute_degree!

open Polynomial in
/-- full instance of the corollary: b = 2^40 + 1 (odd, not a prime power check not needed),
P = 3X² + X + 5 (non-monic), C = 1/2, ε = 1/100: the theorem yields an m₀ -/
example : ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits (2 ^ 40 + 1) ((C 3 * X ^ 2 + X + C 5 : ℤ[X]).eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen (2 ^ 40 + 1) w| ≤ (1 / 2) * ((2 ^ 40 + 1 : ℕ) : ℝ) * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits (2 ^ 40 + 1) ((C 3 * X ^ 2 + X + C 5 : ℤ[X]).eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP (2 ^ 40 + 1) (C 3 * X ^ 2 + X + C 5) s * U (2 ^ 40 + 1) w s|
          ≤ (1 / 100) * (m * RP (2 ^ 40 + 1) (C 3 * X ^ 2 + X + C 5) s * U (2 ^ 40 + 1) w s) := by
  have hdeg : (C 3 * X ^ 2 + X + C 5 : ℤ[X]).natDegree = 2 := by compute_degree!
  have hlead : 0 < (C 3 * X ^ 2 + X + C 5 : ℤ[X]).leadingCoeff := by
    rw [leadingCoeff, hdeg]; simp [coeff_X, coeff_C]
  have hpos : ∀ n : ℕ, 0 ≤ (C 3 * X ^ 2 + X + C 5 : ℤ[X]).eval (n : ℤ) := by
    intro n; simp; positivity
  exact digit_sum_local_limit_pow2 2 (2 ^ 40 + 1) (Or.inl ⟨rfl, by norm_num⟩) _ hdeg hlead hpos
    (1 / 2) (by norm_num) (1 / 100) (by norm_num)
