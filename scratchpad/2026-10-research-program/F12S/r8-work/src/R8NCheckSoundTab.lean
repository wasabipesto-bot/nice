import R8NCheckSoundSide
import R6Check69SoundG
import R8NTent

/-!
# Round 8, track N, leg N5: soundness of the NB checker, the weight tables (builder H)

`tabN_sound`: a table that passes `tabNOK P sq` for a column predicate `P` that bounds a weight `c`
(`P j a = true → c j ≤ a/D`, `j ≥ 1`) has the facts `TabNF c sq t`. The two predicates: `xP` bounds
`|coef w h j|` (round 6's `coef_abs_le_coefU`), `yP Yc` bounds `Ycoef aNB i` (builder B's `Ycoef_bounds`, N1, and
`ycOK Yc`).
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

theorem colP_sound (P : ℕ → ℕ → Bool) (c : ℤ → ℝ) (hP : ∀ j a, 1 ≤ j → P j a = true → c (j : ℤ) ≤ (a : ℝ) / (D : ℕ)) :
    ∀ (l : List ℕ) (j0 : ℕ), 1 ≤ j0 → colP P j0 l = true →
      ∀ i (hi : i < l.length), c ((j0 + i : ℕ) : ℤ) ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro j0 _ _ i hi; simp at hi
  | cons a l ih =>
    intro j0 hj0 h i hi
    simp only [colP, Bool.and_eq_true, eA] at h
    cases i with
    | zero => simpa using hP j0 a hj0 h.1
    | succ i =>
      have := ih (j0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show j0 + 1 + i = j0 + (i + 1) by ring] using this

theorem strP_sound (P : ℕ → ℕ → Bool) (c : ℤ → ℝ) (hP : ∀ j a, 1 ≤ j → P j a = true → c (j : ℤ) ≤ (a : ℝ) / (D : ℕ))
    (s : ℕ) (hs : 1 ≤ s) :
    ∀ (l : List ℕ) (k0 : ℕ), 1 ≤ k0 → strP P s k0 l = true →
      ∀ i (hi : i < l.length), c ((((k0 + i) * s : ℕ)) : ℤ) ≤ (l[i] : ℝ) / (D : ℕ) := by
  intro l
  induction l with
  | nil => intro k0 _ _ i hi; simp at hi
  | cons a l ih =>
    intro k0 hk0 h i hi
    simp only [strP, Bool.and_eq_true, eA, eM] at h
    cases i with
    | zero => simpa using hP (k0 * s) a (Nat.mul_pos (by omega) (by omega)) h.1
    | succ i =>
      have := ih (k0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show k0 + 1 + i = k0 + (i + 1) by ring] using this

theorem stridesP_sound (P : ℕ → ℕ → Bool) (c : ℤ → ℝ)
    (hP : ∀ j a, 1 ≤ j → P j a = true → c (j : ℤ) ≤ (a : ℝ) / (D : ℕ)) :
    ∀ (L : List (List ℕ)) (s0 : ℕ), 1 ≤ s0 → stridesP P s0 L = true →
      ∀ i (hi : i < L.length), (L[i]).length = 64 ∧ ∀ k (hk : k < (L[i]).length),
        c ((((1 + k) * (s0 + i) : ℕ)) : ℤ) ≤ ((L[i])[k] : ℝ) / (D : ℕ) := by
  intro L
  induction L with
  | nil => intro s0 _ _ i hi; simp at hi
  | cons a L ih =>
    intro s0 hs0 h i hi
    simp only [stridesP, Bool.and_eq_true, Nat.beq_eq, eA] at h
    cases i with
    | zero =>
      simp only [add_zero, List.getElem_cons_zero]
      exact ⟨by rw [← lenN_eq]; exact h.1.1, fun k hk => strP_sound P c hP s0 hs0 a 1 le_rfl h.1.2 k hk⟩
    | succ i =>
      have := ih (s0 + 1) (by omega) h.2 i (by simp at hi; omega)
      simpa [show s0 + 1 + i = s0 + (i + 1) by ring] using this

