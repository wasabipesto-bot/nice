import R6Check69SoundB

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part C

The coefficient tables (`tabOK`), the square-root list (`sqOK`), and list sums against `Finset` sums.
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

/-! ## List lemmas -/

theorem lenN_eq {α : Type} (l : List α) : lenN l = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [lenN, ih, eA]; ring

theorem sumL_eq (l : List ℕ) : sumL l = l.sum := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [sumL, ih, eA]

/-- a list bound pointwise against `f` on consecutive indices gives the `Finset` sum -/
theorem sum_le_list (f : ℕ → ℝ) (c : ℝ) (hc : 0 < c) :
    ∀ (l : List ℕ) (j0 : ℕ), (∀ i (hi : i < l.length), f (j0 + i) ≤ (l[i] : ℝ) / c) →
      ∑ j ∈ Ico j0 (j0 + l.length), f j ≤ (l.sum : ℝ) / c := by
  intro l
  induction l with
  | nil => intro j0 _; simp
  | cons a l ih =>
    intro j0 h
    rw [List.length_cons, show j0 + (l.length + 1) = (j0 + 1) + l.length by ring,
      Finset.sum_eq_sum_Ico_succ_bot (by omega)]
    have h0 := h 0 (by simp)
    have h1 := ih (j0 + 1) (fun i hi => by
      have := h (i + 1) (by simp; omega)
      simpa [show j0 + (i + 1) = j0 + 1 + i by ring] using this)
    simp only [List.sum_cons, Nat.cast_add, add_div]
    simp at h0
    linarith

/-! ## The square roots -/

