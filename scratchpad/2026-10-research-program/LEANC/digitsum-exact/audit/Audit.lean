import DigitSumExact

/-! Audit X6 of `digitsum-exact` (independent auditor). Run: `lake env lean Audit.lean`. -/

open DigitSum WeylTop Polynomial Finset

/-! ## 1. Axioms of every audited statement -/
#print axioms DigitSum.digit_sum_local_limit
#print axioms DigitSum.digit_sum_local_limit_gaussian
#print axioms DigitSum.theoremB_i
#print axioms DigitSum.theoremB_ii
#print axioms DigitSum.theoremB_iii
#print axioms DigitSum.theoremB_bracket
#print axioms DigitSum.theoremC
#print axioms DigitSum.theoremC'
#print axioms DigitSum.theoremC_large
#print axioms DigitSum.theoremC_tendsto
#print axioms DigitSum.theoremC_gaussian
#print axioms DigitSum.U_gaussian
#print axioms DigitSum.epsU_le
#print axioms DigitSum.exponent_table
#print axioms DigitSum.threshold_d2
#print axioms DigitSum.threshold_d3
#print axioms DigitSum.threshold_d4
#print axioms DigitSum.threshold_d5
#print axioms DigitSum.threshold_d6
#print axioms DigitSum.params_table_d2
#print axioms DigitSum.params_table_d3
#print axioms DigitSum.params_table_d4
#print axioms DigitSum.D_d3
#print axioms DigitSum.lam_pow_ten
#print axioms DigitSum.D_d3_pow_ten
#print axioms DigitSum.lam_two_mod_four
#print axioms DigitSum.Wlow_d3_two
#print axioms DigitSum.Wlow_d3_ten
#print axioms DigitSum.least_powers
#print axioms DigitSum.beta_cond_iff
#print axioms DigitSum.D_d3_le
#print axioms DigitSum.theoremC_d3
#print axioms DigitSum.x0_spec
#print axioms DigitSum.height_spec

/-! ## 2. Statements (precedence made explicit) -/
set_option pp.parens true in
#check @DigitSum.digit_sum_local_limit
set_option pp.parens true in
#check @DigitSum.digit_sum_local_limit_gaussian
set_option pp.parens true in
#check @DigitSum.theoremB_i
set_option pp.parens true in
#check @DigitSum.theoremB_ii
set_option pp.parens true in
#check @DigitSum.theoremB_iii
set_option pp.parens true in
#check @DigitSum.theoremB_bracket
set_option pp.parens true in
#check @DigitSum.theoremC
set_option pp.parens true in
#check @DigitSum.theoremC_large
set_option pp.parens true in
#check @DigitSum.theoremC_tendsto
set_option pp.parens true in
#check @DigitSum.theoremC_gaussian
set_option pp.parens true in
#check @DigitSum.U_gaussian
set_option pp.parens true in
#check @DigitSum.epsU_le
set_option pp.parens true in
#check @DigitSum.x0_spec
#check @DigitSum.exponent_table
#check @DigitSum.threshold_d2
#check @DigitSum.threshold_d3
#check @DigitSum.threshold_d4
#check @DigitSum.threshold_d5
#check @DigitSum.threshold_d6
#check @DigitSum.params_table_d2
#check @DigitSum.params_table_d3
#check @DigitSum.params_table_d4
#check @DigitSum.D_d3
#check @DigitSum.lam_pow_ten
#check @DigitSum.D_d3_pow_ten
#check @DigitSum.lam_two_mod_four
#check @DigitSum.Wlow_d3_two
#check @DigitSum.Wlow_d3_ten
#check @DigitSum.least_powers
#check @DigitSum.beta_cond_iff
#check @DigitSum.D_d3_le
set_option pp.parens true in
#check @DigitSum.theoremC_d3

/-! ## 3. Definitions -/
set_option pp.parens true in
#print DigitSum.params
#print DigitSum.Params
#print DigitSum.B0
#print DigitSum.x0
#print DigitSum.gE
#print DigitSum.lam
set_option pp.parens true in
#print DigitSum.epsU
#print DigitSum.cen
#print DigitSum.sig2
set_option pp.parens true in
#print DigitSum.uB
#print DigitSum.nuP
#print DigitSum.nuM
set_option pp.parens true in
#print DigitSum.epsB
#print DigitSum.height
#print DigitSum.HypB
#print DigitSum.PolyData
#print DigitSum.RP
#print DigitSum.nu
#print DigitSum.U
#print DigitSum.dsum
#print DigitSum.digit
#print DigitSum.prob
#print DigitSum.sP
#print DigitSum.pval
#print WeylTop.expA
#print WeylTop.expE

