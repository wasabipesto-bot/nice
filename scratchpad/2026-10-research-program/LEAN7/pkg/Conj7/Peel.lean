/-
  Conj7.Peel: sums over embeddings `Fin N ↪ D`.
  * stageA: the swap identity, all pairs at once, giving a product of `gpair` factors;
  * stageB: coordinates that the summand ignores contribute a descending factorial;
  * stageC: the pairs revealed one at a time against a dense set of unused values.
  Pairs sit at coordinates `(2j, 2j+1)`, `j < m`, `2m ≤ N`.
-/
import Conj7.Basic

open Finset

namespace Conj7

set_option linter.unusedSectionVars false

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- Left coordinate of pair `j`. -/
def pL {N m : ℕ} (h : 2 * m ≤ N) (j : Fin m) : Fin N := ⟨2 * j, by omega⟩

/-- Right coordinate of pair `j`. -/
def pR {N m : ℕ} (h : 2 * m ≤ N) (j : Fin m) : Fin N := ⟨2 * j + 1, by omega⟩

/-- Peel the last coordinate of an embedding. -/
noncomputable def lastEquiv (n : ℕ) : (Fin (n + 1) ↪ D) ≃ Σ e : Fin n ↪ D, ↥(Set.range e)ᶜ :=
  ((finSuccEquivLast (n := n)).embeddingCongr (Equiv.refl D)).trans
    (Function.Embedding.optionEmbeddingEquiv (Fin n) D)

@[simp] lemma lastEquiv_symm_castSucc {n : ℕ} (p : Σ e : Fin n ↪ D, ↥(Set.range e)ᶜ) (i : Fin n) :
    (lastEquiv n).symm p (Fin.castSucc i) = p.1 i := by
  simp [lastEquiv, Equiv.embeddingCongr, Function.Embedding.optionElim]

@[simp] lemma lastEquiv_symm_last {n : ℕ} (p : Σ e : Fin n ↪ D, ↥(Set.range e)ᶜ) :
    (lastEquiv n).symm p (Fin.last n) = p.2 := by
  simp [lastEquiv, Equiv.embeddingCongr, Function.Embedding.optionElim]

lemma range_lastEquiv_symm {n : ℕ} (p : Σ e : Fin n ↪ D, ↥(Set.range e)ᶜ) :
    Set.range ((lastEquiv n).symm p) = insert (p.2 : D) (Set.range p.1) := by
  ext y
  simp only [Set.mem_range, Set.mem_insert_iff, Fin.exists_fin_succ', lastEquiv_symm_castSucc,
    lastEquiv_symm_last]
  constructor
  · rintro (h | h)
    · exact Or.inr h
    · exact Or.inl h.symm
  · rintro (h | h)
    · exact Or.inr h.symm
    · exact Or.inl h

lemma sum_lastEquiv {n : ℕ} {M : Type*} [AddCommMonoid M] (F : (Fin (n + 1) ↪ D) → M) :
    ∑ t : Fin (n + 1) ↪ D, F t =
      ∑ e : Fin n ↪ D, ∑ x : ↥(Set.range e)ᶜ, F ((lastEquiv n).symm ⟨e, x⟩) := by
  rw [← Fintype.sum_sigma (fun p : Σ e : Fin n ↪ D, ↥(Set.range e)ᶜ => F ((lastEquiv n).symm p))]
  exact (Equiv.sum_comp (lastEquiv n).symm F).symm

lemma sum_compl_range {n : ℕ} {M : Type*} [AddCommMonoid M] (e : Fin n ↪ D) (f : D → M) :
    ∑ x : ↥(Set.range e)ᶜ, f x = ∑ x ∈ (univ.map e)ᶜ, f x := by
  refine (Finset.sum_subtype _ (fun x => ?_) f).symm
  simp

lemma card_compl_map {n : ℕ} (e : Fin n ↪ D) :
    ((univ.map e)ᶜ : Finset D).card = Fintype.card D - n := by
  rw [Finset.card_compl, Finset.card_map, Finset.card_univ, Fintype.card_fin]

