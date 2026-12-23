import R6Check69SoundF

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part G

`Hq_decode` (the decoded `H_q`), and `TabFacts2`: the block maxima and sums of a checked table.
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

/-! ## The decoded `H_q` -/

theorem decH_mem (pp : List (ℕ × ℕ × ℕ)) (hs : List ℕ) (i : ℕ) (e : ℕ × ℕ × ℕ) (h : ℕ)
    (he : pp[i]? = some e) (hh : hs[i]? = some h) : (e.1, (h : ℚ) / Dq) ∈ decH pp hs := by
  induction pp generalizing hs i with
  | nil => simp at he
  | cons a pp ih =>
    cases hs with
    | nil => simp at hh
    | cons b hs =>
      cases i with
      | zero =>
        simp only [List.getElem?_cons_zero, Option.some.injEq] at he hh
        subst he; subst hh; simp [decH]
      | succ i =>
        simp only [List.getElem?_cons_succ] at he hh
        exact List.mem_cons_of_mem _ (ih hs i he hh)

theorem decH_fst (pp : List (ℕ × ℕ × ℕ)) (hs : List ℕ) : ∀ x ∈ decH pp hs, x.1 ∈ pp.map (·.1) := by
  induction pp generalizing hs with
  | nil => intro x hx; cases hs <;> simp [decH] at hx
  | cons a pp ih =>
    intro x hx
    cases hs with
    | nil => simp [decH] at hx
    | cons b hs =>
      simp only [decH, List.mem_cons] at hx
      rcases hx with rfl | hx
      · simp
      · exact List.mem_cons_of_mem _ (ih hs x hx)

theorem decH_nodup (pp : List (ℕ × ℕ × ℕ)) (hs : List ℕ) (hnd : (pp.map (·.1)).Nodup) :
    ((decH pp hs).map (·.1)).Nodup := by
  induction pp generalizing hs with
  | nil => cases hs <;> simp [decH]
  | cons a pp ih =>
    cases hs with
    | nil => simp [decH]
    | cons b hs =>
      simp only [List.map_cons, List.nodup_cons] at hnd
      simp only [decH, List.map_cons, List.nodup_cons]
      refine ⟨fun hm => hnd.1 ?_, ih hs hnd.2⟩
      obtain ⟨x, hx, hx1⟩ := List.mem_map.1 hm
      rw [← hx1]; exact decH_fst pp hs x hx

theorem Hq_decode (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hnd : (pp.map (·.1)).Nodup) (i : ℕ) (e : ℕ × ℕ × ℕ) (h : ℕ)
    (he : pp[i]? = some e) (hh : r.H[i]? = some h) : Row.Hq (decode pp r) e.1 = (h : ℚ) / Dq := by
  have hm := decH_mem pp r.H i e h he hh
  have hnd' := decH_nodup pp r.H hnd
  have hf : (decH pp r.H).find? (fun x => decide (x.1 = e.1)) = some (e.1, (h : ℚ) / Dq) := by
    apply find_unique _ _ _ hm (by simp)
    intro y hy hy1
    simp only [decide_eq_true_eq] at hy1
    exact List.inj_on_of_nodup_map hnd' hy hm hy1
  show (((decH pp r.H).find? (fun x => decide (x.1 = e.1))).map (fun x => x.2)).getD 0 = _
  rw [hf]; rfl

/-! ## Block maxima and sums of a checked table -/

theorem dotL_eq (l m : List ℕ) : dotL l m = (List.zipWith (· * ·) l m).sum := by
  induction l generalizing m with
  | nil => cases m <;> rfl
  | cons a l ih => cases m with
    | nil => rfl
    | cons b m => simp [dotL, ih, eA, eM]

theorem zipMul_eq (l m : List ℕ) : tabOK.zipMul l m = List.zipWith (· * ·) l m := by
  induction l generalizing m with
  | nil => cases m <;> rfl
  | cons a l ih => cases m with
    | nil => rfl
    | cons b m => simp [tabOK.zipMul, ih, eM]