/-! ## 4. Toy checks of the definitions -/

-- c_N, σ_N² at b = 10, N = 3: 13.5 and 24.75
example : cen 10 3 = 27 / 2 := by unfold cen; norm_num
example : sig2 10 3 = 99 / 4 := by unfold sig2; norm_num

-- digit sums
example : dsum 10 3 123 = 6 := by decide
example : dsum 10 2 123 = 5 := by decide   -- only the w lowest digits
example : (Nat.digits 10 123).sum = 6 := by norm_num

-- U: two decimal digits sum to 3 in 4 ways out of 100
example : U 10 2 3 = 4 / 100 := by
  unfold U
  have : (univ.filter fun f : Fin 2 → Fin 10 => (∑ i, ((f i : ℕ) : ℤ)) = 3).card = 4 := by decide
  rw [this]; norm_num
-- U outside the support is 0
example : U 10 2 19 = 0 := by
  unfold U
  have : (univ.filter fun f : Fin 2 → Fin 10 => (∑ i, ((f i : ℕ) : ℤ)) = 19).card = 0 := by decide
  rw [this]; norm_num

-- R_P: b = 4 (mod 3), P = X²: residues 0,1,1
example : RP 4 (X ^ 2) 1 = 2 ∧ RP 4 (X ^ 2) 2 = 0 ∧ RP 4 (X ^ 2) 0 = 1 := by
  simp only [RP, eval_pow, eval_X]
  decide

-- height
example : height (X ^ 3 : ℤ[X]) = 1 := by
  simp [height, coeff_X_pow]
  intro i hi; split_ifs <;> simp
example : height (X ^ 2 - C 3 * X + C 2 : ℤ[X]) = 3 := by
  have hd : (X ^ 2 - C 3 * X + C 2 : ℤ[X]).natDegree = 2 := by compute_degree!
  rw [height, hd, show range 2 = {0, 1} by decide]
  simp [coeff_X, coeff_X_pow]

-- λ_b: prime power 8 → 1; 10 → log₂ 10; 12 → ln 12/ln 3 (p = 3 beats p = 2: ln12/(2 ln 2) < ln 12/ln 3)
example : lam 8 = 1 := by
  have := lam_prime_pow (p := 2) (j := 3) Nat.prime_two (by norm_num); simpa using this
example : lam 10 = Real.logb 2 10 := by
  have := lam_pow_ten (j := 1) le_rfl; simpa using this
example : lam 6 = Real.logb 2 6 := lam_two_mod_four (by norm_num)

-- ε_U*(4) unfolds to the written expression
example : epsU 4 = 0.2001 / 4 + (1 + 0.7237 * 2) * Real.exp (-0.4111 * 4) + 0.7237 * 2 * (1 / 8) / 3 := by
  have h : Real.sqrt 4 = 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  simp only [epsU, Nat.cast_ofNat, h]
  norm_num

-- params at small arguments: d = 2, b = 2 (λ = 1), a' = 0, κ₀ = 1, A = 1
example : (params 2 2 0 1 1).D = 60 := (params_table_d2 (Nat.prime_two.isPrimePow : IsPrimePow 2)).2.2.2.1
example : (params 2 2 0 1 1).Wlow = 120 + 15 * 91 := by
  rw [params_Wlow, (params_table_d2 (Nat.prime_two.isPrimePow : IsPrimePow 2)).2.2.2.1,
    (params_table_d2 (Nat.prime_two.isPrimePow : IsPrimePow 2)).2.1, (params_table_d2 (Nat.prime_two.isPrimePow : IsPrimePow 2)).2.2.2.2.1]
  have : ⌈(90.1 : ℝ) * Real.logb 2 (2 : ℕ)⌉₊ = 91 := by
    rw [Nat.cast_ofNat, Real.logb_self_eq_one (by norm_num), mul_one]
    rw [Nat.ceil_eq_iff (by norm_num)]; norm_num
  rw [this]
-- the m₀ ceiling bites at A = 2.25 (1.8A + 1/20 = 4.1 → ⌈⌉ = 5): m₀ = 9
example : (params 2 2 0 1 2.25).m₀ = 9 := by
  rw [params_m₀, show gE 2 = 10 by decide]
  rw [show ⌈(1.8 : ℝ) * 2.25 + (2 * ((0 : ℕ) : ℝ) + ((1 : ℕ) : ℝ)) / (2 * ((10 : ℕ) : ℝ))⌉₊ = 5 by
    rw [Nat.ceil_eq_iff (by norm_num)]; norm_num]

