import R8SCheckSoundA

/-!
# Round 8, leg S6: soundness of `check55`, part B (builder F): the central maxima `zc`, and `CU`, `b0U`, `b1U`, `b2`
against the checker's rationals
-/

set_option linter.unusedVariables false

namespace F12S.R8.S.C55

open Real Finset F12S.R6.Enc

theorem piLoN_pos : 0 < piLoN := by norm_num [piLoN]

/-! ## The central maxima -/

theorem zAux_sound (n z4 : ℕ) : ∀ (l : List ℕ) (i0 : ℕ), zAux n z4 i0 l = true →
    ∀ k (hk : k < l.length), ((i0 + k) * (i0 + k) + n * n) * l[k] ^ 4 ≤ z4 := by
  intro l
  induction l with
  | nil => intro i0 _ k hk; simp at hk
  | cons a l ih =>
    intro i0 h k hk
    simp only [zAux, Bool.and_eq_true, Nat.ble_eq, eM, eA, eP] at h
    cases k with
    | zero => simpa using h.1
    | succ k =>
      have := ih (i0 + 1) h.2 k (by simp at hk; omega)
      simpa [show i0 + 1 + k = i0 + (k + 1) by ring] using this

theorem zsAux_sound (y24 : List ℕ) : ∀ (l : List ℕ) (n0 : ℕ), zsAux y24 n0 l = true →
    ∀ k (hk : k < l.length), (∀ i (hi : i < y24.length),
      ((1 + i) * (1 + i) + (n0 + k) * (n0 + k)) * y24[i] ^ 4 ≤ l[k] ^ 4) ∧
      (625 + (n0 + k) * (n0 + k)) * Y25 ^ 4 ≤ l[k] ^ 4 := by
  intro l
  induction l with
  | nil => intro n0 _ k hk; simp at hk
  | cons a l ih =>
    intro n0 h k hk
    simp only [zsAux, fN_eq, Bool.and_eq_true, Nat.ble_eq, eM, eA, eP] at h
    cases k with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      exact ⟨fun i hi => zAux_sound n0 (a ^ 4) y24 1 h.1.1 i hi, h.1.2⟩
    | succ k =>
      have := ih (n0 + 1) h.2 k (by simp at hk; omega)
      simpa [show n0 + 1 + k = n0 + (k + 1) by ring] using this

/-- `X·Y⁴ ≤ z⁴` gives `X^(1/4)·(Y/D) ≤ z/D` -/
theorem quarter_le (X Y z : ℕ) (h : X * Y ^ 4 ≤ z ^ 4) :
    ((X : ℝ)) ^ ((1 : ℝ) / 4) * ((Y : ℝ) / (D : ℕ)) ≤ (z : ℝ) / (D : ℕ) := by
  have Dp := Dr_pos
  set q : ℝ := ((X : ℝ)) ^ ((1 : ℝ) / 4) with hq
  have hq0 : 0 ≤ q := by positivity
  have hq4 : q ^ (4 : ℕ) = X := by
    rw [hq, show (1 : ℝ) / 4 = ((4 : ℕ) : ℝ)⁻¹ by norm_num]
    exact Real.rpow_inv_natCast_pow (by positivity) (by norm_num)
  rw [← mul_div_assoc, div_le_div_iff_of_pos_right Dp]
  by_contra hc
  push_neg at hc
  have := pow_lt_pow_left₀ hc (by positivity) (by norm_num : (4 : ℕ) ≠ 0)
  rw [mul_pow, hq4] at this
  have h' : ((X * Y ^ 4 : ℕ) : ℝ) ≤ ((z ^ 4 : ℕ) : ℝ) := by exact_mod_cast h
  push_cast at h'
  linarith

