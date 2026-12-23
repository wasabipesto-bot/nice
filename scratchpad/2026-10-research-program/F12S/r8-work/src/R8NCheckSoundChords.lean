import R8NCheckSoundDirs
import R8NCheckSoundTab
import R6Check69SoundF

/-!
# Round 8, track N, leg N5: soundness of the NB checker, part `chords` (builder H)

`chords_soundN`: `chordsOKN sq64 tx ty r = true`, with the table facts of the address table (weight
`|coef w h ·|` of the row) and of the cell table (weight `Ycoef aNB`), the side facts and the certificates of
`Z₀`, gives `(decN pp r).chords`. Port of round 6's `chord_sound`/`chords_sound` (builder D) to box 64.
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

/-- the weight of a table at `(1+k)·s` -/
theorem tabN_str {c : ℤ → ℝ} {sq : List ℕ} (t : TabN) (ft : TabNF c sq t) (s : ℕ) (hs1 : 1 ≤ s) (hs : s ≤ 64)
    (k : ℕ) (hk : k < 64) :
    ∃ (h1 : s - 1 < t.st.length) (h2 : k < (t.st[s - 1]).length),
      c ((((1 + k) * s : ℕ)) : ℤ) ≤ ((t.st[s - 1])[k] : ℝ) / (D : ℕ) := by
  have h1 : s - 1 < t.st.length := by rw [ft.stlen]; omega
  obtain ⟨hl, hb⟩ := ft.str (s - 1) h1
  have h2 : k < (t.st[s - 1]).length := by rw [hl]; exact hk
  refine ⟨h1, h2, ?_⟩
  have := hb k h2
  rwa [show 1 + (s - 1) = s by omega] at this

theorem xw_decN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) :
    (decN pp r).xw = fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n| := by
  funext n; simp only [RowNB.xw, decN, cast_q]

theorem yw_decN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) : (decN pp r).yw = Ycoef aNB := rfl