theorem dropN_eq (n : ℕ) (l : List ℕ) : dropN n l = l.drop n := by
  induction n generalizing l with
  | zero => rfl
  | succ n ih => cases l with
    | nil => rfl
    | cons a l => simp [dropN, ih]

/-- `blkOK c bs l`: the element `i` of `l` is at most `bs[(i + 32 - c)/32]` -/
theorem blkOK_sound : ∀ (l : List ℕ) (c : ℕ) (bs : List ℕ), 1 ≤ c → c ≤ 32 → blkOK c bs l = true →
    ∀ i (hi : i < l.length), l[i] ≤ bs.getD ((i + 32 - c) / 32) 0 := by
  intro l
  induction l with
  | nil => intro c bs _ _ _ i hi; simp at hi
  | cons a l ih =>
    intro c bs hc1 hc32 h i hi
    cases bs with
    | nil => simp [blkOK] at h
    | cons b bs =>
      simp only [blkOK, Bool.and_eq_true, Nat.ble_eq] at h
      obtain ⟨hab, hrest⟩ := h
      cases i with
      | zero =>
        simp only [List.getElem_cons_zero]
        rw [show (0 + 32 - c) / 32 = 0 by omega]; simpa using hab
      | succ i =>
        simp only [List.getElem_cons_succ]
        by_cases h1 : c = 1
        · subst h1
          have : Nat.beq 1 1 = true := rfl
          rw [this, cond_true] at hrest
          have := ih 32 bs (by norm_num) le_rfl hrest i (by simp at hi; omega)
          rw [show (i + 1 + 32 - 1) / 32 = (i + 32 - 32) / 32 + 1 by omega]
          simpa using this
        · have hb : Nat.beq c 1 = false := Bool.eq_false_iff.2 (fun h => h1 (by rwa [Nat.beq_eq] at h))
          rw [hb, cond_false] at hrest
          have := ih (Nat.sub c 1) (b :: bs) (by simp only [eS]; omega) (by simp only [eS]; omega) hrest i
            (by simp at hi; omega)
          simp only [eS] at this
          rwa [show (i + 1 + 32 - c) / 32 = (i + 32 - (c - 1)) / 32 by omega]

/-- the further facts of a checked table (beside `TabFacts`): block maxima and the sums the rows use -/
structure TabFacts2 (sq : List ℕ) (t : Tab69) : Prop where
  bmlen : t.bm.length = 127
  bmslen : t.bms.length = 127
  bm : ∀ i (hi : i < (t.xs.drop 32).length), (t.xs.drop 32)[i] ≤ t.bm.getD (i / 32) 0
  bms : ∀ i (hi : i < ((List.zipWith (· * ·) t.xs sq).drop 32).length),
    ((List.zipWith (· * ·) t.xs sq).drop 32)[i] ≤ t.bms.getD (i / 32) 0
  sxq : t.sxq = (List.zipWith (· * ·) t.xs sq).sum
  sx33 : t.sx33 = (t.xs.drop 32).sum
  sbm : t.sbm = t.bm.sum
  sbms : t.sbms = t.bms.sum

theorem tabOK_sound2 (sq : List ℕ) (t : Tab69) (h : tabOK sq t = true) : TabFacts2 sq t := by
  unfold tabOK at h
  simp only [Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨-, ⟨⟨h5, h6⟩, h7, h8⟩, ⟨h9, h10⟩, h11, h12, h13⟩ := h
  rw [lenN_eq] at h5 h7
  rw [dropN_eq] at h6 h8 h11
  rw [zipMul_eq] at h8
  refine ⟨h5, h7, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i hi; have := blkOK_sound _ 32 _ (by norm_num) le_rfl h6 i hi; simpa using this
  · intro i hi; have := blkOK_sound _ 32 _ (by norm_num) le_rfl h8 i hi; simpa using this
  · rw [h10, dotL_eq]
  · rw [h11, sumL_eq]
  · rw [h12, sumL_eq]
  · rw [h13, sumL_eq]

end F12S.R6.C69
