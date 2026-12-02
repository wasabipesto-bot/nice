/-
  Conj7.Bridge: Dan's `splits b s c` as embeddings `σ : Fin b ↪ Fin b` (position ↦ digit)
  with nonzero leading digits; `splitFourier` as a normalised sum over them; and
  `phasesOutside` as a count over `Fin b`.
-/
import Conj7.Basic

open Finset

namespace Conj7

/-- 𝒫: assignments of digits to positions with both leading digits nonzero. Position `k < s`
is the X-digit of weight `b^k`; position `s + q` is the Y-digit of weight `b^q`. -/
noncomputable def Pset (b s : ℕ) : Finset (Fin b ↪ Fin b) :=
  univ.filter (fun σ => ∀ k : Fin b, ((k : ℕ) = s - 1 ∨ (k : ℕ) = b - 1) → (σ k : ℕ) ≠ 0)

/-- `θ₁ X + θ₂ Y` written through the assignment. -/
noncomputable def phaseSum {b : ℕ} (w : Fin b → ℝ) (σ : Fin b ↪ Fin b) : ℝ :=
  ∑ k, ((σ k : ℕ) : ℝ) * w k

/-! ### The map from assignments to pairs `(X, Y)` -/

/-- The digit at position `k` (zero beyond `b`). -/
def dig {b : ℕ} (σ : Fin b ↪ Fin b) (k : ℕ) : ℕ := if h : k < b then (σ ⟨k, h⟩ : ℕ) else 0

/-- The digit list of `X`. -/
def dX {b : ℕ} (σ : Fin b ↪ Fin b) (s : ℕ) : List ℕ := (List.range s).map (dig σ)

/-- The digit list of `Y`. -/
def dY {b : ℕ} (σ : Fin b ↪ Fin b) (s c : ℕ) : List ℕ := (List.range c).map (fun q => dig σ (s + q))

/-- The pair `(X, Y)` of an assignment. -/
def toPair {b : ℕ} (s c : ℕ) (σ : Fin b ↪ Fin b) : ℕ × ℕ :=
  (Nat.ofDigits b (dX σ s), Nat.ofDigits b (dY σ s c))

lemma dig_lt {b : ℕ} (σ : Fin b ↪ Fin b) (k : ℕ) (hb : 0 < b) : dig σ k < b := by
  unfold dig; split_ifs <;> simp [hb]

lemma ofDigits_map_range (b : ℕ) (f : ℕ → ℕ) (n : ℕ) :
    Nat.ofDigits b ((List.range n).map f) = ∑ k ∈ range n, f k * b ^ k := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, Nat.ofDigits_append, ih, Finset.sum_range_succ]
    simp [List.length_map, List.length_range]
    ring

lemma dX_append_dY {b : ℕ} (σ : Fin b ↪ Fin b) (s c : ℕ) (hb : s + c = b) :
    dX σ s ++ dY σ s c = (List.range b).map (dig σ) := by
  subst hb
  rw [List.range_add, List.map_append, List.map_map]
  rfl

lemma dig_inj {b : ℕ} (σ : Fin b ↪ Fin b) {k l : ℕ} (hk : k < b) (hl : l < b)
    (h : dig σ k = dig σ l) : k = l := by
  simp only [dig, hk, hl, ↓reduceDIte] at h
  have := σ.injective (Fin.ext h)
  simpa using this

lemma perm_map_dig {b : ℕ} (σ : Fin b ↪ Fin b) :
    ((List.range b).map (dig σ)).Perm (List.range b) := by
  have hb : ∀ k ∈ List.range b, ∀ l ∈ List.range b, dig σ k = dig σ l → k = l := by
    intro k hk l hl h
    exact dig_inj σ (List.mem_range.1 hk) (List.mem_range.1 hl) h
  rw [List.perm_ext_iff_of_nodup ((List.nodup_range).map_on hb) List.nodup_range]
  intro a
  simp only [List.mem_map, List.mem_range]
  constructor
  · rintro ⟨k, hk, rfl⟩
    exact dig_lt σ k (by omega)
  · intro ha
    have hsurj : Function.Surjective σ := Finite.injective_iff_surjective.1 σ.injective
    obtain ⟨k, hk⟩ := hsurj ⟨a, ha⟩
    refine ⟨k, k.2, ?_⟩
    simp [dig, k.2, hk]