set_option exponentiation.threshold 3000

/-! ## 5. Non-vacuity at P = X³, b = 2^1366 (d = 3, a' = 0, κ₀ = 1, m = b^k, w = 3k + 1) -/

theorem audit_B0 : B0 3 ≤ ((2 ^ 1366 : ℕ) : ℝ) := by
  rw [Nat.cast_pow, Nat.cast_ofNat]
  exact threshold_d3.2.2.2.trans least_powers.2.1

theorem audit_w (k : ℕ) :
    (Nat.digits (2 ^ 1366) (((X ^ 3 : ℤ[X]).eval (((2 ^ 1366) ^ k : ℕ) : ℤ)).toNat)).length = 3 * k + 1 := by
  have h1 : ((X ^ 3 : ℤ[X]).eval (((2 ^ 1366) ^ k : ℕ) : ℤ)).toNat = (2 ^ 1366) ^ (3 * k) := by
    simp only [eval_pow, eval_X]
    rw [show ((((2 ^ 1366) ^ k : ℕ) : ℤ)) ^ 3 = (((2 ^ 1366) ^ (3 * k) : ℕ) : ℤ) by push_cast; ring]
    exact Int.toNat_natCast _
  rw [h1, Nat.length_digits _ _ (by norm_num) (by positivity), Nat.log_pow (by norm_num)]

theorem audit_hyp_common :
    (X ^ 3 : ℤ[X]).natDegree = 3 ∧ 0 < (X ^ 3 : ℤ[X]).leadingCoeff ∧
    (∀ n : ℕ, 0 ≤ (X ^ 3 : ℤ[X]).eval (n : ℤ)) ∧ (X ^ 3 : ℤ[X]).leadingCoeff ≤ ((2 ^ 1366 : ℕ) : ℤ) ^ 0 ∧
    ((0 : ℕ) : ℝ) ≤ Real.logb 2 ((2 ^ 1366 : ℕ) : ℝ) ∧ height (X ^ 3 : ℤ[X]) = 1 := by
  refine ⟨natDegree_X_pow 3, by rw [leadingCoeff_X_pow]; exact one_pos,
    fun n => by rw [eval_pow, eval_X]; positivity, by rw [leadingCoeff_X_pow, pow_zero], ?_, ?_⟩
  · rw [Nat.cast_zero]; exact Real.logb_nonneg (by norm_num) (by exact_mod_cast Nat.one_le_two_pow)
  · simp [height, coeff_X_pow]
    intro i hi; split_ifs <;> simp

/-- case (β), C = 0: the hypothesis `hcase` of `theoremC` with `w = 3k + 1`, k = 2·10¹⁰ -/
theorem audit_beta :
    (params 3 (2 ^ 1366) 0 1 1).Wlow ≤ 3 * (2 * 10 ^ 10) + 1 ∧ 3 * (2 * 10 ^ 10) + 1 < 2 ^ 1366 ∧
    ((0 : ℝ) + 1) * (params 3 (2 ^ 1366) 0 1 1).D / Real.sqrt ((3 * (2 * 10 ^ 10) + 1 : ℕ) : ℝ) ≤ 1 / 1000 := by
  have hD : (params 3 (2 ^ 1366) 0 1 1).D = 228 :=
    (params_table_d3 (IsPrimePow.pow Nat.prime_two.isPrimePow (by norm_num))).2.2.2.1
  refine ⟨by rw [Wlow_d3_two]; norm_num, by norm_num, ?_⟩
  rw [beta_cond_iff (by norm_num) (by positivity) (by positivity), hD]
  norm_num

/-- case (α): w = 3·2^1366 + 1 ≥ b -/
theorem audit_alpha : 2 ^ 1366 ≤ 3 * 2 ^ 1366 + 1 := by omega

/-- in case (β) at w = 6·10¹⁰ + 1 < b = 2^1366: A = max(1, log_b w) = 1 -/
theorem audit_A_beta : max 1 (Real.logb ((2 ^ 1366 : ℕ) : ℝ) ((60000000001 : ℕ) : ℝ)) = 1 := by
  apply max_eq_left
  have hb : (1 : ℝ) < ((2 ^ 1366 : ℕ) : ℝ) := by norm_num
  rw [← Real.logb_self_eq_one hb]
  exact Real.logb_le_logb_of_le hb (by norm_num) (by norm_num)

