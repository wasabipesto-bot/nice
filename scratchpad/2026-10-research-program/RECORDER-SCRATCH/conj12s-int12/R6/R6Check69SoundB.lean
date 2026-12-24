import R6Check69SoundA

/-!
# Round 6, leg 10 (builder D): soundness of the row checker, part B

The canonical directions (`primAll 32` = the primitive `(L, N)` of the box, distinct), the decoded direction list
(`Row.Bd`, `Row.Cd`, `Row.Ulo`, `Row.cap` of a box direction come from its `Dir69`), the per-direction loops, and
N7 (`Row.elim`).
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

/-! ## The canonical list -/

theorem primRow_succ (L k : ℕ) : primRow L (k + 1) =
    if Nat.gcd L (33 - (k + 1)) = 1 then (L, 33 - (k + 1)) :: primRow L k else primRow L k := by
  show cond (Nat.beq (Nat.gcd L (Nat.sub 33 (k + 1))) 1) _ _ = _
  by_cases hg : Nat.gcd L (33 - (k + 1)) = 1
  · have : Nat.beq (Nat.gcd L (Nat.sub 33 (k + 1))) 1 = true := by rw [Nat.beq_eq]; exact hg
    rw [this, if_pos hg]; rfl
  · have : Nat.beq (Nat.gcd L (Nat.sub 33 (k + 1))) 1 = false :=
      Bool.eq_false_iff.2 (fun h => hg (by rw [Nat.beq_eq] at h; exact h))
    rw [this, if_neg hg]; rfl

theorem mem_primRow (L : ℕ) (k : ℕ) (hk : k ≤ 32) (a b : ℕ) :
    (a, b) ∈ primRow L k ↔ a = L ∧ 33 - k ≤ b ∧ b ≤ 32 ∧ Nat.gcd L b = 1 := by
  induction k with
  | zero => simp [primRow]; omega
  | succ k ih =>
    have ih := ih (by omega)
    rw [primRow_succ]
    by_cases hg : Nat.gcd L (33 - (k + 1)) = 1
    · rw [if_pos hg, List.mem_cons, ih]
      constructor
      · rintro (h | ⟨h1, h2, h3, h4⟩)
        · simp only [Prod.mk.injEq] at h; obtain ⟨rfl, rfl⟩ := h; exact ⟨rfl, by omega, by omega, hg⟩
        · exact ⟨h1, by omega, h3, h4⟩
      · rintro ⟨h1, h2, h3, h4⟩
        by_cases hb : b = 33 - (k + 1)
        · left; simp [h1, hb]
        · right; exact ⟨h1, by omega, h3, h4⟩
    · rw [if_neg hg, ih]
      constructor
      · rintro ⟨h1, h2, h3, h4⟩; exact ⟨h1, by omega, h3, h4⟩
      · rintro ⟨h1, h2, h3, h4⟩
        refine ⟨h1, ?_, h3, h4⟩
        by_contra hc
        have hb : b = 33 - (k + 1) := by omega
        exact hg (hb ▸ h4)

theorem primAll_succ (k : ℕ) : primAll (k + 1) = primRow (33 - (k + 1)) 32 ++ primAll k := rfl

theorem mem_primAll (k : ℕ) (hk : k ≤ 32) (a b : ℕ) :
    (a, b) ∈ primAll k ↔ 33 - k ≤ a ∧ a ≤ 32 ∧ 1 ≤ b ∧ b ≤ 32 ∧ Nat.gcd a b = 1 := by
  induction k with
  | zero => simp [primAll]; omega
  | succ k ih =>
    have ih := ih (by omega)
    rw [primAll_succ, List.mem_append, ih, mem_primRow _ 32 le_rfl]
    constructor
    · rintro (⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4, h5⟩)
      · subst h1; exact ⟨by omega, by omega, by omega, h3, h4⟩
      · exact ⟨by omega, h2, h3, h4, h5⟩
    · rintro ⟨h1, h2, h3, h4, h5⟩
      by_cases ha : a = 33 - (k + 1)
      · left; exact ⟨ha, by omega, h4, ha ▸ h5⟩
      · right; exact ⟨by omega, h2, h3, h4, h5⟩

