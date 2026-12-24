import R9F_RoundSoundB

/-!
# Round 9, leg L9: soundness of the round checker, part C (`R9F_RoundSoundC`), builder M

`l9_base_sound : l9_baseOK b = true → l9_BaseF b` (the cost bounds `C`, `(5)`, `(6)` of `Round62.OK` at every
admissible series value) and `l9_round_sound : l9_BaseF b → l9_roundOK b d = true → (l9_toRound d).OK`.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R6.Enc F12S.R8.S.C55

/-- what the shared data give -/
structure l9_BaseF (b : l9_Base) : Prop where
  sq : SqF b.sq
  clen : b.cols.length = 32
  cols : l9_colsAux 1 b.cols = true
  C2p : 0 < b.C2.2
  W5p : 0 < b.W5.2
  Gp : 0 < b.G.2
  C2 : ∀ u D1 K : ℝ, 0 ≤ u → 0 ≤ D1 → 0 ≤ K → u ≤ F12S.R8.S.uU w2 h2 → D1 ≤ F12S.R8.S.u1U w2 h2 →
    K ≤ LayerI.C62.KU → C2 u D1 K ≤ vR b.C2
  W5 : ∀ u K b0 b1 : ℝ, 0 ≤ u → 0 ≤ K → 0 ≤ b0 → 0 ≤ b1 → u ≤ F12S.R8.S.uU w2 h2 → K ≤ LayerI.C62.KU →
    b0 ≤ b05U → b1 ≤ b15U → W5 u K b0 b1 ≤ vR b.W5
  W6 : ∀ (D2 t : ℕ) (u D1 K : ℝ), 0 ≤ u → 0 ≤ D1 → 0 ≤ K → u ≤ F12S.R8.S.uU w2 h2 →
    D1 ≤ F12S.R8.S.u1U w2 h2 → K ≤ LayerI.C62.KU → D2 * (D * D) ≤ t * t → W6 D2 u D1 K ≤ vR (t, D) * vR b.G

theorem l9_sqrt_le (n t : ℕ) (h : n * (D * D) ≤ t * t) : √(n : ℝ) ≤ (t : ℝ) / (D : ℕ) := by
  have Dp := Dr_pos
  rw [le_div_iff₀ Dp, ← Real.sqrt_sq Dp.le, ← Real.sqrt_mul (by positivity), ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ t)]
  apply Real.sqrt_le_sqrt
  have : ((n * (D * D) : ℕ) : ℝ) ≤ ((t * t : ℕ) : ℝ) := by exact_mod_cast h
  push_cast at this; nlinarith [this]

theorem l9_le_sqrt (s n : ℕ) (h : s * s ≤ n * (D * D)) : (s : ℝ) / (D : ℕ) ≤ √(n : ℝ) := by
  have Dp := Dr_pos
  rw [div_le_iff₀ Dp, ← Real.sqrt_sq Dp.le, ← Real.sqrt_mul (by positivity), ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ s)]
  apply Real.sqrt_le_sqrt
  have : ((s * s : ℕ) : ℝ) ≤ ((n * (D * D) : ℕ) : ℝ) := by exact_mod_cast h
  push_cast at this; nlinarith [this]

