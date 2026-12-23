import R8NCheckSoundChords

/-!
# Round 8, track N, leg N5: soundness of the NB checker, part `lines` (builder H)

`lines_soundN`: `linesOKN sq64 Yc tx ty r = true` with `ycOK Yc`, the table facts and the side facts gives
`(decN pp r).lines`. Port of round 6's `lineOK_sound`, `far_sound`, `lines_sound` (builder D): the cell weight is
`Ycoef aNB` with the envelope `Y ≤ Yc/D` (`Y_le_Yc`, from `ycOK`).
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

theorem Y_nonneg : 0 ≤ 1 / (2 * π ^ 2 * aNB ^ 2) := by have := aNB_pos; positivity

set_option maxHeartbeats 1000000 in
/-- the line test of one direction -/
theorem lineOK_soundN (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (Yc : ℕ) (hY : ycOK Yc = true) (sqx : List ℕ)
    (tx ty : TabN) (r : RowNc)
    (fx : TabNF (fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|) sqx tx)
    (fy : TabNF (Ycoef aNB) sqx ty) (e : Dir69)
    (hL1 : 1 ≤ e.L) (hL : e.L ≤ 64) (hN1 : 1 ≤ e.N) (hN : e.N ≤ 64) (hmu : 0 < r.mu)
    (h : lineOKN sq64 Yc tx ty r e = true) (n : ℤ) (hn : n.natAbs = e.N) :
    (2 / Real.sqrt ((e.cap : ℝ) + 1)) *
      (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) ((k : ℤ) * n)| *
          Ycoef aNB ((k : ℤ) * ((e.L : ℕ) : ℤ)) +
        4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * ((e.L : ℕ) : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8)) <
      ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) := by
  unfold sq64OK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hsl, hsq⟩ := hsq
  rw [lenN_eq] at hsl
  unfold lineOKN at h
  rw [forceN_eq, forceQ_eq] at h
  set a := dot3 64 sq64 (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) with ha
  have Dp := Dr_pos
  have hser : ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) *
        |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) ((k : ℤ) * n)| * Ycoef aNB ((k : ℤ) * ((e.L : ℕ) : ℤ)) ≤
      (a : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
    rw [show Icc (1 : ℕ) 64 = Ico 1 (1 + 64) by rfl, ha]
    apply dot3_ge
    intro k hk
    obtain ⟨hx1, hx2, hx⟩ := tabN_str tx fx e.N hN1 hN k hk
    obtain ⟨hy1, hy2, hy⟩ := tabN_str ty fy e.L hL1 hL k hk
    have hs := sqOKAux_sound sq64 1 hsq k (by omega)
    simp only [eS, nthL_eq _ _ hx1, nthL_eq _ _ hy1]
    refine ⟨by omega, hx2, hy2, ?_⟩
    have hxe : |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) (((1 + k : ℕ) : ℤ) * n)| =
        |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) ((((1 + k) * e.N : ℕ)) : ℤ)| := by
      rcases Int.natAbs_eq n with he | he
      · rw [he, hn]; push_cast; ring_nf
      · rw [he, hn, mul_neg, coef_neg]; push_cast; ring_nf
    have hye : ((((1 + k : ℕ) : ℤ) * ((e.L : ℕ) : ℤ))) = ((((1 + k) * e.L : ℕ)) : ℤ) := by push_cast; ring
    rw [hxe, hye]
    have hsq' : Real.sqrt (((1 + k : ℕ) : ℝ)) ≤ (sq64[k] : ℝ) / (D : ℕ) := hs
    have hy0 : 0 ≤ Ycoef aNB ((((1 + k) * e.L : ℕ)) : ℤ) := Ycoef_nonneg aNB_pos aNB_lt.le _
    have hx0 : 0 ≤ |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) ((((1 + k) * e.N : ℕ)) : ℤ)| := abs_nonneg _
    apply mul_le_mul _ hy hy0 (by positivity)
    exact mul_le_mul hsq' hx hx0 (by positivity)
  -- the tail: 4Y/(3π L² N 512) ≤ 4 (Yc/D) (piDen/piLoN) / (3 L² N 512)
  have hpi := inv_pi_pow_le 1
  rw [pow_one, pow_one] at hpi
  have hYc := Y_le_Yc Yc hY
  have hL0 : (0 : ℝ) < ((e.L : ℕ) : ℝ) := by exact_mod_cast hL1
  have hnabs : |(n : ℝ)| = (e.N : ℝ) := by rw [← hn, natAbs_real]
  have hN0 : (0 : ℝ) < (e.N : ℝ) := by exact_mod_cast hN1
  have htail : 4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * ((e.L : ℕ) : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8) ≤
      4 * ((Yc : ℝ) / (D : ℕ)) * (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) / (3 * (((e.L : ℝ) * e.L) * e.N) * 512) := by
    rw [hnabs]
    have e1 : 4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * ((e.L : ℕ) : ℝ) ^ 2 * (e.N : ℝ) * 64 * 8) =
        4 * (1 / (2 * π ^ 2 * aNB ^ 2)) * (1 / π) / (3 * (((e.L : ℝ) * e.L) * e.N) * 512) := by
      field_simp; ring
    rw [e1]
    have hpp : 0 ≤ 1 / π := by positivity
    have : 4 * (1 / (2 * π ^ 2 * aNB ^ 2)) * (1 / π) ≤ 4 * ((Yc : ℝ) / (D : ℕ)) * (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) := by
      apply mul_le_mul _ hpi hpp (by positivity)
      linarith
    exact div_le_div_of_nonneg_right this (by positivity)
  -- the rational check
  have hL0' : 0 < e.L := hL1
  have hN0' : 0 < e.N := hN1
  set V := qmul (2, 1) (qadd (a, Nat.pow D 3)
      (Nat.mul 4 (Nat.mul Yc piDen),
        Nat.mul (Nat.mul D (Nat.mul 3 piLoN)) (Nat.mul (Nat.mul (Nat.mul e.L e.L) e.N) 512))) with hV
  have hYpos : 0 < (Nat.mul 4 (Nat.mul Yc piDen),
        Nat.mul (Nat.mul D (Nat.mul 3 piLoN)) (Nat.mul (Nat.mul (Nat.mul e.L e.L) e.N) 512)).2 := by
    simp only [eM]
    exact Nat.mul_pos (Nat.mul_pos (by norm_num [D]) (by norm_num [piLoN]))
      (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hL0' hL0') hN0') (by norm_num))
  have hD3 : 0 < (a, Nat.pow D 3).2 := by simp only [eP]; norm_num [D]
  have hVpos : 0 < V.2 := by rw [hV]; exact qmul_pos (by norm_num) (qadd_pos hD3 hYpos)
  have hRpos : 0 < (qmul (Nat.mul r.mu r.mu, Nat.mul D D) (Nat.add e.cap 1, 1)).2 := by
    simp only [qmul_snd, eM]; norm_num [D]
  have hlt := (qlt_iff (qmul_pos hVpos hVpos) hRpos).1 h
  rw [qv_mul V V, qv_mul (Nat.mul r.mu r.mu, Nat.mul D D) (Nat.add e.cap 1, 1)] at hlt
  have hvR : qv (Nat.mul r.mu r.mu, Nat.mul D D) * qv (Nat.add e.cap 1, 1) =
      ((r.mu : ℚ) / Dq) ^ 2 * ((e.cap : ℚ) + 1) := by
    unfold qv Dq; simp only [eM, eA]; push_cast; ring
  rw [hvR] at hlt
  have hvV : (qv V : ℝ) = 2 * ((a : ℝ) / ((D : ℕ) : ℝ) ^ 3 +
      4 * ((Yc : ℝ) / (D : ℕ)) * (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) / (3 * (((e.L : ℝ) * e.L) * e.N) * 512)) := by
    rw [hV, qv_mul, qv_add hD3 hYpos]
    unfold qv; simp only [eM, eP]; push_cast
    have : ((piLoN : ℕ) : ℝ) ≠ 0 := by norm_num [piLoN]
    field_simp
  -- conclude
  set S0 := ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) *
        |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) ((k : ℤ) * n)| * Ycoef aNB ((k : ℤ) * ((e.L : ℕ) : ℤ))
    with hS0def
  have hS0 : 0 ≤ S0 := by
    apply Finset.sum_nonneg; intro k _
    have := Ycoef_nonneg aNB_pos aNB_lt.le ((k : ℤ) * ((e.L : ℕ) : ℤ))
    positivity
  set T0 := 4 * (1 / (2 * π ^ 2 * aNB ^ 2)) / (3 * π * ((e.L : ℕ) : ℝ) ^ 2 * |(n : ℝ)| * 64 * 8) with hT0
  have hT0n : 0 ≤ T0 := by have := Y_nonneg; positivity
  have hLV : 2 * (S0 + T0) ≤ (qv V : ℝ) := by rw [hvV]; linarith
  have hlt' : ((qv V : ℝ)) * (qv V : ℝ) < ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) ^ 2 * ((e.cap : ℝ) + 1) := by
    exact_mod_cast hlt
  have hmu0 : 0 < ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) := by
    have : (0 : ℝ) < r.mu := by exact_mod_cast hmu
    rw [cast_qD]; positivity
  have hsq1 := Real.sq_sqrt (show (0 : ℝ) ≤ (e.cap : ℝ) + 1 by positivity)
  have hsp : 0 < Real.sqrt ((e.cap : ℝ) + 1) := Real.sqrt_pos.2 (by positivity)
  have key : 2 * (S0 + T0) < ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) * Real.sqrt ((e.cap : ℝ) + 1) := by
    have hV0 : 0 ≤ (qv V : ℝ) := by exact_mod_cast qv_nonneg V
    nlinarith [mul_pos hmu0 hsp]
  rw [div_mul_eq_mul_div, div_lt_iff₀ hsp]
  linarith

