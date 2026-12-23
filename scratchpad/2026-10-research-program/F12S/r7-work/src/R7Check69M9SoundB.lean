import R7Check69M9SoundA
import R6Check69SoundE

/-!
# Round 7, leg 4: soundness of the row checker at `Mc`, part B: N3 (`Row.chordsM`) (builder F)

`chord_soundM` is builder D's `chord_sound` (`R6Check69SoundE`) with `Z₀ = Z0M Mc r` and the facts `N12M Mc` in place
of `Z0N r` and `N12` (text copied, only these two substitutions); `n3M_sound` assembles it over the box directions.
-/

set_option linter.unusedVariables false

namespace F12S.R7.C9

open F12S.R6 F12S.R6.Enc F12S.R6.C69 Real Finset

theorem chord_soundM (Mc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (tx ty : Tab69) (r : Row69)
    (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (h12 : N12M Mc pp r) (e : Dir69)
    (hL1 : 1 ≤ e.L) (hL : e.L ≤ 32) (hN1 : 1 ≤ e.N) (hN : e.N ≤ 32) (C : ℕ)
    (h : chordOK sq64 tx ty r (Z0M Mc r) (sD r) C e = true) (n : ℤ) (hn : n.natAbs = e.N) :
    let P := decP r
    let Z₀ : ℝ := (Z0M Mc r : ℝ)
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
    show (2048 : ℝ) < (Z0M Mc r : ℝ); exact_mod_cast h12.Z0big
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
        have k3 : ((e.L * e.L + e.N * e.N) * Nat.pow D 4 : ℕ) ≤ (Z0M Mc r * Nat.pow e.cP 4 : ℕ) := by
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
    have := logLoOK_sound 256 (Z0M Mc r * (e.L * e.L + e.N * e.N)) 1 e.ua (by norm_num) one_pos (by
      simpa [eM, eA] using h5)
    rw [hnsq]
    push_cast at this ⊢
    rw [div_one] at this
    show (e.ua : ℝ) / 512 ≤ 1 / 2 * Real.logb 2 ((Z0M Mc r : ℝ) * ((e.L : ℝ) * e.L + (e.N : ℝ) * e.N))
    linarith
  · exact div_nonneg (Nat.cast_nonneg _) Dq_pos.le
  · have : (C : ℚ) ≤ r.th := by exact_mod_cast h6
    exact div_le_div_of_nonneg_right this Dq_pos.le


theorem n3M_sound (Mc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (tx ty : Tab69)
    (r : Row69) (fx : TabFacts tx) (fy : TabFacts ty) (hm : tabsMatch tx ty r = true) (h12 : N12M Mc pp r)
    (hd : dirsEq r.dirs (primAll 32) = true) (h : n3OKM Mc sq64 tx ty r = true) :
    Row.chordsM Mc (decode pp r) := by
  unfold n3OKM at h
  rw [forceN_eq, forceN_eq] at h
  have hl := chordsAux_sound sq64 tx ty r _ _ 0 r.dirs h
  have hs : (((decode pp r).S : ℚ) : ℝ) - (((decode pp r).b₀ : ℚ) : ℝ) =
      ((((r.S : ℚ) / Dq - (r.b0 : ℚ) / Dq : ℚ)) : ℝ) := by
    simp only [decode]; push_cast; ring
  simp only [Row.chordsM]
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, hL32, hN1, hN32, hB, hC, hU, -⟩ := find_dec pp r hd D hD
  have hc := hl j e hj
  rw [zero_add] at hc
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ := chord_soundM Mc pp sq64 hsq tx ty r fx fy hm h12 e hL1 hL32 hN1 hN32
    (getC r.Cpk j) hc D.2 hN.symm
  rw [hB, hC, hU, ← Z0M_eq, hs, ← hL]
  exact ⟨c1, c2, c3, c4, c5, c6⟩

end F12S.R7.C9
