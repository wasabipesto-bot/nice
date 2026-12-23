import R8NCheckSoundSide

/-!
# Round 8, track N, leg N5: the canonical directions of box 64 and the decoded direction list (builder H)

Round 6's part B (`R6Check69SoundB`, builder D) with `32 ↦ 64`: `primAllN 64` is the list of primitive `(L, N)`
of the box, without duplicates; `find_decN`: `RowNB.Bd`, `Cd`, `Ulo`, `cap` of a box direction come from its
`Dir69`.
-/

namespace F12S.R8.NC

open F12S.R6 F12S.R6.Enc F12S.R6.C69 F12S.R8 Real Finset

theorem primRowN_succ (L k : ℕ) : primRowN L (k + 1) =
    if Nat.gcd L (65 - (k + 1)) = 1 then (L, 65 - (k + 1)) :: primRowN L k else primRowN L k := by
  show cond (Nat.beq (Nat.gcd L (Nat.sub 65 (k + 1))) 1) _ _ = _
  by_cases hg : Nat.gcd L (65 - (k + 1)) = 1
  · have : Nat.beq (Nat.gcd L (Nat.sub 65 (k + 1))) 1 = true := by rw [Nat.beq_eq]; exact hg
    rw [this, if_pos hg]; rfl
  · have : Nat.beq (Nat.gcd L (Nat.sub 65 (k + 1))) 1 = false :=
      Bool.eq_false_iff.2 (fun h => hg (by rw [Nat.beq_eq] at h; exact h))
    rw [this, if_neg hg]; rfl

theorem mem_primRowN (L : ℕ) (k : ℕ) (hk : k ≤ 64) (a b : ℕ) :
    (a, b) ∈ primRowN L k ↔ a = L ∧ 65 - k ≤ b ∧ b ≤ 64 ∧ Nat.gcd L b = 1 := by
  induction k with
  | zero => simp [primRowN]; omega
  | succ k ih =>
    have ih := ih (by omega)
    rw [primRowN_succ]
    by_cases hg : Nat.gcd L (65 - (k + 1)) = 1
    · rw [if_pos hg, List.mem_cons, ih]
      constructor
      · rintro (h | ⟨h1, h2, h3, h4⟩)
        · simp only [Prod.mk.injEq] at h; obtain ⟨rfl, rfl⟩ := h; exact ⟨rfl, by omega, by omega, hg⟩
        · exact ⟨h1, by omega, h3, h4⟩
      · rintro ⟨h1, h2, h3, h4⟩
        by_cases hb : b = 65 - (k + 1)
        · left; simp [h1, hb]
        · right; exact ⟨h1, by omega, h3, h4⟩
    · rw [if_neg hg, ih]
      constructor
      · rintro ⟨h1, h2, h3, h4⟩; exact ⟨h1, by omega, h3, h4⟩
      · rintro ⟨h1, h2, h3, h4⟩
        refine ⟨h1, ?_, h3, h4⟩
        by_contra hc
        have hb : b = 65 - (k + 1) := by omega
        exact hg (hb ▸ h4)

theorem primAllN_succ (k : ℕ) : primAllN (k + 1) = primRowN (65 - (k + 1)) 64 ++ primAllN k := rfl

theorem mem_primAllN (k : ℕ) (hk : k ≤ 64) (a b : ℕ) :
    (a, b) ∈ primAllN k ↔ 65 - k ≤ a ∧ a ≤ 64 ∧ 1 ≤ b ∧ b ≤ 64 ∧ Nat.gcd a b = 1 := by
  induction k with
  | zero => simp [primAllN]; omega
  | succ k ih =>
    have ih := ih (by omega)
    rw [primAllN_succ, List.mem_append, ih, mem_primRowN _ 64 le_rfl]
    constructor
    · rintro (⟨h1, h2, h3, h4⟩ | ⟨h1, h2, h3, h4, h5⟩)
      · subst h1; exact ⟨by omega, by omega, by omega, h3, h4⟩
      · exact ⟨by omega, h2, h3, h4, h5⟩
    · rintro ⟨h1, h2, h3, h4, h5⟩
      by_cases ha : a = 65 - (k + 1)
      · left; exact ⟨ha, by omega, h4, ha ▸ h5⟩
      · right; exact ⟨by omega, h2, h3, h4, h5⟩

