/-
  Conj7.Slice: conditioning on the position `i` of the digit 0 (PROOF.md Lemma 1), the
  reindexing of one slice to embeddings `Fin n ↪ Fin n` along an ordering `ρ` of the other
  positions, and the bound for one slice (stages A–C with the dense-set bound).
-/
import Conj7.Bridge
import Conj7.Peel

open Finset

namespace Conj7

/-- The non-leading positions. -/
def NL (b s : ℕ) : Finset (Fin b) :=
  univ.filter (fun k : Fin b => (k : ℕ) ≠ s - 1 ∧ (k : ℕ) ≠ b - 1)

/-- The slice of assignments that put the digit 0 at position `i`. -/
noncomputable def slice {b : ℕ} (i : Fin b) : Finset (Fin b ↪ Fin b) := univ.filter (fun σ => (σ i : ℕ) = 0)

/-- Lemma 1: split 𝒫 by the position of 0. -/
theorem sum_Pset_split (b s : ℕ) (hs : 1 ≤ s) (hsb : s < b) {M : Type*} [AddCommMonoid M]
    (f : (Fin b ↪ Fin b) → M) :
    ∑ σ ∈ Pset b s, f σ = ∑ i ∈ NL b s, ∑ σ ∈ slice i, f σ := by
  have hP : Pset b s = (NL b s).biUnion slice := by
    ext σ
    simp only [Pset, NL, slice, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_biUnion]
    constructor
    · intro hσ
      have hsurj : Function.Surjective σ := Finite.injective_iff_surjective.1 σ.injective
      obtain ⟨i, hi⟩ := hsurj ⟨0, by omega⟩
      refine ⟨i, ⟨?_, ?_⟩, by rw [hi]⟩
      · intro h; exact hσ i (Or.inl h) (by rw [hi])
      · intro h; exact hσ i (Or.inr h) (by rw [hi])
    · rintro ⟨i, ⟨h1, h2⟩, hi⟩ k hk h0
      have : σ k = σ i := Fin.ext (by rw [h0, hi])
      have := σ.injective this
      subst this
      rcases hk with hk | hk <;> contradiction
  rw [hP, Finset.sum_biUnion]
  intro i _ j _ hij
  simp only [Function.onFun]
  rw [Finset.disjoint_left]
  intro σ hσi hσj
  simp only [slice, Finset.mem_filter, Finset.mem_univ, true_and] at hσi hσj
  exact hij (σ.injective (Fin.ext (by rw [hσi, hσj])))

section SliceBij

lemma rho_surj {n : ℕ} (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i) (k : Fin (n + 1)) (hk : k ≠ i) : ∃ c, ρ c = k := by
  have hsub : univ.map ρ ⊆ univ.erase i := by
    intro x hx
    simp only [Finset.mem_map, Finset.mem_univ, true_and] at hx
    obtain ⟨c, rfl⟩ := hx
    simp [hρ c]
  have heq := Finset.eq_of_subset_of_card_le hsub (by simp)
  have : k ∈ univ.map ρ := by rw [heq]; simp [hk]
  simpa using this

/-- From a digit assignment of the other positions (values `1..n` shifted to `0..n-1`) to
an assignment of all positions with `0` at `i`. -/
noncomputable def toS {n : ℕ} (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i)
    (t : Fin n ↪ Fin n) : Fin (n + 1) ↪ Fin (n + 1) where
  toFun k := if h : ∃ c, ρ c = k then (t h.choose).succ else 0
  inj' := by
    intro k l hkl
    by_cases hk : ∃ c, ρ c = k <;> by_cases hl : ∃ c, ρ c = l <;>
      simp only [hk, hl, dite_true, dite_false] at hkl
    · have := t.injective (Fin.succ_injective _ hkl)
      rw [← hk.choose_spec, ← hl.choose_spec, this]
    · exact absurd hkl (Fin.succ_ne_zero _)
    · exact absurd hkl.symm (Fin.succ_ne_zero _)
    · by_contra hne
      by_cases hki : k = i
      · exact hl (rho_surj i ρ hρ l (fun h => hne (hki.trans h.symm)))
      · exact hk (rho_surj i ρ hρ k hki)