theorem Y25_bound : 1 / (25 * π) ≤ (Y25 : ℝ) / (D : ℕ) := by
  have Dp := Dr_pos
  have h1 : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  have hc := div_le_cdiv (Nat.mul piDen D) (Nat.mul 25 piLoN) (by simp only [eM]; norm_num [piLoN])
  have hpi := inv_pi_le
  unfold Y25
  rw [le_div_iff₀ Dp]
  simp only [eM, Nat.cast_mul] at hc
  have e : 1 / (25 * π) * (D : ℕ) = (1 / π) * (D : ℕ) / 25 := by ring
  rw [e]
  have : (1 / π) * (D : ℕ) / 25 ≤ ((piDen : ℕ) : ℝ) / (piLoN : ℕ) * (D : ℕ) / 25 := by gcongr
  refine this.trans (le_trans ?_ hc)
  apply le_of_eq; push_cast; field_simp

/-- `zc p c n ≤ zs[n − 1]/D` -/
theorem zc_le (ty : Tab55) (fy : TabF ty) (zs : List ℕ) (hzl : zs.length = 4096)
    (hz : zsAux (takeN 24 ty.xs) 1 zs = true) (k : ℕ) (hk : k < zs.length) :
    zc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (k + 1) ≤ (zs[k] : ℝ) / (D : ℕ) := by
  have Dp := Dr_pos
  obtain ⟨hy, h25⟩ := zsAux_sound _ zs 1 hz k hk
  unfold zc
  apply Finset.sup'_le
  intro i hi
  rw [mem_range] at hi
  have hX : (((i : ℝ) ^ 2 + (((k + 1 : ℕ) : ℝ)) ^ 2)) = (((i * i + (1 + k) * (1 + k) : ℕ) : ℝ)) := by
    push_cast; ring
  rw [hX]
  unfold yy
  split_ifs with h0 h24
  · rw [mul_zero]; positivity
  · have hil : i - 1 < (takeN 24 ty.xs).length := by rw [takeN_eq, List.length_take, fy.len]; omega
    have b1 := hy (i - 1) hil
    rw [show 1 + (i - 1) = i by omega] at b1
    have hti : (takeN 24 ty.xs)[i - 1] = ty.xs[i - 1]'(by rw [fy.len]; omega) := by
      simp [takeN_eq]
    have hil2 : i - 1 < ty.xs.length := by rw [fy.len]; omega
    rw [hti] at b1
    have q := quarter_le _ _ _ b1
    have xb := fy.col (i - 1) (by rw [fy.len]; omega)
    rw [show i - 1 + 1 = i by omega] at xb
    calc (((i * i + (1 + k) * (1 + k) : ℕ) : ℝ)) ^ ((1 : ℝ) / 4) * xc _ _ i
        ≤ (((i * i + (1 + k) * (1 + k) : ℕ) : ℝ)) ^ ((1 : ℝ) / 4) * ((ty.xs[i - 1] : ℝ) / (D : ℕ)) :=
          mul_le_mul_of_nonneg_left xb (by positivity)
      _ ≤ _ := q
  · have hi25 : i = 25 := by omega
    subst hi25
    have q := quarter_le _ _ _ h25
    calc (((25 * 25 + (1 + k) * (1 + k) : ℕ) : ℝ)) ^ ((1 : ℝ) / 4) * (1 / (25 * π))
        ≤ (((25 * 25 + (1 + k) * (1 + k) : ℕ) : ℝ)) ^ ((1 : ℝ) / 4) * ((Y25 : ℝ) / (D : ℕ)) :=
          mul_le_mul_of_nonneg_left Y25_bound (by positivity)
      _ ≤ _ := q

