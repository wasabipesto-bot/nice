/-
  Conj7.Matching: a list of disjoint far pairs whose unmatched positions lie in one arc
  (PROOF.md Lemma 6, crude form), the slice pair lists, and the orderings `ρ`.
-/
import Conj7.Basic

open Finset

namespace Conj7

variable {α : Type*}

/-- The positions covered by a list of pairs, in order `p₀, q₀, p₁, q₁, …`. -/
def flat (L : List (α × α)) : List α := L.flatMap (fun p => [p.1, p.2])

@[simp] lemma flat_nil : flat ([] : List (α × α)) = [] := rfl

@[simp] lemma flat_cons (p : α × α) (L : List (α × α)) : flat (p :: L) = p.1 :: p.2 :: flat L := rfl

lemma mem_flat {x : α} {L : List (α × α)} : x ∈ flat L ↔ ∃ p ∈ L, x = p.1 ∨ x = p.2 := by
  induction L with
  | nil => simp
  | cons p L ih =>
    simp only [flat_cons, List.mem_cons, ih]
    constructor
    · rintro (h | h | ⟨q, hq, h⟩)
      · exact ⟨p, Or.inl rfl, Or.inl h⟩
      · exact ⟨p, Or.inl rfl, Or.inr h⟩
      · exact ⟨q, Or.inr hq, h⟩
    · rintro ⟨q, rfl | hq, h⟩
      · rcases h with h | h
        · exact Or.inl h
        · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr ⟨q, hq, h⟩)

lemma length_flat (L : List (α × α)) : (flat L).length = 2 * L.length := by
  induction L with
  | nil => rfl
  | cons p L ih => simp [ih]; ring

lemma flat_getElem_left (L : List (α × α)) (j : ℕ) (hj : j < L.length) (h : 2 * j < (flat L).length) :
    (flat L)[2 * j] = L[j].1 := by
  induction L generalizing j with
  | nil => simp at hj
  | cons p L ih =>
    cases j with
    | zero => simp
    | succ j =>
      have hj' : j < L.length := by simpa using hj
      have h' : 2 * j < (flat L).length := by rw [length_flat]; omega
      simp only [flat_cons, show 2 * (j + 1) = 2 * j + 1 + 1 by ring, List.getElem_cons_succ,
        List.getElem_cons_succ]
      rw [ih j hj' h']

lemma flat_getElem_right (L : List (α × α)) (j : ℕ) (hj : j < L.length)
    (h : 2 * j + 1 < (flat L).length) :
    (flat L)[2 * j + 1] = L[j].2 := by
  induction L generalizing j with
  | nil => simp at hj
  | cons p L ih =>
    cases j with
    | zero => simp
    | succ j =>
      have hj' : j < L.length := by simpa using hj
      have h' : 2 * j + 1 < (flat L).length := by rw [length_flat]; omega
      simp only [flat_cons, show 2 * (j + 1) + 1 = 2 * j + 1 + 1 + 1 by ring,
        List.getElem_cons_succ]
      rw [ih j hj' h']

/-- A valid matching: disjoint pairs, each far. -/
def Valid {b : ℕ} (w : Fin b → ℝ) (L : List (Fin b × Fin b)) : Prop :=
  (flat L).Nodup ∧ ∀ p ∈ L, Far b (w p.1) (w p.2)

