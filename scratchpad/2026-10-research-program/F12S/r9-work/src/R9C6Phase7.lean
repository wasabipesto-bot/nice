import R9C6Phase5

/-!
# Round 9, leg L11, part 7: helpers for the alias sum of one line mode (`R9C6Phase7`)

`0 ≤ qR ≤ 1`; `H(u) ≤ 1/(π² a y²)` for `|u| ≥ y > 0`; the two-sided tail `Σ_{|j| > R₀} (|j| − c)⁻⁴ ≤ 2/(3(R₀ − c)³)`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

theorem l11_qR_bounds (L N r p d : ℕ) : 0 ≤ LayerI.C62.qR L N r p d ∧ LayerI.C62.qR L N r p d ≤ 1 := by
  unfold LayerI.C62.qR
  split_ifs with h
  · exact ⟨by norm_num, le_rfl⟩
  · simp only [not_or, not_not] at h
    obtain ⟨_, _, hlt⟩ := h
    have hden : (0 : ℝ) < (LayerI.C62.M : ℝ) - r * (((2 - d % 2) * p : ℕ) : ℝ) ^ 2 * (N : ℝ) ^ 3 := by
      have : ((r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 : ℕ) : ℝ) < (LayerI.C62.M : ℝ) := by
        exact_mod_cast hlt
      push_cast at this ⊢; nlinarith
    refine ⟨le_min (by norm_num) ?_, min_le_left _ _⟩
    apply div_nonneg _ hden.le
    have : 0 ≤ (LayerI.C62.M : ℝ) / (2 * LayerI.C62.T0) := by
      unfold LayerI.C62.T0 LayerI.C62.M; norm_num
    positivity

theorem l11_Hs_le_of {a u y : ℝ} (ha : 0 < a) (hy : 0 < y) (hu : y ≤ |u|) :
    Hs a u ≤ 1 / (π ^ 2 * a * y ^ 2) := by
  have hu0 : u ≠ 0 := by intro h; rw [h, abs_zero] at hu; linarith
  refine (l11_Hs_le ha hu0).trans ?_
  apply one_div_le_one_div_of_le (by positivity)
  have : y ^ 2 ≤ u ^ 2 := by rw [← sq_abs u]; exact pow_le_pow_left₀ hy.le hu 2
  have hp : 0 < π ^ 2 * a := by positivity
  nlinarith

/-- the one-sided tail over `ℕ` -/
theorem l11_tail4_nat {c : ℝ} {R₀ : ℕ} (hc : c + 1 ≤ R₀) :
    ∑' j : ℕ, (if R₀ < j then 1 / ((j : ℝ) - c) ^ 4 else 0) ≤ 1 / (3 * ((R₀ : ℝ) - c) ^ 3) := by
  apply Real.tsum_le_of_sum_range_le
  · intro j; split_ifs with h
    · have : (R₀ : ℝ) < j := by exact_mod_cast h
      have : 0 < (j : ℝ) - c := by linarith
      positivity
    · exact le_rfl
  · intro N
    refine (l11_tail4_partial hc N).trans ?_
    split_ifs with h
    · have : 0 < (R₀ : ℝ) - c := by linarith
      positivity
    · have hN : (R₀ : ℝ) + 2 ≤ N := by exact_mod_cast (by omega : R₀ + 2 ≤ N)
      have : 0 < (N : ℝ) - 1 - c := by linarith
      have : 0 ≤ 1 / (3 * ((N : ℝ) - 1 - c) ^ 3) := by positivity
      linarith