theorem primRowN_nodup (L k : ℕ) (hk : k ≤ 64) : (primRowN L k).Nodup := by
  induction k with
  | zero => simp [primRowN]
  | succ k ih =>
    rw [primRowN_succ]
    split_ifs with hg
    · refine List.nodup_cons.2 ⟨?_, ih (by omega)⟩
      intro hm
      have := (mem_primRowN L k (by omega) _ _).1 hm
      omega
    · exact ih (by omega)

theorem primAllN_nodup (k : ℕ) (hk : k ≤ 64) : (primAllN k).Nodup := by
  induction k with
  | zero => simp [primAllN]
  | succ k ih =>
    rw [primAllN_succ]
    refine List.Nodup.append (primRowN_nodup _ 64 le_rfl) (ih (by omega)) ?_
    intro x hx hy
    obtain ⟨a, b⟩ := x
    have h1 := (mem_primRowN _ 64 le_rfl a b).1 hx
    have h2 := (mem_primAllN k (by omega) a b).1 hy
    omega

/-- `D ∈ boxDirs INB` comes from a primitive `(L, |n|)` -/
theorem mem_boxDirsN (D : ℕ × ℤ) :
    D ∈ boxDirs INB ↔ (D.1, D.2.natAbs) ∈ primAllN 64 ∧ D.2 ≠ 0 := by
  rw [mem_primAllN 64 le_rfl]
  unfold boxDirs INB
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

-- the decoded entry of a box direction
set_option maxRecDepth 100000 in
theorem find_decN (pp : List (ℕ × ℕ × ℕ)) (r : RowNc) (hd : dirsEq r.dirs (primAllN 64) = true)
    (D : ℕ × ℤ) (hD : D ∈ boxDirs INB) :
    ∃ (j : ℕ) (e : Dir69), r.dirs[j]? = some e ∧ e.L = D.1 ∧ e.N = D.2.natAbs ∧ 1 ≤ e.L ∧ e.L ≤ 64 ∧ 1 ≤ e.N ∧ e.N ≤ 64 ∧
      RowNB.Bd (decN pp r) D = (e.B : ℚ) / Dq ∧ RowNB.Cd (decN pp r) D = (getC r.Cpk j : ℚ) / Dq ∧
      RowNB.Ulo (decN pp r) D = (e.ua : ℚ) / 512 ∧ RowNB.cap (decN pp r) D = e.cap := by
  have hk := dirsEq_keys _ _ hd
  obtain ⟨hp, hn0⟩ := (mem_boxDirsN D).1 hD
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
  have hpm := (mem_primAllN 64 le_rfl e.L e.N).1 (by rw [← hk]; rw [hL, hN]; exact hp)
  -- the decoded entry
  set x : (ℕ × ℤ) × ℚ × ℚ × ℚ × ℕ :=
    (D, (e.B : ℚ) / Dq, (getC r.Cpk j : ℚ) / Dq, (e.ua : ℚ) / 512, e.cap) with hx
  have hxm : x ∈ (decN pp r).dirs := by
    show x ∈ decDirs r.Cpk 0 r.dirs
    rw [mem_decDirs]
    refine ⟨j, e, hj, ?_⟩
    obtain ⟨L, n⟩ := D
    simp only at hL hN
    rcases Int.natAbs_eq n with h | h
    · left; simp only [hx, zero_add, Prod.mk.injEq, hL, true_and]; exact ⟨by omega, trivial⟩
    · right; simp only [hx, zero_add, Prod.mk.injEq, hL, true_and]; exact ⟨by omega, trivial⟩
  -- uniqueness of the key
  have hnd : (keysLN r.dirs).Nodup := by rw [hk]; exact primAllN_nodup 64 le_rfl
  have hu : ∀ y ∈ (decN pp r).dirs, (fun y => decide (y.1 = D)) y = true → y = x := by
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
    simp only [RowNB.Bd, RowNB.Cd, RowNB.Ulo, RowNB.cap, hf, hx, Option.map_some, Option.getD_some]

end F12S.R8.NC