theorem l9_vR_C2c (b : l9_Base) (uB D1B : NQ) (hs : 0 < b.sLo) (hu : 0 < uB.2) (hd : 0 < D1B.2) :
    vR (l9_C2c b uB D1B) = (vR l9_KB * (7 / 100) + 999999998 / 3000000000 * vR D1B) * ((D : ℕ) / (b.sLo : ℝ)) +
      ((b.sHi : ℝ) / (D : ℕ)) * (7 / 100 + vR uB) * (20 / ((1000000000 : ℝ) - 60)) := by
  have hM : Nat.sub l9_M 60 = 999999940 := by norm_num [l9_M]
  have h1 : (uB.2 : ℝ) ≠ 0 := by exact_mod_cast hu.ne'
  have h2 : (D1B.2 : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  have h3 : (b.sLo : ℝ) ≠ 0 := by exact_mod_cast hs.ne'
  have h4 : ((D : ℕ) : ℝ) ≠ 0 := Dr_pos.ne'
  have h5 : ((l9_S4 : ℕ) : ℝ) ≠ 0 := by norm_num [l9_S4]
  simp only [vR, l9_C2c, qa, qm, l9_KB, l9_w2, l9_Y0, eM, eA, hM]
  push_cast
  field_simp
  try ring

theorem l9_vR_W5c (b : l9_Base) (uB : NQ) (hu : 0 < uB.2) (hb0 : 0 < (l9_b0B b.tab).2)
    (hb1 : 0 < (l9_b1B b.sq b.tab).2) :
    vR (l9_W5c b uB) = 2 * ((b.q4 : ℝ) / (D : ℕ)) * (vR (l9_b0B b.tab) * vR l9_KB +
      vR (l9_b1B b.sq b.tab) * (2000000002 / 3000000000)) + ((b.v6 : ℝ) / (D : ℕ)) * vR uB * (2000000002 / 3000000000) := by
  have h1 : (uB.2 : ℝ) ≠ 0 := by exact_mod_cast hu.ne'
  have h2 : ((l9_b0B b.tab).2 : ℝ) ≠ 0 := by exact_mod_cast hb0.ne'
  have h3 : ((l9_b1B b.sq b.tab).2 : ℝ) ≠ 0 := by exact_mod_cast hb1.ne'
  have h4 : ((D : ℕ) : ℝ) ≠ 0 := Dr_pos.ne'
  have h5 : ((l9_S4 : ℕ) : ℝ) ≠ 0 := by norm_num [l9_S4]
  unfold l9_W5c
  generalize l9_b0B b.tab = x at h2 ⊢
  generalize l9_b1B b.sq b.tab = y at h3 ⊢
  simp only [vR, qa, qm, l9_KB, l9_omY0, eM, eA]
  push_cast
  field_simp
  try ring

theorem l9_vR_Gc (b : l9_Base) (uB D1B : NQ) (hs : 0 < b.sLo) (hu : 0 < uB.2) (hd : 0 < D1B.2) :
    vR (l9_Gc b uB D1B) = (vR l9_KB * vR uB + vR D1B * (2000000002 / 3000000000)) * ((D : ℕ) / (b.sLo : ℝ)) := by
  have h1 : (uB.2 : ℝ) ≠ 0 := by exact_mod_cast hu.ne'
  have h2 : (D1B.2 : ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  have h3 : (b.sLo : ℝ) ≠ 0 := by exact_mod_cast hs.ne'
  have h5 : ((l9_S4 : ℕ) : ℝ) ≠ 0 := by norm_num [l9_S4]
  simp only [vR, l9_Gc, qa, qm, l9_KB, l9_omY0, eM, eA]
  push_cast
  field_simp
  try ring

set_option maxRecDepth 20000 in
theorem l9_base_sound {b : l9_Base} (h : l9_baseOK b = true) : l9_BaseF b := by
  unfold l9_baseOK l9_tabPar l9_certOK at h
  simp only [fQ_eq, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, Nat.ble_eq, lenL_eq] at h
  obtain ⟨⟨⟨⟨⟨ha, hb⟩, hc, hd⟩, htab⟩, hsq, hlen, hcols⟩, ⟨⟨hs0, hs1⟩, hs2, hq, hv⟩, ⟨hC2p, hW5p, hGp⟩,
    hC2, hW5, hG⟩ := h
  have Dp := Dr_pos
  have ft := tab_sound _ htab
  have fs := sq_sound _ hsq
  have hpar : b.tab.an = 7 ∧ b.tab.ad = 100 ∧ b.tab.hn = 29999 ∧ b.tab.hd = 1000000 := ⟨ha, hb, hc, hd⟩
  have hu := uU_le b.tab ft
  rw [ha, hb, hc, hd, ← l9_w2_eq, ← l9_h2_eq] at hu
  have hD1 := u1U_le b.sq fs b.tab ft
  rw [ha, hb, hc, hd, ← l9_w2_eq, ← l9_h2_eq] at hD1
  have hK := l9_KU_le
  have hb0 := l9_b0_le b.tab ft hpar
  have hb1 := l9_b1_le b.sq fs b.tab ft hpar
  have hup := normU_pos b.tab ft
  have hD1p := normU1_pos b.sq b.tab ft
  have pi2p : 0 < ipi2.2 := by unfold ipi2; simp only [eM]; norm_num [piLoN]
  have hb0p : 0 < (l9_b0B b.tab).2 := by
    unfold l9_b0B; exact qa_pos (by norm_num [D]) (qm_pos (by norm_num) (qa_pos (by norm_num [D])
      (qm_pos pi2p (by rw [hc]; simp only [eM]; norm_num))))
  have hb1p : 0 < (l9_b1B b.sq b.tab).2 := by
    unfold l9_b1B; exact qa_pos (by simp only [eM]; norm_num [D]) (qm_pos (by norm_num) (qa_pos
      (by simp only [eM]; norm_num [D]) (qm_pos pi2p (by rw [hc]; simp only [eM]; norm_num))))
  -- the roots
  have hMR : (0 : ℝ) < 1000000000 := by norm_num
  have hsLoR : (0 : ℝ) < b.sLo := by exact_mod_cast hs0
  have hsqM : (b.sLo : ℝ) / (D : ℕ) ≤ √(1000000000 : ℝ) := by
    have := l9_le_sqrt b.sLo l9_M (by simpa only [eM] using hs1); simpa [l9_M] using this
  have h1M : 1 / √(1000000000 : ℝ) ≤ (D : ℕ) / (b.sLo : ℝ) := by
    have hsM : 0 < √(1000000000 : ℝ) := Real.sqrt_pos.mpr hMR
    rw [div_le_div_iff₀ hsM hsLoR, one_mul]
    rw [div_le_iff₀ Dp] at hsqM; linarith
  have hsHi : √(1000000000 : ℝ) ≤ (b.sHi : ℝ) / (D : ℕ) := by
    have := l9_sqrt_le l9_M b.sHi (by simpa only [eM] using hs2); simpa [l9_M] using this
  have hq4 : (1000000000 : ℝ) ^ (-(1 / 4 : ℝ)) ≤ (b.q4 : ℝ) / (D : ℕ) := by
    have hr : rootHiOK 4 1 l9_M b.q4 = true := by
      unfold rootHiOK; simp only [Nat.ble_eq, eM, eP, one_mul]; simpa only [eM, eP] using hq
    have := rootHiOK_sound 4 1 l9_M b.q4 (by norm_num) (by norm_num [l9_M]) hr
    rw [Real.rpow_neg hMR.le, ← Real.inv_rpow hMR.le]
    convert this using 2 <;> norm_num [l9_M]
  have hv6 : ((32 : ℝ) ^ 3 / (4 * (1000000000 : ℝ) ^ 2)) ^ (1 / 6 : ℝ) ≤ (b.v6 : ℝ) / (D : ℕ) := by
    have hr : rootHiOK 6 32768 (4 * (l9_M * l9_M)) b.v6 = true := by
      unfold rootHiOK; simp only [Nat.ble_eq, eM, eP]; simpa only [eM, eP] using hv
    have := rootHiOK_sound 6 32768 (4 * (l9_M * l9_M)) b.v6 (by norm_num) (by norm_num [l9_M]) hr
    convert this using 2 <;> norm_num [l9_M]
  have q4p : (0 : ℝ) ≤ (1000000000 : ℝ) ^ (-(1 / 4 : ℝ)) := Real.rpow_nonneg hMR.le _
  have v6p : (0 : ℝ) ≤ ((32 : ℝ) ^ 3 / (4 * (1000000000 : ℝ) ^ 2)) ^ (1 / 6 : ℝ) := Real.rpow_nonneg (by positivity) _
  -- the literals
  have eC2 := l9_vR_C2c b (normU b.tab) (normU1 b.sq b.tab) hs0 hup hD1p
  have eW5 := l9_vR_W5c b (normU b.tab) hup hb0p hb1p
  have eG := l9_vR_Gc b (normU b.tab) (normU1 b.sq b.tab) hs0 hup hD1p
  have lC2 := qle_sound (by
      unfold l9_C2c; exact qa_pos (qm_pos (qa_pos (qm_pos (by simp [l9_KB, l9_S4]) (by norm_num [l9_w2]))
        (qm_pos (by norm_num [l9_Y0]) hD1p)) hs0) (qm_pos (qm_pos (by norm_num [D]) (qa_pos (by norm_num [l9_w2]) hup))
        (by norm_num [l9_M]))) hC2p hC2
  have lW5 := qle_sound (by
      unfold l9_W5c; exact qa_pos (qm_pos (qm_pos (by norm_num) (by norm_num [D])) (qa_pos (qm_pos hb0p
        (by simp [l9_KB, l9_S4])) (qm_pos hb1p (by norm_num [l9_omY0])))) (qm_pos (qm_pos (by norm_num [D]) hup)
        (by norm_num [l9_omY0]))) hW5p hW5
  have lG := qle_sound (by
      unfold l9_Gc; exact qm_pos (qa_pos (qm_pos (by simp [l9_KB, l9_S4]) hup) (qm_pos hD1p
        (by norm_num [l9_omY0]))) hs0) hGp hG
  rw [eC2] at lC2
  rw [eW5] at lW5
  rw [eG] at lG
  have KB0 : 0 ≤ vR l9_KB := vR_nonneg _
  refine ⟨fs, hlen, hcols, hC2p, hW5p, hGp, ?_, ?_, ?_⟩
  · intro u D1 K hu0 hD0 hK0 hu1 hD11 hK1
    unfold C2
    rw [l9_w2_val, l9_Y0_val]
    have e : (K * (7 / 100) + 999999998 / 3000000000 * D1) / √(1000000000 : ℝ) +
        √(1000000000 : ℝ) * (7 / 100 + u) / (1000000000 / 20 - 3) =
        (K * (7 / 100) + 999999998 / 3000000000 * D1) * (1 / √(1000000000 : ℝ)) +
        √(1000000000 : ℝ) * (7 / 100 + u) * (20 / ((1000000000 : ℝ) - 60)) := by
      field_simp; ring
    rw [e]
    have A : K * (7 / 100) + 999999998 / 3000000000 * D1 ≤
        vR l9_KB * (7 / 100) + 999999998 / 3000000000 * vR (normU1 b.sq b.tab) := by linarith
    have A0 : 0 ≤ K * (7 / 100) + 999999998 / 3000000000 * D1 := by positivity
    have t1 := mul_le_mul A h1M (by positivity) (le_trans A0 A)
    have t2 : √(1000000000 : ℝ) * (7 / 100 + u) ≤ ((b.sHi : ℝ) / (D : ℕ)) * (7 / 100 + vR (normU b.tab)) :=
      mul_le_mul hsHi (by linarith) (by positivity) (by positivity)
    have t2' := mul_le_mul_of_nonneg_right t2 (by norm_num : (0 : ℝ) ≤ 20 / ((1000000000 : ℝ) - 60))
    linarith
  · intro u K b0 b1 hu0 hK0 hb00 hb10 hu1 hK1 hb01 hb11
    unfold W5
    rw [l9_Y0_val]
    have om : (1 : ℝ) - 999999998 / 3000000000 = 2000000002 / 3000000000 := by norm_num
    rw [om]
    have A : b0 * K + b1 * (2000000002 / 3000000000) ≤
        vR (l9_b0B b.tab) * vR l9_KB + vR (l9_b1B b.sq b.tab) * (2000000002 / 3000000000) := by
      have := mul_le_mul (hb01.trans hb0) (hK1.trans hK) hK0 (vR_nonneg _)
      have := mul_le_mul_of_nonneg_right (hb11.trans hb1) (by norm_num : (0 : ℝ) ≤ 2000000002 / 3000000000)
      linarith
    have A0 : 0 ≤ b0 * K + b1 * (2000000002 / 3000000000) := by positivity
    have t1 := mul_le_mul (mul_le_mul_of_nonneg_left hq4 (by norm_num : (0 : ℝ) ≤ 2)) A A0 (by positivity)
    have t2 := mul_le_mul_of_nonneg_right (mul_le_mul hv6 (hu1.trans hu) hu0 (by positivity))
      (by norm_num : (0 : ℝ) ≤ 2000000002 / 3000000000)
    linarith
  · intro D2 t u D1 K hu0 hD0 hK0 hu1 hD11 hK1 ht
    unfold W6
    rw [l9_Y0_val]
    have om : (1 : ℝ) - 999999998 / 3000000000 = 2000000002 / 3000000000 := by norm_num
    rw [om]
    have hs := l9_sqrt_le D2 t ht
    have A : K * u + D1 * (2000000002 / 3000000000) ≤
        vR l9_KB * vR (normU b.tab) + vR (normU1 b.sq b.tab) * (2000000002 / 3000000000) := by
      have := mul_le_mul (hK1.trans hK) (hu1.trans hu) hu0 KB0
      have := mul_le_mul_of_nonneg_right (hD11.trans hD1) (by norm_num : (0 : ℝ) ≤ 2000000002 / 3000000000)
      linarith
    have A0 : 0 ≤ K * u + D1 * (2000000002 / 3000000000) := by positivity
    have e : √(D2 : ℝ) * (K * u + D1 * (2000000002 / 3000000000)) / √(1000000000 : ℝ) =
        √(D2 : ℝ) * ((K * u + D1 * (2000000002 / 3000000000)) * (1 / √(1000000000 : ℝ))) := by ring
    rw [e, l9_vR_D]
    have t1 := mul_le_mul A h1M (by positivity) (le_trans A0 A)
    have t2 := mul_le_mul hs (t1.trans lG) (by positivity) (by positivity)
    exact t2

end F12S.R9
