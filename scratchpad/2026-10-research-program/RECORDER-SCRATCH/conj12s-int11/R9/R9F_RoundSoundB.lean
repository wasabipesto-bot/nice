import R9F_RoundSoundA

/-!
# Round 9, leg L9: soundness of the round checker, part B (`R9F_RoundSoundB`), builder M

The shared data (`l9_baseOK b = true`) give the cost bounds of `Round62.OK` (`l9_base_sound`: `C`, `(5)`, `(6)` at
every admissible series value, below the literals `b.C2`, `b.W5`, `(t/D)·b.G`); then `l9_round_sound`:
`l9_baseOK b = true → l9_roundOK b d = true → (l9_toRound d).OK`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R6.Enc F12S.R8.S.C55

/-! ## Constants -/

theorem l9_KN_eq : LayerI.C62.KN = l9_KNv := by decide +kernel

theorem l9_KU_le : LayerI.C62.KU ≤ vR l9_KB := by
  have h := LayerI.C62.KU_le
  have hs : LayerI.C62.S4 = l9_S4 := by unfold LayerI.C62.S4 LayerI.C62.S l9_S4; norm_num
  rw [l9_KN_eq, hs] at h
  unfold vR l9_KB; exact h

theorem l9_w2_val : w2 = 7 / 100 := by unfold w2; norm_num
theorem l9_Y0_val : Y0TL = 999999998 / 3000000000 := by unfold Y0TL aTL; norm_num
theorem l9_vR_w2 : vR l9_w2 = 7 / 100 := by unfold vR l9_w2; norm_num
theorem l9_vR_Y0 : vR l9_Y0 = 999999998 / 3000000000 := by unfold vR l9_Y0; norm_num
theorem l9_vR_omY0 : vR l9_omY0 = 2000000002 / 3000000000 := by unfold vR l9_omY0; norm_num
theorem l9_vR_X0 : vR l9_X0 = w2 * (2 * aTL ^ 2 - Y0TL) := by
  unfold vR l9_X0 w2 Y0TL aTL; simp only [eM]; norm_num

theorem l9_vR_D (n : ℕ) : vR (n, D) = (n : ℝ) / (D : ℕ) := rfl

theorem l9_b0_le (t : Tab55) (ft : TabF t) (hpar : t.an = 7 ∧ t.ad = 100 ∧ t.hn = 29999 ∧ t.hd = 1000000) :
    b05U ≤ vR (l9_b0B t) := by
  have Dp := Dr_pos
  obtain ⟨ha, hb, hc, hd⟩ := hpar
  have col : ∀ i (hi : i < t.xs.length), F12S.R8.S.xc w2 h2 (i + 1) ≤ (t.xs[i] : ℝ) / (D : ℕ) := by
    intro i hi; have := ft.col i hi; rw [ha, hb, hc, hd] at this; rwa [l9_w2_eq, l9_h2_eq]
  unfold b05U l9_b0B
  have pi2p : 0 < ipi2.2 := by unfold ipi2; simp only [eM]; norm_num [piLoN]
  rw [vR_qa (show 0 < D by norm_num [D])
      (qm_pos (by norm_num) (qa_pos (show 0 < D by norm_num [D]) (qm_pos pi2p (by rw [hc]; simp only [eM]; norm_num)))),
    vR_qm, vR_qa (show 0 < D by norm_num [D]) (qm_pos pi2p (by rw [hc]; simp only [eM]; norm_num)), vR_one]
  have h16 := sup'_le_maxL ((D : ℕ) : ℝ) Dp 16 (by norm_num) t.xs (by rw [ft.len]; norm_num)
    (fun j => F12S.R8.S.xc w2 h2 (j + 1)) col
  have hb := blk_le ((D : ℕ) : ℝ) Dp 32 (by norm_num) 127 (dropN 16 t.xs)
    (fun k => F12S.R8.S.xc w2 h2 (17 + k))
    (by rw [dropN_eq, List.length_drop, ft.len]; norm_num)
    (fun i hi => by
      have hi' : 16 + i < t.xs.length := by rw [dropN_eq, List.length_drop] at hi; omega
      have := col (16 + i) hi'
      have e : (dropN 16 t.xs)[i] = t.xs[16 + i] := by simp [dropN_eq, List.getElem_drop]
      rw [e]; simpa [show 16 + i + 1 = 17 + i by ring] using this)
  have e1 : (∑ b ∈ range 127, (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => F12S.R8.S.xc w2 h2 (17 + 32 * b + l))) =
      ∑ b ∈ range 127, (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun j => F12S.R8.S.xc w2 h2 (17 + (32 * b + j))) := by
    apply Finset.sum_congr rfl; intro b _; simp only [Nat.add_assoc]
  rw [e1]
  have htail : (1 / (π ^ 2 * h2)) * (1 / 4080 ^ 2 + 1 / (32 * 4080)) ≤
      vR (qm ipi2 (Nat.mul t.hd 4112, Nat.mul t.hn 532684800)) := by
    rw [vR_qm]
    have e : (1 / (π ^ 2 * h2)) * (1 / 4080 ^ 2 + 1 / (32 * 4080)) =
        1 / π ^ 2 * vR (Nat.mul t.hd 4112, Nat.mul t.hn 532684800) := by
      unfold vR h2; rw [hc, hd]; simp only [eM]; push_cast; field_simp; ring
    rw [e]; exact mul_le_mul_of_nonneg_right inv_pi2_le (vR_nonneg _)
  rw [l9_vR_D, l9_vR_D]
  push_cast at htail ⊢
  linarith

