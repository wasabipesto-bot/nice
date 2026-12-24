import R6Check69SoundD

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part E: N3 (`Row.chords`)
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

theorem cast_tsub_eq_max (a b : ℕ) : ((a - b : ℕ) : ℝ) = max 0 ((a : ℝ) - b) := by
  rcases le_total b a with h | h
  · rw [Nat.cast_sub h, max_eq_right (by have : (b : ℝ) ≤ a := by exact_mod_cast h
                                         linarith)]
  · rw [Nat.sub_eq_zero_of_le h, max_eq_left (by have : (a : ℝ) ≤ b := by exact_mod_cast h
                                                 linarith)]; simp

/-- `chordSum` against a `Finset` sum -/
theorem chordSum_ge (F : ℕ → ℝ) (e s : ℕ) :
    ∀ (K : ℕ) (la lb lc : List ℕ) (j0 : ℕ),
      (∀ k, k < K → ∃ (ha : k < la.length) (hb : k < lb.length) (hc : k < lc.length),
        F (j0 + k) ≤ 2 * ((la[k] : ℝ) / (D : ℕ)) * ((lb[k] : ℝ) / (D : ℕ)) *
          max 0 (((lc[k] : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2)) →
      ∑ k ∈ Ico j0 (j0 + K), F k ≤ (chordSum K la lb lc e s : ℝ) / ((D : ℕ) : ℝ) ^ 4 := by
  intro K
  induction K with
  | zero => intro la lb lc j0 _; simp [chordSum]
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
      simp only [chordSum, eA, eM, eS]
      push_cast
      rw [cast_tsub_eq_max]
      push_cast
      simp only [add_zero, List.getElem_cons_zero] at h0
      have Dp := Dr_pos
      have e1 : (2 * (x : ℝ) * y * max 0 ((z : ℝ) * e - s) + (chordSum K la lb lc e s : ℝ)) / ((D : ℕ) : ℝ) ^ 4 =
          2 * ((x : ℝ) / (D : ℕ)) * ((y : ℝ) / (D : ℕ)) * max 0 (((z : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2) +
            (chordSum K la lb lc e s : ℝ) / ((D : ℕ) : ℝ) ^ 4 := by
        have hm : max 0 (((z : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2) = max 0 ((z : ℝ) * e - s) / ((D : ℕ) : ℝ) ^ 2 := by
          rw [← max_div_div_right (by positivity), zero_div]
        rw [hm]
        field_simp
      rw [e1]; linarith

theorem sD_eq (r : Row69) (h : r.b0 < r.S) :
    ((sD r : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 = ((((r.S : ℚ) / Dq - (r.b0 : ℚ) / Dq : ℚ)) : ℝ) := by
  unfold sD Dq
  simp only [eM, eS]
  rw [Nat.cast_mul, Nat.cast_sub h.le]
  push_cast
  have : ((D : ℕ) : ℝ) ≠ 0 := Dr_pos.ne'
  field_simp

/-- `2^(U/2)` at `U = ½ log₂ X` is `X^(1/4)` -/
theorem two_rpow_half_logb (X : ℝ) (hX : 0 < X) : (2 : ℝ) ^ (((1 / 2) * Real.logb 2 X) / 2) = X ^ (1 / 4 : ℝ) := by
  rw [show ((1 / 2) * Real.logb 2 X) / 2 = Real.logb 2 X * (1 / 4) by ring, Real.rpow_mul (by norm_num),
    Real.rpow_logb (by norm_num) (by norm_num) hX]

/-- `√(k/Z) · (Z M)^(1/4) = √k · (M/Z)^(1/4)` -/
theorem sqrt_mul_quarter (k Z M : ℝ) (hk : 0 ≤ k) (hZ : 0 < Z) (hM : 0 ≤ M) :
    Real.sqrt (k / Z) * (Z * M) ^ (1 / 4 : ℝ) = Real.sqrt k * (M / Z) ^ (1 / 4 : ℝ) := by
  rw [Real.sqrt_div' _ hZ.le, Real.mul_rpow hZ.le hM, Real.div_rpow hM hZ.le, Real.sqrt_eq_rpow, Real.sqrt_eq_rpow]
  have hz2 : Z ^ (1 / 2 : ℝ) = Z ^ (1 / 4 : ℝ) * Z ^ (1 / 4 : ℝ) := by
    rw [← Real.rpow_add hZ]; norm_num
  have hz4 : 0 < Z ^ (1 / 4 : ℝ) := Real.rpow_pos_of_pos hZ _
  rw [hz2]
  field_simp

/-- one direction of N3 -/
theorem chord_sound (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (tx ty : Tab69) (r : Row69)
    (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (h12 : N12 pp r) (e : Dir69)
    (hL1 : 1 ≤ e.L) (hL : e.L ≤ 32) (hN1 : 1 ≤ e.N) (hN : e.N ≤ 32) (C : ℕ)
    (h : chordOK sq64 tx ty r (Z0N r) (sD r) C e = true) (n : ℤ) (hn : n.natAbs = e.N) :
    let P := decP r
    let Z₀ : ℝ := (Z0N r : ℝ)
    let s : ℝ := ((((r.S : ℚ) / Dq - (r.b0 : ℚ) / Dq : ℚ)) : ℝ)
    let K := min (I₀ / e.L) (I₀ / n.natAbs)
    fP P Z₀ s K e.L n.natAbs 0 ≤ ((((e.B : ℚ) / Dq : ℚ)) : ℝ) ∧
    fP P Z₀ s K e.L n.natAbs ((1 / 2) * Real.logb 2 (Z₀ * (((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2))) ≤
      ((((e.B : ℚ) / Dq : ℚ)) : ℝ) + ((((C : ℚ) / Dq : ℚ)) : ℝ) * ((((e.ua : ℚ) / 512 : ℚ)) : ℝ) ∧
    0 < ((((e.ua : ℚ) / 512 : ℚ)) : ℝ) ∧
    ((((e.ua : ℚ) / 512 : ℚ)) : ℝ) ≤ (1 / 2) * Real.logb 2 (Z₀ * (((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2)) ∧
    0 ≤ (C : ℚ) / Dq ∧ (C : ℚ) / Dq ≤ (r.th : ℚ) / Dq := by
  intro P Z₀ s K
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := h12.pos
  have hZ : (2048 : ℝ) < Z₀ := by
    show (2048 : ℝ) < (Z0N r : ℝ); exact_mod_cast h12.Z0big
  have hZp : (0 : ℝ) < Z₀ := by linarith
  have Dp := Dr_pos
  unfold tabsMatch at hm
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm
  unfold sq64OK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hsl, hsq⟩ := hsq
  rw [lenN_eq] at hsl
  unfold chordOK at h
  simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at h
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4, h5⟩, h6⟩ := h
  have hK : K = Nat.min (Nat.div 32 e.L) (Nat.div 32 e.N) := by
    show min (I₀ / e.L) (I₀ / n.natAbs) = _; rw [hn]; rfl
  have hK32 : K ≤ 32 := by rw [hK]; exact le_trans (Nat.min_le_left _ _) (Nat.div_le_self _ _)
  have hsD : ((sD r : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 = s := sD_eq r h12.b0S
  have hX : (0 : ℝ) < ((e.L * e.L + e.N * e.N : ℕ) : ℝ) := by
    have : 0 < e.L * e.L + e.N * e.N := by positivity
    exact_mod_cast this
  have hnsq : ((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2 = ((e.L * e.L + e.N * e.N : ℕ) : ℝ) := by
    rw [← hn]; push_cast [natAbs_real]; rw [abs_mul_abs_self]; ring
  -- the summands, against the strided lists
  have hterm : ∀ (t : ℝ) (cert : ℕ), (∀ k : ℕ, 1 ≤ k → k ≤ 32 →
        Real.sqrt ((k : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) ≤ (sq64[k - 1]! : ℝ) / (D : ℕ) * ((cert : ℝ) / (D : ℕ))) →
      fP P Z₀ s K e.L n.natAbs t ≤
        (chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq64 cert (sD r) : ℝ) /
          ((D : ℕ) : ℝ) ^ 4 := by
    intro t cert hc
    unfold fP
    rw [show Icc 1 K = Ico 1 (1 + K) by ext x; simp; omega]
    apply chordSum_ge
    intro k hk
    obtain ⟨hx1, hx2, hx⟩ := tab_str tx fx e.N hN1 hN k (by omega) (e.N : ℤ) (by simp)
    obtain ⟨hy1, hy2, hy⟩ := tab_str ty fy e.L hL1 hL k (by omega) (e.L : ℤ) (by simp)
    simp only [eS, nthL_eq _ _ hx1, nthL_eq _ _ hy1]
    refine ⟨hx2, hy2, by omega, ?_⟩
    have hck := hc (1 + k) (by omega) (by omega)
    rw [show 1 + k - 1 = k by omega] at hck
    rw [List.getElem!_eq_getElem?_getD, List.getElem?_eq_getElem (by omega), Option.getD_some] at hck
    have ex : ((((1 + k) * e.N : ℕ)) : ℤ) = ((1 + k : ℕ) : ℤ) * (e.N : ℤ) := by push_cast; ring
    have ey : ((((1 + k) * e.L : ℕ)) : ℤ) = ((1 + k : ℕ) : ℤ) * (e.L : ℤ) := by push_cast; ring
    rw [hn, ex, ey]
    simp only [P, decP]
    rw [cast_q, cast_q, cast_q, cast_q, ← hxw, ← hxwd, ← hxh, ← hxhd, ← hyw, ← hywd, ← hyh, ← hyhd]
    have hmax : max 0 (Real.sqrt (((1 + k : ℕ) : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) - s) ≤
        max 0 (((sq64[k] : ℝ) * cert - (sD r : ℕ)) / ((D : ℕ) : ℝ) ^ 2) := by
      apply max_le_max le_rfl
      rw [sub_div, ← hsD]
      have : (sq64[k] : ℝ) * cert / ((D : ℕ) : ℝ) ^ 2 = (sq64[k] : ℝ) / (D : ℕ) * ((cert : ℝ) / (D : ℕ)) := by
        field_simp
      rw [this]; linarith
    have hmx0 : 0 ≤ max 0 (Real.sqrt (((1 + k : ℕ) : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) - s) := le_max_left _ _
    gcongr
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- at 0
    have := hterm 0 r.iZ (fun k hk1 hk2 => by
      rw [zero_div, Real.rpow_zero, mul_one, Real.sqrt_div' _ hZp.le, div_eq_mul_one_div]
      have hs := sqOKAux_sound sq64 1 hsq (k - 1) (by omega)
      rw [show 1 + (k - 1) = k by omega] at hs
      rw [List.getElem!_eq_getElem?_getD, List.getElem?_eq_getElem (by omega), Option.getD_some]
      exact mul_le_mul hs h12.iZ (by positivity) (by positivity))
    refine this.trans ?_
    rw [div_le_iff₀ (by positivity)]
    have : ((chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq64 r.iZ (sD r) : ℕ) : ℝ) ≤
        ((e.B * Nat.pow D 3 : ℕ) : ℝ) := by rw [hK]; exact_mod_cast h1
    simp only [eP] at this; push_cast at this
    rw [cast_qD]
    field_simp
    nlinarith
  · -- at U
    have := hterm ((1 / 2) * Real.logb 2 (Z₀ * (((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2))) e.cP (fun k hk1 hk2 => by
      rw [two_rpow_half_logb _ (by rw [hnsq]; positivity), hnsq,
        sqrt_mul_quarter _ _ _ (by positivity) hZp hX.le]
      have hs := sqOKAux_sound sq64 1 hsq (k - 1) (by omega)
      rw [show 1 + (k - 1) = k by omega] at hs
      rw [List.getElem!_eq_getElem?_getD, List.getElem?_eq_getElem (by omega), Option.getD_some]
      have hc : (((e.L * e.L + e.N * e.N : ℕ) : ℝ) / Z₀) ^ (1 / 4 : ℝ) ≤ (e.cP : ℝ) / (D : ℕ) := by
        have k3 : ((e.L * e.L + e.N * e.N) * Nat.pow D 4 : ℕ) ≤ (Z0N r * Nat.pow e.cP 4 : ℕ) := by
          simpa [eM, eA] using h3
        have k3' : (((e.L * e.L + e.N * e.N : ℕ) : ℝ)) * ((D : ℕ) : ℝ) ^ 4 ≤ Z₀ * (e.cP : ℝ) ^ 4 := by
          have := (Nat.cast_le (α := ℝ)).2 k3; simp only [eP] at this; push_cast at this ⊢; linarith
        have hcp : 0 ≤ (e.cP : ℝ) / (D : ℕ) := by positivity
        have h4' : ((e.L * e.L + e.N * e.N : ℕ) : ℝ) / Z₀ ≤ ((e.cP : ℝ) / (D : ℕ)) ^ (4 : ℕ) := by
          rw [div_pow, div_le_div_iff₀ hZp (by positivity)]; linarith
        have e4 : (1 / 4 : ℝ) = ((4 : ℕ) : ℝ)⁻¹ := by norm_num
        rw [e4]
        exact le_trans (Real.rpow_le_rpow (by positivity) h4' (by positivity))
          (le_of_eq (Real.pow_rpow_inv_natCast hcp (by norm_num)))
      exact mul_le_mul hs hc (by positivity) (by positivity))
    refine this.trans ?_
    have k2 : ((512 * chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq64 e.cP (sD r) : ℕ) : ℝ) ≤
        (((512 * e.B + C * e.ua) * Nat.pow D 3 : ℕ) : ℝ) := by rw [hK]; simpa [eM, eA] using (Nat.cast_le (α := ℝ)).2 h2
    simp only [eP] at k2; push_cast at k2
    rw [cast_qD, cast_qD]
    push_cast
    rw [div_le_iff₀ (by positivity)]
    have e1 : ((e.B : ℝ) / (D : ℕ) + (C : ℝ) / (D : ℕ) * ((e.ua : ℝ) / 512)) * ((D : ℕ) : ℝ) ^ 4 =
        ((512 * (e.B : ℝ) + C * e.ua) * ((D : ℕ) : ℝ) ^ 3) / 512 := by field_simp
    rw [e1]; linarith
  · have : (0 : ℝ) < e.ua := by exact_mod_cast h4
    push_cast; exact div_pos this (by norm_num)
  · push_cast
    have := logLoOK_sound 256 (Z0N r * (e.L * e.L + e.N * e.N)) 1 e.ua (by norm_num) one_pos (by
      simpa [eM, eA] using h5)
    rw [hnsq]
    push_cast at this ⊢
    rw [div_one] at this
    show (e.ua : ℝ) / 512 ≤ 1 / 2 * Real.logb 2 ((Z0N r : ℝ) * ((e.L : ℝ) * e.L + (e.N : ℝ) * e.N))
    linarith
  · exact div_nonneg (Nat.cast_nonneg _) Dq_pos.le
  · have : (C : ℚ) ≤ r.th := by exact_mod_cast h6
    exact div_le_div_of_nonneg_right this Dq_pos.le

end F12S.R6.C69
