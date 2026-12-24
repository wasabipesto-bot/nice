import R12C1Cert
import R12C4Even

/-!
# Round 12, leg L10: C4b `grid_cert` (ND §3: (3) split into the grid and the rest) (`R12C4bGrid`)

C1 `seg_cert` with `T = T39 m` at the centre `k₀ = lo + T − 1` (the tested interval has `E − 6 ≥ 2T − 1`
positions, `len`), then the frequencies `1 ≤ h ≤ 2m − 1` are split by `M | h`, `M = m/K`: on the grid
`h = j·M`, `1 ≤ j ≤ 2K − 1` (`c4b_grid`), the weight is at most one; off the grid C4 `even_small` gives
`|U(h)| < .0013`, and the off-grid mass is at most the whole mass `2b/T`. Helpers carry the prefix `c4b_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- the multiples of `M` in `1 … 2m − 1`, `m = K·M`, are `j·M`, `1 ≤ j ≤ 2K − 1` -/
lemma c4b_grid {m K M : ℕ} (hM : 0 < M) (hm : m = K * M) :
    (Finset.Icc 1 (2 * m - 1)).filter (fun h => M ∣ h) = (Finset.Icc 1 (2 * K - 1)).image (fun j => j * M) := by
  ext h
  simp only [mem_filter, mem_Icc, mem_image]
  constructor
  · rintro ⟨⟨h1, h2⟩, ⟨c, rfl⟩⟩
    refine ⟨c, ⟨?_, ?_⟩, mul_comm c M⟩
    · rcases Nat.eq_zero_or_pos c with hc | hc
      · subst hc; simp at h1
      · exact hc
    · by_contra hc
      push Not at hc
      have h3 : M * (2 * K) ≤ M * c := Nat.mul_le_mul_left M (by omega)
      have e : M * (2 * K) = 2 * (K * M) := by ring
      rw [e] at h3
      rw [hm] at h2
      have : 1 ≤ K * M := by
        rcases Nat.eq_zero_or_pos K with hK | hK
        · subst hK; simp at h2; omega
        · exact Nat.mul_pos hK hM
      omega
  · rintro ⟨j, ⟨hj1, hj2⟩, rfl⟩
    refine ⟨⟨Nat.mul_pos hj1 hM, ?_⟩, Dvd.intro_left j rfl⟩
    have h3 : j * M ≤ (2 * K - 1) * M := Nat.mul_le_mul_right M hj2
    have e : (2 * K - 1) * M = 2 * (K * M) - M := by
      rw [Nat.sub_mul, one_mul]; ring_nf
    rw [e] at h3
    rw [hm]
    omega

/-- C4b `grid_cert` (ND §3: (3) split into the grid and the rest): for some centre `k₀`,
`1/2 ≤ Σ_{1 ≤ j < 2K} 2f(h_j/b)·|U(h_j)| + .0013·(2b/T) + 8/b³`, `h_j = j·m/K` (from C1 and C4) -/
theorem grid_cert {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tested i m d X Z x ε A c₁ η c₀ lo hi) :
    ∃ k₀ : ℤ, (1 / 2 : ℝ) ≤ ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
        2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T39 m) k₀ ((j * (m / Kgrid d) : ℕ) : ℤ)‖
      + 13 / 10000 * (2 * ((m : ℝ) + 1) / (T39 m : ℝ)) + 8 / ((m : ℝ) + 1) ^ 3 := by
  have hm := hT.hm
  have h2i : 2 ^ 58 ≤ 2 ^ i := Nat.pow_le_pow_right (by norm_num) hT.i58
  have hmbig : 2594073385365405696 ≤ m := by rw [hm]; norm_num at h2i; omega
  have hE := c4_E m
  have hTE : 2 * T39 m + 5 ≤ E39 m := by show 2 * ((E39 m - 5) / 2) + 5 ≤ E39 m; omega
  have hT1 : 1 ≤ T39 m := by show 1 ≤ (E39 m - 5) / 2; omega
  have hlen := hT.len
  refine ⟨lo + T39 m - 1, ?_⟩
  obtain ⟨w, hw, hw1, hw2⟩ := seg_cert (by omega) hT.x1 hT.xm hT.eps hT.seg hT1 hTE
    (k₀ := lo + T39 m - 1) (by omega) (by omega)
  have hd : d = 1 ∨ d = 8 ∨ d = 9 := by
    rcases hT.row with ⟨hd' | hd', _⟩ | ⟨hd', _⟩ <;> simp [hd']
  have hKm : Kgrid d ∣ m := by
    rw [hm]
    rcases hd with rfl | rfl | rfl
    · exact Dvd.intro (2 ^ i) rfl
    · obtain ⟨j, hj⟩ : ∃ j, i = j + 3 := ⟨i - 3, by have := hT.i58; omega⟩
      exact ⟨2 ^ j, by rw [hj, pow_add]; show 9 * (2 ^ j * 2 ^ 3) = 72 * 2 ^ j; ring⟩
    · exact Dvd.intro (2 ^ i) rfl
  have hK0 : 0 < Kgrid d := by unfold Kgrid; split_ifs <;> norm_num
  have hM0 : 0 < m / Kgrid d := Nat.div_pos (Nat.le_of_dvd (by omega) hKm) hK0
  have hMK : m = Kgrid d * (m / Kgrid d) := (Nat.mul_div_cancel' hKm).symm
  -- the terms
  have hF0 : ∀ h : ℕ, 0 ≤ 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) := fun h => by
    have := x2_Fmin_nonneg ((h : ℝ) / ((m : ℝ) + 1)); linarith
  -- the grid part
  have hgrid : ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => (m / Kgrid d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ * w h ≤
      ∑ j ∈ Finset.Icc 1 (2 * Kgrid d - 1),
        2 * Fmin (((j * (m / Kgrid d) : ℕ) : ℝ) / ((m : ℝ) + 1)) *
          ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) ((j * (m / Kgrid d) : ℕ) : ℤ)‖ := by
    calc ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => (m / Kgrid d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ * w h
        ≤ ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => (m / Kgrid d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ := by
          refine sum_le_sum (fun h _ => ?_)
          have h1 : 0 ≤ 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ := mul_nonneg (hF0 h) (norm_nonneg _)
          have h2 := (hw h).2
          nlinarith
      _ = _ := by
          rw [c4b_grid hM0 hMK, sum_image (fun a _ b _ hab => Nat.eq_of_mul_eq_mul_right hM0 hab)]
  -- the rest
  have hrest : ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kgrid d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ * w h ≤
      13 / 10000 * (2 * ((m : ℝ) + 1) / (T39 m : ℝ)) := by
    calc ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kgrid d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ * w h
        ≤ ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kgrid d) ∣ h), 13 / 10000 * (2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h) := by
          refine sum_le_sum (fun h hh => ?_)
          rw [mem_filter, mem_Icc] at hh
          have hU' : ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ < 13 / 10000 := even_small hT (lo + T39 m - 1) hh.1.1 hh.1.2 hh.2
          have h1 := hF0 h
          have h2 := (hw h).1
          have h3 : 0 ≤ ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ := norm_nonneg _
          have h4 : 0 ≤ 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h := mul_nonneg h1 h2
          nlinarith
      _ = 13 / 10000 * ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => ¬ (m / Kgrid d) ∣ h), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h := by
          rw [mul_sum]
      _ ≤ 13 / 10000 * ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h := by
          apply mul_le_mul_of_nonneg_left _ (by norm_num)
          exact sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
            (fun h _ _ => mul_nonneg (hF0 h) (hw h).1)
      _ ≤ 13 / 10000 * (2 * ((m : ℝ) + 1) / (T39 m : ℝ)) := by
          apply mul_le_mul_of_nonneg_left hw1 (by norm_num)
  have hsplit := Finset.sum_filter_add_sum_filter_not (Finset.Icc 1 (2 * m - 1)) (fun h => (m / Kgrid d) ∣ h)
    (fun h => 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ * w h)
  have hw2' : (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m (Fq m X c₁ η c₀) (T39 m) (lo + T39 m - 1) h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 :=
    hw2
  beta_reduce at hsplit
  linarith

end F12S.R12
