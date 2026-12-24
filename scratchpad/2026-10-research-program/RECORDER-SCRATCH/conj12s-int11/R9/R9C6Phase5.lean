import R9C6Phase1

/-!
# Round 9, leg L11, part 5: the two tails of TL §3 "Summation" (`R9C6Phase5`)

`Σ_{k ≥ 33} k⁻³ ≤ 1/(2·32²)` and `Σ_{j > R₀} (j − c)⁻⁴ ≤ 1/(3(R₀ − c)³)` by telescoping, and
`H(t) ≤ 1/(π² a t²)`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

/-- `1/k³ ≤ 1/(2(k−1)²) − 1/(2k²)` for `k ≥ 2` -/
theorem l11_cube_tele {k : ℝ} (hk : 2 ≤ k) : 1 / k ^ 3 ≤ 1 / (2 * (k - 1) ^ 2) - 1 / (2 * k ^ 2) := by
  have h1 : (k - 1) ≠ 0 := by intro h; linarith
  have h0 : k ≠ 0 := by intro h; linarith
  have e : 1 / (2 * (k - 1) ^ 2) - 1 / (2 * k ^ 2) - 1 / k ^ 3 = (3 * k - 2) / (2 * k ^ 3 * (k - 1) ^ 2) := by
    field_simp; ring
  have hk0 : 0 < k := by linarith
  have : 0 ≤ (3 * k - 2) / (2 * k ^ 3 * (k - 1) ^ 2) := div_nonneg (by linarith) (by positivity)
  linarith

/-- the partial sums of `k⁻³` over `33 ≤ k < N` -/
theorem l11_tail3_partial (N : ℕ) :
    ∑ k ∈ range N, (if 33 ≤ k then 1 / (k : ℝ) ^ 3 else 0) ≤
      if N ≤ 33 then 0 else 1 / 2048 - 1 / (2 * ((N : ℝ) - 1) ^ 2) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ]
    by_cases hN : N + 1 ≤ 33
    · rw [if_pos (by omega : N ≤ 33)] at ih
      rw [if_pos hN, if_neg (by omega : ¬ 33 ≤ N)]
      linarith
    · rw [if_neg hN, if_pos (by omega : 33 ≤ N)]
      have ih' : ∑ k ∈ range N, (if 33 ≤ k then 1 / (k : ℝ) ^ 3 else 0) ≤
          1 / 2048 - 1 / (2 * ((N : ℝ) - 1) ^ 2) := by
        by_cases h33 : N ≤ 33
        · have hN33 : N = 33 := by omega
          rw [if_pos h33] at ih
          rw [hN33]
          have : (1 : ℝ) / 2048 - 1 / (2 * (((33 : ℕ) : ℝ) - 1) ^ 2) = 0 := by norm_num
          rw [hN33] at ih
          linarith
        · rwa [if_neg h33] at ih
      have hk : (2 : ℝ) ≤ N := by exact_mod_cast (by omega : 2 ≤ N)
      have := l11_cube_tele hk
      push_cast
      have e : ((N : ℝ) + 1 - 1) = N := by ring
      rw [e]
      linarith

/-- `Σ_{k ≥ 33} f k ≤ c/2048` when `0 ≤ f k ≤ c/k³` -/
theorem l11_tail3 {f : ℕ → ℝ} {c : ℝ} (hc : 0 ≤ c) (hf0 : ∀ k, 0 ≤ f k)
    (hf : ∀ k, 33 ≤ k → f k ≤ c / (k : ℝ) ^ 3) :
    ∑' k : ℕ, (if 33 ≤ k then f k else 0) ≤ c / 2048 := by
  apply Real.tsum_le_of_sum_range_le
  · intro k; split_ifs; exact hf0 k; exact le_rfl
  · intro N
    calc ∑ k ∈ range N, (if 33 ≤ k then f k else 0)
        ≤ ∑ k ∈ range N, c * (if 33 ≤ k then 1 / (k : ℝ) ^ 3 else 0) := by
          apply sum_le_sum; intro k _
          split_ifs with h
          · rw [mul_one_div]; exact hf k h
          · simp
      _ = c * ∑ k ∈ range N, (if 33 ≤ k then 1 / (k : ℝ) ^ 3 else 0) := by rw [mul_sum]
      _ ≤ c * (1 / 2048) := by
          apply mul_le_mul_of_nonneg_left _ hc
          refine (l11_tail3_partial N).trans ?_
          split_ifs
          · norm_num
          · have : 0 ≤ 1 / (2 * ((N : ℝ) - 1) ^ 2) := by positivity
            linarith
      _ = c / 2048 := by ring