theorem linesAuxN_sound (sq : List ℕ) (Yc : ℕ) (tx ty : TabN) (r : RowNc) (l : List Dir69)
    (h : linesAuxN sq Yc tx ty r l = true) :
    ∀ (j : ℕ) (e : Dir69), l[j]? = some e → lineOKN sq Yc tx ty r e = true := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [linesAuxN, Bool.and_eq_true] at h
    intro j e hj
    cases j with
    | zero => simp at hj; subst hj; exact h.1
    | succ j => exact ih h.2 j e (by simpa using hj)

/-- the two far conditions -/
theorem far_soundN (pp : List (ℕ × ℕ × ℕ)) (Yc : ℕ) (hY : ycOK Yc = true) (r : RowNc)
    (hwd : 0 < r.wd) (hhd : 0 < r.hd) (hhn : 0 < r.hn) (h : farOKN Yc r = true) :
    6 * (((decN pp r).w : ℚ) : ℝ) * (1 / (2 * π ^ 2 * aNB ^ 2)) / 65 ^ 2 < (((decN pp r).mu : ℚ) : ℝ) ∧
    2 * (1 / (2 * π ^ 2 * aNB ^ 2)) * (7 / 5) / (π ^ 2 * (((decN pp r).h : ℚ) : ℝ) * 65 ^ 2) <
      (((decN pp r).mu : ℚ) : ℝ) := by
  unfold farOKN at h
  simp only [Bool.and_eq_true, Nat.blt_eq, eM] at h
  obtain ⟨h1, h2⟩ := h
  have hYc := Y_le_Yc Yc hY
  have Dp := Dr_pos
  have hY0 := Y_nonneg
  have hw : (((decN pp r).w : ℚ) : ℝ) = (r.wn : ℝ) / r.wd := by simp only [decN, cast_q]
  have hh : (((decN pp r).h : ℚ) : ℝ) = (r.hn : ℝ) / r.hd := by simp only [decN, cast_q]
  have hm : (((decN pp r).mu : ℚ) : ℝ) = (r.mu : ℝ) / (D : ℕ) := by simp only [decN]; exact cast_qD _
  rw [hw, hh, hm]
  have hwd' : (0 : ℝ) < r.wd := by exact_mod_cast hwd
  have hhd' : (0 : ℝ) < r.hd := by exact_mod_cast hhd
  have hhn' : (0 : ℝ) < r.hn := by exact_mod_cast hhn
  constructor
  · have k : ((6 * (r.wn * Yc) : ℕ) : ℝ) < ((r.mu * (r.wd * 4225) : ℕ) : ℝ) := by exact_mod_cast h1
    push_cast at k
    calc 6 * ((r.wn : ℝ) / r.wd) * (1 / (2 * π ^ 2 * aNB ^ 2)) / 65 ^ 2
        ≤ 6 * ((r.wn : ℝ) / r.wd) * ((Yc : ℝ) / (D : ℕ)) / 65 ^ 2 := by gcongr
      _ < (r.mu : ℝ) / (D : ℕ) := by
        rw [div_lt_div_iff₀ (by norm_num) Dp]
        rw [show 6 * ((r.wn : ℝ) / r.wd) * ((Yc : ℝ) / (D : ℕ)) * (D : ℕ) = 6 * (r.wn : ℝ) * Yc / r.wd by
          field_simp]
        rw [div_lt_iff₀ hwd']
        nlinarith
  · have k : ((14 * (Yc * (piDen * piDen * r.hd)) : ℕ) : ℝ) <
        ((r.mu * (5 * (piLoN * piLoN) * (r.hn * 4225)) : ℕ) : ℝ) := by exact_mod_cast h2
    push_cast at k
    have hpi := inv_pi_pow_le 2
    have hpl : (0 : ℝ) < ((piLoN : ℕ) : ℝ) := by norm_num [piLoN]
    calc 2 * (1 / (2 * π ^ 2 * aNB ^ 2)) * (7 / 5) / (π ^ 2 * ((r.hn : ℝ) / r.hd) * 65 ^ 2)
        = 2 * (1 / (2 * π ^ 2 * aNB ^ 2)) * (7 / 5) * (1 / π ^ 2) * ((r.hd : ℝ) / r.hn) / 65 ^ 2 := by
          field_simp
      _ ≤ 2 * ((Yc : ℝ) / (D : ℕ)) * (7 / 5) * ((((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 2) * ((r.hd : ℝ) / r.hn) / 65 ^ 2 := by
          gcongr
      _ < (r.mu : ℝ) / (D : ℕ) := by
          rw [div_lt_div_iff₀ (by norm_num) Dp]
          have e : 2 * ((Yc : ℝ) / (D : ℕ)) * (7 / 5) * ((((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 2) * ((r.hd : ℝ) / r.hn) *
              (D : ℕ) = 14 * ((Yc : ℝ) * (((piDen : ℕ) : ℝ) * (piDen : ℕ) * r.hd)) / (5 * (((piLoN : ℕ) : ℝ) * (piLoN : ℕ)) * r.hn) := by
            field_simp; ring
          rw [e, div_lt_iff₀ (by positivity)]
          nlinarith

-- **`lines`** from the Boolean check
set_option maxRecDepth 100000 in
theorem lines_soundN (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (Yc : ℕ)
    (hY : ycOK Yc = true) (sqx : List ℕ) (tx ty : TabN) (r : RowNc)
    (fx : TabNF (fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|) sqx tx)
    (fy : TabNF (Ycoef aNB) sqx ty) (hwd : 0 < r.wd) (hhd : 0 < r.hd) (hhn : 0 < r.hn) (hmu : 0 < r.mu)
    (hd : dirsEq r.dirs (primAllN 64) = true) (h6 : linesOKN sq64 Yc tx ty r = true) : (decN pp r).lines := by
  unfold linesOKN at h6
  simp only [Bool.and_eq_true] at h6
  obtain ⟨hf, hl⟩ := h6
  obtain ⟨f1, f2⟩ := far_soundN pp Yc hY r hwd hhd hhn hf
  refine ⟨f1, f2, ?_⟩
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, hL64, hN1, hN64, -, -, -, hcap⟩ := find_decN pp r hd D hD
  have := lineOK_soundN sq64 hsq Yc hY sqx tx ty r fx fy e hL1 hL64 hN1 hN64 hmu
    (linesAuxN_sound sq64 Yc tx ty r r.dirs hl j e hj) D.2 hN.symm
  rw [hcap, xw_decN, yw_decN]
  rw [← hL]
  simpa [decN] using this

end F12S.R8.NC