theorem zc_nonneg (p c : ℝ) (n : ℕ) : 0 ≤ zc p c n := by
  unfold zc
  refine le_trans ?_ (Finset.le_sup' _ (show 0 ∈ range 26 by simp))
  simp [yy]

/-! ## `CU` -/

theorem CU_le (sq : List ℕ) (tx ty : Tab55) (fx : TabF tx) (fy : TabF ty) (r : Row55c)
    (hm : tabsMatch tx ty r = true) (hzl : r.zs.length = 4096) (hz : zsAux (takeN 24 ty.xs) 1 r.zs = true)
    (hpd : 0 < r.pd) (hpp : r.pn ≤ r.pd) :
    CU ((tx.an : ℝ) / tx.ad) ((tx.hn : ℝ) / tx.hd) ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) ≤
      vR (cB sq tx ty r) := by
  have Dp := Dr_pos
  unfold tabsMatch at hm
  simp only [Bool.and_eq_true, Nat.beq_eq] at hm
  obtain ⟨⟨⟨hxw, hxwd⟩, hxh, hxhd⟩, ⟨hyw, hywd⟩, hyh, hyhd⟩ := hm
  unfold CU cB
  rw [vR_qa (show 0 < Nat.mul D D by simp only [eM]; norm_num [D])
    (by simp only [qm, ipi2, eM]; have := fx.hn; have := hpd; have := piLoN_pos; positivity)]
  have hs := sum_range_le_dot (((D : ℕ) : ℝ) * (D : ℕ)) (by positivity) tx.xs r.zs
    (fun n => xc ((tx.an : ℝ) / tx.ad) ((tx.hn : ℝ) / tx.hd) (n + 1) *
      zc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (n + 1))
    (by rw [fx.len, hzl])
    (fun i hi hm => by
      have a1 := fx.col i hi
      have a2 := zc_le ty fy r.zs hzl hz i hm
      calc xc ((tx.an : ℝ) / tx.ad) ((tx.hn : ℝ) / tx.hd) (i + 1) * zc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (i + 1)
          ≤ ((tx.xs[i] : ℝ) / (D : ℕ)) * ((r.zs[i] : ℝ) / (D : ℕ)) :=
            mul_le_mul a1 a2 (zc_nonneg _ _ _) (by positivity)
        _ = (tx.xs[i] : ℝ) * r.zs[i] / (((D : ℕ) : ℝ) * (D : ℕ)) := by field_simp)
  rw [fx.len] at hs
  have h1 : 2 * ∑ n ∈ range 4096, xc ((tx.an : ℝ) / tx.ad) ((tx.hn : ℝ) / tx.hd) (n + 1) *
      zc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (n + 1) ≤ vR (Nat.mul 2 (dotL tx.xs r.zs), Nat.mul D D) := by
    unfold vR; simp only [eM, Nat.cast_mul, Nat.cast_ofNat]
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left hs (by norm_num)
  -- the tail
  have hn : (0 : ℝ) < tx.hn := by exact_mod_cast fx.hn
  have hd : (0 : ℝ) < tx.hd := by exact_mod_cast fx.hd
  have hpdR : (0 : ℝ) < r.pd := by exact_mod_cast hpd
  rw [vR_qm, vR_qm, vR_qm]
  have hmin : min ((ty.an : ℝ) / ty.ad) (1 - (ty.an : ℝ) / ty.ad) = vR (Nat.min r.pn (Nat.sub r.pd r.pn), r.pd) := by
    have hmn : Nat.min r.pn (Nat.sub r.pd r.pn) = min r.pn (r.pd - r.pn) := rfl
    unfold vR
    dsimp only
    rw [hmn, Nat.cast_min, Nat.cast_sub hpp, hyw, hywd, ← min_div_div_right hpdR.le, sub_div, div_self hpdR.ne']
  have htail : 4 / (π ^ 2 * ((tx.hn : ℝ) / tx.hd) * 64) ≤ vR ipi2 * vR (Nat.mul 4 tx.hd, Nat.mul tx.hn 64) := by
    have e : 4 / (π ^ 2 * ((tx.hn : ℝ) / tx.hd) * 64) = 1 / π ^ 2 * vR (Nat.mul 4 tx.hd, Nat.mul tx.hn 64) := by
      unfold vR; simp only [eM]; push_cast; field_simp
    rw [e]; exact mul_le_mul_of_nonneg_right inv_pi2_le (vR_nonneg _)
  have hk : (1 + (40 : ℝ) ^ 2 / 4096 ^ 2) = vR (Nat.add 16777216 1600, 16777216) := by
    unfold vR; simp only [eA]; norm_num
  rw [hmin, hk]
  have h0 : 0 ≤ vR (Nat.min r.pn (Nat.sub r.pd r.pn), r.pd) * vR (Nat.add 16777216 1600, 16777216) := by
    have := vR_nonneg (Nat.min r.pn (Nat.sub r.pd r.pn), r.pd)
    have := vR_nonneg (Nat.add 16777216 1600, 16777216)
    positivity
  have := mul_le_mul_of_nonneg_right htail h0
  linarith

/-! ## `b0U`, `b1U`, `b2` -/

theorem b0U_le (ty : Tab55) (fy : TabF ty) :
    b0U ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) ≤ vR (b0B ty) := by
  have Dp := Dr_pos
  unfold b0U b0B
  rw [vR_qa (show 0 < D by norm_num [D])
    (by simp only [qm, ipi2, eM]; have := fy.hn; have := piLoN_pos; positivity)]
  have hb := blk_le ((D : ℕ) : ℝ) Dp 80 (by norm_num) 50 (dropN 40 ty.xs)
    (fun k => xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + k + 1))
    (by rw [dropN_eq, List.length_drop, fy.len]; norm_num)
    (fun i hi => by
      have hi' : 40 + i < ty.xs.length := by rw [dropN_eq, List.length_drop] at hi; omega
      have := fy.col (40 + i) hi'
      have e : (dropN 40 ty.xs)[i] = ty.xs[40 + i] := by simp [dropN_eq, List.getElem_drop]
      rw [e]; simpa using this)
  have e1 : (∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + 80 * b + l + 1))) =
      ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun j => xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + (80 * b + j) + 1)) := by
    apply Finset.sum_congr rfl; intro b _; simp only [Nat.add_assoc]
  rw [e1]
  have hn : (0 : ℝ) < ty.hn := by exact_mod_cast fy.hn
  have hd : (0 : ℝ) < ty.hd := by exact_mod_cast fy.hd
  have htail : (1 + 4040 / 80) / (π ^ 2 * ((ty.hn : ℝ) / ty.hd) * 4040 ^ 2) ≤
      vR (qm ipi2 (Nat.mul 4120 ty.hd, Nat.mul (Nat.mul 80 ty.hn) 16321600)) := by
    rw [vR_qm]
    have e : (1 + 4040 / 80) / (π ^ 2 * ((ty.hn : ℝ) / ty.hd) * 4040 ^ 2) =
        1 / π ^ 2 * vR (Nat.mul 4120 ty.hd, Nat.mul (Nat.mul 80 ty.hn) 16321600) := by
      unfold vR; simp only [eM]; push_cast; field_simp; ring
    rw [e]; exact mul_le_mul_of_nonneg_right inv_pi2_le (vR_nonneg _)
  have hv : vR (blkMaxSum 80 50 (dropN 40 ty.xs), D) = (blkMaxSum 80 50 (dropN 40 ty.xs) : ℝ) / (D : ℕ) := by
    unfold vR; dsimp only
  rw [hv]
  linarith