lemma mem_Pset {b s : ℕ} {σ : Fin b ↪ Fin b} :
    σ ∈ Pset b s ↔ ∀ k : Fin b, ((k : ℕ) = s - 1 ∨ (k : ℕ) = b - 1) → (σ k : ℕ) ≠ 0 := by
  simp [Pset]

lemma digits_fst {b s c : ℕ} (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) {σ : Fin b ↪ Fin b}
    (hσ : σ ∈ Pset b s) : Nat.digits b (toPair s c σ).1 = dX σ s := by
  rw [mem_Pset] at hσ
  apply Nat.digits_ofDigits b (by omega)
  · intro l hl
    simp only [dX, List.mem_map] at hl
    obtain ⟨k, -, rfl⟩ := hl
    exact dig_lt σ k (by omega)
  · intro hne
    simp only [dX, List.getLast_map, List.getLast_range]
    have := hσ ⟨s - 1, by omega⟩ (Or.inl rfl)
    simpa [dig, show s - 1 < b by omega] using this

lemma digits_snd {b s c : ℕ} (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) {σ : Fin b ↪ Fin b}
    (hσ : σ ∈ Pset b s) : Nat.digits b (toPair s c σ).2 = dY σ s c := by
  rw [mem_Pset] at hσ
  apply Nat.digits_ofDigits b (by omega)
  · intro l hl
    simp only [dY, List.mem_map] at hl
    obtain ⟨k, -, rfl⟩ := hl
    exact dig_lt σ _ (by omega)
  · intro hne
    simp only [dY, List.getLast_map, List.getLast_range]
    have := hσ ⟨b - 1, by omega⟩ (Or.inr rfl)
    rw [show s + (c - 1) = b - 1 by omega]
    simpa only [dig, show b - 1 < b by omega, ↓reduceDIte] using this

lemma toPair_mem {b s c : ℕ} (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) (σ : Fin b ↪ Fin b)
    (hσ : σ ∈ Pset b s) : toPair s c σ ∈ Niceness.splits b s c := by
  have hb1 : 1 < b := by omega
  have hX := digits_fst hs hc hb hσ
  have hY := digits_snd hs hc hb hσ
  have hlenX : (dX σ s).length = s := by simp [dX]
  have hlenY : (dY σ s c).length = c := by simp [dY]
  rw [Niceness.splits, Finset.mem_filter, Finset.mem_product, Finset.mem_range, Finset.mem_range]
  simp only [toPair] at hX hY ⊢
  simp only [Niceness.len, Niceness.Pandigital, hX, hY, hlenX, hlenY, true_and]
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · have hall : ∀ l ∈ dX σ s, l < b := fun l hl => by
      simp only [dX, List.mem_map] at hl
      obtain ⟨k, -, rfl⟩ := hl
      exact dig_lt σ k (by omega)
    have := Nat.ofDigits_lt_base_pow_length hb1 hall
    rwa [hlenX] at this
  · have hall : ∀ l ∈ dY σ s c, l < b := fun l hl => by
      simp only [dY, List.mem_map] at hl
      obtain ⟨k, -, rfl⟩ := hl
      exact dig_lt σ _ (by omega)
    have := Nat.ofDigits_lt_base_pow_length hb1 hall
    rwa [hlenY] at this
  · rw [dX_append_dY σ s c hb]
    exact perm_map_dig σ

lemma toPair_injOn {b s c : ℕ} (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) :
    Set.InjOn (toPair (b := b) s c) (Pset b s : Set (Fin b ↪ Fin b)) := by
  intro σ hσ τ hτ h
  have h1 := digits_fst hs hc hb hσ
  have h2 := digits_snd hs hc hb hσ
  have h3 := digits_fst hs hc hb hτ
  have h4 := digits_snd hs hc hb hτ
  rw [h] at h1 h2
  have hl : (List.range b).map (dig σ) = (List.range b).map (dig τ) := by
    rw [← dX_append_dY σ s c hb, ← dX_append_dY τ s c hb, ← h1, ← h2, h3, h4]
  ext k
  have := congrArg (fun L => L[(k : ℕ)]?) hl
  simp only [List.getElem?_map, List.getElem?_range k.2, Option.map_some, Option.some.injEq] at this
  simpa [dig, k.2] using this

