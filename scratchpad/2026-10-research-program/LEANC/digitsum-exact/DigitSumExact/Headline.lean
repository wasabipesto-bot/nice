import DigitSumExact.TheoremC

/-!
# The two headline statements (director's decision 7)

For a fixed base `b ≥ B₀(d)`, a fixed polynomial `P` and a fixed `C ≥ 0`: for all large `m`, uniformly in
the integers `s` of the window `|s − c_w| ≤ C·b·√w` (`w` the number of base-`b` digits of `P(m)`),
`#{0 ≤ n < m : s_b(P(n)) = s} = m·R_P(s)·U_w(s)·(1 + o(1))` (`digit_sum_local_limit`), and the same with
the Gaussian density in place of `U_w(s)` (`digit_sum_local_limit_gaussian`).

Route: `theoremC_large` with `m₁ = 0` and `a' = ℓ.toNat` (so `ℓ ≤ b^{a'}`), `theoremC_tendsto` at a small
`ε''` (and at `C = 0`, to force `w` large: `w ≥ 2^{a'}` and `C ≤ 0.33√(ln w)`), `theoremC_gaussian`.
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `z ≤ b^{z.toNat}` for `b ≥ 2` -/
theorem le_pow_toNat {b : ℕ} (hb : 2 ≤ b) (z : ℤ) : z ≤ (b : ℤ) ^ z.toNat := by
  have h1 : z ≤ (z.toNat : ℤ) := Int.self_le_toNat z
  have h2 : z.toNat < 2 ^ z.toNat := Nat.lt_two_pow_self
  have h3 : 2 ^ z.toNat ≤ b ^ z.toNat := Nat.pow_le_pow_left hb _
  have h4 : (z.toNat : ℤ) ≤ ((b ^ z.toNat : ℕ) : ℤ) := by exact_mod_cast (h2.le.trans h3)
  push_cast at h4
  linarith

/-- `|X(1 + δ) − X| ≤ e·X` for `X ≥ 0`, `|δ| ≤ e` -/
theorem abs_mul_one_add_sub {X δ e : ℝ} (hX : 0 ≤ X) (hδ : |δ| ≤ e) :
    |X * (1 + δ) - X| ≤ e * X := by
  rw [show X * (1 + δ) - X = X * δ by ring, abs_mul, abs_of_nonneg hX, mul_comm e]
  exact mul_le_mul_of_nonneg_left hδ hX

/-- `|(1 + η)(1 + ϑ) − 1| ≤ e₁ + e₂ + e₁e₂` -/
theorem abs_prod_sub_one {η ϑ e₁ e₂ : ℝ} (h₁ : |η| ≤ e₁) (h₂ : |ϑ| ≤ e₂) :
    |(1 + η) * (1 + ϑ) - 1| ≤ e₁ + e₂ + e₁ * e₂ := by
  rw [show (1 + η) * (1 + ϑ) - 1 = η + ϑ + η * ϑ by ring]
  have h3 : |η * ϑ| ≤ e₁ * e₂ := by
    rw [abs_mul]; exact mul_le_mul h₁ h₂ (abs_nonneg _) ((abs_nonneg _).trans h₁)
  calc |η + ϑ + η * ϑ| ≤ |η + ϑ| + |η * ϑ| := abs_add_le _ _
    _ ≤ |η| + |ϑ| + |η * ϑ| := by gcongr; exact abs_add_le _ _
    _ ≤ e₁ + e₂ + e₁ * e₂ := by linarith

