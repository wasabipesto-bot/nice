import R6Check69SoundC
import R6Trap

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part D: N6 (`Row.lines`)
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

theorem Dr_pos : (0 : ℝ) < (D : ℕ) := D_pos

/-- `dot3` against a `Finset` sum of a pointwise-dominated function -/
theorem dot3_ge (F : ℕ → ℝ) :
    ∀ (K : ℕ) (la lb lc : List ℕ) (j0 : ℕ),
      (∀ k, k < K → ∃ (ha : k < la.length) (hb : k < lb.length) (hc : k < lc.length),
        F (j0 + k) ≤ ((la[k] : ℝ) / (D : ℕ)) * ((lb[k] : ℝ) / (D : ℕ)) * ((lc[k] : ℝ) / (D : ℕ))) →
      ∑ k ∈ Ico j0 (j0 + K), F k ≤ (dot3 K la lb lc : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
  intro K
  induction K with
  | zero => intro la lb lc j0 _; simp [dot3]
  | succ K ih =>
    intro la lb lc j0 h
    obtain ⟨ha, hb, hc, h0⟩ := h 0 (by omega)
    match la, lb, lc, ha, hb, hc with
    | x :: la, y :: lb, z :: lc, _, _, _ =>
      rw [show j0 + (K + 1) = (j0 + 1) + K by ring, Finset.sum_eq_sum_Ico_succ_bot (by omega)]
      have h1 := ih la lb lc (j0 + 1) (fun k hk => by
        obtain ⟨ha', hb', hc', hk'⟩ := h (k + 1) (by omega)
        exact ⟨by simpa using ha', by simpa using hb', by simpa using hc',
          by simpa [show j0 + (k + 1) = j0 + 1 + k by ring] using hk'⟩)
      simp only [dot3, eA, eM]
      push_cast
      simp only [add_zero, List.getElem_cons_zero] at h0
      have Dp := Dr_pos
      have e : ((x : ℝ) * y * z + (dot3 K la lb lc : ℝ)) / ((D : ℕ) : ℝ) ^ 3 =
          (x : ℝ) / (D : ℕ) * ((y : ℝ) / (D : ℕ)) * ((z : ℝ) / (D : ℕ)) + (dot3 K la lb lc : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
        field_simp
      rw [e]; linarith

theorem nthL_eq (l : List (List ℕ)) (i : ℕ) (hi : i < l.length) : nthL l i = l[i] := by
  induction l generalizing i with
  | nil => simp at hi
  | cons a l ih => cases i with
    | zero => rfl
    | succ i => simp only [nthL, List.getElem_cons_succ]; exact ih i (by simp at hi; omega)

theorem cast_q (a b : ℕ) : ((((a : ℚ) / b : ℚ)) : ℝ) = (a : ℝ) / b := by push_cast; rfl

theorem pi_lo' : ((piLoN : ℕ) : ℝ) / (piDen : ℕ) ≤ π := pi_lo.le
theorem piLo_pos : (0 : ℝ) < ((piLoN : ℕ) : ℝ) / (piDen : ℕ) := by norm_num [piLoN, piDen]

/-- `1/π^k ≤ (piDen/piLoN)^k` -/
theorem inv_pi_pow_le (k : ℕ) : 1 / π ^ k ≤ (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ k := by
  have h1 : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have h2 : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  rw [div_pow, one_div, inv_le_comm₀ (by positivity) (by positivity), inv_div, ← div_pow]
  exact pow_le_pow_left₀ piLo_pos.le pi_lo' k

/-- the coefficient of a table at `(1+k)·s` -/
theorem tab_str (t : Tab69) (ft : TabFacts t) (s : ℕ) (hs1 : 1 ≤ s) (hs : s ≤ 32) (k : ℕ) (hk : k < 64) (m : ℤ)
    (hm : m.natAbs = s) :
    ∃ (h1 : s - 1 < t.st.length) (h2 : k < (t.st[s - 1]).length),
      |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) (((1 + k : ℕ) : ℤ) * m)| ≤ ((t.st[s - 1])[k] : ℝ) / (D : ℕ) := by
  have h1 : s - 1 < t.st.length := by rw [ft.stlen]; omega
  obtain ⟨hl, hb⟩ := ft.str (s - 1) h1
  have h2 : k < (t.st[s - 1]).length := by rw [hl]; exact hk
  refine ⟨h1, h2, ?_⟩
  have := hb k h2
  rw [show 1 + (s - 1) = s by omega] at this
  rcases Int.natAbs_eq m with he | he
  · rw [he, hm]; push_cast at this ⊢; exact this
  · rw [he, hm, mul_neg, coef_neg]; push_cast at this ⊢; exact this

set_option maxHeartbeats 1000000 in
/-- the line test of one direction -/
theorem lineOK_sound (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (tx ty : Tab69) (r : Row69)
    (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (e : Dir69)
    (hL1 : 1 ≤ e.L) (hL : e.L ≤ 32) (hN1 : 1 ≤ e.N) (hN : e.N ≤ 32) (hpos : 0 < r.hn ∧ 0 < r.hd ∧ 0 < r.cn ∧ 0 < r.cd)
    (h : lineOK sq64 tx ty r e = true) (n : ℤ) (hn : n.natAbs = e.N) :
    2 * (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) * |coef (((r.wn : ℚ) / r.wd : ℚ) : ℝ) (((r.hn : ℚ) / r.hd : ℚ) : ℝ) ((k : ℤ) * n)| *
            |coef (((r.pn : ℚ) / r.pd : ℚ) : ℝ) (((r.cn : ℚ) / r.cd : ℚ) : ℝ) ((k : ℤ) * (e.L : ℤ))| +
          4 / (5 * π ^ 4 * ((((r.hn : ℚ) / r.hd : ℚ)) : ℝ) * ((((r.cn : ℚ) / r.cd : ℚ)) : ℝ) *
            (((e.L : ℕ) : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8)) <
      ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) * Real.sqrt ((e.cap : ℝ) + 1) := by
  obtain ⟨hhn, hhd, hcn, hcd⟩ := hpos
  unfold tabsMatch at hm
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm
  unfold sq64OK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hsl, hsq⟩ := hsq
  rw [lenN_eq] at hsl
  unfold lineOK at h
  rw [forceN_eq, forceQ_eq] at h
  set a := dot3 64 sq64 (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) with ha
  -- the series against the dot product
  have Dp := Dr_pos
  have hser : ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) *
        |coef (((r.wn : ℚ) / r.wd : ℚ) : ℝ) (((r.hn : ℚ) / r.hd : ℚ) : ℝ) ((k : ℤ) * n)| *
        |coef (((r.pn : ℚ) / r.pd : ℚ) : ℝ) (((r.cn : ℚ) / r.cd : ℚ) : ℝ) ((k : ℤ) * (e.L : ℤ))| ≤
      (a : ℝ) / ((D : ℕ) : ℝ) ^ 3 := by
    rw [show Icc (1 : ℕ) 64 = Ico 1 (1 + 64) by rfl, ha]
    apply dot3_ge
    intro k hk
    obtain ⟨hx1, hx2, hx⟩ := tab_str tx fx e.N hN1 hN k hk n hn
    obtain ⟨hy1, hy2, hy⟩ := tab_str ty fy e.L hL1 hL k hk (e.L : ℤ) (by simp)
    have hs := sqOKAux_sound sq64 1 hsq k (by omega)
    simp only [eS, nthL_eq _ _ hx1, nthL_eq _ _ hy1]
    refine ⟨by omega, hx2, hy2, ?_⟩
    rw [cast_q, cast_q, cast_q, cast_q, ← hxw, ← hxwd, ← hxh, ← hxhd, ← hyw, ← hywd, ← hyh, ← hyhd]
    have e1 : (((1 + k : ℕ)) : ℝ) = ((1 + k : ℕ) : ℝ) := rfl
    have hsq' : Real.sqrt (((1 + k : ℕ) : ℝ)) ≤ (sq64[k] : ℝ) / (D : ℕ) := hs
    push_cast at hx hy hsq' ⊢
    have h0 : 0 ≤ Real.sqrt ((1 : ℝ) + k) := Real.sqrt_nonneg _
    gcongr
  -- the tail
  have hpi := inv_pi_pow_le 4
  have hh : (0 : ℝ) < (r.hn : ℝ) / r.hd := by positivity
  have hc : (0 : ℝ) < (r.cn : ℝ) / r.cd := by positivity
  have hLn : (0 : ℝ) < ((e.L : ℕ) : ℝ) * |(n : ℝ)| := by
    have : (n : ℝ) ≠ 0 := by
      have : n ≠ 0 := by omega
      exact_mod_cast this
    positivity
  have hnabs : |(n : ℝ)| = (e.N : ℝ) := by rw [← hn, natAbs_real]
  have htail : 4 / (5 * π ^ 4 * ((((r.hn : ℚ) / r.hd : ℚ)) : ℝ) * ((((r.cn : ℚ) / r.cd : ℚ)) : ℝ) *
      (((e.L : ℕ) : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8) ≤
      (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 4 * (4 * ((r.hd : ℝ) * r.cd) /
        (5 * ((r.hn : ℝ) * r.cn * (((e.L : ℝ) * e.N) * ((e.L : ℝ) * e.N)) * (64 * 64 * 8)))) := by
    rw [cast_q, cast_q, hnabs]
    have e1 : 4 / (5 * π ^ 4 * ((r.hn : ℝ) / r.hd) * ((r.cn : ℝ) / r.cd) * (((e.L : ℕ) : ℝ) * e.N) ^ 2 * 64 ^ 2 * 8) =
        (1 / π ^ 4) * (4 * ((r.hd : ℝ) * r.cd) /
          (5 * ((r.hn : ℝ) * r.cn * (((e.L : ℝ) * e.N) * ((e.L : ℝ) * e.N)) * (64 * 64 * 8)))) := by
      field_simp
    rw [e1]
    gcongr
  -- the rational check
  have hL0 : 0 < e.L := hL1
  have hN0 : 0 < e.N := hN1
  set V := qmul (2, 1) (qadd (a, Nat.pow D 3)
      (qmul (Nat.mul 4 (Nat.pow piDen 4), Nat.mul 5 (Nat.pow piLoN 4))
        (Nat.mul r.hd r.cd, Nat.mul (Nat.mul (Nat.mul r.hn r.cn) (Nat.mul (Nat.mul e.L e.N) (Nat.mul e.L e.N)))
          (Nat.mul (Nat.mul 64 64) 8)))) with hV
  have hYpos : 0 < (qmul (Nat.mul 4 (Nat.pow piDen 4), Nat.mul 5 (Nat.pow piLoN 4))
        (Nat.mul r.hd r.cd, Nat.mul (Nat.mul (Nat.mul r.hn r.cn) (Nat.mul (Nat.mul e.L e.N) (Nat.mul e.L e.N)))
          (Nat.mul (Nat.mul 64 64) 8))).2 := by
    apply qmul_pos
    · simp only [eM, eP]; norm_num [piLoN]
    · simp only [eM]
      exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hhn hcn) (Nat.mul_pos (Nat.mul_pos hL0 hN0) (Nat.mul_pos hL0 hN0)))
        (by norm_num)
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
      (((piDen : ℕ) : ℝ) / (piLoN : ℕ)) ^ 4 * (4 * ((r.hd : ℝ) * r.cd) /
        (5 * ((r.hn : ℝ) * r.cn * (((e.L : ℝ) * e.N) * ((e.L : ℝ) * e.N)) * (64 * 64 * 8))))) := by
    rw [hV, qv_mul, qv_add hD3 hYpos, qv_mul]
    unfold qv; simp only [eM, eP]; push_cast; ring
  -- conclude
  have hS0 : 0 ≤ ∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) *
        |coef (((r.wn : ℚ) / r.wd : ℚ) : ℝ) (((r.hn : ℚ) / r.hd : ℚ) : ℝ) ((k : ℤ) * n)| *
        |coef (((r.pn : ℚ) / r.pd : ℚ) : ℝ) (((r.cn : ℚ) / r.cd : ℚ) : ℝ) ((k : ℤ) * (e.L : ℤ))| := by
    apply Finset.sum_nonneg; intro k _; positivity
  set LHS := 2 * (∑ k ∈ Icc (1 : ℕ) 64, Real.sqrt (k : ℝ) *
        |coef (((r.wn : ℚ) / r.wd : ℚ) : ℝ) (((r.hn : ℚ) / r.hd : ℚ) : ℝ) ((k : ℤ) * n)| *
        |coef (((r.pn : ℚ) / r.pd : ℚ) : ℝ) (((r.cn : ℚ) / r.cd : ℚ) : ℝ) ((k : ℤ) * (e.L : ℤ))| +
      4 / (5 * π ^ 4 * ((((r.hn : ℚ) / r.hd : ℚ)) : ℝ) * ((((r.cn : ℚ) / r.cd : ℚ)) : ℝ) *
        (((e.L : ℕ) : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8)) with hLHS
  have hLV : LHS ≤ (qv V : ℝ) := by rw [hvV, hLHS]; linarith
  have hL0 : 0 ≤ LHS := by
    rw [hLHS]
    have : 0 ≤ 4 / (5 * π ^ 4 * ((((r.hn : ℚ) / r.hd : ℚ)) : ℝ) * ((((r.cn : ℚ) / r.cd : ℚ)) : ℝ) *
        (((e.L : ℕ) : ℝ) * |(n : ℝ)|) ^ 2 * 64 ^ 2 * 8) := by rw [cast_q, cast_q]; positivity
    linarith
  have hlt' : ((qv V : ℝ)) * (qv V : ℝ) < ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) ^ 2 * ((e.cap : ℝ) + 1) := by
    exact_mod_cast hlt
  have hmu0 : 0 ≤ ((((r.mu : ℚ) / Dq : ℚ)) : ℝ) := by unfold Dq; positivity
  have hsq1 := Real.sq_sqrt (show (0 : ℝ) ≤ (e.cap : ℝ) + 1 by positivity)
  have hsq0 := Real.sqrt_nonneg ((e.cap : ℝ) + 1)
  nlinarith [mul_nonneg hmu0 hsq0]

end F12S.R6.C69
