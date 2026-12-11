import WeylTop
import DigitSumCore.Dist
import DigitSumCore.Fourier

/-!
# `Conj10.Weyl2`: the two top coefficients of a cubic Weyl sum (BLUEPRINT-10 §6.3; PROOF §4; D3)

Milestone T1, complete: every statement proved (`abel_bound`, `periodic_fourier` at S0; the rest by runner T1).
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum

namespace Conj10

/-- the conclusion of the two-coefficient inverse theorem (degree 3) with exponents `(a, e, c, f)` -/
def InvTwo (a e c f : ℕ) : Prop :=
  ∀ (γ : ℕ → ℝ) (M : ℕ), 1 ≤ M → ∀ δ : ℝ, 0 < δ → δ ≤ 1 → δ * M ≤ ‖weyl 3 γ M‖ →
    ∃ Q : ℕ, 1 ≤ Q ∧ (Q : ℝ) ≤ 2 ^ a * δ⁻¹ ^ e ∧
      distInt (Q * γ 3) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ 3 ∧
      distInt (Q * γ 2) ≤ 2 ^ c * δ⁻¹ ^ f * ((M : ℝ)⁻¹) ^ 2

/-- restated from the core's private lemma in `Phi.lean` (O4) -/
theorem norm_ee_sub_le (u v : ℝ) : ‖ee u - ee v‖ ≤ 2 * Real.pi * |u - v| := by
  have h : ee u - ee v = ee v * (ee (u - v) - 1) := by
    rw [mul_sub, ← ee_add, mul_one]; congr 2; ring
  rw [h, norm_mul, norm_ee, one_mul, ee_eq]
  have := @Real.norm_exp_I_mul_ofReal_sub_one_le (2 * Real.pi * (u - v))
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)] at this
  exact this

theorem distInt_nat_mul_le (n : ℕ) (x : ℝ) : distInt (n * x) ≤ n * distInt x := by
  have h := distInt_le ((n : ℝ) * x) ((n : ℤ) * round x)
  calc distInt (n * x) ≤ |(n : ℝ) * x - (((n : ℤ) * round x : ℤ) : ℝ)| := h
    _ = n * distInt x := by
      unfold distInt
      push_cast
      rw [← mul_sub, abs_mul, Nat.abs_cast]