theorem sqOKAux_sound : ∀ (l : List ℕ) (j0 : ℕ), sqOKAux j0 l = true →
    ∀ i (hi : i < l.length), Real.sqrt (((j0 + i : ℕ) : ℝ)) ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro j0 _ i hi; simp at hi
  | cons a l ih =>
    intro j0 h i hi
    simp only [sqOKAux, Bool.and_eq_true, Nat.ble_eq, eM, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      have Dp : (0 : ℝ) < (D : ℕ) := D_pos
      rw [le_div_iff₀ Dp, ← Real.sqrt_sq Dp.le, ← Real.sqrt_mul (by positivity)]
      rw [Real.sqrt_le_left (by positivity)]
      have : ((j0 * (D * D) : ℕ) : ℝ) ≤ ((a * a : ℕ) : ℝ) := by exact_mod_cast h.1
      push_cast at this; nlinarith
    | succ i =>
      have := ih (j0 + 1) h.2 i (by simp at hi; omega)
      simpa [show j0 + 1 + i = j0 + (i + 1) by ring] using this

/-- `√j ≤ sq[j-1]/D` for `1 ≤ j ≤ length` -/
theorem sq_bound (sq : List ℕ) (h : sqOKAux 1 sq = true) (j : ℕ) (hj1 : 1 ≤ j) (hj : j ≤ sq.length) :
    Real.sqrt (j : ℝ) ≤ (sq[j - 1]'(by omega) : ℝ) / (D : ℕ) := by
  have := sqOKAux_sound sq 1 h (j - 1) (by omega)
  simpa [show 1 + (j - 1) = j by omega] using this

/-! ## The coefficient tables -/

theorem colOK_sound (wn wd hn hd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) :
    ∀ (l : List ℕ) (j0 : ℕ), 1 ≤ j0 → colOK wn wd hn hd j0 l = true →
      ∀ i (hi : i < l.length), |coef ((wn : ℝ) / wd) ((hn : ℝ) / hd) ((j0 + i : ℕ) : ℤ)| ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro j0 _ _ i hi; simp at hi
  | cons a l ih =>
    intro j0 hj0 h i hi
    simp only [colOK, Bool.and_eq_true, Nat.ble_eq, eM, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      have hc := coef_abs_le_coefU wn wd hn hd ((j0 : ℕ) : ℤ) hwd hhn hhd (by omega)
      have Dp : (0 : ℝ) < (D : ℕ) := D_pos
      refine hc.trans ?_
      rw [show (((j0 : ℕ) : ℤ)).natAbs = j0 by simp, div_le_div_iff₀ (by positivity) Dp]
      have : ((coefU wn wd hn hd j0 : ℕ) : ℝ) ≤ ((a * D : ℕ) : ℝ) := by exact_mod_cast h.1
      push_cast at this; nlinarith
    | succ i =>
      have := ih (j0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show j0 + 1 + i = j0 + (i + 1) by ring] using this

theorem strOK_sound (wn wd hn hd s : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) (hs : 1 ≤ s) :
    ∀ (l : List ℕ) (k0 : ℕ), 1 ≤ k0 → strOK wn wd hn hd s k0 l = true →
      ∀ i (hi : i < l.length),
        |coef ((wn : ℝ) / wd) ((hn : ℝ) / hd) ((((k0 + i) * s : ℕ)) : ℤ)| ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro k0 _ _ i hi; simp at hi
  | cons a l ih =>
    intro k0 hk0 h i hi
    simp only [strOK, Bool.and_eq_true, Nat.ble_eq, eM, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      have hpos : ((k0 * s : ℕ) : ℤ) ≠ 0 := by
        have : 0 < k0 * s := Nat.mul_pos (by omega) (by omega)
        omega
      have hc := coef_abs_le_coefU wn wd hn hd (((k0 * s : ℕ)) : ℤ) hwd hhn hhd hpos
      have Dp : (0 : ℝ) < (D : ℕ) := D_pos
      refine hc.trans ?_
      rw [show ((((k0 * s : ℕ)) : ℤ)).natAbs = k0 * s by simp [Int.natAbs_mul], div_le_div_iff₀ (by positivity) Dp]
      have : ((coefU wn wd hn hd (k0 * s) : ℕ) : ℝ) ≤ ((a * D : ℕ) : ℝ) := by exact_mod_cast h.1
      push_cast at this; nlinarith
    | succ i =>
      have := ih (k0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show k0 + 1 + i = k0 + (i + 1) by ring] using this

theorem stridesOK_sound (wn wd hn hd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) :
    ∀ (L : List (List ℕ)) (s0 : ℕ), 1 ≤ s0 → stridesOK wn wd hn hd s0 L = true →
      ∀ i (hi : i < L.length), (L[i]).length = 64 ∧ ∀ k (hk : k < (L[i]).length),
        |coef ((wn : ℝ) / wd) ((hn : ℝ) / hd) ((((1 + k) * (s0 + i) : ℕ)) : ℤ)| ≤ ((L[i])[k] : ℝ) / (D : ℕ) := by
  intro L
  induction L with
  | nil => intro s0 _ _ i hi; simp at hi
  | cons a L ih =>
    intro s0 hs0 h i hi
    simp only [stridesOK, Bool.and_eq_true, Nat.beq_eq, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      refine ⟨by rw [← lenN_eq]; exact h.1.1, ?_⟩
      intro k hk
      exact strOK_sound wn wd hn hd s0 hwd hhn hhd hs0 a 1 le_rfl h.1.2 k hk
    | succ i =>
      have := ih (s0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show s0 + 1 + i = s0 + (i + 1) by ring] using this

/-- what a checked table gives -/
structure TabFacts (t : Tab69) : Prop where
  len : t.xs.length = 4096
  col : ∀ i (hi : i < t.xs.length),
    |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((1 + i : ℕ) : ℤ)| ≤ (t.xs[i] : ℝ) / (D : ℕ)
  stlen : t.st.length = 32
  str : ∀ i (hi : i < t.st.length), (t.st[i]).length = 64 ∧ ∀ k (hk : k < (t.st[i]).length),
    |coef ((t.wn : ℝ) / t.wd) ((t.hn : ℝ) / t.hd) ((((1 + k) * (1 + i) : ℕ)) : ℤ)| ≤ ((t.st[i])[k] : ℝ) / (D : ℕ)
  sx : t.sx = t.xs.sum

theorem tabOK_sound (sq : List ℕ) (t : Tab69) (hwd : 0 < t.wd) (hhn : 0 < t.hn) (hhd : 0 < t.hd)
    (h : tabOK sq t = true) : TabFacts t := by
  unfold tabOK at h
  simp only [Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3, h4⟩, ⟨⟨h5, h6⟩, h7, h8⟩, ⟨h9, h10⟩, h11, h12, h13⟩ := h
  exact ⟨by rw [← lenN_eq]; exact h1, colOK_sound _ _ _ _ hwd hhn hhd _ 1 le_rfl h2,
    by rw [← lenN_eq]; exact h3, stridesOK_sound _ _ _ _ hwd hhn hhd _ 1 le_rfl h4, by rw [h9, sumL_eq]⟩

end F12S.R6.C69