/-- the bound on ϑ of `theoremC` in case (β) at C = 0.07, w = 6·10¹⁰ + 1, b = 2^1366, P = X³ is below 1
(≤ 0.77 by this crude argument; ≈ 0.0250 numerically) -/
theorem audit_theta_beta :
    25 * ((0.07 : ℝ) + 1) * ((params 3 (2 ^ 1366) 0 1
        (max 1 (Real.logb ((2 ^ 1366 : ℕ) : ℝ) ((60000000001 : ℕ) : ℝ)))).D : ℝ)
        / Real.sqrt ((60000000001 : ℕ) : ℝ)
      + 0.43 * ((60000000001 : ℕ) : ℝ) ^ (-(1 / 3 : ℝ))
      + 1.48 * ((2 ^ 1366 : ℕ) : ℝ) ^ (-(1 / 2 : ℝ)) * ((60000000001 : ℕ) : ℝ) ^ (-0.0465 : ℝ) < 1 := by
  rw [audit_A_beta, (params_table_d3 (IsPrimePow.pow Nat.prime_two.isPrimePow (by norm_num))).2.2.2.1]
  set w : ℝ := ((60000000001 : ℕ) : ℝ) with hw
  set b : ℝ := ((2 ^ 1366 : ℕ) : ℝ) with hb
  have hw0 : (0 : ℝ) < w := by rw [hw]; norm_num
  have hsq : (244948 : ℝ) ≤ Real.sqrt w := by
    rw [show (244948 : ℝ) = Real.sqrt (244948 ^ 2) by rw [Real.sqrt_sq]; norm_num]
    exact Real.sqrt_le_sqrt (by rw [hw]; norm_num)
  have t1 : 25 * ((0.07 : ℝ) + 1) * ((228 : ℕ) : ℝ) / Real.sqrt w ≤ 6099 / 244948 := by
    rw [show 25 * ((0.07 : ℝ) + 1) * ((228 : ℕ) : ℝ) = 6099 by norm_num]
    exact div_le_div_of_nonneg_left (by norm_num) (by norm_num) hsq
  have h100 : (100 : ℝ) < w ^ ((3 : ℝ)⁻¹) := by
    rw [Real.lt_rpow_inv_iff_of_pos (by norm_num) hw0.le (by norm_num)]
    rw [hw]; norm_num
  have t2 : w ^ (-(1 / 3 : ℝ)) ≤ 1 / 100 := by
    rw [Real.rpow_neg hw0.le, one_div 3]
    rw [inv_le_comm₀ (by positivity) (by norm_num), one_div, inv_inv]
    exact h100.le
  have hb0 : (0 : ℝ) < b := by rw [hb]; positivity
  have h2 : (2 : ℝ) < b ^ ((2 : ℝ)⁻¹) := by
    rw [Real.lt_rpow_inv_iff_of_pos (by norm_num) hb0.le (by norm_num)]
    rw [hb]; norm_num
  have t3 : b ^ (-(1 / 2 : ℝ)) ≤ 1 / 2 := by
    rw [Real.rpow_neg hb0.le, one_div 2]
    rw [inv_le_comm₀ (by positivity) (by norm_num), inv_inv]
    exact h2.le
  have t4 : w ^ (-0.0465 : ℝ) ≤ 1 :=
    Real.rpow_le_one_of_one_le_of_nonpos (by rw [hw]; norm_num) (by norm_num)
  have t40 : 0 ≤ w ^ (-0.0465 : ℝ) := by positivity
  have t30 : 0 ≤ b ^ (-(1 / 2 : ℝ)) := by positivity
  have t34 : b ^ (-(1 / 2 : ℝ)) * w ^ (-0.0465 : ℝ) ≤ 1 / 2 := by nlinarith
  nlinarith