lemma toS_rho {n : ℕ} (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i) (t : Fin n ↪ Fin n) (c : Fin n) : toS i ρ hρ t (ρ c) = (t c).succ := by
  have h : ∃ c', ρ c' = ρ c := ⟨c, rfl⟩
  change (if h : ∃ c', ρ c' = ρ c then (t h.choose).succ else 0) = _
  rw [dite_eq_left_of_eq_true (eq_true h), ρ.injective h.choose_spec]

lemma toS_i {n : ℕ} (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i) (t : Fin n ↪ Fin n) : toS i ρ hρ t i = 0 := by
  have h : ¬ ∃ c, ρ c = i := fun ⟨c, hc⟩ => hρ c hc
  change (if h : ∃ c, ρ c = i then (t h.choose).succ else 0) = _
  rw [dite_eq_right_of_eq_false (eq_false h)]

lemma slice_ne_zero {n : ℕ} (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i) {σ : Fin (n + 1) ↪ Fin (n + 1)} (hσ : (σ i : ℕ) = 0) (c : Fin n) :
    σ (ρ c) ≠ 0 := by
  intro h
  exact hρ c (σ.injective (Fin.ext (by rw [h, hσ]; rfl)))

/-- From an assignment with `0` at `i` to the assignment of the other positions. -/
noncomputable def toT {n : ℕ} (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i) (σ : Fin (n + 1) ↪ Fin (n + 1)) (hσ : (σ i : ℕ) = 0) : Fin n ↪ Fin n where
  toFun c := (σ (ρ c)).pred (slice_ne_zero i ρ hρ hσ c)
  inj' := by
    intro c d hcd
    have := Fin.pred_inj.1 hcd
    exact ρ.injective (σ.injective this)

lemma sum_slice_eq {n : ℕ} (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i) {M : Type*} [AddCommMonoid M] (F : (Fin (n + 1) ↪ Fin (n + 1)) → M) :
    ∑ σ ∈ slice i, F σ = ∑ t : Fin n ↪ Fin n, F (toS i ρ hρ t) := by
  symm
  refine Finset.sum_bij' (fun t _ => toS i ρ hρ t)
    (fun σ hσ => toT i ρ hρ σ (by simpa [slice] using hσ)) ?_ ?_ ?_ ?_ ?_
  · intro t _
    simp [slice, toS_i]
  · intro σ _; exact Finset.mem_univ _
  · intro t _
    ext c
    simp [toT, toS_rho]
  · intro σ hσ
    have hσ' : (σ i : ℕ) = 0 := by simpa [slice] using hσ
    ext k
    rcases eq_or_ne k i with rfl | hki
    · rw [toS_i]; simp [hσ']
    · obtain ⟨c, rfl⟩ := rho_surj i ρ hρ k hki
      rw [toS_rho]
      rw [Fin.val_succ]
      have h1 := slice_ne_zero i ρ hρ hσ' c
      change ((σ (ρ c)).pred h1 : ℕ) + 1 = _
      rw [Fin.val_pred]
      have h2 : (σ (ρ c) : ℕ) ≠ 0 := fun h => h1 (Fin.ext h)
      omega
  · intro t _; rfl

end SliceBij

/-- One slice, reindexed along `ρ` (an enumeration of the positions other than `i`). -/
theorem slice_sum (n : ℕ) (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1)) (hρ : ∀ c, ρ c ≠ i)
    (w : Fin (n + 1) → ℝ) :
    ∑ σ ∈ slice i, ee (phaseSum w σ) =
      ∑ t : Fin n ↪ Fin n, ee (∑ c, (((t c : ℕ) : ℝ) + 1) * w (ρ c)) := by
  rw [sum_slice_eq i ρ hρ]
  refine Finset.sum_congr rfl (fun t _ => ?_)
  congr 1
  rw [phaseSum, ← Finset.add_sum_erase _ _ (Finset.mem_univ i), toS_i]
  have hmap : univ.erase i = univ.map ρ := by
    symm
    apply Finset.eq_of_subset_of_card_le
    · intro x hx
      simp only [Finset.mem_map, Finset.mem_univ, true_and] at hx
      obtain ⟨c, rfl⟩ := hx
      simp [hρ c]
    · simp
  rw [hmap, Finset.sum_map]
  simp [toS_rho]