/-- Peel the last coordinate when the summand ignores it. -/
lemma sum_emb_restrict (n : ℕ) (G : (Fin n ↪ D) → ℝ) :
    ∑ t : Fin (n + 1) ↪ D, G (Fin.castSuccEmb.trans t) =
      ((Fintype.card D - n : ℕ) : ℝ) * ∑ e : Fin n ↪ D, G e := by
  rw [sum_lastEquiv, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun e _ => ?_)
  have h : ∀ x : ↥(Set.range e)ᶜ, G (Fin.castSuccEmb.trans ((lastEquiv n).symm ⟨e, x⟩)) = G e := by
    intro x; congr 1; ext i; simp
  rw [Finset.sum_congr rfl (fun x _ => h x), sum_compl_range e (fun _ => G e), Finset.sum_const,
    card_compl_map, nsmul_eq_mul]

/-- Peel the last two coordinates (one pair). -/
lemma sum_emb_two (n : ℕ) (H : (Fin n ↪ D) → ℝ) (g : D → D → ℝ) :
    ∑ t : Fin (n + 2) ↪ D,
        H ((Fin.castSuccEmb.trans Fin.castSuccEmb).trans t) * g (t ⟨n, by omega⟩) (t ⟨n + 1, by omega⟩)
      = ∑ e : Fin n ↪ D, H e * ∑ x ∈ (univ.map e)ᶜ, ∑ y ∈ ((univ.map e)ᶜ).erase x, g x y := by
  rw [sum_lastEquiv]
  have h1 : ∀ (e1 : Fin (n + 1) ↪ D) (y : ↥(Set.range e1)ᶜ),
      H ((Fin.castSuccEmb.trans Fin.castSuccEmb).trans ((lastEquiv (n + 1)).symm ⟨e1, y⟩)) *
        g ((lastEquiv (n + 1)).symm ⟨e1, y⟩ ⟨n, by omega⟩)
          ((lastEquiv (n + 1)).symm ⟨e1, y⟩ ⟨n + 1, by omega⟩)
      = H (Fin.castSuccEmb.trans e1) * g (e1 (Fin.last n)) y := by
    intro e1 y
    have hn : (⟨n, by omega⟩ : Fin (n + 2)) = Fin.castSucc (Fin.last n) := rfl
    have hn1 : (⟨n + 1, by omega⟩ : Fin (n + 2)) = Fin.last (n + 1) := rfl
    rw [hn, hn1, lastEquiv_symm_castSucc, lastEquiv_symm_last]
    congr 2
    ext i; simp
  simp_rw [h1, ← Finset.mul_sum]
  rw [sum_lastEquiv (F := fun e1 : Fin (n + 1) ↪ D =>
    H (Fin.castSuccEmb.trans e1) * ∑ y : ↥(Set.range e1)ᶜ, g (e1 (Fin.last n)) y)]
  refine Finset.sum_congr rfl (fun e _ => ?_)
  have h2 : ∀ x : ↥(Set.range e)ᶜ,
      H (Fin.castSuccEmb.trans ((lastEquiv n).symm ⟨e, x⟩)) *
        ∑ y : ↥(Set.range ((lastEquiv n).symm ⟨e, x⟩))ᶜ,
          g ((lastEquiv n).symm ⟨e, x⟩ (Fin.last n)) y
      = H e * ∑ y ∈ ((univ.map e)ᶜ).erase x, g x y := by
    intro x
    have he : Fin.castSuccEmb.trans ((lastEquiv n).symm ⟨e, x⟩) = e := by ext i; simp
    rw [he, lastEquiv_symm_last, sum_compl_range]
    congr 2
    ext y
    have key : (∃ a, (lastEquiv n).symm ⟨e, x⟩ a = y) ↔ (y = (x : D) ∨ ∃ a, e a = y) := by
      rw [← Set.mem_range, range_lastEquiv_symm]
      simp only [Set.mem_insert_iff, Set.mem_range]
    simp only [Finset.mem_compl, Finset.mem_map, Finset.mem_univ, true_and, Finset.mem_erase,
      key]
    tauto
  simp_rw [h2, ← Finset.mul_sum]
  rw [sum_compl_range e (fun x => ∑ y ∈ ((univ.map e)ᶜ).erase x, g x y)]