theorem blk64_sound : ∀ (l : List ℕ) (c : ℕ) (bs : List ℕ), 1 ≤ c → c ≤ 64 → blk64 c bs l = true →
    ∀ i (hi : i < l.length), l[i] ≤ bs.getD ((i + 64 - c) / 64) 0 := by
  intro l
  induction l with
  | nil => intro c bs _ _ _ i hi; simp at hi
  | cons a l ih =>
    intro c bs hc1 hc64 h i hi
    cases bs with
    | nil => simp [blk64] at h
    | cons b bs =>
      simp only [blk64, Bool.and_eq_true, Nat.ble_eq] at h
      obtain ⟨hab, hrest⟩ := h
      cases i with
      | zero =>
        simp only [List.getElem_cons_zero]
        rw [show (0 + 64 - c) / 64 = 0 by omega]; simpa using hab
      | succ i =>
        simp only [List.getElem_cons_succ]
        by_cases h1 : c = 1
        · subst h1
          have : Nat.beq 1 1 = true := rfl
          rw [this, cond_true] at hrest
          have := ih 64 bs (by norm_num) le_rfl hrest i (by simp at hi; omega)
          rw [show (i + 1 + 64 - 1) / 64 = (i + 64 - 64) / 64 + 1 by omega]
          simpa using this
        · have hb : Nat.beq c 1 = false := Bool.eq_false_iff.2 (fun h => h1 (by rwa [Nat.beq_eq] at h))
          rw [hb, cond_false] at hrest
          have := ih (Nat.sub c 1) (b :: bs) (by simp only [eS]; omega) (by simp only [eS]; omega) hrest i
            (by simp at hi; omega)
          simp only [eS] at this
          rwa [show (i + 1 + 64 - c) / 64 = (i + 64 - (c - 1)) / 64 by omega]

theorem zipMulN_eq (l m : List ℕ) : zipMulN l m = List.zipWith (· * ·) l m := by
  induction l generalizing m with
  | nil => cases m <;> rfl
  | cons a l ih => cases m with
    | nil => rfl
    | cons b m => simp [zipMulN, ih, eM]

/-- what a checked table gives -/
structure TabNF (c : ℤ → ℝ) (sq : List ℕ) (t : TabN) : Prop where
  len : t.xs.length = 4096
  col : ∀ i (hi : i < t.xs.length), c ((1 + i : ℕ) : ℤ) ≤ (t.xs[i] : ℝ) / (D : ℕ)
  stlen : t.st.length = 64
  str : ∀ i (hi : i < t.st.length), (t.st[i]).length = 64 ∧ ∀ k (hk : k < (t.st[i]).length),
    c ((((1 + k) * (1 + i) : ℕ)) : ℤ) ≤ ((t.st[i])[k] : ℝ) / (D : ℕ)
  bmlen : t.bm.length = 63
  bmslen : t.bms.length = 63
  bm : ∀ i (hi : i < (t.xs.drop 64).length), (t.xs.drop 64)[i] ≤ t.bm.getD (i / 64) 0
  bms : ∀ i (hi : i < ((List.zipWith (· * ·) t.xs sq).drop 64).length),
    ((List.zipWith (· * ·) t.xs sq).drop 64)[i] ≤ t.bms.getD (i / 64) 0
  sx : t.sx = t.xs.sum
  sxq : t.sxq = (List.zipWith (· * ·) t.xs sq).sum
  sx65 : t.sx65 = (t.xs.drop 64).sum
  sbm : t.sbm = t.bm.sum
  sbms : t.sbms = t.bms.sum

