import F5C.Design
import F5C.Interior

/-!
# Proposition IC for `b ≥ 20` with the marginals of pull request 18 (line F5C)

The bridge from `conj5f`'s coset count (`Conj5.uk_eq`: `u⁽ᵏ′⁾_c = #W_c/(csz · (p − 1))`, `W_c ⊆ {𝔤ξ′ : p ∤ ξ′}`)
to the floor law of Lumen's `Interior.lean` (`bin p r c = {i < pr : p ∤ i, ⌊(p + 1)i/(pr)⌋ = c}`, `r = csz`,
`ξ = 𝔤 · i`), then `IC b` for every `b ≥ 20` from `Lumen.Interior.modified`.
-/

namespace F5C

open Finset Conj5

/-- `W_c` is `𝔤 · bin(p, csz, c)` -/
theorem WW_eq_image {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    WW b k' c = (Lumen.Interior.bin (b - 1) (csz b k') c).image (fun i => gg b k' * i) := by
  have hg := gg_pos (b := b) hk
  have hD : dd b ^ 2 = gg b k' * ((b - 1) * csz b k') := by rw [← csz_mul (k' := k') (by omega)]; ring
  have hb1 : b - 1 + 1 = b := by omega
  ext ξ
  simp only [WW, Lumen.Interior.bin, mem_filter, mem_range, mem_image, hb1]
  constructor
  · rintro ⟨hξ, ⟨i, rfl⟩, hnp, hc⟩
    refine ⟨i, ⟨?_, fun h => hnp (Nat.mul_dvd_mul_left _ h), ?_⟩, rfl⟩
    · rw [hD] at hξ; exact Nat.lt_of_mul_lt_mul_left hξ
    · rw [hD, show b * (gg b k' * i) = gg b k' * (b * i) by ring, Nat.mul_div_mul_left _ _ hg] at hc
      exact hc
  · rintro ⟨i, ⟨hi, hnp, hc⟩, rfl⟩
    refine ⟨?_, ⟨i, rfl⟩, fun h => hnp ((Nat.mul_dvd_mul_iff_left hg).1 h), ?_⟩
    · rw [hD]; exact Nat.mul_lt_mul_of_pos_left hi hg
    · rw [hD, show b * (gg b k' * i) = gg b k' * (b * i) by ring, Nat.mul_div_mul_left _ _ hg]
      exact hc

theorem card_WW_bin {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    (WW b k' c).card = (Lumen.Interior.bin (b - 1) (csz b k') c).card := by
  rw [WW_eq_image hb hk]
  exact card_image_of_injective _ (mul_right_injective₀ (gg_pos (b := b) hk).ne')

theorem cast_pred_sub_one {b : ℕ} (hb : 1 ≤ b) : ((b - 1 : ℕ) : ℚ) - 1 = (b : ℚ) - 2 := by
  rw [Nat.cast_sub hb]; push_cast; ring

theorem cast_pred_add_one {b : ℕ} (hb : 1 ≤ b) : ((b - 1 : ℕ) : ℚ) + 1 = (b : ℚ) := by
  rw [Nat.cast_sub hb]; push_cast; ring

/-- Lemma 2.5 in Lumen's form: `u⁽ᵏ′⁾ = band(p, csz)` -/
theorem uk_band {b k' c : ℕ} (hb : 7 ≤ b) (hk : k' = 1 ∨ k' = 2) :
    uk b k' c = Lumen.Interior.band (b - 1) (csz b k') c := by
  rw [uk_eq hb hk, card_WW_bin hb hk]
  unfold Lumen.Interior.band
  rw [cast_pred_sub_one (by omega), mul_comm]

theorem uu_cube {b c : ℕ} (hb : 7 ≤ b) :
    uu b c = Lumen.Interior.cube (b - 1) (csz b 1) (csz b 2) c := by
  unfold uu Lumen.Interior.cube
  rw [uk_band hb (Or.inl rfl), uk_band hb (Or.inr rfl)]

theorem QQ_target {b : ℕ} (hb : 7 ≤ b) :
    QQ b = Lumen.Interior.target (b - 1) (csz b 1) (csz b 2) := by
  unfold QQ Lumen.Interior.target
  rw [cast_pred_add_one (by omega), uu_cube hb]

/-- `s = z − t₁ ∈ [237/2000, 1/8]` for `b ≥ 20` -/
theorem s_bounds {b : ℕ} (hb : 20 ≤ b) : 237 / 2000 ≤ zz b - 3 / 20 ∧ zz b - 3 / 20 ≤ 1 / 8 := by
  have hx : (20 : ℚ) ≤ b := by exact_mod_cast hb
  obtain ⟨hs1, hs2⟩ := des_sig_bounds (b := b) (by omega)
  obtain ⟨hD1, hD2⟩ := des_D_bounds (b := b) (by omega)
  have hσ := des_sig_pos b
  have h20 := mul_nonneg (show (0 : ℚ) ≤ (b : ℚ) - 20 by linarith) hσ.le
  constructor <;> nlinarith

theorem Ystar_eq {b : ℕ} (hb : 7 ≤ b) :
    Ystar b = Lumen.Interior.Y (b - 1) (csz b 1) (csz b 2) (zz b - 3 / 20) := by
  unfold Ystar Lumen.Interior.Y Lumen.Interior.X
  rw [← QQ_target hb]
  ring

theorem Astar_outer {b : ℕ} (hb : 7 ≤ b) (c : ℕ) :
    Astar b c = Lumen.Interior.outer (b - 1) (csz b 1) (csz b 2) (zz b - 3 / 20) c := by
  unfold Astar Lumen.Interior.outer
  rcases eq_or_ne c 0 with rfl | hc
  · simp only [if_true]
    unfold Lumen.Interior.X
    rw [← QQ_target hb]
    ring
  · simp only [if_neg hc]
    unfold Lumen.Interior.central Abar
    simp only [if_neg hc]
    rw [Ystar_eq hb, uu_cube hb, cast_pred_add_one (by omega), cast_pred_sub_one (by omega)]
    ring

theorem Aprime_central {b : ℕ} (hb : 20 ≤ b) (c : ℕ) :
    Aprime b c = Lumen.Interior.central (b - 1) (csz b 1) (csz b 2) (zz b - 3 / 20) c := by
  obtain ⟨hs1, hs2⟩ := s_bounds hb
  have hs : zz b - 3 / 20 ≠ 0 := by intro h; rw [h] at hs1; norm_num at hs1
  have h1s : 1 + 3 / 20 - zz b ≠ 0 := by intro h; linarith
  unfold Aprime Lumen.Interior.central
  rcases eq_or_ne c 0 with rfl | hc
  · simp only [if_true]
    rw [← Ystar_eq (by omega)]
    unfold Abar Ystar
    simp only [if_true]
    rw [show Astar b 0 = QQ b / (2 * (1 - 3 / 20)) by unfold Astar; simp]
  · simp only [if_neg hc]
    rw [← Ystar_eq (by omega), cast_pred_sub_one (by omega)]
    unfold Astar
    rw [if_neg hc, mul_div_cancel₀ _ h1s, sub_sub_cancel, mul_div_cancel_left₀ _ hs]

/-- **Proposition IC** for `b ≥ 20`, with the marginals of pull request 18 -/
theorem ic_of_20 {b : ℕ} (hb : 20 ≤ b) : IC b := by
  have hp : 19 ≤ b - 1 := by omega
  have hr : b - 1 ≤ 3 * csz b 1 := (csz_props (by omega) (Or.inl rfl)).1
  have ht : b - 1 ≤ 3 * csz b 2 := (csz_props (by omega) (Or.inr rfl)).1
  obtain ⟨hs1, hs2⟩ := s_bounds hb
  have hx : (20 : ℚ) ≤ b := by exact_mod_cast hb
  have hcast := cast_pred_sub_one (b := b) (by omega)
  have hDp := des_D_pos (b := b) (by omega)
  intro c hc
  constructor
  · have h := (Lumen.Interior.modified hp hr ht (w := 0) (i := 0) hs1 hs2 (by rw [mul_zero]; norm_num) le_rfl c).1
    rw [hcast, ← Astar_outer (by omega)] at h
    exact h
  · intro l hl
    rw [mem_Icc] at hl
    have hw0 : 0 ≤ wt b (c + 1) := by
      rw [des_wt_succ]
      exact div_nonneg (sub_nonneg.2 (des_t0_mono.monotone (Nat.le_succ c))) hDp.le
    have hw1 := (t0_shape hb).2.2.2.2 (c + 1) (by rw [mem_Icc]; omega)
    have hb1 : (0 : ℚ) < (b : ℚ) - 1 := by linarith
    rw [le_div_iff₀ (by linarith)] at hw1
    have hw : (((b - 1 : ℕ) : ℚ) - 1) * wt b (c + 1) ≤ 67 / 64 := by
      rw [hcast]
      nlinarith
    have hi : (0 : ℚ) ≤ if c = l - 1 then 1 else 0 := by split_ifs <;> norm_num
    have h := (Lumen.Interior.modified hp hr ht hs1 hs2 hw hi c).2.1
    rw [hcast, ← Aprime_central hb] at h
    unfold Al epsD
    exact h

end F5C