theorem l11_tail4_summable {c : ℝ} {R₀ : ℕ} (hc : c + 1 ≤ R₀) :
    Summable (fun j : ℕ => if R₀ < j then 1 / ((j : ℝ) - c) ^ 4 else 0) := by
  apply summable_of_sum_range_le (c := 1 / (3 * ((R₀ : ℝ) - c) ^ 3))
  · intro j; split_ifs with h
    · have : (R₀ : ℝ) < j := by exact_mod_cast h
      have : 0 < (j : ℝ) - c := by linarith
      positivity
    · exact le_rfl
  · intro N
    refine (l11_tail4_partial hc N).trans ?_
    split_ifs with h
    · have : 0 < (R₀ : ℝ) - c := by linarith
      positivity
    · have hN : (R₀ : ℝ) + 2 ≤ N := by exact_mod_cast (by omega : R₀ + 2 ≤ N)
      have : 0 < (N : ℝ) - 1 - c := by linarith
      have : 0 ≤ 1 / (3 * ((N : ℝ) - 1 - c) ^ 3) := by positivity
      linarith

/-- the two-sided tail over `ℤ` -/
theorem l11_tail4_int {c : ℝ} {R₀ : ℕ} (hc : c + 1 ≤ R₀) :
    Summable (fun j : ℤ => if (R₀ : ℤ) < |j| then 1 / ((|j| : ℝ) - c) ^ 4 else 0) ∧
    ∑' j : ℤ, (if (R₀ : ℤ) < |j| then 1 / ((|j| : ℝ) - c) ^ 4 else 0) ≤ 2 / (3 * ((R₀ : ℝ) - c) ^ 3) := by
  set Φ : ℤ → ℝ := fun j => if (R₀ : ℤ) < |j| then 1 / ((|j| : ℝ) - c) ^ 4 else 0 with hΦ
  set φ : ℕ → ℝ := fun j => if R₀ < j then 1 / ((j : ℝ) - c) ^ 4 else 0 with hφ
  have e1 : (fun n : ℕ => Φ n) = φ := by
    funext n; simp only [hΦ, hφ, Int.cast_natCast, Nat.abs_cast, Nat.cast_lt]
  have e2 : (fun n : ℕ => Φ (-(n + 1 : ℤ))) = fun n : ℕ => φ (n + 1) := by
    funext n
    have ha : |(-((n : ℤ) + 1))| = ((n + 1 : ℕ) : ℤ) := by
      rw [abs_neg]; push_cast; exact abs_of_nonneg (by positivity)
    have ha' : |(((-((n : ℤ) + 1)) : ℤ) : ℝ)| = (n : ℝ) + 1 := by
      push_cast; rw [abs_neg]; exact abs_of_nonneg (by positivity)
    simp only [hΦ, hφ, ha, ha', Nat.cast_lt]
    push_cast; ring_nf
  have hs1 : Summable φ := l11_tail4_summable hc
  have hs2 : Summable (fun n : ℕ => φ (n + 1)) := (summable_nat_add_iff 1).mpr hs1
  have h1 : Summable (fun n : ℕ => Φ n) := by rw [e1]; exact hs1
  have h2 : Summable (fun n : ℕ => Φ (-(n + 1 : ℤ))) := by rw [e2]; exact hs2
  have hsum : Summable Φ := Summable.of_nat_of_neg_add_one h1 h2
  refine ⟨hsum, ?_⟩
  rw [tsum_of_nat_of_neg_add_one h1 h2, e1, e2]
  have b1 : ∑' n : ℕ, φ n ≤ 1 / (3 * ((R₀ : ℝ) - c) ^ 3) := l11_tail4_nat hc
  have b2 : ∑' n : ℕ, φ (n + 1) ≤ 1 / (3 * ((R₀ : ℝ) - c) ^ 3) := by
    have := hs1.tsum_eq_zero_add
    have h0 : φ 0 = 0 := by simp [hφ]
    rw [h0, zero_add] at this
    rw [← this]; exact b1
  have e3 : 2 / (3 * ((R₀ : ℝ) - c) ^ 3) = 1 / (3 * ((R₀ : ℝ) - c) ^ 3) + 1 / (3 * ((R₀ : ℝ) - c) ^ 3) := by ring
  linarith

end F12S.R9