/-- Stage A (the swap identity and the triangle inequality). -/
theorem stageA {N m : ℕ} (h : 2 * m ≤ N) (val : D → ℝ) (w : Fin N → ℝ) :
    ‖∑ t : Fin N ↪ D, ee (∑ c, val (t c) * w c)‖ ≤
      ∑ t : Fin N ↪ D, ∏ j : Fin m,
        gpair (w (pL h j) - w (pR h j)) (val (t (pL h j))) (val (t (pR h j))) := by
  sorry

/-- Stage B: summing out the coordinates beyond the first `2m`. -/
theorem stageB {N m : ℕ} (h : 2 * m ≤ N) (G : (Fin (2 * m) ↪ D) → ℝ) :
    ∑ t : Fin N ↪ D, G ((Fin.castLEEmb h).trans t) =
      ((Fintype.card D - 2 * m).descFactorial (N - 2 * m) : ℝ) * ∑ e : Fin (2 * m) ↪ D, G e := by
  induction N, h using Nat.le_induction with
  | base =>
    simp only [Nat.sub_self, Nat.descFactorial_zero, Nat.cast_one, one_mul]
    refine Finset.sum_congr rfl (fun t _ => ?_)
    congr 1
  | succ N hN ih =>
    have h1 : ∀ t : Fin (N + 1) ↪ D, (Fin.castLEEmb (Nat.le_succ_of_le hN)).trans t =
        (Fin.castLEEmb hN).trans (Fin.castSuccEmb.trans t) := by
      intro t; ext i; simp
    simp_rw [h1]
    rw [sum_emb_restrict N (fun u => G ((Fin.castLEEmb hN).trans u)), ih,
      show N + 1 - 2 * m = (N - 2 * m) + 1 by omega, Nat.descFactorial_succ]
    push_cast
    rw [show Fintype.card D - 2 * m - (N - 2 * m) = Fintype.card D - N by omega]
    ring