theorem card_slice (n : ℕ) (i : Fin (n + 1)) : (slice i).card = n.factorial := by
  have := sum_slice_eq (M := ℕ) i (Fin.succAboveEmb i) (fun c => Fin.succAbove_ne i c) (fun _ => 1)
  simp only [Finset.sum_const, smul_eq_mul, mul_one, Finset.card_univ] at this
  rw [this, Fintype.card_embedding_eq]
  simp [Nat.descFactorial_self]

theorem card_Pset (b s : ℕ) (hs : 1 ≤ s) (hsb : s < b) :
    (Pset b s).card = (NL b s).card * (b - 1).factorial := by
  obtain ⟨n, rfl⟩ : ∃ n, b = n + 1 := ⟨b - 1, by omega⟩
  have := sum_Pset_split (n + 1) s hs hsb (M := ℕ) (fun _ => 1)
  simp only [Finset.sum_const, smul_eq_mul, mul_one] at this
  rw [this]
  simp [card_slice]

/-- The bound for one slice. `ρ` lists the positions other than `i`, the first `m` pairs
`(ρ(2j), ρ(2j+1))` being far. -/
theorem slice_bound (n : ℕ) (hn : 1 ≤ n) (i : Fin (n + 1)) (ρ : Fin n ↪ Fin (n + 1))
    (hρ : ∀ c, ρ c ≠ i) (w : Fin (n + 1) → ℝ) (m : ℕ) (h2m : 2 * m ≤ n) (hcap : 32 * m ≤ n)
    (hfar : ∀ j : Fin m, Far (n + 1) (w (ρ (pL h2m j))) (w (ρ (pR h2m j)))) :
    ‖∑ σ ∈ slice i, ee (phaseSum w σ)‖ ≤ (n.factorial : ℝ) * (7 / 8 : ℝ) ^ m := by
  rw [slice_sum n i ρ hρ w]
  have hA := stageA (D := Fin n) h2m (fun v : Fin n => ((v : ℕ) : ℝ) + 1) (fun c => w (ρ c))
  beta_reduce at hA
  refine hA.trans ?_
  set Δ : Fin m → ℝ := fun j => w (ρ (pL h2m j)) - w (ρ (pR h2m j)) with hΔ
  let G : (Fin (2 * m) ↪ Fin n) → ℝ := fun e =>
    ∏ j : Fin m, gpair (Δ j) ((e (pL le_rfl j) : ℕ) : ℝ) ((e (pR le_rfl j) : ℕ) : ℝ)
  have hG : ∀ t : Fin n ↪ Fin n, (∏ j : Fin m, gpair (w (ρ (pL h2m j)) - w (ρ (pR h2m j)))
      (((t (pL h2m j) : ℕ) : ℝ) + 1) (((t (pR h2m j) : ℕ) : ℝ) + 1)) =
      G ((Fin.castLEEmb h2m).trans t) := by
    intro t
    refine Finset.prod_congr rfl (fun j _ => ?_)
    simp only [gpair, add_sub_add_right_eq_sub]
    rfl
  simp_rw [hG]
  rw [stageB h2m G]
  have hC := stageC (D := Fin n) (7 / 8) (by norm_num) m
    (fun j x y => gpair (Δ j) ((x : ℕ) : ℝ) ((y : ℕ) : ℝ)) (fun j x y => gpair_nonneg _ _ _)
    (fun j R hR => by
      have hfj := hfar j
      have := dense_bound n hn (Δ j) hfj R (by omega)
      simpa using this)
  simp only [Fintype.card_fin] at hC ⊢
  calc ((n - 2 * m).descFactorial (n - 2 * m) : ℝ) * ∑ e, G e
      ≤ ((n - 2 * m).descFactorial (n - 2 * m) : ℝ) * ((n.descFactorial (2 * m) : ℝ) * (7 / 8) ^ m) :=
        mul_le_mul_of_nonneg_left hC (by positivity)
    _ = (n.factorial : ℝ) * (7 / 8) ^ m := by
        rw [Nat.descFactorial_self, ← mul_assoc]
        congr 1
        exact_mod_cast Nat.factorial_mul_descFactorial h2m

end Conj7