theorem l9_b1_le (sq : List ℕ) (fs : SqF sq) (t : Tab55) (ft : TabF t)
    (hpar : t.an = 7 ∧ t.ad = 100 ∧ t.hn = 29999 ∧ t.hd = 1000000) :
    b15U ≤ vR (l9_b1B sq t) := by
  have Dp := Dr_pos
  obtain ⟨ha, hb, hc, hd⟩ := hpar
  have col : ∀ i (hi : i < t.xs.length), F12S.R8.S.xc w2 h2 (i + 1) ≤ (t.xs[i] : ℝ) / (D : ℕ) := by
    intro i hi; have := ft.col i hi; rw [ha, hb, hc, hd] at this; rwa [l9_w2_eq, l9_h2_eq]
  have hzl : (zipMul t.xs sq).length = 4096 := by simp [zipMul_length, ft.len, fs.len]
  have zb : ∀ i (hi : i < (zipMul t.xs sq).length),
      √((i + 1 : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (i + 1) ≤ ((zipMul t.xs sq)[i] : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by
    intro i hi
    have hi' : i < t.xs.length := by rw [hzl] at hi; rw [ft.len]; exact hi
    have hs' : i < sq.length := by rw [fs.len]; rw [hzl] at hi; exact hi
    have a1 := col i hi'
    have a2 := fs.bd i hs'
    have e : (zipMul t.xs sq)[i] = t.xs[i] * sq[i] := zipMul_get _ _ _ hi' hs' _
    rw [e]
    have x0 : 0 ≤ F12S.R8.S.xc w2 h2 (i + 1) := xc_nonneg _ _ (by unfold h2; norm_num) _
    calc √((i + 1 : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (i + 1)
        ≤ ((sq[i] : ℝ) / (D : ℕ)) * ((t.xs[i] : ℝ) / (D : ℕ)) := mul_le_mul a2 a1 x0 (by positivity)
      _ = ((t.xs[i] * sq[i] : ℕ) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by push_cast; field_simp
  unfold b15U l9_b1B
  have pi2p : 0 < ipi2.2 := by unfold ipi2; simp only [eM]; norm_num [piLoN]
  have DD : 0 < Nat.mul D D := by simp only [eM]; norm_num [D]
  rw [vR_qa DD (qm_pos (by norm_num) (qa_pos DD (qm_pos pi2p (by rw [hc]; simp only [eM]; norm_num)))),
    vR_qm, vR_qa DD (qm_pos pi2p (by rw [hc]; simp only [eM]; norm_num)), vR_one]
  have h16 := sup'_le_maxL (((D : ℕ) : ℝ) * (D : ℕ)) (by positivity) 16 (by norm_num) (zipMul t.xs sq)
    (by rw [hzl]; norm_num) (fun j => √((j + 1 : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (j + 1)) zb
  have hbk := blk_le (((D : ℕ) : ℝ) * (D : ℕ)) (by positivity) 32 (by norm_num) 127 (dropN 16 (zipMul t.xs sq))
    (fun k => √((17 + k : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (17 + k))
    (by rw [dropN_eq, List.length_drop, hzl]; norm_num)
    (fun i hi => by
      have hi' : 16 + i < (zipMul t.xs sq).length := by rw [dropN_eq, List.length_drop] at hi; omega
      have := zb (16 + i) hi'
      have e : (dropN 16 (zipMul t.xs sq))[i] = (zipMul t.xs sq)[16 + i] := by simp [dropN_eq, List.getElem_drop]
      rw [e]; simpa [show 16 + i + 1 = 17 + i by ring] using this)
  have e1 : (∑ b ∈ range 127, (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => √((17 + 32 * b + l : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (17 + 32 * b + l))) =
      ∑ b ∈ range 127, (range 32).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun j => √((17 + (32 * b + j) : ℕ) : ℝ) * F12S.R8.S.xc w2 h2 (17 + (32 * b + j))) := by
    apply Finset.sum_congr rfl; intro b _; simp only [Nat.add_assoc]
  rw [e1]
  have hs63 : (63 : ℝ) ≤ √(4080 : ℝ) := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have hr : (4080 : ℝ) ^ (3 / 2 : ℝ) = 4080 * √(4080 : ℝ) := by
    rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add (by norm_num), Real.rpow_one,
      Real.sqrt_eq_rpow]
  have htail : (1 / (π ^ 2 * h2)) * (1 / (4080 : ℝ) ^ (3 / 2 : ℝ) + 2 / (32 * √(4080 : ℝ))) ≤
      vR (qm ipi2 (Nat.mul t.hd 8192, Nat.mul t.hn 8225280)) := by
    rw [vR_qm, hr]
    have hpi : 0 < 1 / (π ^ 2 * h2) := by unfold h2; positivity
    have hin : 1 / (4080 * √(4080 : ℝ)) + 2 / (32 * √(4080 : ℝ)) ≤ 1 / (4080 * 63) + 2 / (32 * 63) := by
      gcongr
    have e : (1 / (π ^ 2 * h2)) * (1 / (4080 * 63) + 2 / (32 * 63)) =
        1 / π ^ 2 * vR (Nat.mul t.hd 8192, Nat.mul t.hn 8225280) := by
      unfold vR h2; rw [hc, hd]; simp only [eM]; push_cast; field_simp; ring
    calc (1 / (π ^ 2 * h2)) * (1 / (4080 * √(4080 : ℝ)) + 2 / (32 * √(4080 : ℝ)))
        ≤ (1 / (π ^ 2 * h2)) * (1 / (4080 * 63) + 2 / (32 * 63)) := mul_le_mul_of_nonneg_left hin hpi.le
      _ = _ := e
      _ ≤ _ := mul_le_mul_of_nonneg_right inv_pi2_le (vR_nonneg _)
  have v1 : vR (maxL (takeN 16 (zipMul t.xs sq)), Nat.mul D D) =
      (maxL (takeN 16 (zipMul t.xs sq)) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by
    unfold vR; dsimp only; rw [eM, Nat.cast_mul]
  have v2 : vR (blkMaxSum 32 127 (dropN 16 (zipMul t.xs sq)), Nat.mul D D) =
      (blkMaxSum 32 127 (dropN 16 (zipMul t.xs sq)) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by
    unfold vR; dsimp only; rw [eM, Nat.cast_mul]
  rw [v1, v2]
  linarith

end F12S.R9