/-- the polynomial data of Theorem B for P = X³ on I = {0, …, b^k − 1} with w = 3k + 1, κ₀ = 1 -/
theorem audit_polyData (b k : ℕ) (hb : 2 ≤ b) : PolyData b (3 * k + 1) 3 0 1 (X ^ 3) 0 (b ^ k) := by
  refine ⟨natDegree_X_pow 3, by simp, by simp, fun t ht => ?_, ?_⟩
  · simp only [eval_pow, eval_X, zero_add]
    refine ⟨by positivity, ?_⟩
    have : t ^ 3 < b ^ (3 * k + 1) :=
      calc t ^ 3 < (b ^ k) ^ 3 := Nat.pow_lt_pow_left ht (by norm_num)
        _ = b ^ (3 * k) := by ring
        _ ≤ b ^ (3 * k + 1) := Nat.pow_le_pow_right (by omega) (by omega)
    exact_mod_cast this
  · simp only [leadingCoeff_X_pow, Nat.cast_pow]
    have e : (b : ℤ) ^ (3 * k + 1) = ((b : ℤ) ^ k) ^ 3 * (b : ℤ) ^ 1 := by ring
    rw [e]
    have : (0 : ℤ) ≤ ((b : ℤ) ^ k) ^ 3 * (b : ℤ) ^ 1 := by positivity
    linarith

/-- `HypB` holds for P = X³, b = 2^1366, a' = 0, κ₀ = 1, A = 1, M = b^k, w = 3k + 1 whenever
`W_low(1) = 7,639,836 ≤ 3k + 1 ≤ b` -/
theorem audit_hypB (k : ℕ) (hk1 : 7639836 ≤ 3 * k + 1) (hk2 : 3 * k + 1 ≤ 2 ^ 1366) :
    HypB 3 (2 ^ 1366) 0 1 (3 * k + 1) ((2 ^ 1366) ^ k) 1 (X ^ 3) 0 :=
  ⟨by norm_num, audit_B0, audit_polyData _ _ (by norm_num), ⟨le_rfl, by decide⟩, le_rfl,
    ⟨by rw [Wlow_d3_two]; exact hk1, by rw [Real.rpow_one]; exact_mod_cast hk2⟩⟩

example : HypB 3 (2 ^ 1366) 0 1 (3 * (2 * 10 ^ 10) + 1) ((2 ^ 1366) ^ (2 * 10 ^ 10)) 1 (X ^ 3) 0 :=
  audit_hypB _ (by norm_num) (by norm_num)

/-- every hypothesis of `theoremC` discharged for P = X³, b = 2^1366, m = b^k, w = 3k + 1, any C, s
satisfying the window and the case condition: a generic wrapper so that `k` is never evaluated -/
theorem audit_theoremC_inst (k : ℕ) (hk : k ≠ 0) (C : ℝ) (hC0 : 0 ≤ C)
    (hC : C ≤ 0.33 * Real.sqrt (Real.log ((3 * k + 1 : ℕ) : ℝ))) (s : ℤ)
    (hs : |(s : ℝ) - cen (2 ^ 1366) (3 * k + 1)| ≤ C * ((2 ^ 1366 : ℕ) : ℝ) * Real.sqrt ((3 * k + 1 : ℕ) : ℝ))
    (hcase : 2 ^ 1366 ≤ 3 * k + 1 ∨ ((params 3 (2 ^ 1366) 0 1 1).Wlow ≤ 3 * k + 1 ∧ 3 * k + 1 < 2 ^ 1366 ∧
      (C + 1) * (params 3 (2 ^ 1366) 0 1 1).D / Real.sqrt ((3 * k + 1 : ℕ) : ℝ) ≤ 1 / 1000)) : True := by
  obtain ⟨hdeg, hlead, hpos, ha', ha2, hH⟩ := audit_hyp_common
  have hm : (3 * height (X ^ 3 : ℤ[X])) ^ 2 ≤ (2 ^ 1366) ^ k := by
    rw [hH]
    calc (3 * 1) ^ 2 ≤ 2 ^ 1366 := by norm_num
      _ ≤ (2 ^ 1366) ^ k := Nat.le_self_pow hk _
  have h := theoremC 3 (by norm_num) (2 ^ 1366) audit_B0 (X ^ 3) hdeg hlead hpos 0 ha' ha2
    ((2 ^ 1366) ^ k) hm 0 (by norm_num) (3 * k + 1) (audit_w k).symm
    (max 1 (Real.logb ((2 ^ 1366 : ℕ) : ℝ) ((3 * k + 1 : ℕ) : ℝ))) rfl C hC0 hC s hs hcase
  trivial

theorem audit_hs_aux (B S : ℝ) (hB : 8 ≤ B) (hS : 1 ≤ S) : (1 / 2 : ℝ) ≤ 0.07 * B * S := by
  have := mul_le_mul hB hS (by norm_num) (by linarith)
  rw [show (0.07 : ℝ) = 7 / 100 by norm_num, mul_assoc]
  linarith