/-- `1/y⁴ ≤ 1/(3(y−1)³) − 1/(3y³)` for `y > 1` -/
theorem l11_four_tele {y : ℝ} (hy : 1 < y) : 1 / y ^ 4 ≤ 1 / (3 * (y - 1) ^ 3) - 1 / (3 * y ^ 3) := by
  have h1 : (y - 1) ≠ 0 := by intro h; linarith
  have h0 : y ≠ 0 := by intro h; linarith
  have e : 1 / (3 * (y - 1) ^ 3) - 1 / (3 * y ^ 3) - 1 / y ^ 4 =
      (6 * y ^ 2 - 8 * y + 3) / (3 * y ^ 4 * (y - 1) ^ 3) := by
    field_simp; ring
  have hq : 0 ≤ 6 * y ^ 2 - 8 * y + 3 := by nlinarith [sq_nonneg (y - 2 / 3)]
  have hd : 0 < 3 * y ^ 4 * (y - 1) ^ 3 := by
    have : 0 < y - 1 := by linarith
    have : 0 < y := by linarith
    positivity
  have : 0 ≤ (6 * y ^ 2 - 8 * y + 3) / (3 * y ^ 4 * (y - 1) ^ 3) := div_nonneg hq hd.le
  linarith

/-- the partial sums of `(j − c)⁻⁴` over `R₀ < j < N` -/
theorem l11_tail4_partial {c : ℝ} {R₀ : ℕ} (hc : c + 1 ≤ R₀) (N : ℕ) :
    ∑ j ∈ range N, (if R₀ < j then 1 / ((j : ℝ) - c) ^ 4 else 0) ≤
      if N ≤ R₀ + 1 then 0 else 1 / (3 * ((R₀ : ℝ) - c) ^ 3) - 1 / (3 * ((N : ℝ) - 1 - c) ^ 3) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ]
    by_cases hN : N + 1 ≤ R₀ + 1
    · rw [if_pos (by omega : N ≤ R₀ + 1)] at ih
      rw [if_pos hN, if_neg (by omega : ¬ R₀ < N)]
      linarith
    · rw [if_neg hN, if_pos (by omega : R₀ < N)]
      have ih' : ∑ j ∈ range N, (if R₀ < j then 1 / ((j : ℝ) - c) ^ 4 else 0) ≤
          1 / (3 * ((R₀ : ℝ) - c) ^ 3) - 1 / (3 * ((N : ℝ) - 1 - c) ^ 3) := by
        by_cases hR : N ≤ R₀ + 1
        · have hNR : N = R₀ + 1 := by omega
          rw [if_pos hR] at ih
          have e : ((N : ℝ) - 1 - c) = (R₀ : ℝ) - c := by rw [hNR]; push_cast; ring
          rw [e]; linarith
        · rwa [if_neg hR] at ih
      have hy : 1 < (N : ℝ) - c := by
        have : ((R₀ + 1 : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : R₀ + 1 ≤ N)
        push_cast at this; linarith
      have h4 := l11_four_tele hy
      have e2 : (N : ℝ) - c - 1 = (N : ℝ) - 1 - c := by ring
      rw [e2] at h4
      push_cast
      have e : ((N : ℝ) + 1 - 1 - c) = (N : ℝ) - c := by ring
      rw [e]
      linarith

/-- `H(t) ≤ 1/(π² a t²)` for `t ≠ 0` -/
theorem l11_Hs_le {a t : ℝ} (ha : 0 < a) (ht : t ≠ 0) : Hs a t ≤ 1 / (π ^ 2 * a * t ^ 2) := by
  unfold Hs sincR
  have hat : a * t ≠ 0 := mul_ne_zero ha.ne' ht
  rw [if_neg hat, div_pow]
  have hs : Real.sin (π * (a * t)) ^ 2 ≤ 1 := by
    have := Real.sin_sq_le_one (π * (a * t)); exact this
  have hp : 0 < (π * (a * t)) ^ 2 := by positivity
  calc a * (Real.sin (π * (a * t)) ^ 2 / (π * (a * t)) ^ 2) ≤ a * (1 / (π * (a * t)) ^ 2) := by
        gcongr
    _ = 1 / (π ^ 2 * a * t ^ 2) := by field_simp

end F12S.R9
