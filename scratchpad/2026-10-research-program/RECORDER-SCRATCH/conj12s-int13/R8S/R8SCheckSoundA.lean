import R8SCheck
import R8SDefs
import R6EncSound

/-!
# Round 8, leg S6: soundness of `check55`, part A (builder F): list lemmas, the tables, the square roots, the
central maxima, and the upper values of the seven series and of `b₂` (`R8SDefs`: `uU`, `u1U`, `CU`, `b0U`, `b1U`,
`b2`, `zc`) against the checker's rationals
-/

set_option linter.unusedVariables false

namespace F12S.R8.S.C55

open Real Finset F12S.R6.Enc

theorem fN_eq {α : Type} (n : ℕ) (k : ℕ → α) : fN n k = k n := by cases n <;> rfl
theorem fQ_eq {α : Type} (a : NQ) (k : NQ → α) : fQ a k = k a := by unfold fQ; rw [fN_eq, fN_eq]

/-! ## Lists -/

theorem lenL_eq {α : Type} (l : List α) : lenL l = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lenL, ih, eA]; ring

theorem sumL_eq (l : List ℕ) : sumL l = l.sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [sumL, ih, eA]

theorem takeN_eq (n : ℕ) (l : List ℕ) : takeN n l = l.take n := by
  induction n generalizing l with
  | zero => rfl
  | succ n ih => cases l with
    | nil => rfl
    | cons a l => simp [takeN, ih]

theorem dropN_eq (n : ℕ) (l : List ℕ) : dropN n l = l.drop n := by
  induction n generalizing l with
  | zero => rfl
  | succ n ih => cases l with
    | nil => rfl
    | cons a l => simp [dropN, ih]

theorem le_maxL (l : List ℕ) : ∀ x ∈ l, x ≤ maxL l := by
  induction l with
  | nil => simp
  | cons a l ih =>
    intro x hx
    simp only [maxL, Nat.max_def]
    rcases List.mem_cons.1 hx with rfl | hx
    · split_ifs <;> omega
    · have := ih x hx; split_ifs <;> omega

theorem zipMul_length (l m : List ℕ) : (zipMul l m).length = min l.length m.length := by
  induction l generalizing m with
  | nil => simp [zipMul]
  | cons a l ih => cases m with
    | nil => simp [zipMul]
    | cons b m => simp [zipMul, ih]

theorem zipMul_get (l m : List ℕ) (i : ℕ) (hl : i < l.length) (hm : i < m.length)
    (h : i < (zipMul l m).length) : (zipMul l m)[i] = l[i] * m[i] := by
  induction l generalizing m i with
  | nil => simp at hl
  | cons a l ih => cases m with
    | nil => simp at hm
    | cons b m => cases i with
      | zero => simp [zipMul, eM]
      | succ i => simp only [zipMul, List.getElem_cons_succ]; exact ih m i (by simpa using hl) (by simpa using hm) _