theorem sDN_eq (r : RowNc) (h : r.b0 < r.S) :
    ((sDN r : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 = ((((r.S : ℚ) / Dq - (r.b0 : ℚ) / Dq : ℚ)) : ℝ) := by
  unfold sDN Dq
  simp only [eM, eS]
  rw [Nat.cast_mul, Nat.cast_sub h.le]
  push_cast
  have : ((D : ℕ) : ℝ) ≠ 0 := Dr_pos.ne'
  field_simp

/-- one direction of `chords` -/
theorem chord_soundN (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (sqx : List ℕ) (tx ty : TabN) (r : RowNc)
    (fx : TabNF (fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|) sqx tx)
    (fy : TabNF (Ycoef aNB) sqx ty)
    (hbS : r.b0 < r.S) (hZbig : 8192 < Z0N r) (hiZ : (1 : ℝ) / Real.sqrt (Z0N r : ℝ) ≤ (r.iZ : ℝ) / (D : ℕ))
    (e : Dir69) (hL1 : 1 ≤ e.L) (hL : e.L ≤ 64) (hN1 : 1 ≤ e.N) (hN : e.N ≤ 64) (C : ℕ)
    (h : chordOKN sq64 tx ty r (Z0N r) (sDN r) C e = true) (n : ℤ) (hn : n.natAbs = e.N) :
    let x : ℤ → ℝ := fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|
    let Z₀ : ℝ := (Z0N r : ℝ)
    let s : ℝ := ((((r.S : ℚ) / Dq - (r.b0 : ℚ) / Dq : ℚ)) : ℝ)
    let K := min (INB / e.L) (INB / n.natAbs)
    fPG x (Ycoef aNB) Z₀ s K e.L n.natAbs 0 ≤ ((((e.B : ℚ) / Dq : ℚ)) : ℝ) ∧
    fPG x (Ycoef aNB) Z₀ s K e.L n.natAbs ((1 / 2) * Real.logb 2 (Z₀ * (((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2))) ≤
      ((((e.B : ℚ) / Dq : ℚ)) : ℝ) + ((((C : ℚ) / Dq : ℚ)) : ℝ) * ((((e.ua : ℚ) / 512 : ℚ)) : ℝ) ∧
    0 < ((((e.ua : ℚ) / 512 : ℚ)) : ℝ) ∧
    ((((e.ua : ℚ) / 512 : ℚ)) : ℝ) ≤ (1 / 2) * Real.logb 2 (Z₀ * (((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2)) ∧
    0 ≤ (C : ℚ) / Dq ∧ (C : ℚ) / Dq ≤ (r.th : ℚ) / Dq := by
  intro x Z₀ s K
  have hZ : (8192 : ℝ) < Z₀ := by
    show (8192 : ℝ) < (Z0N r : ℝ); exact_mod_cast hZbig
  have hZp : (0 : ℝ) < Z₀ := by linarith
  have Dp := Dr_pos
  unfold sq64OK at hsq
  simp only [Bool.and_eq_true, Nat.beq_eq] at hsq
  obtain ⟨hsl, hsq⟩ := hsq
  rw [lenN_eq] at hsl
  unfold chordOKN at h
  simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at h
  obtain ⟨⟨h1, h2⟩, ⟨h3, h4, h5⟩, h6⟩ := h
  have hK : K = Nat.min (Nat.div 64 e.L) (Nat.div 64 e.N) := by
    show min (INB / e.L) (INB / n.natAbs) = _; rw [hn]; rfl
  have hK64 : K ≤ 64 := by rw [hK]; exact le_trans (Nat.min_le_left _ _) (Nat.div_le_self _ _)
  have hKL : K * e.L ≤ 64 := by
    rw [hK]; exact le_trans (Nat.mul_le_mul_right _ (Nat.min_le_left _ _)) (Nat.div_mul_le_self _ _)
  have hKN : K * e.N ≤ 64 := by
    rw [hK]; exact le_trans (Nat.mul_le_mul_right _ (Nat.min_le_right _ _)) (Nat.div_mul_le_self _ _)
  have hsD : ((sDN r : ℕ) : ℝ) / ((D : ℕ) : ℝ) ^ 2 = s := sDN_eq r hbS
  have hX : (0 : ℝ) < ((e.L * e.L + e.N * e.N : ℕ) : ℝ) := by
    have : 0 < e.L * e.L + e.N * e.N := by positivity
    exact_mod_cast this
  have hnsq : ((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2 = ((e.L * e.L + e.N * e.N : ℕ) : ℝ) := by
    rw [← hn]; push_cast [natAbs_real]; rw [abs_mul_abs_self]; ring
  have hterm : ∀ (t : ℝ) (cert : ℕ), (∀ k : ℕ, 1 ≤ k → k ≤ 64 →
        Real.sqrt ((k : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) ≤ (sq64[k - 1]! : ℝ) / (D : ℕ) * ((cert : ℝ) / (D : ℕ))) →
      fPG x (Ycoef aNB) Z₀ s K e.L n.natAbs t ≤
        (chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq64 cert (sDN r) : ℝ) /
          ((D : ℕ) : ℝ) ^ 4 := by
    intro t cert hc
    unfold fPG
    rw [show Icc 1 K = Ico 1 (1 + K) by ext x; simp; omega]
    apply chordSum_ge
    intro k hk
    obtain ⟨hx1, hx2, hx⟩ := tabN_str tx fx e.N hN1 hN k (by omega)
    obtain ⟨hy1, hy2, hy⟩ := tabN_str ty fy e.L hL1 hL k (by omega)
    simp only [eS, nthL_eq _ _ hx1, nthL_eq _ _ hy1]
    refine ⟨hx2, hy2, by omega, ?_⟩
    have hck := hc (1 + k) (by omega) (by omega)
    rw [show 1 + k - 1 = k by omega] at hck
    rw [List.getElem!_eq_getElem?_getD, List.getElem?_eq_getElem (by omega), Option.getD_some] at hck
    rw [hn]
    have hmax : max 0 (Real.sqrt (((1 + k : ℕ) : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) - s) ≤
        max 0 (((sq64[k] : ℝ) * cert - (sDN r : ℕ)) / ((D : ℕ) : ℝ) ^ 2) := by
      apply max_le_max le_rfl
      rw [sub_div, ← hsD]
      have : (sq64[k] : ℝ) * cert / ((D : ℕ) : ℝ) ^ 2 = (sq64[k] : ℝ) / (D : ℕ) * ((cert : ℝ) / (D : ℕ)) := by
        field_simp
      rw [this]; linarith
    have hmx0 : 0 ≤ max 0 (Real.sqrt (((1 + k : ℕ) : ℝ) / Z₀) * (2 : ℝ) ^ (t / 2) - s) := le_max_left _ _
    have hx0 : 0 ≤ x ((((1 + k) * e.N : ℕ)) : ℤ) := abs_nonneg _
    have hy0 : 0 ≤ Ycoef aNB ((((1 + k) * e.L : ℕ)) : ℤ) := Ycoef_nonneg aNB_pos aNB_lt.le _
    apply mul_le_mul _ hmax hmx0 (by positivity)
    apply mul_le_mul _ hy hy0 (by positivity)
    exact mul_le_mul le_rfl hx hx0 (by norm_num)
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · have := hterm 0 r.iZ (fun k hk1 hk2 => by
      rw [zero_div, Real.rpow_zero, mul_one, Real.sqrt_div' _ hZp.le, div_eq_mul_one_div]
      have hs := sqOKAux_sound sq64 1 hsq (k - 1) (by omega)
      rw [show 1 + (k - 1) = k by omega] at hs
      rw [List.getElem!_eq_getElem?_getD, List.getElem?_eq_getElem (by omega), Option.getD_some]
      exact mul_le_mul hs hiZ (by positivity) (by positivity))
    refine this.trans ?_
    rw [div_le_iff₀ (by positivity)]
    have : ((chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq64 r.iZ (sDN r) : ℕ) : ℝ) ≤
        ((e.B * Nat.pow D 3 : ℕ) : ℝ) := by rw [hK]; exact_mod_cast h1
    simp only [eP] at this; push_cast at this
    rw [cast_qD]
    field_simp
    nlinarith
  · have := hterm ((1 / 2) * Real.logb 2 (Z₀ * (((e.L : ℕ) : ℝ) ^ 2 + (n : ℝ) ^ 2))) e.cP (fun k hk1 hk2 => by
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
    have k2 : ((512 * chordSum K (nthL tx.st (Nat.sub e.N 1)) (nthL ty.st (Nat.sub e.L 1)) sq64 e.cP (sDN r) : ℕ) : ℝ) ≤
        (((512 * e.B + C * e.ua) * Nat.pow D 3 : ℕ) : ℝ) := by
      rw [hK]; simpa [eM, eA] using (Nat.cast_le (α := ℝ)).2 h2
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

theorem chordsAuxN_sound (sq : List ℕ) (tx ty : TabN) (r : RowNc) (Z0 s : ℕ) (i0 : ℕ) (l : List Dir69)
    (h : chordsAuxN sq tx ty r Z0 s i0 l = true) :
    ∀ (j : ℕ) (e : Dir69), l[j]? = some e → chordOKN sq tx ty r Z0 s (getC r.Cpk (i0 + j)) e = true := by
  induction l generalizing i0 with
  | nil => simp
  | cons a l ih =>
    simp only [chordsAuxN, Bool.and_eq_true] at h
    intro j e hj
    cases j with
    | zero => simp at hj; subst hj; simpa using h.1
    | succ j =>
      have := ih (Nat.add i0 1) h.2 j e (by simpa using hj)
      simpa [eA, show i0 + 1 + j = i0 + (j + 1) by omega] using this

-- **`chords`** from the Boolean check
set_option maxRecDepth 100000 in
theorem chords_soundN (pp : List (ℕ × ℕ × ℕ)) (sq64 : List ℕ) (hsq : sq64OK sq64 = true) (sqx : List ℕ)
    (tx ty : TabN) (r : RowNc)
    (fx : TabNF (fun n : ℤ => |coef ((r.wn : ℝ) / r.wd) ((r.hn : ℝ) / r.hd) n|) sqx tx)
    (fy : TabNF (Ycoef aNB) sqx ty)
    (hbS : r.b0 < r.S) (hZbig : 8192 < Z0N r) (hiZ : (1 : ℝ) / Real.sqrt (Z0N r : ℝ) ≤ (r.iZ : ℝ) / (D : ℕ))
    (hd : dirsEq r.dirs (primAllN 64) = true) (h3 : chordsOKN sq64 tx ty r = true) : (decN pp r).chords := by
  unfold chordsOKN at h3
  rw [forceN_eq, forceN_eq] at h3
  have hl := chordsAuxN_sound sq64 tx ty r _ _ 0 r.dirs h3
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, hL64, hN1, hN64, hB, hC, hU, -⟩ := find_decN pp r hd D hD
  have hc := hl j e hj
  rw [zero_add] at hc
  obtain ⟨c1, c2, c3, c4, c5, c6⟩ :=
    chord_soundN sq64 hsq sqx tx ty r fx fy hbS hZbig hiZ e hL1 hL64 hN1 hN64 _ hc D.2 hN.symm
  have hZ : ((decN pp r).Z₀ : ℝ) = (Z0N r : ℝ) := by rw [← Z0N_eqN]
  have hs : ((decN pp r).S : ℝ) - ((decN pp r).b₀ : ℝ) = ((((r.S : ℚ) / Dq - (r.b0 : ℚ) / Dq : ℚ)) : ℝ) := by
    show (((r.S : ℚ) / Dq : ℚ) : ℝ) - (((r.b0 : ℚ) / Dq : ℚ) : ℝ) = _
    push_cast; ring
  show fPG (decN pp r).xw (decN pp r).yw ((decN pp r).Z₀ : ℝ) (((decN pp r).S : ℝ) - ((decN pp r).b₀ : ℝ))
      (min (INB / D.1) (INB / D.2.natAbs)) D.1 D.2.natAbs 0 ≤ ((RowNB.Bd (decN pp r) D : ℚ) : ℝ) ∧ _
  rw [hZ, hs, hB, hC, hU, xw_decN, yw_decN]
  rw [← hL]
  exact ⟨c1, c2, c3, c4, c5, c6⟩

end F12S.R8.NC