theorem primRow_nodup (L k : ℕ) (hk : k ≤ 32) : (primRow L k).Nodup := by
  induction k with
  | zero => simp [primRow]
  | succ k ih =>
    rw [primRow_succ]
    split_ifs with hg
    · refine List.nodup_cons.2 ⟨?_, ih (by omega)⟩
      intro hm
      have := (mem_primRow L k (by omega) _ _).1 hm
      omega
    · exact ih (by omega)

theorem primAll_nodup (k : ℕ) (hk : k ≤ 32) : (primAll k).Nodup := by
  induction k with
  | zero => simp [primAll]
  | succ k ih =>
    rw [primAll_succ]
    refine List.Nodup.append (primRow_nodup _ 32 le_rfl) (ih (by omega)) ?_
    intro x hx hy
    obtain ⟨a, b⟩ := x
    have h1 := (mem_primRow _ 32 le_rfl a b).1 hx
    have h2 := (mem_primAll k (by omega) a b).1 hy
    omega

/-- `D ∈ boxDirs I₀` comes from a primitive `(L, |n|)` -/
theorem mem_boxDirs (D : ℕ × ℤ) :
    D ∈ boxDirs I₀ ↔ (D.1, D.2.natAbs) ∈ primAll 32 ∧ D.2 ≠ 0 := by
  rw [mem_primAll 32 le_rfl]
  unfold boxDirs I₀
  simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc]
  obtain ⟨L, n⟩ := D
  simp only
  have hg : Int.gcd (L : ℤ) n = Nat.gcd L n.natAbs := by
    rw [Int.gcd_eq_natAbs]; simp
  rw [hg]
  constructor
  · rintro ⟨⟨⟨h1, h2⟩, h3, h4⟩, h5, h6⟩
    exact ⟨⟨by omega, h2, by omega, by omega, h6⟩, h5⟩
  · rintro ⟨⟨h1, h2, h3, h4, h6⟩, h5⟩
    exact ⟨⟨⟨by omega, h2⟩, by omega, by omega⟩, h5, h6⟩

/-! ## The decoded directions -/

/-- the `(L, N)` of the encoded directions -/
def keysLN : List Dir69 → List (ℕ × ℕ)
  | [] => []
  | e :: l => (e.L, e.N) :: keysLN l

theorem dirsEq_keys (l : List Dir69) (m : List (ℕ × ℕ)) (h : dirsEq l m = true) : keysLN l = m := by
  induction l generalizing m with
  | nil => cases m <;> simp_all [dirsEq, keysLN]
  | cons e l ih =>
    cases m with
    | nil => simp [dirsEq] at h
    | cons p m =>
      obtain ⟨p1, p2⟩ := p
      simp only [dirsEq, Bool.and_eq_true, Nat.beq_eq] at h
      obtain ⟨⟨h1, h2⟩, h3⟩ := h
      simp only [keysLN, ih m h3, h1, h2]

/-- unique key ⇒ `find?` finds it -/
theorem find_unique {α : Type} (p : α → Bool) (l : List α) (x : α) (hx : x ∈ l) (hp : p x = true)
    (hu : ∀ y ∈ l, p y = true → y = x) : l.find? p = some x := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    rw [List.find?_cons]
    by_cases ha : p a = true
    · rw [ha]; simp [hu a (by simp) ha]
    · have hpa : p a = false := by simpa using ha
      rw [hpa]
      have hxa : x ≠ a := by rintro rfl; exact ha hp
      exact ih ((List.mem_cons.1 hx).resolve_left hxa) (fun y hy => hu y (List.mem_cons_of_mem _ hy))