/-- Abel summation (Lemma 4.3) -/
theorem abel_bound (x y : ℕ → ℂ) (n : ℕ) (X V : ℝ) (hX : ∀ U ≤ n, ‖∑ u ∈ range U, x u‖ ≤ X)
    (hy : ∀ u, ‖y u‖ ≤ 1) (hV : ∑ u ∈ range (n - 1), ‖y (u + 1) - y u‖ ≤ V) :
    ‖∑ u ∈ range n, y u * x u‖ ≤ X * (1 + V) := by
  have hX0 : 0 ≤ X := by simpa using hX 0 (Nat.zero_le n)
  have h := Finset.sum_range_by_parts y x n
  simp only [smul_eq_mul] at h
  rw [h]
  have h1 : ‖y (n - 1) * ∑ i ∈ range n, x i‖ ≤ X := by
    rw [norm_mul]
    calc ‖y (n - 1)‖ * ‖∑ i ∈ range n, x i‖ ≤ 1 * X :=
          mul_le_mul (hy _) (hX n le_rfl) (norm_nonneg _) zero_le_one
      _ = X := one_mul X
  have h2 : ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ ≤ X * V := by
    calc ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖
        ≤ ∑ i ∈ range (n - 1), ‖(y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ := norm_sum_le _ _
      _ ≤ ∑ i ∈ range (n - 1), ‖y (i + 1) - y i‖ * X := by
          refine Finset.sum_le_sum fun i hi => ?_
          rw [norm_mul]
          exact mul_le_mul_of_nonneg_left
            (hX (i + 1) (by have := Finset.mem_range.1 hi; omega)) (norm_nonneg _)
      _ = (∑ i ∈ range (n - 1), ‖y (i + 1) - y i‖) * X := by rw [Finset.sum_mul]
      _ ≤ V * X := mul_le_mul_of_nonneg_right hV hX0
      _ = X * V := mul_comm _ _
  calc ‖y (n - 1) * ∑ i ∈ range n, x i
        - ∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖
      ≤ ‖y (n - 1) * ∑ i ∈ range n, x i‖
        + ‖∑ i ∈ range (n - 1), (y (i + 1) - y i) * ∑ j ∈ range (i + 1), x j‖ := norm_sub_le _ _
    _ ≤ X + X * V := add_le_add h1 h2
    _ = X * (1 + V) := by ring

/-- a `Q`-periodic function is a combination of `Q` additive characters with coefficients `≤ 1` -/
theorem periodic_fourier (Q : ℕ) (hQ : 0 < Q) (f : ℕ → ℂ) (hper : ∀ m, f m = f (m % Q))
    (hf : ∀ m, ‖f m‖ ≤ 1) :
    ∃ c : ℕ → ℂ, (∀ l, ‖c l‖ ≤ 1) ∧
      ∀ m : ℕ, f m = ∑ l ∈ range Q, c l * ee ((l : ℝ) * m / Q) := by
  have hQC : (Q : ℂ) ≠ 0 := by exact_mod_cast hQ.ne'
  have hQR : (0 : ℝ) < Q := by exact_mod_cast hQ
  refine ⟨fun l => (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q)), fun l => ?_, fun m => ?_⟩
  · rw [norm_mul, norm_inv, Complex.norm_natCast]
    have hs : ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖ ≤ Q := by
      calc ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖
          ≤ ∑ v ∈ range Q, ‖f v * ee (-((l : ℝ) * v / Q))‖ := norm_sum_le _ _
        _ ≤ ∑ v ∈ range Q, (1 : ℝ) := Finset.sum_le_sum fun v _ => by
            rw [norm_mul, norm_ee, mul_one]; exact hf v
        _ = Q := by simp
    calc (Q : ℝ)⁻¹ * ‖∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q))‖ ≤ (Q : ℝ)⁻¹ * Q :=
          mul_le_mul_of_nonneg_left hs (inv_nonneg.2 hQR.le)
      _ = 1 := inv_mul_cancel₀ hQR.ne'
  · have key : ∀ v ∈ range Q, ∑ l ∈ range Q, ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)
        = if v = m % Q then (Q : ℂ) else 0 := by
      intro v hv
      have hv' := Finset.mem_range.1 hv
      have h1 : ∀ l ∈ range Q, ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)
          = ee ((l : ℝ) * (((m : ℤ) - (v : ℤ) : ℤ) : ℝ) / Q) := by
        intro l _
        rw [← ee_add]; congr 1; push_cast; ring
      rw [Finset.sum_congr rfl h1, sum_ee_div Q hQ ((m : ℤ) - v)]
      have hiff : ((Q : ℤ) ∣ (m : ℤ) - v) ↔ v = m % Q := by
        constructor
        · intro h
          have h2 : v % Q = m % Q := Nat.modEq_iff_dvd.2 h
          rw [Nat.mod_eq_of_lt hv'] at h2; exact h2
        · intro h
          have h2 : v ≡ m [MOD Q] := by
            show v % Q = m % Q
            rw [h, Nat.mod_mod]
          exact Nat.modEq_iff_dvd.1 h2
      simp only [hiff]
    symm
    calc ∑ l ∈ range Q, ((Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * ee (-((l : ℝ) * v / Q)))
            * ee ((l : ℝ) * m / Q)
        = (Q : ℂ)⁻¹ * ∑ l ∈ range Q, ∑ v ∈ range Q,
            f v * (ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun l _ => ?_
          rw [mul_assoc, Finset.sum_mul]
          congr 1
          refine Finset.sum_congr rfl fun v _ => ?_
          ring
      _ = (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v *
            ∑ l ∈ range Q, (ee (-((l : ℝ) * v / Q)) * ee ((l : ℝ) * m / Q)) := by
          rw [Finset.sum_comm]
          congr 1
          refine Finset.sum_congr rfl fun v _ => ?_
          rw [Finset.mul_sum]
      _ = (Q : ℂ)⁻¹ * ∑ v ∈ range Q, f v * (if v = m % Q then (Q : ℂ) else 0) := by
          congr 1
          refine Finset.sum_congr rfl fun v hv => ?_
          rw [key v hv]
      _ = (Q : ℂ)⁻¹ * (f (m % Q) * Q) := by
          rw [Finset.sum_eq_single (m % Q)]
          · simp
          · intro v _ hne; simp [hne]
          · intro h; exact absurd (Finset.mem_range.2 (Nat.mod_lt m hQ)) h
      _ = f (m % Q) := by field_simp
      _ = f m := (hper m).symm

theorem weyl_three_eq (γ : ℕ → ℝ) (M : ℕ) :
    weyl 3 γ M
      = ∑ m ∈ range M, ee (γ 0 + γ 1 * m + γ 2 * (m : ℝ) ^ 2 + γ 3 * (m : ℝ) ^ 3) := by
  unfold weyl
  refine Finset.sum_congr rfl fun m _ => ?_
  congr 1
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, pow_zero, pow_one, mul_one, zero_add]

theorem weyl_two_eq (γ : ℕ → ℝ) (c₁ : ℝ) (U : ℕ) :
    weyl 2 (fun i => if i = 1 then c₁ else γ i) U
      = ∑ m ∈ range U, ee (γ 0 + c₁ * m + γ 2 * (m : ℝ) ^ 2) := by
  unfold weyl
  refine Finset.sum_congr rfl fun m _ => ?_
  congr 1
  simp [Finset.sum_range_succ]

theorem cube_mod_periodic (z : ℤ) (Q m : ℕ) (hQ : 0 < Q) :
    ee ((z : ℝ) * (m : ℝ) ^ 3 / Q) = ee ((z : ℝ) * ((m % Q : ℕ) : ℝ) ^ 3 / Q) := by
  have hQR : (Q : ℝ) ≠ 0 := by exact_mod_cast hQ.ne'
  have hm : (m : ℝ) = Q * ((m / Q : ℕ) : ℝ) + ((m % Q : ℕ) : ℝ) := by
    exact_mod_cast (Nat.div_add_mod m Q).symm
  set q : ℕ := m / Q
  set r : ℕ := m % Q
  have key : (z : ℝ) * (m : ℝ) ^ 3 / Q = (z : ℝ) * (r : ℝ) ^ 3 / Q
      + ((z * ((Q : ℤ) ^ 2 * q ^ 3 + 3 * Q * q ^ 2 * r + 3 * q * r ^ 2) : ℤ) : ℝ) := by
    rw [hm]; push_cast; field_simp; ring
  rw [key, ee_add, ee_intCast, mul_one]

/-- D3, Steps 2 and 3 -/
theorem strip_cubic (γ : ℕ → ℝ) (M Q₃ : ℕ) (hM : 1 ≤ M) (hQ : 1 ≤ Q₃) :
    ∃ l U : ℕ, l < Q₃ ∧ U ≤ M ∧
      ‖weyl 3 γ M‖ ≤ Q₃ * (1 + 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3) *
        ‖∑ m ∈ range U, ee (γ 0 + (γ 1 + (l : ℝ) / Q₃) * m + γ 2 * (m : ℝ) ^ 2)‖ := by
  have hQ0 : 0 < Q₃ := hQ
  have hQR : (0 : ℝ) < Q₃ := by exact_mod_cast hQ0
  set z : ℤ := round ((Q₃ : ℝ) * γ 3) with hz
  set ν : ℝ := (Q₃ : ℝ) * γ 3 - z with hν
  have hνd : |ν| = distInt (Q₃ * γ 3) := rfl
  set V : ℝ := 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3 with hVdef
  let x : ℕ → ℕ → ℂ := fun l m => ee (γ 0 + (γ 1 + (l : ℝ) / Q₃) * m + γ 2 * (m : ℝ) ^ 2)
  let y : ℕ → ℂ := fun m => ee (ν * (m : ℝ) ^ 3 / Q₃)
  let F : ℕ × ℕ → ℝ := fun p => ‖∑ m ∈ range p.2, x p.1 m‖
  have hne : (range Q₃ ×ˢ range (M + 1)).Nonempty := ⟨(0, 0), by simp [hQ0]⟩
  obtain ⟨p, hp, hpmax⟩ := Finset.exists_max_image _ F hne
  obtain ⟨hp1, hp2⟩ := Finset.mem_product.1 hp
  refine ⟨p.1, p.2, Finset.mem_range.1 hp1, Nat.lt_succ_iff.1 (Finset.mem_range.1 hp2), ?_⟩
  -- the periodic factor
  obtain ⟨c, hc, hcf⟩ := periodic_fourier Q₃ hQ0 (fun m => ee ((z : ℝ) * (m : ℝ) ^ 3 / Q₃))
    (fun m => cube_mod_periodic z Q₃ m hQ0) (fun m => (norm_ee _).le)
  have hcf' : ∀ m : ℕ, ee ((z : ℝ) * (m : ℝ) ^ 3 / Q₃)
      = ∑ l ∈ range Q₃, c l * ee ((l : ℝ) * m / Q₃) := hcf
  have hγ3 : γ 3 = ((z : ℝ) + ν) / Q₃ := by
    rw [eq_div_iff hQR.ne', hν]; ring
  -- the decomposition
  have hdec : weyl 3 γ M = ∑ l ∈ range Q₃, c l * ∑ m ∈ range M, y m * x l m := by
    rw [weyl_three_eq]
    have h1 : ∀ m ∈ range M, ee (γ 0 + γ 1 * m + γ 2 * (m : ℝ) ^ 2 + γ 3 * (m : ℝ) ^ 3)
        = ∑ l ∈ range Q₃, c l * (y m * x l m) := by
      intro m _
      have e1 : ee (γ 0 + γ 1 * m + γ 2 * (m : ℝ) ^ 2 + γ 3 * (m : ℝ) ^ 3)
          = ee ((z : ℝ) * (m : ℝ) ^ 3 / Q₃)
            * (y m * ee (γ 0 + γ 1 * m + γ 2 * (m : ℝ) ^ 2)) := by
        simp only [y]
        rw [← ee_add, ← ee_add]; congr 1; rw [hγ3]; ring
      rw [e1, hcf' m, Finset.sum_mul]
      refine Finset.sum_congr rfl fun l _ => ?_
      have e2 : ee ((l : ℝ) * m / Q₃) * ee (γ 0 + γ 1 * m + γ 2 * (m : ℝ) ^ 2) = x l m := by
        simp only [x]
        rw [← ee_add]; congr 1; ring
      rw [← e2]; ring
    rw [Finset.sum_congr rfl h1, Finset.sum_comm]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [Finset.mul_sum]
  -- the variation of `y`
  have hV : ∑ u ∈ range (M - 1), ‖y (u + 1) - y u‖ ≤ V := by
    have h1 : ∀ u ∈ range (M - 1), ‖y (u + 1) - y u‖
        ≤ 2 * Real.pi * |ν| * (((u + 1 : ℕ) : ℝ) ^ 3 - (u : ℝ) ^ 3) := by
      intro u _
      show ‖ee (ν * ((u + 1 : ℕ) : ℝ) ^ 3 / Q₃) - ee (ν * (u : ℝ) ^ 3 / Q₃)‖ ≤ _
      refine (norm_ee_sub_le _ _).trans ?_
      have hd : ν * ((u + 1 : ℕ) : ℝ) ^ 3 / Q₃ - ν * (u : ℝ) ^ 3 / Q₃
          = ν / Q₃ * (((u + 1 : ℕ) : ℝ) ^ 3 - (u : ℝ) ^ 3) := by ring
      have hpos : 0 ≤ ((u + 1 : ℕ) : ℝ) ^ 3 - (u : ℝ) ^ 3 := by
        have : (u : ℝ) ≤ ((u + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.le_succ u
        nlinarith [pow_le_pow_left₀ (Nat.cast_nonneg u) this 3]
      rw [hd, abs_mul, abs_of_nonneg hpos, abs_div, abs_of_pos hQR]
      have hq : |ν| / Q₃ ≤ |ν| := div_le_self (abs_nonneg _) (by exact_mod_cast hQ)
      have h2 := mul_le_mul_of_nonneg_right hq hpos
      rw [mul_assoc (2 * Real.pi) |ν|]
      exact mul_le_mul_of_nonneg_left h2 (by positivity)
    have htel := Finset.sum_range_sub (fun u : ℕ => (u : ℝ) ^ 3) (M - 1)
    calc ∑ u ∈ range (M - 1), ‖y (u + 1) - y u‖
        ≤ ∑ u ∈ range (M - 1), 2 * Real.pi * |ν| * (((u + 1 : ℕ) : ℝ) ^ 3 - (u : ℝ) ^ 3) :=
          Finset.sum_le_sum h1
      _ = 2 * Real.pi * |ν| * ((M - 1 : ℕ) : ℝ) ^ 3 := by
          rw [← Finset.mul_sum, htel]; simp
      _ ≤ V := by
          rw [hνd, hVdef]
          have hM' : ((M - 1 : ℕ) : ℝ) ≤ M := by exact_mod_cast Nat.sub_le M 1
          gcongr
          exact mul_nonneg (by positivity) (distInt_nonneg _)
  -- Abel summation for each `l`
  have hl : ∀ l ∈ range Q₃, ‖∑ m ∈ range M, y m * x l m‖ ≤ F p * (1 + V) := by
    intro l hl
    refine abel_bound (x l) y M (F p) V (fun U hU => ?_) (fun u => (norm_ee _).le) hV
    exact hpmax (l, U) (Finset.mem_product.2 ⟨hl, Finset.mem_range.2 (Nat.lt_succ_of_le hU)⟩)
  rw [hdec]
  calc ‖∑ l ∈ range Q₃, c l * ∑ m ∈ range M, y m * x l m‖
      ≤ ∑ l ∈ range Q₃, ‖c l * ∑ m ∈ range M, y m * x l m‖ := norm_sum_le _ _
    _ ≤ ∑ l ∈ range Q₃, F p * (1 + V) := by
        refine Finset.sum_le_sum fun l hl' => ?_
        rw [norm_mul]
        calc ‖c l‖ * ‖∑ m ∈ range M, y m * x l m‖ ≤ 1 * (F p * (1 + V)) :=
              mul_le_mul (hc l) (hl l hl') (norm_nonneg _) zero_le_one
          _ = F p * (1 + V) := one_mul _
    _ = Q₃ * (1 + V) * F p := by
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring

/-- D3, Step 4 in the form used: a large partial quadratic sum controls `γ₂` -/
theorem quad_top (γ₀ γ₁ γ₂ : ℝ) (U M : ℕ) (hU : U ≤ M) (Y : ℝ)
    (hY : (M : ℝ) ≤ Y * ‖∑ m ∈ range U, ee (γ₀ + γ₁ * m + γ₂ * (m : ℝ) ^ 2)‖) (hM : 1 ≤ M) :
    ∃ Q₂ : ℕ, 1 ≤ Q₂ ∧ (Q₂ : ℝ) ≤ 2 ^ 6 * Y ^ 2 ∧
      distInt (Q₂ * γ₂) ≤ 2 ^ 16 * Y ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by
  set S := ‖∑ m ∈ range U, ee (γ₀ + γ₁ * m + γ₂ * (m : ℝ) ^ 2)‖ with hSdef
  have hM1 : (1 : ℝ) ≤ M := by exact_mod_cast hM
  have hMpos : (0 : ℝ) < M := by linarith
  have hS0 : 0 ≤ S := norm_nonneg _
  have hSU : S ≤ U := by
    calc S ≤ ∑ m ∈ range U, ‖ee (γ₀ + γ₁ * m + γ₂ * (m : ℝ) ^ 2)‖ := norm_sum_le _ _
      _ = U := by simp [norm_ee]
  have hSpos : 0 < S := by
    rcases hS0.lt_or_eq with h | h
    · exact h
    · rw [← h, mul_zero] at hY; linarith
  have hYS : 0 < Y * S := by linarith
  have hYpos : 0 < Y := pos_of_mul_pos_left hYS hS0
  have hUpos : (0 : ℝ) < U := lt_of_lt_of_le hSpos hSU
  have hU1 : 1 ≤ U := Nat.one_le_iff_ne_zero.2 (by rintro rfl; simp at hUpos)
  have hUM : (U : ℝ) ≤ M := by exact_mod_cast hU
  set δ₁ : ℝ := S / U with hδ₁def
  have hδ₁ : 0 < δ₁ := div_pos hSpos hUpos
  have hδ₁1 : δ₁ ≤ 1 := (div_le_one hUpos).2 hSU
  have hw : weyl 2 (fun i => if i = 1 then γ₁ else (fun j : ℕ => if j = 0 then γ₀ else γ₂) i) U
      = ∑ m ∈ range U, ee (γ₀ + γ₁ * m + γ₂ * (m : ℝ) ^ 2) := by
    rw [weyl_two_eq]; simp
  have hδU : δ₁ * U ≤ ‖weyl 2 (fun i => if i = 1 then γ₁ else
      (fun j : ℕ => if j = 0 then γ₀ else γ₂) i) U‖ := by
    rw [hw, hδ₁def, div_mul_cancel₀ S hUpos.ne']
  obtain ⟨Q₂, hQ1, hQle, hdist⟩ := invTop 2 (by norm_num) _ U hU1 δ₁ hδ₁ hδ₁1 hδU
  have hexp : expA 2 = 6 ∧ expE 2 = 2 ∧ expC 2 = 16 ∧ expF 2 = 6 := by
    have h := expo_table
    simp [expA, expE, expC, expF, h.2.1]
  rw [hexp.1, hexp.2.1] at hQle
  rw [hexp.2.2.1, hexp.2.2.2] at hdist
  have hγ2 : (if (2 : ℕ) = 1 then γ₁ else (fun j : ℕ => if j = 0 then γ₀ else γ₂) 2) = γ₂ := by
    simp
  rw [hγ2] at hdist
  have hinv : δ₁⁻¹ = U / S := by rw [hδ₁def, inv_div]
  have hMS : (M : ℝ) / S ≤ Y := (div_le_iff₀ hSpos).2 hY
  have hinvY : δ₁⁻¹ ≤ Y := by
    rw [hinv]
    exact le_trans (div_le_div_of_nonneg_right hUM hS0) hMS
  have hinv0 : 0 ≤ δ₁⁻¹ := inv_nonneg.2 hδ₁.le
  refine ⟨Q₂, hQ1, ?_, ?_⟩
  · calc (Q₂ : ℝ) ≤ 2 ^ 6 * δ₁⁻¹ ^ 2 := hQle
      _ ≤ 2 ^ 6 * Y ^ 2 := by gcongr
  · refine hdist.trans ?_
    have hkey : δ₁⁻¹ ^ 6 * ((U : ℝ)⁻¹) ^ 2 ≤ Y ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by
      calc δ₁⁻¹ ^ 6 * ((U : ℝ)⁻¹) ^ 2 = ((U : ℝ) / S) ^ 4 * (((M : ℝ) / S) ^ 2 * ((M : ℝ)⁻¹) ^ 2) := by
            rw [hinv]; field_simp
        _ ≤ ((M : ℝ) / S) ^ 4 * (((M : ℝ) / S) ^ 2 * ((M : ℝ)⁻¹) ^ 2) := by
            gcongr
        _ = ((M : ℝ) / S) ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by ring
        _ ≤ Y ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by
            gcongr
    calc 2 ^ 16 * δ₁⁻¹ ^ 6 * ((U : ℝ)⁻¹) ^ 2 = 2 ^ 16 * (δ₁⁻¹ ^ 6 * ((U : ℝ)⁻¹) ^ 2) := by ring
      _ ≤ 2 ^ 16 * (Y ^ 6 * ((M : ℝ)⁻¹) ^ 2) := by gcongr
      _ = 2 ^ 16 * Y ^ 6 * ((M : ℝ)⁻¹) ^ 2 := by ring

/-- the two-coefficient inverse theorem for cubic Weyl sums (D3) -/
theorem invTwo : InvTwo 257 84 707 232 := by
  intro γ M hM δ hδ hδ1 hS
  have hX1 : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
  have hMpos : (0 : ℝ) < M := by exact_mod_cast hM
  obtain ⟨Q₃, hQ₃1, hQ₃le, hd₃⟩ := invTop 3 (by norm_num) γ M hM δ hδ hδ1 hS
  have hexp : expA 3 = 31 ∧ expE 3 = 10 ∧ expC 3 = 74 ∧ expF 3 = 26 := by
    have h := expo_table
    simp [expA, expE, expC, expF, h.2.2.1]
  rw [hexp.1, hexp.2.1] at hQ₃le
  rw [hexp.2.2.1, hexp.2.2.2] at hd₃
  set X := δ⁻¹ with hXdef
  have hX0 : 0 < X := lt_of_lt_of_le one_pos hX1
  obtain ⟨l, U, hl, hU, hstrip⟩ := strip_cubic γ M Q₃ hM hQ₃1
  set S := ‖∑ m ∈ range U, ee (γ 0 + (γ 1 + (l : ℝ) / Q₃) * m + γ 2 * (m : ℝ) ^ 2)‖ with hSdef
  have hS0 : 0 ≤ S := norm_nonneg _
  have hD0 : 0 ≤ distInt (Q₃ * γ 3) := distInt_nonneg _
  have hdM : distInt (Q₃ * γ 3) * (M : ℝ) ^ 3 ≤ 2 ^ 74 * X ^ 26 := by
    calc distInt (Q₃ * γ 3) * (M : ℝ) ^ 3 ≤ 2 ^ 74 * X ^ 26 * ((M : ℝ)⁻¹) ^ 3 * (M : ℝ) ^ 3 :=
          mul_le_mul_of_nonneg_right hd₃ (by positivity)
      _ = 2 ^ 74 * X ^ 26 := by field_simp
  have hV : 1 + 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3 ≤ 2 ^ 79 * X ^ 26 := by
    have hX26 : 1 ≤ X ^ 26 := one_le_pow₀ hX1
    have hd0 : 0 ≤ distInt (Q₃ * γ 3) * (M : ℝ) ^ 3 := by positivity
    have h1 : Real.pi * (distInt (Q₃ * γ 3) * (M : ℝ) ^ 3) ≤ 4 * (2 ^ 74 * X ^ 26) :=
      mul_le_mul Real.pi_le_four hdM hd0 (by norm_num)
    have h2 : ∀ t Z : ℝ, 1 ≤ Z → 1 ≤ t → 1 + 2 * (4 * (t * Z)) ≤ (t * 32) * Z := by
      intro t Z hZ ht
      have h6 : 1 * 1 ≤ t * Z := mul_le_mul ht hZ zero_le_one (by linarith)
      linarith
    have h3 := h2 (2 ^ 74) (X ^ 26) hX26 (one_le_pow₀ (by norm_num))
    have h4 : ((2 : ℝ) ^ 74 * 32) = 2 ^ 79 := by
      have h5 : ∀ t : ℝ, t ^ 74 * (t ^ 5) = t ^ 79 := fun t => by ring
      rw [← h5 2]; norm_num
    calc 1 + 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3
        = 1 + 2 * (Real.pi * (distInt (Q₃ * γ 3) * (M : ℝ) ^ 3)) := by ring
      _ ≤ 1 + 2 * (4 * (2 ^ 74 * X ^ 26)) := by linarith
      _ ≤ (2 ^ 74 * 32) * X ^ 26 := h3
      _ = 2 ^ 79 * X ^ 26 := by rw [h4]
  have hV0 : 0 ≤ 1 + 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3 := by positivity
  have hMS : (M : ℝ) ≤ 2 ^ 110 * X ^ 37 * S := by
    have h1 : δ * M ≤ 2 ^ 31 * X ^ 10 * (2 ^ 79 * X ^ 26) * S :=
      calc δ * M ≤ ‖weyl 3 γ M‖ := hS
        _ ≤ Q₃ * (1 + 2 * Real.pi * distInt (Q₃ * γ 3) * (M : ℝ) ^ 3) * S := hstrip
        _ ≤ 2 ^ 31 * X ^ 10 * (2 ^ 79 * X ^ 26) * S :=
          mul_le_mul_of_nonneg_right (mul_le_mul hQ₃le hV hV0 (by positivity)) hS0
    have h2 : (M : ℝ) = X * (δ * M) := by rw [hXdef]; field_simp
    calc (M : ℝ) = X * (δ * M) := h2
      _ ≤ X * (2 ^ 31 * X ^ 10 * (2 ^ 79 * X ^ 26) * S) := mul_le_mul_of_nonneg_left h1 hX0.le
      _ = 2 ^ 110 * X ^ 37 * S := by
          have h : ∀ t : ℝ, X * (t ^ 31 * X ^ 10 * (t ^ 79 * X ^ 26) * S) = t ^ 110 * X ^ 37 * S :=
            fun t => by ring
          exact h 2
  obtain ⟨Q₂, hQ₂1, hQ₂le, hd₂⟩ := quad_top (γ 0) (γ 1 + (l : ℝ) / Q₃) (γ 2) U M hU
    (2 ^ 110 * X ^ 37) hMS hM
  have hQ₂le' : (Q₂ : ℝ) ≤ 2 ^ 226 * X ^ 74 := by
    calc (Q₂ : ℝ) ≤ 2 ^ 6 * (2 ^ 110 * X ^ 37) ^ 2 := hQ₂le
      _ = 2 ^ 226 * X ^ 74 := by
          have h : ∀ t : ℝ, t ^ 6 * (t ^ 110 * X ^ 37) ^ 2 = t ^ 226 * X ^ 74 := fun t => by ring
          exact h 2
  have hd₂' : distInt (Q₂ * γ 2) ≤ 2 ^ 676 * X ^ 222 * ((M : ℝ)⁻¹) ^ 2 := by
    calc distInt (Q₂ * γ 2) ≤ 2 ^ 16 * (2 ^ 110 * X ^ 37) ^ 6 * ((M : ℝ)⁻¹) ^ 2 := hd₂
      _ = 2 ^ 676 * X ^ 222 * ((M : ℝ)⁻¹) ^ 2 := by
          have h : ∀ t : ℝ, t ^ 16 * (t ^ 110 * X ^ 37) ^ 6 * ((M : ℝ)⁻¹) ^ 2
              = t ^ 676 * X ^ 222 * ((M : ℝ)⁻¹) ^ 2 := fun t => by ring
          exact h 2
  have hQ₂0 : (0 : ℝ) ≤ Q₂ := Nat.cast_nonneg _
  have hQ₃0 : (0 : ℝ) ≤ Q₃ := Nat.cast_nonneg _
  refine ⟨Q₂ * Q₃, by simpa using Nat.mul_le_mul hQ₂1 hQ₃1, ?_, ?_, ?_⟩
  · push_cast
    calc (Q₂ : ℝ) * Q₃ ≤ (2 ^ 226 * X ^ 74) * (2 ^ 31 * X ^ 10) :=
          mul_le_mul hQ₂le' hQ₃le hQ₃0 (by positivity)
      _ = 2 ^ 257 * X ^ 84 := by
          have h : ∀ t : ℝ, (t ^ 226 * X ^ 74) * (t ^ 31 * X ^ 10) = t ^ 257 * X ^ 84 :=
            fun t => by ring
          exact h 2
  · have he : (((Q₂ * Q₃ : ℕ) : ℝ)) * γ 3 = (Q₂ : ℝ) * ((Q₃ : ℝ) * γ 3) := by push_cast; ring
    rw [he]
    have hMi : 0 ≤ ((M : ℝ)⁻¹) ^ 3 := by positivity
    calc distInt ((Q₂ : ℝ) * ((Q₃ : ℝ) * γ 3)) ≤ Q₂ * distInt (Q₃ * γ 3) := distInt_nat_mul_le _ _
      _ ≤ (2 ^ 226 * X ^ 74) * (2 ^ 74 * X ^ 26 * ((M : ℝ)⁻¹) ^ 3) :=
          mul_le_mul hQ₂le' hd₃ hD0 (by positivity)
      _ = 2 ^ 300 * X ^ 100 * ((M : ℝ)⁻¹) ^ 3 := by
          have h : ∀ t : ℝ, (t ^ 226 * X ^ 74) * (t ^ 74 * X ^ 26 * ((M : ℝ)⁻¹) ^ 3)
              = t ^ 300 * X ^ 100 * ((M : ℝ)⁻¹) ^ 3 := fun t => by ring
          exact h 2
      _ ≤ 2 ^ 707 * X ^ 232 * ((M : ℝ)⁻¹) ^ 3 := by
          have h1 : (2 : ℝ) ^ 300 ≤ 2 ^ 707 := pow_le_pow_right₀ (by norm_num) (by norm_num)
          have h2 : X ^ 100 ≤ X ^ 232 := pow_le_pow_right₀ hX1 (by norm_num)
          exact mul_le_mul_of_nonneg_right (mul_le_mul h1 h2 (by positivity) (by positivity)) hMi
  · have he : (((Q₂ * Q₃ : ℕ) : ℝ)) * γ 2 = (Q₃ : ℝ) * ((Q₂ : ℝ) * γ 2) := by push_cast; ring
    rw [he]
    calc distInt ((Q₃ : ℝ) * ((Q₂ : ℝ) * γ 2)) ≤ Q₃ * distInt (Q₂ * γ 2) := distInt_nat_mul_le _ _
      _ ≤ (2 ^ 31 * X ^ 10) * (2 ^ 676 * X ^ 222 * ((M : ℝ)⁻¹) ^ 2) :=
          mul_le_mul hQ₃le hd₂' (distInt_nonneg _) (by positivity)
      _ = 2 ^ 707 * X ^ 232 * ((M : ℝ)⁻¹) ^ 2 := by
          have h : ∀ t : ℝ, (t ^ 31 * X ^ 10) * (t ^ 676 * X ^ 222 * ((M : ℝ)⁻¹) ^ 2)
              = t ^ 707 * X ^ 232 * ((M : ℝ)⁻¹) ^ 2 := fun t => by ring
          exact h 2

end Conj10