/-- the common core of the two headline statements: for `0 < e ≤ 1` and all large `m`, in the window,
`count = m·R_P(s)·U_w(s)·(1 + δ)` with `|δ| ≤ 3e`, and `U_w(s) = G·(1 + r)` with `|r| ≤ e`, `G` the Gaussian
density -/
theorem headline_core (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ e : ℝ, 0 < e → e ≤ 1 → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        (∃ δ : ℝ, |δ| ≤ 3 * e ∧
          ((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            = m * RP b P s * U b w s * (1 + δ)) ∧
        ∃ r : ℝ, |r| ≤ e ∧
          U b w s = Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w))
            / Real.sqrt (2 * Real.pi * sig2 b w) * (1 + r) := by
  intro e he he1
  have hb151 := b_ge_of_B0 hd hb
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb151
  set a' : ℕ := P.leadingCoeff.toNat with ha'def
  have ha' : P.leadingCoeff ≤ (b : ℤ) ^ a' := le_pow_toNat hb2 _
  set X : ℝ := max ((2 : ℝ) ^ a') (Real.exp (C ^ 2 / 0.1089)) with hXdef
  have hX : 0 < X := lt_of_lt_of_le (by positivity) (le_max_left _ _)
  set e'' : ℝ := min e (0.43 * X ^ (-(1 / 3 : ℝ))) with he''def
  have he'' : 0 < e'' := lt_min he (by positivity)
  have he''e : e'' ≤ e := min_le_left _ _
  obtain ⟨m₁, hm₁⟩ := theoremC_tendsto d hd b hb2 P hdeg hlead a' e'' he''
  refine ⟨max m₁ ((d * height P) ^ 2), fun m hm w hw s hs => ?_⟩
  obtain ⟨hbw, hη, hϑ⟩ := hm₁ m (le_trans (le_max_left _ _) hm) w hw
  have hm2 : (d * height P) ^ 2 ≤ m := le_trans (le_max_right _ _) hm
  have hw2 : 2 ≤ w := le_trans hb2 hbw
  have hwR : (2 : ℝ) ≤ w := by exact_mod_cast hw2
  have hw0 : (0 : ℝ) < w := by linarith
  -- `0.43·w^{−1/3} ≤ ε''` (the bound at `C = 0`)
  have h0 := hϑ 0 le_rfl (by positivity)
  have hw13 : 0.43 * (w : ℝ) ^ (-(1 / 3 : ℝ)) ≤ e'' := by
    have h1 : 0 ≤ 25 * ((0 : ℝ) + 1) * ((params d b a' 1 (max 1 (Real.logb b w))).D : ℝ)
        / Real.sqrt w := by positivity
    have h2 : 0 ≤ 1.48 * (b : ℝ) ^ (-(1 / 2 : ℝ)) * (w : ℝ) ^ (-0.0465 : ℝ) := by positivity
    linarith
  -- hence `X ≤ w`
  have hXw : X ≤ w := by
    have h1 : (w : ℝ) ^ (-(1 / 3 : ℝ)) ≤ X ^ (-(1 / 3 : ℝ)) := by
      have := min_le_right e (0.43 * X ^ (-(1 / 3 : ℝ)))
      linarith
    exact (Real.rpow_le_rpow_iff_of_neg hw0 hX (by norm_num)).mp h1
  -- `C ≤ 0.33·√(ln w)`
  have hCw : C ≤ 0.33 * Real.sqrt (Real.log w) := by
    have h1 : Real.exp (C ^ 2 / 0.1089) ≤ w := (le_max_right _ _).trans hXw
    have h2 : C ^ 2 / 0.1089 ≤ Real.log w := (Real.le_log_iff_exp_le hw0).mpr h1
    have hL : 0 ≤ Real.log w := Real.log_nonneg (by linarith)
    have h3 : C ^ 2 ≤ 0.1089 * Real.log w := by
      rw [div_le_iff₀ (by norm_num)] at h2; linarith
    have ht := Real.sq_sqrt hL
    have ht0 := Real.sqrt_nonneg (Real.log w)
    nlinarith
  -- `2^{a'} ≤ w`
  have h2a : 2 ^ a' ≤ w := by
    have : (2 : ℝ) ^ a' ≤ w := (le_max_left _ _).trans hXw
    exact_mod_cast this
  have hw64 : 64 ≤ w := le_trans (le_trans (by norm_num) hb151) hbw
  have hT := theoremC_large d hd b hb P hdeg hlead hpos a' ha' m hm2 0 (Nat.zero_le _) w hw
    (max 1 (Real.logb b w)) rfl C hC hCw s hs (Or.inl (max_le hbw h2a))
  obtain ⟨⟨η, hη1, hη2⟩, hz, hmain⟩ := hT
  have hIco : Ico 0 (0 + m) = range m := by rw [zero_add, Finset.range_eq_Ico]
  rw [hIco] at hz hmain
  refine ⟨?_, ?_⟩
  · by_cases hR : RP b P s = 0
    · refine ⟨0, by simp; linarith, ?_⟩
      rw [hz hR, hR]
      simp
    · obtain ⟨ϑ, hϑ1, hϑ2⟩ := hmain hR
      have hηe : |η| ≤ e := hη1.trans (hη.trans he''e)
      have hϑe : |ϑ| ≤ e := hϑ1.trans ((hϑ C hC hCw).trans he''e)
      refine ⟨(1 + η) * (1 + ϑ) - 1, ?_, ?_⟩
      · have h := abs_prod_sub_one hηe hϑe
        have : e * e ≤ e := by nlinarith
        linarith
      · rw [hϑ2]
        linear_combination ((m : ℝ) * U b w s * (1 + ϑ)) * hη2
  · obtain ⟨r, hr1, hr2⟩ := theoremC_gaussian d hd b hb w hw64 C hC hCw s hs
    refine ⟨r, ?_, ?_⟩
    · have h1 : (w : ℝ) ^ (-0.3465999 : ℝ) ≤ (w : ℝ) ^ (-(1 / 3 : ℝ)) :=
        Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
      have h2 : 0 ≤ (w : ℝ) ^ (-(1 / 3 : ℝ)) := by positivity
      linarith
    · rw [hr2, Real.sqrt_mul (by positivity : (0 : ℝ) ≤ 2 * Real.pi), mul_comm (Real.sqrt (2 * Real.pi))]

/-- **The local limit theorem in a fixed base, in one statement** (director's decision 7). For `d ≥ 2`,
an integer base `b ≥ B₀(d)`, `P ∈ ℤ[X]` of degree `d` with positive leading coefficient and `P(n) ≥ 0` for
`n ≥ 0`, and `C ≥ 0`: for every `ε > 0` and all large `m`, with `w` the number of base-`b` digits of `P(m)`,
for every integer `s` with `|s − w(b − 1)/2| ≤ C·b·√w`,
`|#{0 ≤ n < m : s_b(P(n)) = s} − m·R_P(s)·U_w(s)| ≤ ε·m·R_P(s)·U_w(s)`. -/
theorem digit_sum_local_limit (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s * U b w s| ≤ ε * (m * RP b P s * U b w s) := by
  intro ε hε
  set e : ℝ := min 1 (ε / 7) with hedef
  have he : 0 < e := lt_min one_pos (by positivity)
  have he1 : e ≤ 1 := min_le_left _ _
  have he7 : e ≤ ε / 7 := min_le_right _ _
  obtain ⟨m₀, hm₀⟩ := headline_core d hd b hb P hdeg hlead hpos C hC e he he1
  refine ⟨m₀, fun m hm w hw s hs => ?_⟩
  obtain ⟨⟨δ, hδ, heq⟩, -⟩ := hm₀ m hm w hw s hs
  rw [heq]
  have hX : 0 ≤ (m : ℝ) * (RP b P s : ℝ) * U b w s := by
    have := U_nonneg b w s; positivity
  have h := abs_mul_one_add_sub hX hδ
  have h3 : 3 * e ≤ ε := by linarith
  exact h.trans (mul_le_mul_of_nonneg_right h3 hX)

/-- **The same with the Gaussian main term** `e^{−(s−c_w)²/(2σ_w²)}/√(2πσ_w²)`, `c_w = w(b − 1)/2`,
`σ_w² = w(b² − 1)/12` (director's decision 7). -/
theorem digit_sum_local_limit_gaussian (d : ℕ) (hd : 2 ≤ d) (b : ℕ) (hb : B0 d ≤ b)
    (P : ℤ[X]) (hdeg : P.natDegree = d) (hlead : 0 < P.leadingCoeff)
    (hpos : ∀ n : ℕ, 0 ≤ P.eval (n : ℤ)) (C : ℝ) (hC : 0 ≤ C) :
    ∀ ε : ℝ, 0 < ε → ∃ m₀ : ℕ, ∀ m : ℕ, m₀ ≤ m →
      ∀ w : ℕ, w = (Nat.digits b (P.eval (m : ℤ)).toNat).length →
      ∀ s : ℤ, |(s : ℝ) - cen b w| ≤ C * b * Real.sqrt w →
        |((((Finset.range m).filter fun n : ℕ =>
              ((Nat.digits b (P.eval (n : ℤ)).toNat).sum : ℤ) = s).card : ℕ) : ℝ)
            - m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))|
          ≤ ε * (m * RP b P s *
            (Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w))) := by
  intro ε hε
  set e : ℝ := min 1 (ε / 7) with hedef
  have he : 0 < e := lt_min one_pos (by positivity)
  have he1 : e ≤ 1 := min_le_left _ _
  have he7 : e ≤ ε / 7 := min_le_right _ _
  obtain ⟨m₀, hm₀⟩ := headline_core d hd b hb P hdeg hlead hpos C hC e he he1
  refine ⟨m₀, fun m hm w hw s hs => ?_⟩
  obtain ⟨⟨δ, hδ, heq⟩, r, hr, hU⟩ := hm₀ m hm w hw s hs
  set G := Real.exp (-((s : ℝ) - cen b w) ^ 2 / (2 * sig2 b w)) / Real.sqrt (2 * Real.pi * sig2 b w)
    with hGdef
  have hG : 0 ≤ G := by positivity
  have hX : 0 ≤ (m : ℝ) * (RP b P s : ℝ) * G := by positivity
  rw [heq, hU, show (m : ℝ) * (RP b P s : ℝ) * (G * (1 + r)) * (1 + δ)
      = (m : ℝ) * (RP b P s : ℝ) * G * (1 + ((1 + δ) * (1 + r) - 1)) by ring]
  have hp := abs_prod_sub_one hδ hr
  have hee : 3 * e * e ≤ 3 * e := by nlinarith
  have h7 : |(1 + δ) * (1 + r) - 1| ≤ ε := by linarith
  exact (abs_mul_one_add_sub hX h7)

end DigitSum
