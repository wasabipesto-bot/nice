import R6Check69SoundJ
import R6Check69SoundP

/-!
# Round 6, leg 10 (builder D): `sumBd_eq` (Σ B over the box directions) and `bill_le` (the prime-power bill)
-/

namespace F12S.R6.C69

open F12S.R6 F12S.R6.Enc Real Finset

theorem keysLN_eq (l : List Dir69) : keysLN l = l.map (fun e => (e.L, e.N)) := by
  induction l with
  | nil => rfl
  | cons e l ih => simp [keysLN, ih]

/-- the decoded `B` of both signs of an encoded direction -/
theorem Bd_of_mem (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true) (e : Dir69)
    (he : e ∈ r.dirs) (n : ℤ) (hn : n = e.N ∨ n = -(e.N : ℤ)) :
    Row.Bd (decode pp r) (e.L, n) = (e.B : ℚ) / Dq := by
  have hk := dirsEq_keys _ _ hd
  have hkm : (e.L, e.N) ∈ primAll 32 := by
    rw [← hk, keysLN_eq]; exact List.mem_map.2 ⟨e, he, rfl⟩
  have hpm := (mem_primAll 32 le_rfl e.L e.N).1 hkm
  have hnat : n.natAbs = e.N := by rcases hn with rfl | rfl <;> simp
  have hD : ((e.L, n) : ℕ × ℤ) ∈ boxDirs I₀ := by
    rw [mem_boxDirs]
    refine ⟨by simp only; rw [hnat]; exact hkm, ?_⟩
    simp only; intro h0; rw [h0] at hnat; simp at hnat; omega
  obtain ⟨j, e', hj, hL, hN, -, -, -, -, hB, -, -, -⟩ := find_dec pp r hd (e.L, n) hD
  have he' : e' ∈ r.dirs := List.mem_of_getElem? hj
  have hnd : (r.dirs.map (fun e => (e.L, e.N))).Nodup := by
    rw [← keysLN_eq, hk]; exact primAll_nodup 32 le_rfl
  have hee : e' = e := List.inj_on_of_nodup_map hnd he' he (by simp only at hL hN ⊢; rw [hL, hN, hnat])
  rw [hB, hee]

theorem sumB_eq_map (l : List Dir69) : sumB l = (l.map (·.B)).sum := by
  induction l with
  | nil => rfl
  | cons e l ih => simp [sumB, ih, eA]

theorem sum_map_div (l : List Dir69) (c : ℝ) :
    (l.map (fun e => (e.B : ℝ) / c)).sum = (((l.map (·.B)).sum : ℕ) : ℝ) / c := by
  induction l with
  | nil => simp
  | cons e l ih => simp only [List.map_cons, List.sum_cons, Nat.cast_add, ih, add_div]

theorem sumBd_eq (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hd : dirsEq r.dirs (primAll 32) = true) :
    ∑ D ∈ boxDirs I₀, ((Row.Bd (decode pp r) D : ℚ) : ℝ) = 2 * ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ) := by
  have hk := dirsEq_keys _ _ hd
  have hnd : (r.dirs.map (fun e => (e.L, e.N))).Nodup := by
    rw [← keysLN_eq, hk]; exact primAll_nodup 32 le_rfl
  set g : ℕ × ℤ → ℝ := fun D => ((Row.Bd (decode pp r) D : ℚ) : ℝ) with hg
  -- the two signs as images of the key set
  have himg : ∀ (σ : ℤ), (σ = 1 ∨ σ = -1) →
      ((r.dirs.map (fun e => (e.L, e.N))).toFinset.image (fun x : ℕ × ℕ => (x.1, σ * (x.2 : ℤ)))) =
        (boxDirs I₀).filter (fun D => 0 < σ * D.2) := by
    intro σ hσ
    ext ⟨L, n⟩
    simp only [Finset.mem_image, List.mem_toFinset, Finset.mem_filter, mem_boxDirs, ← keysLN_eq, hk]
    constructor
    · rintro ⟨⟨a, b⟩, hm, hab⟩
      simp only [Prod.mk.injEq] at hab
      obtain ⟨rfl, rfl⟩ := hab
      have := (mem_primAll 32 le_rfl a b).1 hm
      refine ⟨⟨?_, ?_⟩, ?_⟩
      · rcases hσ with rfl | rfl <;> simpa using hm
      · rcases hσ with rfl | rfl <;> simp <;> omega
      · rcases hσ with rfl | rfl <;> simp <;> omega
    · rintro ⟨⟨hm, hn0⟩, hpos⟩
      refine ⟨(L, n.natAbs), hm, ?_⟩
      simp only [Prod.mk.injEq, true_and]
      rcases hσ with rfl | rfl
      · simp at hpos ⊢; omega
      · simp at hpos ⊢
        have : |n| = -n := abs_of_neg (by omega)
        omega
  have hinj : ∀ (σ : ℤ), (σ = 1 ∨ σ = -1) → Set.InjOn (fun x : ℕ × ℕ => (x.1, σ * (x.2 : ℤ)))
      ((r.dirs.map (fun e => (e.L, e.N))).toFinset : Set (ℕ × ℕ)) := by
    intro σ hσ x _ y _ hxy
    simp only [Prod.mk.injEq] at hxy
    obtain ⟨h1, h2⟩ := hxy
    have h3 : (x.2 : ℤ) = y.2 := by rcases hσ with rfl | rfl <;> linarith
    exact Prod.ext h1 (by exact_mod_cast h3)
  have hside : ∀ (σ : ℤ), (σ = 1 ∨ σ = -1) →
      ∑ D ∈ (boxDirs I₀).filter (fun D => 0 < σ * D.2), g D = ((sumB r.dirs : ℕ) : ℝ) / ((D : ℕ) : ℝ) := by
    intro σ hσ
    rw [← himg σ hσ, Finset.sum_image (hinj σ hσ), List.sum_toFinset _ hnd, List.map_map, sumB_eq_map,
      ← sum_map_div]
    congr 1
    apply List.map_congr_left
    intro e he
    simp only [Function.comp_apply, hg]
    rw [Bd_of_mem pp r hd e he _ (by rcases hσ with rfl | rfl <;> simp), cast_qD]
  have hsplit := Finset.sum_filter_add_sum_filter_not (boxDirs I₀) (fun D => 0 < (1 : ℤ) * D.2) g
  have hneg : (boxDirs I₀).filter (fun D => ¬ (0 < (1 : ℤ) * D.2)) = (boxDirs I₀).filter (fun D => 0 < (-1 : ℤ) * D.2) := by
    apply Finset.filter_congr
    intro D hD
    have := ((mem_boxDirs D).1 hD).2
    constructor <;> intro h <;> simp at h ⊢ <;> omega
  rw [hneg, hside 1 (Or.inl rfl), hside (-1) (Or.inr rfl)] at hsplit
  show ∑ D ∈ boxDirs I₀, g D = _
  rw [← hsplit]; ring