theorem tabN_sound (P : ℕ → ℕ → Bool) (c : ℤ → ℝ)
    (hP : ∀ j a, 1 ≤ j → P j a = true → c (j : ℤ) ≤ (a : ℝ) / (D : ℕ)) (sq : List ℕ) (t : TabN)
    (h : tabNOK P sq t = true) : TabNF c sq t := by
  unfold tabNOK at h
  simp only [Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3, h4⟩, ⟨⟨h5, h6⟩, h7, h8⟩, ⟨h9, h10⟩, h11, h12, h13⟩ := h
  rw [lenN_eq] at h1 h3 h5 h7
  rw [dropN_eq] at h6 h8 h11
  rw [zipMulN_eq] at h8
  refine ⟨h1, colP_sound P c hP _ 1 le_rfl h2, h3, stridesP_sound P c hP _ 1 le_rfl h4, h5, h7, ?_, ?_,
    by rw [h9, sumL_eq], by rw [h10, dotL_eq], by rw [h11, sumL_eq], by rw [h12, sumL_eq], by rw [h13, sumL_eq]⟩
  · intro i hi; have := blk64_sound _ 64 _ (by norm_num) le_rfl h6 i hi; simpa using this
  · intro i hi; have := blk64_sound _ 64 _ (by norm_num) le_rfl h8 i hi; simpa using this

/-! ## The two column predicates -/

theorem xP_sound (wn wd hn hd : ℕ) (hwd : 0 < wd) (hhn : 0 < hn) (hhd : 0 < hd) :
    ∀ j a, 1 ≤ j → xP wn wd hn hd j a = true →
      (fun n : ℤ => |coef ((wn : ℝ) / wd) ((hn : ℝ) / hd) n|) (j : ℤ) ≤ (a : ℝ) / (D : ℕ) := by
  intro j a hj h
  simp only [xP, Nat.ble_eq, eM] at h
  have hc := coef_abs_le_coefU wn wd hn hd ((j : ℕ) : ℤ) hwd hhn hhd (by omega)
  have Dp : (0 : ℝ) < (D : ℕ) := D_pos
  refine hc.trans ?_
  rw [show (((j : ℕ) : ℤ)).natAbs = j by simp, div_le_div_iff₀ (by positivity) Dp]
  have : ((coefU wn wd hn hd j : ℕ) : ℝ) ≤ ((a * D : ℕ) : ℝ) := by exact_mod_cast h
  push_cast at this; nlinarith

theorem aNB_eq : aNB = (aNum : ℝ) / aDen := by unfold aNB aNum aDen; norm_num

theorem aNB_pos : 0 < aNB := by rw [aNB_eq]; unfold aNum aDen; norm_num
theorem aNB_lt : aNB < 1 / 2 := by rw [aNB_eq]; unfold aNum aDen; norm_num

/-- `Y = 1/(2π²a²) ≤ Yc/D` -/
theorem Y_le_Yc (Yc : ℕ) (h : ycOK Yc = true) : 1 / (2 * π ^ 2 * aNB ^ 2) ≤ (Yc : ℝ) / (D : ℕ) := by
  simp only [ycOK, Nat.ble_eq, eM] at h
  have k : ((D * (piDen * piDen * (aDen * aDen)) : ℕ) : ℝ) ≤ ((Yc * (2 * (piLoN * piLoN * (aNum * aNum))) : ℕ) : ℝ) := by
    exact_mod_cast h
  push_cast at k
  have Dp : (0 : ℝ) < (D : ℕ) := D_pos
  have hpl := pi_lo
  have hp0 : (0 : ℝ) < ((piLoN : ℕ) : ℝ) / (piDen : ℕ) := by unfold piLoN piDen; norm_num
  have hpd : (0 : ℝ) < ((piDen : ℕ) : ℝ) := by unfold piDen; norm_num
  have hpn : (0 : ℝ) < ((piLoN : ℕ) : ℝ) := by unfold piLoN; norm_num
  have ha : aNB = (aNum : ℝ) / aDen := aNB_eq
  have han : (0 : ℝ) < (aNum : ℕ) := by unfold aNum; norm_num
  have had : (0 : ℝ) < (aDen : ℕ) := by unfold aDen; norm_num
  -- 1/(2π²a²) ≤ 1/(2 (piLo/piDen)² a²) = piDen² aDen²/(2 piLo² aNum²) ≤ Yc/D
  have hπ2 : (((piLoN : ℕ) : ℝ) / (piDen : ℕ)) ^ 2 ≤ π ^ 2 := pow_le_pow_left₀ hp0.le hpl.le 2
  have hA : 0 < 2 * (((piLoN : ℕ) : ℝ) / (piDen : ℕ)) ^ 2 * aNB ^ 2 := by have := aNB_pos; positivity
  calc 1 / (2 * π ^ 2 * aNB ^ 2) ≤ 1 / (2 * (((piLoN : ℕ) : ℝ) / (piDen : ℕ)) ^ 2 * aNB ^ 2) := by
        apply one_div_le_one_div_of_le hA
        have := aNB_pos
        nlinarith [sq_nonneg aNB]
    _ ≤ (Yc : ℝ) / (D : ℕ) := by
        rw [ha, div_le_div_iff₀ (by positivity) Dp]
        rw [div_pow, div_pow]
        field_simp
        nlinarith [k]

theorem yP_sound (Yc : ℕ) (hY : ycOK Yc = true) :
    ∀ j a, 1 ≤ j → yP Yc j a = true → Ycoef aNB (j : ℤ) ≤ (a : ℝ) / (D : ℕ) := by
  intro j a hj h
  simp only [yP, Nat.ble_eq, eM] at h
  have hb := (Ycoef_bounds aNB_pos aNB_lt.le (i := (j : ℤ)) (by omega)).2
  have Dp : (0 : ℝ) < (D : ℕ) := D_pos
  have hYc := Y_le_Yc Yc hY
  have hj0 : (0 : ℝ) < (j : ℝ) := by exact_mod_cast hj
  have k : (Yc : ℝ) ≤ (a : ℝ) * ((j : ℝ) * j) := by exact_mod_cast h
  refine hb.trans ?_
  have e : 1 / (2 * π ^ 2 * aNB ^ 2 * ((j : ℤ) : ℝ) ^ 2) = (1 / (2 * π ^ 2 * aNB ^ 2)) / ((j : ℝ) ^ 2) := by
    push_cast; field_simp
  rw [e, div_le_iff₀ (by positivity)]
  calc 1 / (2 * π ^ 2 * aNB ^ 2) ≤ (Yc : ℝ) / (D : ℕ) := hYc
    _ ≤ (a : ℝ) * ((j : ℝ) * j) / (D : ℕ) := div_le_div_of_nonneg_right k Dp.le
    _ = (a : ℝ) / (D : ℕ) * (j : ℝ) ^ 2 := by ring

end F12S.R8.NC