lemma toPair_surjOn {b s c : ℕ} (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) :
    Set.SurjOn (toPair (b := b) s c) (Pset b s : Set (Fin b ↪ Fin b))
      (Niceness.splits b s c : Set (ℕ × ℕ)) := by
  intro q hq
  rw [Finset.mem_coe, Niceness.splits, Finset.mem_filter] at hq
  obtain ⟨-, hlx, hly, hperm⟩ := hq
  simp only [Niceness.len] at hlx hly
  set L := Nat.digits b q.1 ++ Nat.digits b q.2 with hL
  have hLlen : L.length = b := by rw [hperm.length_eq, List.length_range]
  have hLnd : L.Nodup := hperm.nodup_iff.2 List.nodup_range
  have hLlt : ∀ k (hk : k < L.length), L[k] < b := fun k hk =>
    List.mem_range.1 (hperm.subset (List.getElem_mem hk))
  let f : Fin b → Fin b := fun k => ⟨L[(k : ℕ)]'(by omega), hLlt _ _⟩
  have hf : Function.Injective f := by
    intro k l hkl
    simp only [f, Fin.mk.injEq] at hkl
    exact Fin.ext ((List.Nodup.getElem_inj_iff hLnd).1 hkl)
  let σ : Fin b ↪ Fin b := ⟨f, hf⟩
  have hdig : ∀ k (hk : k < b), dig σ k = L[k]'(by omega) := fun k hk => by
    simp [dig, hk, σ, f]
  have hdX : dX σ s = Nat.digits b q.1 := by
    apply List.ext_getElem
    · simp [dX, hlx]
    · intro k h1 h2
      simp only [dX, List.getElem_map, List.getElem_range]
      rw [hdig k (by simp [dX] at h1; omega)]
      simp only [hL]
      rw [List.getElem_append_left h2]
  have hdY : dY σ s c = Nat.digits b q.2 := by
    apply List.ext_getElem
    · simp [dY, hly]
    · intro k h1 h2
      simp only [dY, List.getElem_map, List.getElem_range]
      rw [hdig (s + k) (by simp [dY] at h1; omega)]
      simp only [hL]
      rw [List.getElem_append_right (by omega)]
      congr 1
      omega
  refine ⟨σ, ?_, ?_⟩
  · rw [Finset.mem_coe, mem_Pset]
    intro k hk
    have hk' : dig σ k = (σ k : ℕ) := by simp [dig, k.2]
    rw [← hk', hdig k k.2]
    simp only [hL]
    rcases hk with hk | hk
    · have hq1 : q.1 ≠ 0 := by
        rintro h0; rw [h0] at hlx; simp at hlx; omega
      have hlast := Nat.getLast_digit_ne_zero b hq1
      rw [List.getLast_eq_getElem] at hlast
      rw [List.getElem_append_left (by omega)]
      convert hlast using 2
      omega
    · have hq2 : q.2 ≠ 0 := by
        rintro h0; rw [h0] at hly; simp at hly; omega
      have hlast := Nat.getLast_digit_ne_zero b hq2
      rw [List.getLast_eq_getElem] at hlast
      rw [List.getElem_append_right (by omega)]
      convert hlast using 2
      omega
  · simp only [toPair, hdX, hdY, Nat.ofDigits_digits]

lemma phaseSum_eq {b s c : ℕ} (hb : s + c = b) (θ₁ θ₂ : ℝ) (σ : Fin b ↪ Fin b) :
    phaseSum (wph b s θ₁ θ₂) σ =
      θ₁ * ((toPair s c σ).1 : ℝ) + θ₂ * ((toPair s c σ).2 : ℝ) := by
  have h1 : phaseSum (wph b s θ₁ θ₂) σ = ∑ k ∈ range b, (dig σ k : ℝ) *
      (if k < s then θ₁ * (b : ℝ) ^ k else θ₂ * (b : ℝ) ^ (k - s)) := by
    rw [phaseSum, ← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl (fun k _ => ?_)
    simp [dig, k.2, wph]
  rw [h1]
  subst hb
  rw [Finset.sum_range_add]
  simp only [toPair, dX, dY, ofDigits_map_range]
  push_cast
  rw [Finset.mul_sum, Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl (fun k hk => ?_)
    rw [Finset.mem_range] at hk
    simp [hk]; ring
  · refine Finset.sum_congr rfl (fun k _ => ?_)
    simp; ring

lemma sum_Pset_eq {b s c : ℕ} (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) {M : Type*}
    [AddCommMonoid M] (g : ℕ × ℕ → M) :
    ∑ σ ∈ Pset b s, g (toPair s c σ) = ∑ q ∈ Niceness.splits b s c, g q :=
  Finset.sum_nbij (toPair s c) (fun σ hσ => toPair_mem hs hc hb σ hσ) (toPair_injOn hs hc hb)
    (toPair_surjOn hs hc hb) (fun _ _ => rfl)

lemma card_splits {b s c : ℕ} (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) :
    (Niceness.splits b s c).card = (Pset b s).card := by
  have := sum_Pset_eq hs hc hb (M := ℕ) (fun _ => 1)
  simp only [Finset.sum_const, smul_eq_mul, mul_one] at this
  exact this.symm

/-- The bridge (L1). -/
theorem splitFourier_eq (b s c : ℕ) (hs : 1 ≤ s) (hc : 1 ≤ c) (hb : s + c = b) (θ₁ θ₂ : ℝ) :
    Niceness.splitFourier b s c θ₁ θ₂ =
      ((Pset b s).card : ℂ)⁻¹ * ∑ σ ∈ Pset b s, ee (phaseSum (wph b s θ₁ θ₂) σ) := by
  rw [Niceness.splitFourier, card_splits hs hc hb]
  congr 1
  rw [← sum_Pset_eq hs hc hb]
  refine Finset.sum_congr rfl (fun σ _ => ?_)
  rw [phaseSum_eq hb]
  rfl

/-- The outside count as a count over positions. -/
theorem phasesOutside_eq (b s c : ℕ) (hb : s + c = b) (θ₁ θ₂ α W : ℝ) :
    Niceness.phasesOutside b s c θ₁ θ₂ α W =
      (univ.filter (fun k : Fin b => ¬ Int.fract (wph b s θ₁ θ₂ k - α) ≤ W)).card := by
  classical
  rw [Niceness.phasesOutside, Finset.card_filter, Finset.card_filter, Finset.card_filter]
  rw [Finset.sum_fin_eq_sum_range]
  subst hb
  rw [Finset.sum_range_add]
  congr 1
  · refine Finset.sum_congr rfl (fun k hk => ?_)
    rw [Finset.mem_range] at hk
    have h1 : k < s + c := by omega
    rw [dite_eq_left_of_eq_true (eq_true h1)]
    simp only [wph, hk, ite_true]
  · refine Finset.sum_congr rfl (fun k hk => ?_)
    rw [Finset.mem_range] at hk
    have h1 : s + k < s + c := by omega
    rw [dite_eq_left_of_eq_true (eq_true h1)]
    simp only [wph, show ¬ (s + k < s) by omega, ite_false, Nat.add_sub_cancel_left]

/-- `|F| ≤ 1`. -/
theorem norm_splitFourier_le_one (b s c : ℕ) (θ₁ θ₂ : ℝ) :
    ‖Niceness.splitFourier b s c θ₁ θ₂‖ ≤ 1 := by
  rw [Niceness.splitFourier, norm_mul, norm_inv, Complex.norm_natCast]
  rcases Nat.eq_zero_or_pos (Niceness.splits b s c).card with h | h
  · simp [h]
  · rw [inv_mul_le_iff₀ (by exact_mod_cast h), mul_one]
    refine (norm_sum_le _ _).trans ?_
    refine (Finset.sum_le_sum (fun q _ => (norm_ee (θ₁ * q.1 + θ₂ * q.2)).le)).trans ?_
    simp

end Conj7