/-- Stage C: the pairs one at a time. -/
theorem stageC (φ : ℝ) (hφ : 0 ≤ φ) (m : ℕ) (g : Fin m → D → D → ℝ)
    (hg0 : ∀ j x y, 0 ≤ g j x y)
    (hg : ∀ j, ∀ R : Finset D, (univ \ R).card + 2 ≤ 2 * m →
      ∑ x ∈ R, ∑ y ∈ R.erase x, g j x y ≤ φ * (R.card : ℝ) * ((R.card : ℝ) - 1)) :
    ∑ e : Fin (2 * m) ↪ D, ∏ j : Fin m, g j (e (pL le_rfl j)) (e (pR le_rfl j))
      ≤ ((Fintype.card D).descFactorial (2 * m) : ℝ) * φ ^ m := by
  induction m with
  | zero =>
    simp only [Finset.univ_eq_empty, Finset.prod_empty, Finset.sum_const, Finset.card_univ,
      nsmul_eq_mul, mul_one, Nat.mul_zero, Nat.descFactorial_zero, Nat.cast_one, pow_zero]
    rw [Fintype.card_embedding_eq]; simp
  | succ m ih =>
    -- the hypotheses for the first m pairs
    have ih' := ih (fun j => g j.castSucc) (fun j x y => hg0 _ x y)
      (fun j R hR => hg _ R (by omega))
    set r := Fintype.card D - 2 * m with hr
    have hinner : ∀ e : Fin (2 * m) ↪ D,
        ∑ x ∈ (univ.map e)ᶜ, ∑ y ∈ ((univ.map e)ᶜ).erase x, g (Fin.last m) x y
          ≤ φ * (r : ℝ) * ((r : ℝ) - 1) := by
      intro e
      have := hg (Fin.last m) (univ.map e)ᶜ (by
        rw [Finset.compl_eq_univ_sdiff, Finset.sdiff_sdiff_eq_self (subset_univ _),
          Finset.card_map, Finset.card_univ, Fintype.card_fin]; omega)
      rwa [card_compl_map] at this
    have hH0 : ∀ e : Fin (2 * m) ↪ D,
        0 ≤ ∏ j : Fin m, g j.castSucc (e (pL le_rfl j)) (e (pR le_rfl j)) :=
      fun e => Finset.prod_nonneg (fun j _ => hg0 _ _ _)
    have hsplit : ∑ e : Fin (2 * (m + 1)) ↪ D, ∏ j : Fin (m + 1), g j (e (pL le_rfl j)) (e (pR le_rfl j))
        = ∑ e : Fin (2 * m) ↪ D, (∏ j : Fin m, g j.castSucc (e (pL le_rfl j)) (e (pR le_rfl j))) *
            ∑ x ∈ (univ.map e)ᶜ, ∑ y ∈ ((univ.map e)ᶜ).erase x, g (Fin.last m) x y := by
      rw [← sum_emb_two (2 * m)]
      refine Finset.sum_congr rfl (fun t _ => ?_)
      rw [Fin.prod_univ_castSucc]
      congr 1
    rw [hsplit]
    calc _ ≤ ∑ e : Fin (2 * m) ↪ D, (∏ j : Fin m, g j.castSucc (e (pL le_rfl j)) (e (pR le_rfl j))) *
            (φ * (r : ℝ) * ((r : ℝ) - 1)) :=
          Finset.sum_le_sum (fun e _ => mul_le_mul_of_nonneg_left (hinner e) (hH0 e))
      _ = (φ * (r : ℝ) * ((r : ℝ) - 1)) * ∑ e : Fin (2 * m) ↪ D,
            ∏ j : Fin m, g j.castSucc (e (pL le_rfl j)) (e (pR le_rfl j)) := by
          rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun _ _ => by ring)
      _ ≤ _ := by
          have hS0 : 0 ≤ ∑ e : Fin (2 * m) ↪ D,
              ∏ j : Fin m, g j.castSucc (e (pL le_rfl j)) (e (pR le_rfl j)) :=
            Finset.sum_nonneg (fun e _ => hH0 e)
          rw [show 2 * (m + 1) = (2 * m + 1) + 1 by ring, Nat.descFactorial_succ,
            Nat.descFactorial_succ]
          rcases Nat.eq_zero_or_pos r with h0 | h0
          · rw [h0]; simp only [Nat.cast_zero, mul_zero, zero_mul]
            positivity
          · have e1 : ((Fintype.card D - (2 * m + 1) : ℕ) : ℝ) = (r : ℝ) - 1 := by
              rw [hr, Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; push_cast; ring
            have e2 : ((Fintype.card D - 2 * m : ℕ) : ℝ) = (r : ℝ) := by rw [hr]
            push_cast [Nat.mul_comm] at e1 e2 ⊢
            rw [e1, e2]
            have hr1 : (1 : ℝ) ≤ r := by exact_mod_cast h0
            have hc : 0 ≤ φ * (r : ℝ) * ((r : ℝ) - 1) := by
              apply mul_nonneg (mul_nonneg hφ (by linarith)) (by linarith)
            calc φ * (r : ℝ) * ((r : ℝ) - 1) * _ ≤ φ * (r : ℝ) * ((r : ℝ) - 1) *
                  (((Fintype.card D).descFactorial (2 * m) : ℝ) * φ ^ m) :=
                  mul_le_mul_of_nonneg_left ih' hc
              _ = _ := by ring_nf

end Conj7