theorem audit_C007 (w : ℕ) (hw : 3 ≤ w) : (0.07 : ℝ) ≤ 0.33 * Real.sqrt (Real.log (w : ℝ)) := by
  have h1 : (1 : ℝ) ≤ Real.log w := by
    rw [Real.le_log_iff_exp_le (by positivity)]
    have : (3 : ℝ) ≤ w := by exact_mod_cast hw
    have := Real.exp_one_lt_d9
    linarith
  have : (1 : ℝ) ≤ Real.sqrt (Real.log w) := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt h1
  linarith

/-- case (β) realised: k = 2·10¹⁰ (w = 6·10¹⁰ + 1), C = 0.07, s = ⌊c_w⌋ -/
example : True := by
  apply audit_theoremC_inst (2 * 10 ^ 10) (by norm_num) 0.07 (by norm_num) (audit_C007 _ (by norm_num))
    (30000000000 * (2 ^ 1366 - 1) + 2 ^ 1365 - 1)
  · unfold cen
    rw [show |((30000000000 * (2 ^ 1366 - 1) + 2 ^ 1365 - 1 : ℤ) : ℝ)
        - ((3 * (2 * 10 ^ 10) + 1 : ℕ) : ℝ) * ((((2 ^ 1366 : ℕ)) : ℝ) - 1) / 2| = 1 / 2 by
      push_cast; norm_num]
    have : (1 : ℝ) ≤ Real.sqrt ((3 * (2 * 10 ^ 10) + 1 : ℕ) : ℝ) := by
      rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt (by norm_num)
    have hb : (8 : ℝ) ≤ ((2 ^ 1366 : ℕ) : ℝ) := by
      rw [Nat.cast_pow, Nat.cast_ofNat]
      exact le_trans (by norm_num) (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2) (by norm_num : 3 ≤ 1366))
    exact audit_hs_aux _ _ hb this
  · refine Or.inr ⟨by rw [Wlow_d3_two]; norm_num, by norm_num, ?_⟩
    rw [beta_cond_iff (by norm_num) (by positivity) (by positivity),
      (params_table_d3 (IsPrimePow.pow Nat.prime_two.isPrimePow (by norm_num))).2.2.2.1]
    norm_num

/-- case (α) realised: k = 2^1366 (w = 3·2^1366 + 1 ≥ b), C = 0.07, s = ⌊c_w⌋ -/
example : True := by
  apply audit_theoremC_inst (2 ^ 1366) (by positivity) 0.07 (by norm_num) (audit_C007 _ (by norm_num))
    (3 * 2 ^ 2731 - 2 ^ 1366 - 1)
  · unfold cen
    rw [show |((3 * 2 ^ 2731 - 2 ^ 1366 - 1 : ℤ) : ℝ)
        - ((3 * 2 ^ 1366 + 1 : ℕ) : ℝ) * ((((2 ^ 1366 : ℕ)) : ℝ) - 1) / 2| = 1 / 2 by
      push_cast; norm_num]
    have : (1 : ℝ) ≤ Real.sqrt ((3 * 2 ^ 1366 + 1 : ℕ) : ℝ) := by
      rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt (by norm_num)
    have hb : (8 : ℝ) ≤ ((2 ^ 1366 : ℕ) : ℝ) := by
      rw [Nat.cast_pow, Nat.cast_ofNat]
      exact le_trans (by norm_num) (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2) (by norm_num : 3 ≤ 1366))
    exact audit_hs_aux _ _ hb this
  · exact Or.inl (by omega)

/-! ## 6. The headline at work: C = 0 can make the window empty (w(b − 1) odd), C > 0 cannot -/
example : ¬ ∃ s : ℤ, |(s : ℝ) - cen (2 ^ 1366) 60000000001| ≤ 0 := by
  rintro ⟨s, hs⟩
  have h0 : (s : ℝ) = cen (2 ^ 1366) 60000000001 := by
    have := abs_nonneg ((s : ℝ) - cen (2 ^ 1366) 60000000001); linarith [abs_eq_zero.mp (le_antisymm hs this)]
  unfold cen at h0
  have h2 : (2 * s : ℝ) = (60000000001 * (2 ^ 1366 - 1) : ℤ) := by push_cast at h0 ⊢; linarith
  have h3 : 2 * s = 60000000001 * (2 ^ 1366 - 1) := by exact_mod_cast h2
  omega