/-- the bill, termwise along the two lists -/
theorem billAux_ge (th : ℕ) (F : ℕ × ℕ × ℕ → ℝ) :
    ∀ (l : List (ℕ × ℕ × ℕ)) (hs : List ℕ), hs.length = l.length →
      (∀ (i : ℕ) (e : ℕ × ℕ × ℕ) (h : ℕ), l[i]? = some e → hs[i]? = some h →
        F e ≤ (((h - th) * e.2.2 : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256)) →
      (l.map F).sum ≤ ((billAux th hs l : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256) := by
  intro l
  induction l with
  | nil => intro hs _ _; cases hs <;> simp [billAux]
  | cons e l ih =>
    intro hs hlen h
    cases hs with
    | nil => simp at hlen
    | cons b hs =>
      have h0 := h 0 e b rfl rfl
      have h1 := ih hs (by simpa using hlen) (fun i e' h' he hh => h (i + 1) e' h' (by simpa using he) (by simpa using hh))
      simp only [List.map_cons, List.sum_cons, billAux, eA, eM, eS]
      push_cast
      rw [add_div]
      try simp only [eM, eS] at h0
      push_cast at h0
      linarith

theorem bill_le (pp : List (ℕ × ℕ × ℕ)) (r : Row69) (hpp : PPFacts pp) (hlen : r.H.length = pp.length) :
    ∑ q ∈ (Finset.Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q),
        max 0 (((Row.Hq (decode pp r) q : ℚ) : ℝ) - ((decode pp r).θ : ℝ)) * Real.logb 2 (q.minFac : ℝ) ≤
      ((billAux r.th r.H pp : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256) := by
  have hset : (Finset.Icc 2 Qmax).filter (fun q => IsPrimePow q ∧ ¬ 5 ∣ q) = (pp.map (·.1)).toFinset := by
    ext q; rw [Finset.mem_filter, List.mem_toFinset, hpp.mem q]
  rw [hset, List.sum_toFinset _ hpp.nodup, List.map_map]
  apply billAux_ge r.th _ pp r.H hlen
  intro i e h he hh
  have hq := Hq_decode pp r hpp.nodup i e h he hh
  have hmem : e ∈ pp := List.mem_of_getElem? he
  have hmf := hpp.minFac e hmem
  have hlog := hpp.log e hmem
  simp only [Function.comp_apply]
  rw [hq, ← hmf, cast_qD, show (((decode pp r).θ : ℚ) : ℝ) = (r.th : ℝ) / (D : ℕ) from cast_qD r.th]
  have Dp := Dr_pos
  have hm : max 0 ((h : ℝ) / (D : ℕ) - (r.th : ℝ) / (D : ℕ)) = (((h - r.th : ℕ)) : ℝ) / (D : ℕ) := by
    rw [cast_tsub_eq_max, ← sub_div, ← max_div_div_right Dp.le, zero_div]
  rw [hm]
  have h0 : (0 : ℝ) ≤ (((h - r.th : ℕ)) : ℝ) / (D : ℕ) := by positivity
  calc (((h - r.th : ℕ)) : ℝ) / (D : ℕ) * Real.logb 2 (e.2.1 : ℝ)
      ≤ (((h - r.th : ℕ)) : ℝ) / (D : ℕ) * ((e.2.2 : ℝ) / 256) := mul_le_mul_of_nonneg_left hlog h0
    _ = (((h - r.th) * e.2.2 : ℕ) : ℝ) / (((D : ℕ) : ℝ) * 256) := by push_cast; field_simp

end F12S.R6.C69