theorem b1U_le (sq : List ℕ) (fs : SqF sq) (ty : Tab55) (fy : TabF ty) :
    b1U ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) ≤ vR (b1B sq ty) := by
  have Dp := Dr_pos
  unfold b1U b1B
  rw [vR_qa (show 0 < Nat.mul D D by simp only [eM]; norm_num [D])
    (by simp only [qm, ipi2, eM]; have := fy.hn; have := piLoN_pos; positivity)]
  have hzl : (zipMul ty.xs sq).length = 4096 := by simp [zipMul_length, fy.len, fs.len]
  have hb := blk_le (((D : ℕ) : ℝ) * (D : ℕ)) (by positivity) 80 (by norm_num) 50 (dropN 40 (zipMul ty.xs sq))
    (fun k => √((40 + k + 1 : ℕ) : ℝ) * xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + k + 1))
    (by rw [dropN_eq, List.length_drop, hzl]; norm_num)
    (fun i hi => by
      have hi' : 40 + i < ty.xs.length := by rw [dropN_eq, List.length_drop, hzl] at hi; rw [fy.len]; omega
      have hs' : 40 + i < sq.length := by rw [fs.len]; rw [← fy.len]; exact hi'
      have a1 := fy.col (40 + i) hi'
      have a2 := fs.bd (40 + i) hs'
      have e : (dropN 40 (zipMul ty.xs sq))[i] = ty.xs[40 + i] * sq[40 + i] := by
        simp only [dropN_eq, List.getElem_drop]
        exact zipMul_get _ _ _ hi' hs' _
      rw [e]
      have x0 : 0 ≤ xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + i + 1) :=
        xc_nonneg _ _ (by positivity) _
      calc √((40 + i + 1 : ℕ) : ℝ) * xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + i + 1)
          ≤ ((sq[40 + i] : ℝ) / (D : ℕ)) * ((ty.xs[40 + i] : ℝ) / (D : ℕ)) :=
            mul_le_mul a2 a1 x0 (by positivity)
        _ = ((ty.xs[40 + i] * sq[40 + i] : ℕ) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by push_cast; field_simp)
  have e1 : (∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun l => √((40 + 80 * b + l + 1 : ℕ) : ℝ) * xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + 80 * b + l + 1))) =
      ∑ b ∈ range 50, (range 80).sup' (Finset.nonempty_range_iff.mpr (by norm_num))
      (fun j => √((40 + (80 * b + j) + 1 : ℕ) : ℝ) * xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (40 + (80 * b + j) + 1)) := by
    apply Finset.sum_congr rfl; intro b _; simp only [Nat.add_assoc]
  rw [e1]
  have hn : (0 : ℝ) < ty.hn := by exact_mod_cast fy.hn
  have hd : (0 : ℝ) < ty.hd := by exact_mod_cast fy.hd
  have htail : (1 + 2 * 4040 / 80) / (π ^ 2 * ((ty.hn : ℝ) / ty.hd) * 4040 * 63) ≤
      vR (qm ipi2 (Nat.mul 8160 ty.hd, Nat.mul (Nat.mul 80 ty.hn) 254520)) := by
    rw [vR_qm]
    have e : (1 + 2 * 4040 / 80) / (π ^ 2 * ((ty.hn : ℝ) / ty.hd) * 4040 * 63) =
        1 / π ^ 2 * vR (Nat.mul 8160 ty.hd, Nat.mul (Nat.mul 80 ty.hn) 254520) := by
      unfold vR; simp only [eM]; push_cast; field_simp; ring
    rw [e]; exact mul_le_mul_of_nonneg_right inv_pi2_le (vR_nonneg _)
  have hv : vR (blkMaxSum 80 50 (dropN 40 (zipMul ty.xs sq)), Nat.mul D D) =
      (blkMaxSum 80 50 (dropN 40 (zipMul ty.xs sq)) : ℝ) / (((D : ℕ) : ℝ) * (D : ℕ)) := by
    unfold vR; dsimp only; rw [eM, Nat.cast_mul]
  rw [hv]
  linarith

theorem b2_le (ty : Tab55) (fy : TabF ty) :
    b2 ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) ≤ vR (b2B ty) := by
  unfold b2 b2B
  exact sup'_le_maxL _ Dr_pos 40 (by norm_num) ty.xs (by rw [fy.len]; norm_num)
    (fun l => xc ((ty.an : ℝ) / ty.ad) ((ty.hn : ℝ) / ty.hd) (l + 1)) fy.col

end F12S.R8.S.C55
