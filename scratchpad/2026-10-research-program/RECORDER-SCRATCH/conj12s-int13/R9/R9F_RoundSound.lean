import R9F_RoundSoundC

/-!
# Round 9, leg L9: soundness of the round checker (`R9F_RoundSound`), builder M

`l9_roundOK_sound : l9_baseOK b = true → l9_roundOK b d = true → (l9_toRound d).OK` (`Round62.OK` of `R9Defs`,
frozen, unchanged). Parts A–C hold the lemmas.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R6.Enc F12S.R8.S.C55

set_option maxRecDepth 20000 in
theorem l9_round_sound {b : l9_Base} (hb : l9_BaseF b) {d : l9_Rd} (h : l9_roundOK b d = true) :
    (l9_toRound d).OK := by
  unfold l9_roundOK at h
  simp only [Bool.and_eq_true, Nat.blt_eq] at h
  obtain ⟨⟨hmn, hmd⟩, hmu, ⟨hf1, hf2⟩, hloop⟩ := h
  have hmuR : (((d.mn : ℚ) / d.md : ℚ) : ℝ) = vR (d.mn, d.md) := castq d.mn d.md
  have hmnR : (0 : ℝ) < d.mn := by exact_mod_cast hmn
  have hmdR : (0 : ℝ) < d.md := by exact_mod_cast hmd
  have hmu0 : 0 < vR (d.mn, d.md) := by unfold vR; dsimp only; positivity
  have hmd' : 0 < (d.mn, d.md).2 := hmd
  have hX0 := l9_vR_X0
  have hX0p : 0 < l9_X0.2 := by unfold l9_X0; norm_num
  have hY := l9_YTL_le
  have hY0 : 0 ≤ YTL := by unfold YTL; positivity
  unfold Round62.OK l9_toRound
  dsimp only
  rw [hmuR]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro u D1 K b0 b1 hu0 hD0 hK0 hb00 hb10 hu1 hD11 hK1 hb01 hb11
    have c := hb.C2 u D1 K hu0 hD0 hK0 hu1 hD11 hK1
    cases hbq : Nat.beq d.D2 0
    · rw [hbq, Bool.cond_false] at hmu
      have hD : d.D2 ≠ 0 := by
        intro h0; rw [h0] at hbq; simp at hbq
      rw [if_neg hD]
      simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.ble_eq] at hmu
      obtain ⟨ht, hor⟩ := hmu
      rcases hor with h1 | h1
      · have l := qle_sound (qa_pos hmd' (qa_pos hb.C2p (qm_pos (show 0 < D by norm_num [D]) hb.Gp))) hX0p h1
        rw [vR_qa hmd' (qa_pos hb.C2p (qm_pos (show 0 < D by norm_num [D]) hb.Gp)),
          vR_qa hb.C2p (qm_pos (show 0 < D by norm_num [D]) hb.Gp), vR_qm, hX0] at l
        have w := hb.W6 d.D2 d.t u D1 K hu0 hD0 hK0 hu1 hD11 hK1 (by simpa only [eM] using ht)
        have m := min_le_right (W5 u K b0 b1) (W6 d.D2 u D1 K)
        linarith
      · have l := qle_sound (qa_pos hmd' (qa_pos hb.C2p hb.W5p)) hX0p h1
        rw [vR_qa hmd' (qa_pos hb.C2p hb.W5p), vR_qa hb.C2p hb.W5p, hX0] at l
        have w := hb.W5 u K b0 b1 hu0 hK0 hb00 hb10 hu1 hK1 hb01 hb11
        have m := min_le_left (W5 u K b0 b1) (W6 d.D2 u D1 K)
        linarith
    · rw [hbq, Bool.cond_true] at hmu
      have hD : d.D2 = 0 := by simpa using hbq
      rw [if_pos hD]
      have l := qle_sound (qa_pos hmd' (qa_pos hb.C2p hb.W5p)) hX0p hmu
      rw [vR_qa hmd' (qa_pos hb.C2p hb.W5p), vR_qa hb.C2p hb.W5p, hX0] at l
      have w := hb.W5 u K b0 b1 hu0 hK0 hb00 hb10 hu1 hK1 hb01 hb11
      linarith
  · have : (0 : ℚ) < d.mn := by exact_mod_cast hmn
    have : (0 : ℚ) < d.md := by exact_mod_cast hmd
    positivity
  · have hp : 0 < l9_far1.2 := by unfold l9_far1 l9_YU l9_w2 ipi2 qm; simp only [eM]; norm_num [piLoN]
    have l := qlt_sound hp hmd' hf1
    unfold l9_far1 at l
    rw [vR_qm, vR_qm, vR_qm, vR_one, l9_vR_w2] at l
    have e3 : vR (3, 1089) = 3 / 1089 := by unfold vR; norm_num
    rw [e3] at l
    rw [l9_w2_val]
    have : 2 * (7 / 100 : ℝ) * YTL * 3 / 33 ^ 2 ≤ (2 : ℕ) * (7 / 100) * vR l9_YU * (3 / 1089) := by
      push_cast; nlinarith [hY]
    linarith
  · have hp : 0 < l9_far2.2 := by unfold l9_far2 l9_YU ipi2 qm; simp only [eM]; norm_num [piLoN]
    have l := qlt_sound hp hmd' hf2
    unfold l9_far2 at l
    rw [vR_qm, vR_qm, vR_qm, vR_qm, vR_one] at l
    have e1 : vR (7, 5) = 7 / 5 := by unfold vR; norm_num
    have e2 : vR (1000000, Nat.mul 29999 1089) = 1000000 / (29999 * 1089) := by unfold vR; simp only [eM]; norm_num
    rw [e1, e2] at l
    have hpi := inv_pi2_le
    have hpi0 : 0 ≤ 1 / π ^ 2 := by positivity
    have e : 2 * YTL * (7 / 5) / (π ^ 2 * h2 * 33 ^ 2) = 2 * YTL * (7 / 5) * (1 / π ^ 2 * (1000000 / (29999 * 1089))) := by
      unfold h2; field_simp; ring
    rw [e]
    have t := mul_le_mul (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hY (by norm_num : (0 : ℝ) ≤ 2))
      (by norm_num : (0 : ℝ) ≤ 7 / 5)) (mul_le_mul_of_nonneg_right hpi (by norm_num : (0 : ℝ) ≤ 1000000 / (29999 * 1089))) (by positivity)
      (by have := vR_nonneg l9_YU; positivity)
    push_cast at l
    linarith
  · intro L N hL1 hL32 hN1 hN32 hcop
    obtain ⟨hcap, hrmax⟩ := l9_find_spec L N d.dirs
    rw [hcap, hrmax]
    have hNl := l9_Nloop_sound b.sq (d.mn, d.md) d.dirs b.cols 1 hb.cols hloop (N - 1) (by rw [hb.clen]; omega)
    rw [show 1 + (N - 1) = N by omega] at hNl
    obtain ⟨⟨hlen, hcol⟩, hLl⟩ := hNl
    have hdir := l9_Lloop_sound _ _ _ _ _ 32 hLl L hL1 hL32 hcop
    have hc := l9_colAux_sound N hN1 _ 1 le_rfl hcol
    exact l9_dirOK_sound b.sq hb.sq hL1 hN1 _ hlen hc hmd' hmu0 hdir

/-- the soundness of the round checker -/
theorem l9_roundOK_sound {b : l9_Base} (hb : l9_baseOK b = true) {d : l9_Rd} (h : l9_roundOK b d = true) :
    (l9_toRound d).OK :=
  l9_round_sound (l9_base_sound hb) h

end F12S.R9