lemma Valid.sublist {b : ℕ} {w : Fin b → ℝ} {L L' : List (Fin b × Fin b)} (h : Valid w L)
    (h' : L'.Sublist L) : Valid w L' := by
  refine ⟨h.1.sublist (h'.flatMap _), fun p hp => h.2 p (h'.subset hp)⟩

/-- The arc step: if `x - y` is not far, then `fract(x - y + 4/b) < 8/b`. -/
lemma fract_near {b : ℕ} (hb : 9 ≤ b) (x y : ℝ) (h : ¬ Far b x y) :
    Int.fract (x - y + 4 / (b : ℝ)) < 8 / (b : ℝ) := by
  have hbR : (9 : ℝ) ≤ b := by exact_mod_cast hb
  have h4 : 4 / (b : ℝ) < 1 / 2 := by rw [div_lt_iff₀ (by linarith)]; linarith
  have h4' : 0 < 4 / (b : ℝ) := by positivity
  have e8 : 8 / (b : ℝ) = 4 / b + 4 / b := by ring
  unfold Far at h
  rcases not_and_or.1 h with h | h
  · push Not at h
    have := Int.fract_add_le (x - y) (4 / (b : ℝ))
    rw [Int.fract_eq_self.2 ⟨h4'.le, by linarith⟩] at this
    linarith
  · push Not at h
    have hf : Int.fract (x - y + 4 / (b : ℝ)) = Int.fract (x - y) + 4 / b - 1 := by
      rw [Int.fract_eq_iff]
      refine ⟨by linarith, by linarith [Int.fract_lt_one (x - y)], ⌊x - y⌋ + 1, ?_⟩
      push_cast
      have := Int.fract_add_floor (x - y)
      linarith
    rw [hf]; linarith [Int.fract_lt_one (x - y)]

/-- Lemma 6, crude: a valid matching such that all unmatched positions lie in one arc of
length `8/b`, hence of length `W ≥ 8/b`; so at most `2·|L|` positions are outside. -/
theorem matching_exists (b : ℕ) (hb : 9 ≤ b) (w : Fin b → ℝ) (W : ℝ) (hW : 8 / (b : ℝ) ≤ W) :
    ∃ L : List (Fin b × Fin b), Valid w L ∧
      ∃ α : ℝ, (univ.filter (fun k : Fin b => ¬ Int.fract (w k - α) ≤ W)).card ≤ 2 * L.length := by
  have hbR : (9 : ℝ) ≤ b := by exact_mod_cast hb
  have h8 : 8 / (b : ℝ) < 1 := by rw [div_lt_iff₀ (by linarith)]; linarith
  -- strong induction on the set of positions still to be matched
  have key : ∀ S : Finset (Fin b), ∃ L : List (Fin b × Fin b), Valid w L ∧
      (∀ x ∈ flat L, x ∈ S) ∧ ∃ α : ℝ,
        (S.filter (fun k : Fin b => ¬ Int.fract (w k - α) ≤ W)).card ≤ 2 * L.length := by
    intro S
    induction S using Finset.strongInduction with
    | H S ih =>
      by_cases hfar : ∃ u ∈ S, ∃ v ∈ S, u ≠ v ∧ Far b (w u) (w v)
      · obtain ⟨u, hu, v, hv, huv, hf⟩ := hfar
        have hsub : (S.erase u).erase v ⊂ S :=
          lt_of_le_of_lt (Finset.erase_subset _ _) (Finset.erase_ssubset hu)
        obtain ⟨L, hL, hLS, α, hα⟩ := ih _ hsub
        refine ⟨(u, v) :: L, ⟨?_, ?_⟩, ?_, α, ?_⟩
        · simp only [flat_cons, List.nodup_cons, List.mem_cons, not_or]
          refine ⟨⟨huv, fun h => ?_⟩, fun h => ?_, hL.1⟩
          · have := hLS u h; simp at this
          · have := hLS v h; simp at this
        · intro p hp
          simp only [List.mem_cons] at hp
          rcases hp with rfl | hp
          · exact hf
          · exact hL.2 p hp
        · intro x hx
          simp only [flat_cons, List.mem_cons] at hx
          rcases hx with rfl | rfl | hx
          · exact hu
          · exact hv
          · exact Finset.mem_of_mem_erase (Finset.mem_of_mem_erase (hLS x hx))
        · have hsub2 : S.filter (fun k : Fin b => ¬ Int.fract (w k - α) ≤ W) ⊆
              insert u (insert v (((S.erase u).erase v).filter
                (fun k : Fin b => ¬ Int.fract (w k - α) ≤ W))) := by
            intro k hk
            simp only [Finset.mem_filter] at hk
            simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_erase]
            by_cases h1 : k = u
            · exact Or.inl h1
            · by_cases h2 : k = v
              · exact Or.inr (Or.inl h2)
              · exact Or.inr (Or.inr ⟨⟨h2, h1, hk.1⟩, hk.2⟩)
          refine (Finset.card_le_card hsub2).trans ?_
          refine (Finset.card_insert_le _ _).trans ?_
          have := Finset.card_insert_le v (((S.erase u).erase v).filter
                (fun k : Fin b => ¬ Int.fract (w k - α) ≤ W))
          simp only [List.length_cons]
          omega
      · push Not at hfar
        refine ⟨[], ⟨by simp, by simp⟩, by simp, ?_⟩
        rcases S.eq_empty_or_nonempty with hS | ⟨u₀, hu₀⟩
        · exact ⟨0, by simp [hS]⟩
        · refine ⟨w u₀ - 4 / b, ?_⟩
          simp only [List.length_nil, Nat.mul_zero, Nat.le_zero, Finset.card_eq_zero,
            Finset.filter_eq_empty_iff, not_not]
          intro k hk
          have e : w k - (w u₀ - 4 / (b : ℝ)) = w k - w u₀ + 4 / b := by ring
          rw [e]
          by_cases hku : k = u₀
          · subst hku
            rw [sub_self, zero_add, Int.fract_eq_self.2 ⟨by positivity, by
              rw [div_lt_iff₀ (by linarith)]; linarith⟩]
            have : 4 / (b : ℝ) ≤ 8 / b := by gcongr; norm_num
            linarith
          · have := fract_near hb (w k) (w u₀) (fun hf => hfar k hk u₀ hu₀ hku hf)
            linarith
  obtain ⟨L, hL, -, α, hα⟩ := key univ
  exact ⟨L, hL, α, hα⟩

/-- The pairs used in the slice of `i`: the first `m'` pairs, minus the one containing `i`. -/
def slicePairs {b : ℕ} (L : List (Fin b × Fin b)) (m' : ℕ) (i : Fin b) : List (Fin b × Fin b) :=
  (L.take m').filter (fun p => p.1 ≠ i ∧ p.2 ≠ i)

lemma not_mem_flat_slicePairs {b : ℕ} (L : List (Fin b × Fin b)) (m' : ℕ) (i : Fin b) :
    i ∉ flat (slicePairs L m' i) := by
  intro hi
  rw [mem_flat] at hi
  obtain ⟨p, hp, hp'⟩ := hi
  simp only [slicePairs, List.mem_filter, decide_eq_true_eq] at hp
  rcases hp' with h | h
  · exact hp.2.1 h.symm
  · exact hp.2.2 h.symm

lemma length_slicePairs_of_not_mem {b : ℕ} (L : List (Fin b × Fin b)) (m' : ℕ) (i : Fin b)
    (hi : i ∉ flat (L.take m')) : (slicePairs L m' i).length = (L.take m').length := by
  rw [slicePairs, List.filter_eq_self.2]
  intro p hp
  simp only [decide_eq_true_eq]
  refine ⟨fun h => hi (mem_flat.2 ⟨p, hp, Or.inl h.symm⟩),
    fun h => hi (mem_flat.2 ⟨p, hp, Or.inr h.symm⟩)⟩

lemma length_slicePairs_ge {b : ℕ} (L : List (Fin b × Fin b)) (hL : (flat L).Nodup) (m' : ℕ)
    (i : Fin b) : (L.take m').length ≤ (slicePairs L m' i).length + 1 := by
  have key : ∀ P : List (Fin b × Fin b), (flat P).Nodup →
      P.length ≤ (P.filter (fun p => p.1 ≠ i ∧ p.2 ≠ i)).length + 1 := by
    intro P hP
    induction P with
    | nil => simp
    | cons p P ih =>
      simp only [flat_cons, List.nodup_cons, List.mem_cons, not_or] at hP
      have ihP := ih hP.2.2
      by_cases hq : p.1 ≠ i ∧ p.2 ≠ i
      · rw [List.filter_cons_of_pos (by simpa using hq)]
        simp only [List.length_cons]; omega
      · rw [List.filter_cons_of_neg (by simpa using hq)]
        have hiP : i ∉ flat P := by
          intro hi
          rcases not_and_or.1 hq with h | h
          · push Not at h; exact hP.1.2 (h ▸ hi)
          · push Not at h; exact hP.2.1 (h ▸ hi)
        have := length_slicePairs_of_not_mem P P.length i (by rwa [List.take_length])
        simp only [slicePairs, List.take_length] at this
        simp only [List.length_cons]; omega
  exact key _ (hL.sublist ((List.take_sublist _ _).flatMap _))

/-- An ordering of the positions other than `i` that starts with the pairs of `P`. -/
theorem ordering_exists (n : ℕ) (i : Fin (n + 1)) (P : List (Fin (n + 1) × Fin (n + 1)))
    (hP : (flat P).Nodup) (hi : i ∉ flat P) :
    2 * P.length ≤ n ∧ ∃ ρ : Fin n ↪ Fin (n + 1), (∀ c, ρ c ≠ i) ∧
      ∀ j (hj : j < P.length) (h1 : 2 * j < n) (h2 : 2 * j + 1 < n),
        ρ ⟨2 * j, h1⟩ = P[j].1 ∧ ρ ⟨2 * j + 1, h2⟩ = P[j].2 := by
  classical
  set rest : List (Fin (n + 1)) := (univ.filter (fun k => k ≠ i ∧ k ∉ flat P)).toList with hrest
  set Lp := flat P ++ rest with hLp
  have hnd : Lp.Nodup := by
    rw [hLp, List.nodup_append]
    refine ⟨hP, Finset.nodup_toList _, ?_⟩
    intro x hx y hy hxy
    subst hxy
    simp only [hrest, Finset.mem_toList, Finset.mem_filter] at hy
    exact hy.2.2 hx
  have hmem : ∀ x, x ∈ Lp ↔ x ≠ i := by
    intro x
    simp only [hLp, List.mem_append, hrest, Finset.mem_toList, Finset.mem_filter,
      Finset.mem_univ, true_and]
    constructor
    · rintro (h | h)
      · rintro rfl; exact hi h
      · exact h.1
    · intro h
      by_cases hx : x ∈ flat P
      · exact Or.inl hx
      · exact Or.inr ⟨h, hx⟩
  have hlen : Lp.length = n := by
    rw [← List.toFinset_card_of_nodup hnd]
    have : Lp.toFinset = univ.erase i := by
      ext x; simp [hmem]
    rw [this, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ, Fintype.card_fin]
    rfl
  have hflat : (flat P).length ≤ Lp.length := by simp [hLp]
  refine ⟨by have := length_flat P; omega, ?_⟩
  let ρ : Fin n ↪ Fin (n + 1) := ⟨fun c => Lp[(c : ℕ)]'(by rw [hlen]; exact c.2), by
    intro c d hcd
    exact Fin.ext ((List.Nodup.getElem_inj_iff hnd).1 hcd)⟩
  refine ⟨ρ, fun c => (hmem _).1 (List.getElem_mem _), fun j hj h1 h2 => ⟨?_, ?_⟩⟩
  · have hj2 : 2 * j < (flat P).length := by rw [length_flat]; omega
    show Lp[2 * j]'_ = _
    simp only [hLp]
    rw [List.getElem_append_left hj2, flat_getElem_left P j hj hj2]
  · have hj2 : 2 * j + 1 < (flat P).length := by rw [length_flat]; omega
    show Lp[2 * j + 1]'_ = _
    simp only [hLp]
    rw [List.getElem_append_left hj2, flat_getElem_right P j hj hj2]

end Conj7
