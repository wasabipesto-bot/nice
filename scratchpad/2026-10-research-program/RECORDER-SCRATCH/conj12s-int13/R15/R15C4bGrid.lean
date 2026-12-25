import R12C4bGrid
import R12C1Cert
import R15C4Even
import R15Defs

/-!
# Round 15, leg C4b (`R15C4bGrid`): TD (3) split into the grid and the rest

Leg C4b of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). Model module: `R12C4bGrid` (round 12's `seg_cert` is stated for every `m`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- C4b `grid_cert41` (TD (3) split into the grid and the rest): for some centre `k₀`,
`1/2 ≤ Σ_{1 ≤ j < 2K} 2f(h_j/b)·|U(h_j)| + .0012·(2b/T) + 8/b³`, `h_j = j·m/K` (from round 12's `seg_cert` and
C4). Round 12's `grid_cert` with `.0012` -/
theorem grid_cert41 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested41 i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
        2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T41 m) k₀ ((j * (m / Kg14 d) : ℕ) : ℤ)‖
      + 12 / 10000 * (2 * ((m : ℝ) + 1) / (T41 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3 := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 864691128455135232 ≤ m := by rw [hm]; norm_num at h2i; omega
  have hE := c4_E41 m
  have hTE : 2 * T41 m + 5 ≤ E41 m := by show 2 * ((E41 m - 5) / 2) + 5 ≤ E41 m; omega
  have hT1 : 1 ≤ T41 m := by show 1 ≤ (E41 m - 5) / 2; omega
  have hlen := hT.len
  refine ⟨lo + T41 m - 1, ?_⟩
  obtain ⟨w, hw, hw1, hw2⟩ := seg_cert (by omega) hT.x1 hT.xm hT.eps hT.seg hT1 hTE
    (k₀ := lo + T41 m - 1) (by omega) (by omega)
  have hd : d = 1 ∨ d = 8 ∨ d = 3 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hKm : Kg14 d ∣ m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · exact Dvd.intro (2 ^ i) rfl
    · obtain ⟨j, hj⟩ : ∃ j, i = j + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      exact ⟨2 ^ j, by rw [hj, pow_add]; show 3 * (2 ^ j * 2 ^ 3) = 24 * 2 ^ j; ring⟩
    · exact Dvd.intro (2 ^ i) rfl
  have hK0 : 0 < Kg14 d := by unfold Kg14; split_ifs <;> norm_num
  have hM0 : 0 < m / Kg14 d := Nat.div_pos (Nat.le_of_dvd (by omega) hKm) hK0
  have hMK : m = Kg14 d * (m / Kg14 d) := (Nat.mul_div_cancel' hKm).symm
  -- the terms
  have hF0 : ∀ h : ℕ, 0 ≤ 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) := fun h => by
    have := x2_Fmin_nonneg ((h : ℝ) / ((m : ℝ) + 1)); linarith
  -- the grid part
  have hgrid : ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => (m / Kg14 d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ * w h ≤
      ∑ j ∈ Finset.Icc 1 (2 * Kg14 d - 1),
        2 * Fmin (((j * (m / Kg14 d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) ((j * (m / Kg14 d) : ℕ) : ℤ)‖ := by
    calc ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => (m / Kg14 d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ * w h
        ≤ ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => (m / Kg14 d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ := by
          refine sum_le_sum (fun h _ => ?_)
          have h1 : 0 ≤ 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ := mul_nonneg (hF0 h) (norm_nonneg _)
          have h2 := (hw h).2
          nlinarith
      _ = _ := by
          rw [c4b_grid hM0 hMK, sum_image (fun a _ b _ hab => Nat.eq_of_mul_eq_mul_right hM0 hab)]
  -- the rest
  have hrest : ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kg14 d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ * w h ≤
      12 / 10000 * (2 * ((m : ℝ) + 1) / (T41 m : ℝ)) := by
    calc ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kg14 d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ * w h
        ≤ ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kg14 d) ∣ h), 12 / 10000 * (2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h) := by
          refine sum_le_sum (fun h hh => ?_)
          rw [mem_filter, mem_Icc] at hh
          have hU' : ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ < 12 / 10000 := even_small41 hT (lo + T41 m - 1) hh.1.1 hh.1.2 hh.2
          have h1 := hF0 h
          have h2 := (hw h).1
          have h3 : 0 ≤ ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ := norm_nonneg _
          have h4 : 0 ≤ 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h := mul_nonneg h1 h2
          nlinarith
      _ = 12 / 10000 * ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kg14 d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h := by
          rw [mul_sum]
      _ ≤ 12 / 10000 * ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h := by
          apply mul_le_mul_of_nonneg_left _ (by norm_num)
          exact sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
            (fun h _ _ => mul_nonneg (hF0 h) (hw h).1)
      _ ≤ 12 / 10000 * (2 * ((m : ℝ) + 1) / (T41 m : ℝ)) := by
          apply mul_le_mul_of_nonneg_left hw1 (by norm_num)
  have hsplit := Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 (2 * m - 1)) (fun h => (m / Kg14 d) ∣ h)
    (fun h => 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ * w h)
  have hw2' : (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T41 m) (lo + T41 m - 1) h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 :=
    hw2
  beta_reduce at hsplit
  linarith

end F12S.R15
