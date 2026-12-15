import Conj5.Design

/-!
# Proposition IC for `b ≥ 216` (line F5B)

The proof of `Conj5.ic_of_large` (`Conj5/Design.lean`), with the same chain of steps and sharper constants:
`1/b ≥ (107/108) y` (y = 1/(b−2)), `|u_c − 1/b| ≤ (6/215) y`, `σ ≤ 1/1700`, `D = z − 3/20 ∈ [0.1198, 0.1203]`,
`Q ∈ [1.89 y, 2.09 y]`, `A′_c ≥ 0.555 y`; then `(A_l)_c ≥ 0.555 y − (1/20)(67/64) y ≥ y/2`.
Every input lemma (`uu_close`, `des_sig_bounds`, `des_D_bounds`, `t0_shape`) is the audited one.
-/

namespace F5B

open Finset Conj5

/-- `D = z − 3/20 ∈ [0.1198, 0.1203]` for `b ≥ 216` (replaces `Conj5.des_ic_D`, `b ≥ 4096`) -/
lemma des_ic_D216 {b : ℕ} (hb : 216 ≤ b) :
    (1198 / 10000 : ℚ) ≤ zz b - 3 / 20 ∧ zz b - 3 / 20 ≤ 1203 / 10000 := by
  have hx : (216 : ℚ) ≤ b := by exact_mod_cast hb
  obtain ⟨hs1, hs2⟩ := des_sig_bounds (b := b) (by omega)
  obtain ⟨hD1, hD2⟩ := des_D_bounds (b := b) (by omega)
  have hσ := des_sig_pos b
  have hsmall : sig b ≤ 1 / 1700 := by
    have := mul_le_mul_of_nonneg_right (show (1073 : ℚ) ≤ 5 * b - 7 by linarith) hσ.le
    linarith
  constructor <;> nlinarith

/-- **Proposition IC** for `b ≥ 216` (replaces `Conj5.ic_of_large`, `b ≥ 4096`) -/
theorem ic_of_216 {b : ℕ} (hb : 216 ≤ b) : IC b := by
  have hb20 : 20 ≤ b := by omega
  have hx : (216 : ℚ) ≤ b := by exact_mod_cast hb
  have hx2 : (0 : ℚ) < (b : ℚ) - 2 := by linarith
  have hx1 : (0 : ℚ) < (b : ℚ) - 1 := by linarith
  set y : ℚ := 1 / ((b : ℚ) - 2) with hy
  have hy0 : 0 < y := by positivity
  have hthr : 1 / (2 * ((b : ℚ) - 2)) = y / 2 := by rw [hy]; field_simp
  have hinv1 : 107 / 108 * y ≤ 1 / (b : ℚ) := by
    rw [hy, mul_one_div, div_le_div_iff₀ hx2 (by positivity)]; linarith
  have hinv3 : 1 / ((b : ℚ) - 1) ≤ y := by rw [hy]; exact one_div_le_one_div_of_le hx2 (by linarith)
  have hη : 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) ≤ 6 / 215 * y := by
    have e : 6 / (((b : ℚ) - 1) * ((b : ℚ) - 2)) = 6 / ((b : ℚ) - 1) * y := by rw [hy]; field_simp
    have h6 : 6 / ((b : ℚ) - 1) ≤ 6 / 215 := by rw [div_le_iff₀ hx1]; linarith
    rw [e]
    exact mul_le_mul_of_nonneg_right h6 hy0.le
  have hu : ∀ c < b, |uu b c - 1 / (b : ℚ)| ≤ 6 / 215 * y := fun c hc => (uu_close (by omega) hc).trans hη
  obtain ⟨hD1, hD2⟩ := des_ic_D216 hb
  have hDpos : 0 < zz b - 3 / 20 := by linarith
  have h5 : (5 : ℚ) / b = 5 * (1 / b) := by ring
  have hQ : 189 / 100 * y ≤ QQ b ∧ QQ b ≤ 209 / 100 * y := by
    have := hu 0 (by omega)
    rw [abs_le] at this
    have hinv2 : 1 / (b : ℚ) ≤ y := by rw [hy]; exact one_div_le_one_div_of_le hx2 (by linarith)
    unfold QQ; rw [h5]; constructor <;> linarith
  have hA0 : Astar b 0 = QQ b * (10 / 17) := by unfold Astar; norm_num; ring
  have hA0nn : 0 ≤ Astar b 0 := by rw [hA0]; nlinarith
  have hA0le : Astar b 0 ≤ 1 / 2 := by
    have : y ≤ 1 / 214 := by rw [hy, div_le_div_iff₀ hx2 (by norm_num)]; linarith
    rw [hA0]; nlinarith
  have hAc : ∀ c, c ≠ 0 → Astar b c = (1 - Astar b 0) * y := by
    intro c hc; rw [des_Astar_pos_idx hc, hy]; ring
  have hAp : ∀ c, Aprime b c = (Abar b c - (1 - (zz b - 3 / 20)) * Astar b c) / (zz b - 3 / 20) := by
    intro c; unfold Aprime; ring
  intro c hc
  rw [hthr]
  have hw : wt b (c + 1) ≤ 67 / 64 * y := by
    have := (t0_shape hb20).2.2.2.2 (c + 1) (by rw [mem_Icc]; omega)
    have e : 67 / (64 * ((b : ℚ) - 1)) = 67 / 64 * (1 / ((b : ℚ) - 1)) := by field_simp
    rw [e] at this
    have := mul_le_mul_of_nonneg_left hinv3 (show (0 : ℚ) ≤ 67 / 64 by norm_num)
    linarith
  have hAl_lb : ∀ l ∈ Icc 1 (b - 1), Aprime b c - 1 / 20 * (67 / 64 * y) ≤ Al b l c := by
    intro l _
    unfold Al epsD
    have : (0 : ℚ) ≤ if c = l - 1 then 1 else 0 := by split_ifs <;> norm_num
    linarith
  rcases eq_or_ne c 0 with rfl | hc0
  · constructor
    · rw [hA0]; nlinarith
    · intro l hl
      have hA' : y ≤ Aprime b 0 := by
        rw [hAp, le_div_iff₀ hDpos]
        have hAb : Abar b 0 = QQ b := by simp [Abar]
        rw [hAb]
        have h1 := mul_nonneg hDpos.le hA0nn
        have h2 := mul_le_mul_of_nonneg_left hD2 hy0.le
        rw [hA0] at h1 ⊢
        nlinarith
      have := hAl_lb l hl
      linarith
  · constructor
    · rw [hAc c hc0]; nlinarith [mul_le_mul_of_nonneg_right hA0le hy0.le]
    · intro l hl
      have hAs : Astar b c ≤ y := by rw [hAc c hc0]; nlinarith
      have hAb : 1 / (b : ℚ) - 3 / 2 * (6 / 215 * y) ≤ Abar b c := by
        have := hu c (by omega)
        rw [abs_le] at this
        unfold Abar; rw [if_neg hc0, h5]; linarith
      have hA' : 111 / 200 * y ≤ Aprime b c := by
        rw [hAp, le_div_iff₀ hDpos]
        have h1 := mul_le_mul_of_nonneg_left hAs (show 0 ≤ 1 - (zz b - 3 / 20) by linarith)
        have h2 := mul_le_mul_of_nonneg_left hD1 hy0.le
        nlinarith
      have := hAl_lb l hl
      linarith

end F5B