/-- a list bound pointwise against `f` gives the sum over `range` -/
theorem sum_range_le_list (c : ℝ) (hc : 0 < c) :
    ∀ (l : List ℕ) (f : ℕ → ℝ), (∀ i (hi : i < l.length), f i ≤ (l[i] : ℝ) / c) →
      ∑ i ∈ range l.length, f i ≤ (l.sum : ℝ) / c := by
  intro l
  induction l with
  | nil => intro f _; simp
  | cons a l ih =>
    intro f h
    rw [List.length_cons, Finset.sum_range_succ']
    have h0 := h 0 (by simp)
    have h1 := ih (fun i => f (i + 1)) (fun i hi => by
      have := h (i + 1) (by simp; omega); simpa only [List.getElem_cons_succ] using this)
    simp only [List.sum_cons, Nat.cast_add, add_div]
    simp at h0
    linarith

theorem sum_range_le_dot (c : ℝ) (hc : 0 < c) :
    ∀ (l m : List ℕ) (f : ℕ → ℝ), l.length ≤ m.length →
      (∀ i (hi : i < l.length) (hm : i < m.length), f i ≤ (l[i] : ℝ) * m[i] / c) →
      ∑ i ∈ range l.length, f i ≤ (dotL l m : ℝ) / c := by
  intro l
  induction l with
  | nil => intro m f _ _; simp [dotL]
  | cons a l ih =>
    intro m f hlm h
    cases m with
    | nil => simp at hlm
    | cons b m =>
      rw [List.length_cons, Finset.sum_range_succ']
      have h0 := h 0 (by simp) (by simp)
      have h1 := ih m (fun i => f (i + 1)) (by simp at hlm; omega)
        (fun i hi hm => by
          have := h (i + 1) (by simp; omega) (by simp; omega)
          simpa only [List.getElem_cons_succ] using this)
      simp only [dotL, eA, eM, Nat.cast_add, Nat.cast_mul, add_div]
      simp at h0
      linarith

/-- a list bounds a `sup'` over a range -/
theorem sup'_le_maxL (c : ℝ) (hc : 0 < c) (L : ℕ) (hL : 0 < L) (l : List ℕ) (hl : L ≤ l.length) (g : ℕ → ℝ)
    (h : ∀ i (hi : i < l.length), g i ≤ (l[i] : ℝ) / c) :
    (range L).sup' (Finset.nonempty_range_iff.mpr (by omega)) g ≤ (maxL (takeN L l) : ℝ) / c := by
  apply Finset.sup'_le
  intro j hj
  rw [mem_range] at hj
  refine (h j (by omega)).trans ?_
  apply div_le_div_of_nonneg_right _ hc.le
  have hm : l[j] ∈ takeN L l := by
    rw [takeN_eq]; exact List.mem_iff_getElem.2 ⟨j, by simp; omega, by simp⟩
  exact_mod_cast le_maxL _ _ hm

/-- the block maxima -/
theorem blk_le (c : ℝ) (hc : 0 < c) (L : ℕ) (hL : 0 < L) :
    ∀ (nb : ℕ) (l : List ℕ) (g : ℕ → ℝ), nb * L ≤ l.length → (∀ i (hi : i < l.length), g i ≤ (l[i] : ℝ) / c) →
      ∑ b ∈ range nb, (range L).sup' (Finset.nonempty_range_iff.mpr (by omega)) (fun j => g (L * b + j)) ≤
        (blkMaxSum L nb l : ℝ) / c := by
  intro nb
  induction nb with
  | zero => intro l g _ _; simp [blkMaxSum]
  | succ nb ih =>
    intro l g hlen h
    rw [Finset.sum_range_succ']
    have h0 := sup'_le_maxL c hc L hL l (by nlinarith) (fun j => g (L * 0 + j)) (fun i hi => by simpa using h i hi)
    have h1 := ih (l.drop L) (fun k => g (L + k))
      (by rw [List.length_drop]; have : (nb + 1) * L = nb * L + L := by ring
          omega)
      (fun i hi => by
        have := h (L + i) (by simp at hi; omega)
        simpa [List.getElem_drop] using this)
    have e : ∀ b, (range L).sup' (Finset.nonempty_range_iff.mpr (by omega)) (fun j => g (L * (b + 1) + j)) =
        (range L).sup' (Finset.nonempty_range_iff.mpr (by omega)) (fun j => g (L + (L * b + j))) := by
      intro b; congr 1; funext j; congr 1; ring
    simp only [e]
    simp only [blkMaxSum, eA, Nat.cast_add, add_div, dropN_eq]
    linarith

/-! ## Rationals -/

/-- the real value of a pair -/
noncomputable def vR (a : NQ) : ℝ := (a.1 : ℝ) / a.2

theorem vR_qa {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : vR (qa a b) = vR a + vR b := by
  unfold vR qa; simp only [eA, eM]
  have ha' : (a.2 : ℝ) ≠ 0 := by exact_mod_cast ha.ne'
  have hb' : (b.2 : ℝ) ≠ 0 := by exact_mod_cast hb.ne'
  push_cast; field_simp

theorem vR_qm (a b : NQ) : vR (qm a b) = vR a * vR b := by
  unfold vR qm; simp only [eM]; push_cast; rw [div_mul_div_comm]

theorem qa_pos {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : 0 < (qa a b).2 := Nat.mul_pos ha hb
theorem qm_pos {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) : 0 < (qm a b).2 := Nat.mul_pos ha hb

theorem qle_sound {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) (h : qle a b = true) : vR a ≤ vR b := by
  unfold qle at h; unfold vR
  rw [Nat.ble_eq, eM, eM] at h
  have ha' : (0 : ℝ) < a.2 := by exact_mod_cast ha
  have hb' : (0 : ℝ) < b.2 := by exact_mod_cast hb
  rw [div_le_div_iff₀ ha' hb']; exact_mod_cast h

theorem qlt_sound {a b : NQ} (ha : 0 < a.2) (hb : 0 < b.2) (h : qlt a b = true) : vR a < vR b := by
  unfold qlt at h; unfold vR
  rw [Nat.blt_eq, eM, eM] at h
  have ha' : (0 : ℝ) < a.2 := by exact_mod_cast ha
  have hb' : (0 : ℝ) < b.2 := by exact_mod_cast hb
  rw [div_lt_div_iff₀ ha' hb']; exact_mod_cast h

theorem vR_nonneg (a : NQ) : 0 ≤ vR a := by unfold vR; positivity

theorem Dr_pos : (0 : ℝ) < ((D : ℕ) : ℝ) := D_pos

theorem inv_pi2_le : 1 / π ^ 2 ≤ vR ipi2 := by
  unfold vR ipi2; simp only [eM]; push_cast
  have h1 : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have h2 : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  have hp := F12S.R6.Enc.pi_lo
  have hlo : (0 : ℝ) < ((piLoN : ℕ) : ℝ) / (piDen : ℕ) := by positivity
  have : ((piLoN : ℕ) : ℝ) / (piDen : ℕ) * (((piLoN : ℕ) : ℝ) / (piDen : ℕ)) ≤ π ^ 2 := by nlinarith
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  rw [div_mul_div_comm, div_le_iff₀ (by positivity)] at this
  nlinarith

theorem inv_pi_le : 1 / π ≤ ((piDen : ℕ) : ℝ) / (piLoN : ℕ) := by
  have h1 : (0 : ℝ) < (piDen : ℕ) := by norm_num [piDen]
  have h2 : (0 : ℝ) < (piLoN : ℕ) := by norm_num [piLoN]
  have hp := F12S.R6.Enc.pi_lo
  rw [div_lt_iff₀ h1] at hp
  rw [div_le_div_iff₀ Real.pi_pos h2]; linarith

/-! ## Tables and square roots -/

theorem xc_eq (a h : ℝ) (n : ℕ) : xc a h n = coefR a h n := by
  unfold xc coefR; rw [abs_mul]

theorem xc_nonneg (a h : ℝ) (hh : 0 ≤ h) (n : ℕ) : 0 ≤ xc a h n := by unfold xc; positivity

theorem colAux_sound (an ad hn hd : ℕ) (had : 0 < ad) (hhn : 0 < hn) (hhd : 0 < hd) :
    ∀ (l : List ℕ) (j0 : ℕ), 1 ≤ j0 → colAux an ad hn hd j0 l = true →
      ∀ i (hi : i < l.length), xc ((an : ℝ) / ad) ((hn : ℝ) / hd) (j0 + i) ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro j0 _ _ i hi; simp at hi
  | cons a l ih =>
    intro j0 hj0 h i hi
    simp only [colAux, Bool.and_eq_true, Nat.ble_eq, eM, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      rw [xc_eq]
      refine (coefU_le an ad hn hd j0 had hhn hhd (by omega)).trans ?_
      have Dp := Dr_pos
      have k : ((coefU an ad hn hd j0 : ℕ) : ℝ) ≤ (a : ℝ) * (D : ℕ) := by exact_mod_cast h.1
      rw [div_le_div_iff₀ (by positivity) Dp]
      nlinarith
    | succ i =>
      have := ih (j0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show j0 + 1 + i = j0 + (i + 1) by ring] using this

/-- the facts a checked table gives: `x_n ≤ xs[n−1]/D` for `n = 1 … 4096` -/
structure TabF (t : Tab55) : Prop where
  len : t.xs.length = 4096
  ad : 0 < t.ad
  hn : 0 < t.hn
  hd : 0 < t.hd
  col : ∀ i (hi : i < t.xs.length), xc ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) (i + 1) ≤ (t.xs[i] : ℝ) / (D : ℕ)

theorem tab_sound (t : Tab55) (h : tab55OK t = true) : TabF t := by
  unfold tab55OK at h
  simp only [Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at h
  obtain ⟨⟨h1, h2⟩, h3, h4, h5⟩ := h
  rw [lenL_eq] at h1
  refine ⟨h1, h3, h4, h5, fun i hi => ?_⟩
  have := colAux_sound _ _ _ _ h3 h4 h5 t.xs 1 le_rfl h2 i hi
  simpa [add_comm] using this

theorem sqAux_sound : ∀ (l : List ℕ) (j0 : ℕ), sqAux j0 l = true →
    ∀ i (hi : i < l.length), Real.sqrt (((j0 + i : ℕ) : ℝ)) ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro j0 _ i hi; simp at hi
  | cons a l ih =>
    intro j0 h i hi
    simp only [sqAux, Bool.and_eq_true, Nat.ble_eq, eM, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      have Dp := Dr_pos
      rw [le_div_iff₀ Dp, ← Real.sqrt_sq Dp.le, ← Real.sqrt_mul (by positivity)]
      rw [Real.sqrt_le_left (by positivity)]
      have : ((j0 * (D * D) : ℕ) : ℝ) ≤ ((a * a : ℕ) : ℝ) := by exact_mod_cast h.1
      push_cast at this; nlinarith
    | succ i =>
      have := ih (j0 + 1) h.2 i (by simp at hi; omega)
      simpa [show j0 + 1 + i = j0 + (i + 1) by ring] using this

structure SqF (sq : List ℕ) : Prop where
  len : sq.length = 4096
  bd : ∀ i (hi : i < sq.length), Real.sqrt (((i + 1 : ℕ) : ℝ)) ≤ (sq[i] : ℝ) / (D : ℕ)

theorem sq_sound (sq : List ℕ) (h : sq55OK sq = true) : SqF sq := by
  unfold sq55OK at h
  simp only [Bool.and_eq_true, Nat.beq_eq] at h
  rw [lenL_eq] at h
  exact ⟨h.1, fun i hi => by simpa [add_comm] using sqAux_sound sq 1 h.2 i hi⟩

/-! ## The norms `u`, `u₁` -/

theorem normU_pos (t : Tab55) (ft : TabF t) : 0 < (normU t).2 := by
  unfold normU ipi2; simp only [qa, qm, eM]
  have := ft.hn; have : 0 < D := by norm_num [D]
  have : 0 < piLoN := by norm_num [piLoN]
  positivity

theorem normU1_pos (sq : List ℕ) (t : Tab55) (ft : TabF t) : 0 < (normU1 sq t).2 := by
  unfold normU1 ipi2; simp only [qa, qm, eM]
  have := ft.hn; have : 0 < D := by norm_num [D]
  have : 0 < piLoN := by norm_num [piLoN]
  positivity

theorem tail_le (k : ℕ) (hk : 0 < k) (t : Tab55) (ft : TabF t) (m : ℕ) :
    (m : ℝ) / (π ^ 2 * ((t.hn : ℝ) / t.hd) * k) ≤ vR (qm ipi2 (Nat.mul m t.hd, Nat.mul t.hn k)) := by
  rw [vR_qm]
  have hn : (0 : ℝ) < t.hn := by exact_mod_cast ft.hn
  have hd : (0 : ℝ) < t.hd := by exact_mod_cast ft.hd
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  have e : (m : ℝ) / (π ^ 2 * ((t.hn : ℝ) / t.hd) * k) = 1 / π ^ 2 * vR (Nat.mul m t.hd, Nat.mul t.hn k) := by
    unfold vR; simp only [eM]; push_cast; field_simp
  rw [e]
  exact mul_le_mul_of_nonneg_right inv_pi2_le (vR_nonneg _)

theorem uU_le (t : Tab55) (ft : TabF t) :
    uU ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) ≤ vR (normU t) := by
  unfold uU normU
  have hd2 : 0 < (2 * t.hd * (t.hn * 4096) : ℕ) := by have := ft.hn; have := ft.hd; positivity
  rw [vR_qa (show 0 < D by norm_num [D]) (show 0 < Nat.mul (Nat.mul piLoN piLoN) (Nat.mul t.hn 4096) by
    have := ft.hn; simp only [eM]; norm_num [piLoN]; positivity)]
  have hs := sum_range_le_list ((D : ℕ) : ℝ) Dr_pos t.xs _ ft.col
  rw [ft.len] at hs
  have h1 : ∑ n ∈ range 4096, 2 * xc ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) (n + 1) ≤ vR (Nat.mul 2 (sumL t.xs), D) := by
    rw [← Finset.mul_sum]; unfold vR; simp only [eM, sumL_eq, Nat.cast_mul, Nat.cast_ofNat]
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left hs (by norm_num)
  have h2 := tail_le 4096 (by norm_num) t ft 2
  push_cast at h2
  linarith

theorem u1U_le (sq : List ℕ) (fs : SqF sq) (t : Tab55) (ft : TabF t) :
    u1U ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) ≤ vR (normU1 sq t) := by
  unfold u1U normU1
  rw [vR_qa (show 0 < Nat.mul D D by simp only [eM]; norm_num [D]) (show 0 < Nat.mul (Nat.mul piLoN piLoN) (Nat.mul t.hn 64) by
    have := ft.hn; simp only [eM]; norm_num [piLoN]; positivity)]
  have Dp := Dr_pos
  have hs := sum_range_le_dot (((D : ℕ) : ℝ) * (D : ℕ)) (by positivity) t.xs sq
    (fun n => √(((n + 1 : ℕ) : ℝ)) * xc ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) (n + 1))
    (by rw [ft.len, fs.len])
    (fun i hi hm => by
      have a1 := fs.bd i hm
      have a2 := ft.col i hi
      have : 0 ≤ xc ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) (i + 1) := xc_nonneg _ _ (by
        have := ft.hn; have := ft.hd; positivity) _
      calc √(((i + 1 : ℕ) : ℝ)) * xc ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) (i + 1)
          ≤ ((sq[i] : ℝ) / (D : ℕ)) * ((t.xs[i] : ℝ) / (D : ℕ)) :=
            mul_le_mul a1 a2 this (by positivity)
        _ = (t.xs[i] : ℝ) * sq[i] / (((D : ℕ) : ℝ) * (D : ℕ)) := by field_simp)
  rw [ft.len] at hs
  have h1 : ∑ n ∈ range 4096, 2 * √(((n + 1 : ℕ) : ℝ)) * xc ((t.an : ℝ) / t.ad) ((t.hn : ℝ) / t.hd) (n + 1) ≤
      vR (Nat.mul 2 (dotL t.xs sq), Nat.mul D D) := by
    simp only [mul_assoc]; rw [← Finset.mul_sum]; unfold vR; simp only [eM, Nat.cast_mul, Nat.cast_ofNat]
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left hs (by norm_num)
  have h2 := tail_le 64 (by norm_num) t ft 4
  push_cast at h2
  linarith

end F12S.R8.S.C55