/-- the entries of the decoded list -/
theorem mem_decDirs (pk : ℕ) (i0 : ℕ) (l : List Dir69) (x : (ℕ × ℤ) × ℚ × ℚ × ℚ × ℕ) :
    x ∈ decDirs pk i0 l ↔ ∃ (j : ℕ) (e : Dir69), l[j]? = some e ∧
      (x = ((e.L, (e.N : ℤ)), (e.B : ℚ) / Dq, (getC pk (i0 + j) : ℚ) / Dq, (e.ua : ℚ) / 512, e.cap) ∨
       x = ((e.L, -(e.N : ℤ)), (e.B : ℚ) / Dq, (getC pk (i0 + j) : ℚ) / Dq, (e.ua : ℚ) / 512, e.cap)) := by
  induction l generalizing i0 with
  | nil => simp [decDirs]
  | cons e l ih =>
    simp only [decDirs, List.mem_cons, ih]
    constructor
    · rintro (h | h | ⟨j, e', hj, h⟩)
      · exact ⟨0, e, rfl, Or.inl (by simpa using h)⟩
      · exact ⟨0, e, rfl, Or.inr (by simpa using h)⟩
      · exact ⟨j + 1, e', by simpa using hj, by rw [show i0 + (j + 1) = i0 + 1 + j by omega]; exact h⟩
    · rintro ⟨j, e', hj, h⟩
      cases j with
      | zero =>
        simp only [List.getElem?_cons_zero, Option.some.injEq] at hj; subst hj
        rcases h with h | h
        · left; simpa using h
        · right; left; simpa using h
      | succ j =>
        right; right
        exact ⟨j, e', by simpa using hj, by rw [show i0 + 1 + j = i0 + (j + 1) by omega]; exact h⟩

/-- the decoded entry of a box direction -/
theorem find_dec (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true)
    (D : ℕ × ℤ) (hD : D ∈ boxDirs I₀) :
    ∃ (j : ℕ) (e : Dir69), r.dirs[j]? = some e ∧ e.L = D.1 ∧ e.N = D.2.natAbs ∧ 1 ≤ e.L ∧ e.L ≤ 32 ∧ 1 ≤ e.N ∧ e.N ≤ 32 ∧
      Row.Bd (decode pp r) D = (e.B : ℚ) / Dq ∧ Row.Cd (decode pp r) D = (getC r.Cpk j : ℚ) / Dq ∧
      Row.Ulo (decode pp r) D = (e.ua : ℚ) / 512 ∧ Row.cap (decode pp r) D = e.cap := by
  have hk := dirsEq_keys _ _ hd
  obtain ⟨hp, hn0⟩ := (mem_boxDirs D).1 hD
  rw [← hk] at hp
  -- the position of (L, |n|)
  have hex : ∀ (l : List Dir69) (a b : ℕ), (a, b) ∈ keysLN l →
      ∃ (j : ℕ) (e : Dir69), l[j]? = some e ∧ e.L = a ∧ e.N = b := by
    intro l; induction l with
    | nil => simp [keysLN]
    | cons e l ih =>
      intro a b hm
      simp only [keysLN, List.mem_cons, Prod.mk.injEq] at hm
      rcases hm with ⟨h1, h2⟩ | hm
      · exact ⟨0, e, rfl, h1.symm, h2.symm⟩
      · obtain ⟨j, e', h1, h2, h3⟩ := ih a b hm
        exact ⟨j + 1, e', by simpa using h1, h2, h3⟩
  obtain ⟨j, e, hj, hL, hN⟩ := hex _ _ _ hp
  have hpm := (mem_primAll 32 le_rfl e.L e.N).1 (by rw [← hk]; rw [hL, hN]; exact hp)
  -- the decoded entry
  set x : (ℕ × ℤ) × ℚ × ℚ × ℚ × ℕ :=
    (D, (e.B : ℚ) / Dq, (getC r.Cpk j : ℚ) / Dq, (e.ua : ℚ) / 512, e.cap) with hx
  have hxm : x ∈ (decode pp r).dirs := by
    show x ∈ decDirs r.Cpk 0 r.dirs
    rw [mem_decDirs]
    refine ⟨j, e, hj, ?_⟩
    obtain ⟨L, n⟩ := D
    simp only at hL hN
    rcases Int.natAbs_eq n with h | h
    · left; simp only [hx, zero_add, Prod.mk.injEq, hL, true_and]; exact ⟨by omega, trivial⟩
    · right; simp only [hx, zero_add, Prod.mk.injEq, hL, true_and]; exact ⟨by omega, trivial⟩
  -- uniqueness of the key
  have hnd : (keysLN r.dirs).Nodup := by rw [hk]; exact primAll_nodup 32 le_rfl
  have hu : ∀ y ∈ (decode pp r).dirs, (fun y => decide (y.1 = D)) y = true → y = x := by
    intro y hy hyD
    simp only [decide_eq_true_eq] at hyD
    have hy' : y ∈ decDirs r.Cpk 0 r.dirs := hy
    rw [mem_decDirs] at hy'
    obtain ⟨j', e', hj', hy''⟩ := hy'
    -- e' has the same (L, N) as e, hence j' = j
    have hLN : e'.L = e.L ∧ e'.N = e.N := by
      rcases hy'' with h | h
      · rw [h] at hyD
        have h1 : D.1 = e'.L := by rw [← hyD]
        have h2 : D.2 = (e'.N : ℤ) := by rw [← hyD]
        refine ⟨by rw [← h1, hL], ?_⟩
        rw [hN, h2]; simp
      · rw [h] at hyD
        have h1 : D.1 = e'.L := by rw [← hyD]
        have h2 : D.2 = -(e'.N : ℤ) := by rw [← hyD]
        refine ⟨by rw [← h1, hL], ?_⟩
        rw [hN, h2]; simp
    have hjj : j' = j := by
      have hkj : (keysLN r.dirs)[j']? = some (e'.L, e'.N) ∧ (keysLN r.dirs)[j]? = some (e.L, e.N) := by
        have gen : ∀ (l : List Dir69) (i : ℕ) (f : Dir69), l[i]? = some f → (keysLN l)[i]? = some (f.L, f.N) := by
          intro l; induction l with
          | nil => simp
          | cons a l ih =>
            intro i f hi
            cases i with
            | zero => simp at hi; subst hi; simp [keysLN]
            | succ i => simp only [List.getElem?_cons_succ] at hi; simp [keysLN, ih i f hi]
        exact ⟨gen _ _ _ hj', gen _ _ _ hj⟩
      rw [hLN.1, hLN.2] at hkj
      have h1 := List.getElem?_eq_some_iff.1 hkj.1
      have h2 := List.getElem?_eq_some_iff.1 hkj.2
      obtain ⟨hl1, he1⟩ := h1; obtain ⟨hl2, he2⟩ := h2
      exact (List.Nodup.getElem_inj_iff hnd).1 (he1.trans he2.symm)
    subst hjj
    have hee : e' = e := Option.some.inj (hj'.symm.trans hj)
    rw [hee] at hy''
    rcases hy'' with h | h
    · rw [h] at hyD ⊢
      have hD' : ((e.L, (e.N : ℤ)) : ℕ × ℤ) = D := hyD
      rw [hx, hD', zero_add]
    · rw [h] at hyD ⊢
      have hD' : ((e.L, -(e.N : ℤ)) : ℕ × ℤ) = D := hyD
      rw [hx, hD', zero_add]
  have hf := find_unique _ _ x hxm (by simp [hx]) hu
  refine ⟨j, e, hj, hL, hN, by omega, hpm.2.1, hpm.2.2.1, hpm.2.2.2.1, ?_, ?_, ?_, ?_⟩ <;>
    simp only [Row.Bd, Row.Cd, Row.Ulo, Row.cap, hf, hx, Option.map_some, Option.getD_some]

/-! ## Per-direction loops -/

theorem chordsAux_sound (sq : List ℕ) (tx ty : Tab69) (r : Row69) (Z0 s : ℕ) (i0 : ℕ) (l : List Dir69)
    (h : chordsAux sq tx ty r Z0 s i0 l = true) :
    ∀ (j : ℕ) (e : Dir69), l[j]? = some e → chordOK sq tx ty r Z0 s (getC r.Cpk (i0 + j)) e = true := by
  induction l generalizing i0 with
  | nil => simp
  | cons a l ih =>
    simp only [chordsAux, Bool.and_eq_true] at h
    intro j e hj
    cases j with
    | zero => simp at hj; subst hj; simpa using h.1
    | succ j =>
      have := ih (Nat.add i0 1) h.2 j e (by simpa using hj)
      simpa [eA, show i0 + 1 + j = i0 + (j + 1) by omega] using this

theorem linesAux_sound (sq : List ℕ) (tx ty : Tab69) (r : Row69) (l : List Dir69)
    (h : linesAux sq tx ty r l = true) : ∀ (j : ℕ) (e : Dir69), l[j]? = some e → lineOK sq tx ty r e = true := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [linesAux, Bool.and_eq_true] at h
    intro j e hj
    cases j with
    | zero => simp at hj; subst hj; exact h.1
    | succ j => exact ih h.2 j e (by simpa using hj)

theorem n7Aux_sound (r : Row69) (ep : ℕ) (l : List Dir69) (h : n7Aux r ep l = true) :
    ∀ (j : ℕ) (e : Dir69), l[j]? = some e → elimOne r ep e.L (Int.ofNat e.N) e.cap = true ∧
      elimOne r ep e.L (Int.negSucc (Nat.sub e.N 1)) e.cap = true := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [n7Aux, Bool.and_eq_true] at h
    intro j e hj
    cases j with
    | zero => simp at hj; subst hj; exact h.1
    | succ j => exact ih h.2 j e (by simpa using hj)

/-! ## N7: the elimination -/

theorem memSurv_sound (L : ℕ) (n : ℤ) (s : List (ℕ × ℤ)) (h : memSurv L n s = true) : (L, n) ∈ s := by
  induction s with
  | nil => simp [memSurv] at h
  | cons a s ih =>
    simp only [memSurv, Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq, decide_eq_true_eq] at h
    rcases h with ⟨h1, h2⟩ | h
    · obtain ⟨a1, a2⟩ := a; simp only at h1 h2; subst h1; subst h2; simp
    · exact List.mem_cons_of_mem _ (ih h)

theorem elimOne_sound (r : Row69) (L : ℕ) (n : ℤ) (cap : ℕ) (h : elimOne r (eHiN r.g r.d r.Q r.t) L n cap = true) :
    (L, n) ∈ r.surv ∨
    ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2 ≠ 0 ∧
      eHi r.g r.d r.Q r.t * cap * ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2).natAbs
        < 16000000) := by
  unfold elimOne at h
  simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at h
  rcases h with h | ⟨h1, h2⟩
  · exact Or.inl (memSurv_sound _ _ _ h)
  · right
    have e : Int.add (Int.mul (Int.ofNat (Nat.mul (Nat.pow L 3) (Nat.mul r.t r.t))) 1)
        (Int.mul (Int.mul (Int.ofNat r.g) (Int.mul n (Int.mul n n))) (Int.ofNat (Nat.mul r.Q r.Q))) =
        (L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2 := by
      simp only [Int.add_def, Int.mul_def, eM, eP, Int.ofNat_eq_coe]; push_cast; ring
    rw [e] at h1 h2
    refine ⟨fun h0 => ?_, ?_⟩
    · have h0' : ((L : ℤ) ^ 3 * (r.t : ℤ) ^ 2 + (r.g : ℤ) * n ^ 3 * (r.Q : ℤ) ^ 2).natAbs = 0 := by rw [h0]; rfl
      rw [h0'] at h1; simp at h1
    rw [← eHiN_eq]; simp only [eM, M] at h2; exact h2

theorem n7_sound (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true)
    (h : n7OK r = true) : (decode pp r).elim r.surv := by
  unfold n7OK at h
  rw [forceN_eq] at h
  have hl := n7Aux_sound r _ r.dirs h
  intro D hD
  obtain ⟨j, e, hj, hL, hN, hL1, -, hN1, -, -, -, -, hcap⟩ := find_dec pp r hd D hD
  obtain ⟨h1, h2⟩ := hl j e hj
  have hc : Row.cap (decode pp r) D = e.cap := hcap
  show D ∈ r.surv ∨ _
  rw [hc]
  obtain ⟨L, n⟩ := D
  simp only at hL hN
  subst hL
  rcases Int.natAbs_eq n with hn | hn
  · have := elimOne_sound r e.L n e.cap (by rw [hn, ← hN]; exact h1)
    simpa [decode] using this
  · have := elimOne_sound r e.L n e.cap (by
      rw [hn, ← hN]
      have : Int.negSucc (Nat.sub e.N 1) = -((e.N : ℕ) : ℤ) := by
        simp only [eS]; rw [Int.negSucc_eq]; push_cast; rw [Nat.cast_sub (by omega)]; push_cast; ring
      rw [this] at h2; exact h2)
    simpa [decode] using this

end F12S.R6.C69
