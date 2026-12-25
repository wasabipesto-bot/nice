import R6Check69SoundE

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part F: the pieces N1, N2, N3, N6, N7 of
`Row.OK` from `check69` (N4 `Row.classes` and N5 `Row.budget`: not yet, see `NOTES-D.md`)
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

/-! ## N3 -/

theorem chords_sound (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (tx ty : Tab69) (r : Row69)
    (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
    (hd : dirsEq r.dirs (primAll 32) = true) (h3 : n3OK sq64 tx ty r = true) : (decode pp r).chords := by
  unfold n3OK at h3
  rw [forceN_eq, forceN_eq] at h3
  have hl := chordsAux_sound sq64 tx ty r _ _ 0 r.dirs h3
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, hL32, hN1, hN32, hB, hC, hU, -⟩ := find_dec pp r hd D hD
  have hc := hl j e hj
  rw [zero_add] at hc
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := chord_sound pp sq64 hsq tx ty r fx fy hm h12 e hL1 hL32 hN1 hN32 _ hc D.2 hN.symm
  have hZ : ((decode pp r).Z₀ : ℝ) = (Z0N r : ℝ) := by rw [← Z0N_eq]
  have hs : ((decode pp r).S : ℝ) - ((decode pp r).b₀ : ℝ) = ((((r.S : ℚ) / Dq - (r.b0 : ℚ) / Dq : ℚ)) : ℝ) := by
    show (((r.S : ℚ) / Dq : ℚ) : ℝ) - (((r.b0 : ℚ) / Dq : ℚ) : ℝ) = _
    push_cast; ring
  show fP (decode pp r).P ((decode pp r).Z₀ : ℝ) (((decode pp r).S : ℝ) - ((decode pp r).b₀ : ℝ))
      (min (I₀ / D.1) (I₀ / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ ((Row.Bd (decode pp r) D : ℚ) : ℝ) ∧ _
  rw [hZ, hs, hB, hC, hU]
  rw [← hL]
  exact ⟨c1, c2, c3, c4, c5, c6⟩

/-! ## N6 -/

theorem qv_qmax {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : qv (qmax a b) = max (qv a) (qv b) := by
  unfold qmax
  cases h : qle a b
  · have : ¬ qv a ≤ qv b := fun h' => by rw [(qle_iff ha hb).2 h'] at h; exact absurd h (by decide)
    push_neg at this
    simp only [cond_false]; rw [max_eq_left this.le]
  · simp only [cond_true]; rw [max_eq_right ((qle_iff ha hb).1 h)]

theorem far_sound (r : Row69) (hpos : 0 < r.hn ∧ 0 < r.hd ∧ 0 < r.cn ∧ 0 < r.cd) (h : farOK r = true) :
    10 / (3 * π ^ 3 * min ((((r.hn : ℚ) / r.hd : ℚ)) : ℝ) ((((r.cn : ℚ) / r.cd : ℚ)) : ℝ) * ((I₀ : ℝ) + 1) ^ 2) <
      ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) := by
  obtain ⟨hhn, hhd, hcn, hcd⟩ := hpos
  unfold farOK at h
  have pA : 0 < (Nat.mul 10 (Nat.pow piDen 3), Nat.mul 3 (Nat.mul (Nat.pow piLoN 3) (Nat.mul 33 33))).2 := by
    simp only [eM, eP]; norm_num [piLoN]
  have pmax : 0 < (qmax (r.hd, r.hn) (r.cd, r.cn)).2 := by
    unfold qmax; cases qle (r.hd, r.hn) (r.cd, r.cn) <;> simpa
  have hlt := (qlt_iff (qmul_pos pA pmax) (by simp only; norm_num [D])).1 h
  rw [qv_mul, qv_qmax hhn hcn] at hlt
  have hh : (0 : ℝ) < (r.hn : ℝ) / r.hd := by
    have : (0 : ℝ) < r.hn := by exact_mod_cast hhn
    have : (0 : ℝ) < r.hd := by exact_mod_cast hhd
    positivity
  have hc : (0 : ℝ) < (r.cn : ℝ) / r.cd := by
    have : (0 : ℝ) < r.cn := by exact_mod_cast hcn
    have : (0 : ℝ) < r.cd := by exact_mod_cast hcd
    positivity
  have hpi := inv_pi_pow_le 3
  have hlt' : ((qv (Nat.mul 10 (Nat.pow piDen 3), Nat.mul 3 (Nat.mul (Nat.pow piLoN 3) (Nat.mul 33 33))) : ℚ) : ℝ) *
      max ((qv (r.hd, r.hn) : ℚ) : ℝ) ((qv (r.cd, r.cn) : ℚ) : ℝ) < ((qv (r.mu, D) : ℚ) : ℝ) := by exact_mod_cast hlt
  have e1 : ((qv (Nat.mul 10 (Nat.pow piDen 3), Nat.mul 3 (Nat.mul (Nat.pow piLoN 3) (Nat.mul 33 33))) : ℚ) : ℝ) =
      (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 3 * (10 / (3 * 33 ^ 2)) := by
    unfold qv; simp only [eM, eP]; push_cast; field_simp <;> norm_num
  have e2 : max ((qv (r.hd, r.hn) : ℚ) : ℝ) ((qv (r.cd, r.cn) : ℚ) : ℝ) = max ((r.hd : ℝ) / r.hn) ((r.cd : ℝ) / r.cn) := by
    unfold qv; push_cast; rfl
  have e3 : ((qv (r.mu, D) : ℚ) : ℝ) = ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) := by unfold qv Dq; rfl
  rw [e1, e2, e3] at hlt'
  rw [cast_q, cast_q]
  have hmin : 1 / min ((r.hn : ℝ) / r.hd) ((r.cn : ℝ) / r.cd) = max ((r.hd : ℝ) / r.hn) ((r.cd : ℝ) / r.cn) := by
    rcases le_total ((r.hn : ℝ) / r.hd) ((r.cn : ℝ) / r.cd) with h | h
    · rw [min_eq_left h, max_eq_left, one_div_div]
      rw [← one_div_div (r.hn : ℝ), ← one_div_div (r.cn : ℝ)]
      exact one_div_le_one_div_of_le hh h
    · rw [min_eq_right h, max_eq_right, one_div_div]
      rw [← one_div_div (r.hn : ℝ), ← one_div_div (r.cn : ℝ)]
      exact one_div_le_one_div_of_le hc h
  have hmpos : 0 < min ((r.hn : ℝ) / r.hd) ((r.cn : ℝ) / r.cd) := lt_min hh hc
  have hI : ((I₀ : ℝ) + 1) ^ 2 = 33 ^ 2 := by unfold I₀; norm_num
  rw [hI]
  have e4 : 10 / (3 * π ^ 3 * min ((r.hn : ℝ) / r.hd) ((r.cn : ℝ) / r.cd) * 33 ^ 2) =
      (1 / π ^ 3) * (10 / (3 * 33 ^ 2)) * (1 / min ((r.hn : ℝ) / r.hd) ((r.cn : ℝ) / r.cd)) := by
    field_simp
  rw [e4, hmin]
  calc (1 / π ^ 3) * (10 / (3 * 33 ^ 2)) * max ((r.hd : ℝ) / r.hn) ((r.cd : ℝ) / r.cn)
      ≤ (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 3 * (10 / (3 * 33 ^ 2)) * max ((r.hd : ℝ) / r.hn) ((r.cd : ℝ) / r.cn) := by
        gcongr
    _ < _ := hlt'

theorem lines_sound (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (tx ty : Tab69) (r : Row69)
    (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (h12 : N12 pp r)
    (hd : dirsEq r.dirs (primAll 32) = true) (h6 : n6OK sq64 tx ty r = true) : (decode pp r).lines := by
  unfold n6OK at h6
  simp only [Bool.and_eq_true] at h6
  obtain ⟨hf, hl⟩ := h6
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := h12.pos
  refine ⟨far_sound r ⟨hhn, hhd, hcn, hcd⟩ hf, ?_⟩
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, hL32, hN1, hN32, -, -, -, hcap⟩ := find_dec pp r hd D hD
  have := lineOK_sound sq64 hsq tx ty r fx fy hm e hL1 hL32 hN1 hN32 ⟨hhn, hhd, hcn, hcd⟩
    (linesAux_sound sq64 tx ty r r.dirs hl j e hj) D.2 hN.symm
  show 2 * (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef ((decode pp r).P.w : ℝ) ((decode pp r).P.h : ℝ) ((k : ℤ) * D.2)| *
      |coef ((decode pp r).P.p : ℝ) ((decode pp r).P.c : ℝ) ((k : ℤ) * D.1)| +
        4 / (5 * π ^ 4 * ((decode pp r).P.h : ℝ) * ((decode pp r).P.c : ℝ) * ((D.1 : ℝ) * |(D.2 : ℝ)|) ^ 2 * 64 ^ 2 * 8)) <
      ((decode pp r).mu : ℝ) * Real.sqrt ((Row.cap (decode pp r) D : ℝ) + 1)
  rw [hcap, ← hL]
  exact this

/-! ## The pieces together -/

/-- what `check69` proves so far: every conjunct of `Row.OK` except N4 (`classes`) and N5 (`budget`) -/
theorem row_ok_partial (pp : List (ℕ × ℕ × ℕ)) (sq sq64 : List ℕ) (cls : List (List ℕ)) (tx ty : Tab69) (r : Row69)
    (hsq64 : sq64OK sq64 = true) (htx : tabOK sq tx = true) (hty : tabOK sq ty = true)
    (h : check69 sq sq64 pp cls tx ty r = true) :
    (decode pp r).side ∧ (decode pp r).consts ∧ (decode pp r).chords ∧ (decode pp r).lines ∧
      (decode pp r).elim r.surv := by
  unfold check69 at h
  simp only [Bool.and_eq_true] at h
  obtain ⟨⟨⟨hm, hd⟩, h12, h3⟩, ⟨h4, h5⟩, h6, h7⟩ := h
  have N := n12_sound pp r h12
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := N.pos
  have hm' := hm
  unfold tabsMatch at hm'
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm'
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm'
  have fx := tabOK_sound sq tx (by rw [hxwd]; exact hwd) (by rw [hxh]; exact hhn) (by rw [hxhd]; exact hhd) htx
  have fy := tabOK_sound sq ty (by rw [hywd]; exact hpd) (by rw [hyh]; exact hcn) (by rw [hyhd]; exact hcd) hty
  exact ⟨N.side, N.consts, chords_sound pp sq64 hsq64 tx ty r fx fy hm N hd h3,
    lines_sound pp sq64 hsq64 tx ty r fx fy hm N hd h6, n7_sound pp r hd h7⟩

end F12S.R6.C69
