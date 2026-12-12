import Mathlib

/-!
# `Conj6.Bonferroni`: order-4 Bonferroni for the number of values hit (BLUEPRINT-6 §5.10; PROOF §7.3)

Milestone S6. Proved at S0 (copied from `scratch-6/Scratch6/Defs2.lean`, `bonferroni4'`): `bonferroni4`; at S6:
`sum_choose_count`, `bonferroni_count`, helpers `powersetCard_filter_card`, `sum_choose_bounds`.
-/

set_option linter.unusedVariables false

open Finset

namespace Conj6

/-- `Σ_{j=1}^{4} (-1)^{j+1} C(c, j) ≤ 1` for `c ≥ 1` (and `= 0` for `c = 0`) -/
theorem bonferroni4 (c : ℕ) :
    c + c.choose 3 ≤ (if c = 0 then 0 else 1) + c.choose 2 + c.choose 4 := by
  rcases c with _ | c
  · simp
  · have h2 : (c + 1).choose 2 = c.choose 1 + c.choose 2 := Nat.choose_succ_succ' c 1
    have h3 : (c + 1).choose 3 = c.choose 2 + c.choose 3 := Nat.choose_succ_succ' c 2
    have h4 : (c + 1).choose 4 = c.choose 3 + c.choose 4 := Nat.choose_succ_succ' c 3
    rw [Nat.choose_one_right] at h2
    simp only [Nat.succ_ne_zero, ↓reduceIte]
    omega

/-- `C(#(G.filter q), j)` counts the `j`-subsets of `G` on which `q` holds (helper) -/
theorem powersetCard_filter_card {P : Type*} [DecidableEq P] (G : Finset P) (q : P → Prop)
    [DecidablePred q] (j : ℕ) :
    ((G.filter q).card.choose j) = ((G.powersetCard j).filter (fun J => ∀ p ∈ J, q p)).card := by
  rw [← card_powersetCard]
  congr 1
  ext J
  simp only [mem_powersetCard, mem_filter, subset_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨⟨fun p hp => (h1 hp).1, h2⟩, fun p hp => (h1 hp).2⟩
  · rintro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨fun p hp => ⟨h1 hp, h3 p hp⟩, h2⟩

theorem sum_choose_count {P : Type*} [DecidableEq P] (G : Finset P) (X : ℕ) (val : P → ℕ → ℕ)
    (v j : ℕ) :
    ∑ x ∈ range X, ((G.filter (fun p => val p x = v)).card.choose j)
      = ∑ J ∈ G.powersetCard j, ((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card := by
  rw [sum_congr rfl (fun x _ => powersetCard_filter_card G (fun p => val p x = v) j)]
  simp only [card_filter]
  exact sum_comm

/-- the two-sided bound on `Σ_x C(c_v(x), j)` from the joint counts (helper for `bonferroni_count`) -/
theorem sum_choose_bounds {P : Type*} [DecidableEq P] (G : Finset P) (X b : ℕ)
    (val : P → ℕ → ℕ) (v : ℕ) (ε : ℝ) (j : ℕ) (hj1 : 1 ≤ j) (hj4 : j ≤ 4)
    (h : ∀ J ∈ G.powerset, 1 ≤ J.card → J.card ≤ 4 →
      |(((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card : ℝ) - X * ((b : ℝ)⁻¹) ^ J.card|
        ≤ X * ε) :
    (G.card.choose j : ℝ) * (X * ((b : ℝ)⁻¹) ^ j - X * ε)
        ≤ ∑ x ∈ range X, (((G.filter (fun p => val p x = v)).card.choose j : ℕ) : ℝ) ∧
      ∑ x ∈ range X, (((G.filter (fun p => val p x = v)).card.choose j : ℕ) : ℝ)
        ≤ (G.card.choose j : ℝ) * (X * ((b : ℝ)⁻¹) ^ j + X * ε) := by
  rw [← Nat.cast_sum, sum_choose_count, Nat.cast_sum]
  have hJ : ∀ J ∈ G.powersetCard j,
      |(((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card : ℝ) - X * ((b : ℝ)⁻¹) ^ j|
        ≤ X * ε := by
    intro J hJ
    rw [mem_powersetCard] at hJ
    have := h J (mem_powerset.2 hJ.1) (by omega) (by omega)
    rwa [hJ.2] at this
  constructor
  · rw [← card_powersetCard, ← nsmul_eq_mul]
    apply card_nsmul_le_sum
    intro J hJ'
    have := (abs_le.1 (hJ J hJ')).1
    linarith
  · rw [← card_powersetCard, ← nsmul_eq_mul]
    apply sum_le_card_nsmul
    intro J hJ'
    have := (abs_le.1 (hJ J hJ')).2
    linarith


/-- order-4 Bonferroni for the number of values hit (PROOF §7.3), abstract form -/
theorem bonferroni_count {P : Type*} [DecidableEq P] (G : Finset P) (X b : ℕ) (hb : 0 < b)
    (val : P → ℕ → ℕ) (V : Finset ℕ) (ε : ℝ) (hε : 0 ≤ ε)
    (h : ∀ J ∈ G.powerset, 1 ≤ J.card → J.card ≤ 4 → ∀ v ∈ V,
      |(((range X).filter (fun x => ∀ p ∈ J, val p x = v)).card : ℝ) - X * ((b : ℝ)⁻¹) ^ J.card|
        ≤ X * ε) :
    (X : ℝ) * V.card *
        ((G.card : ℝ) / b - (G.card.choose 2 : ℝ) / (b : ℝ) ^ 2 + (G.card.choose 3 : ℝ) / (b : ℝ) ^ 3
          - (G.card.choose 4 : ℝ) / (b : ℝ) ^ 4
          - ε * ((G.card : ℝ) + G.card.choose 2 + G.card.choose 3 + G.card.choose 4))
      ≤ ∑ x ∈ range X, ((V.filter (fun v => ∃ p ∈ G, val p x = v)).card : ℝ) := by
  -- the number of values hit, as a double sum of indicators
  have hR : ∀ x, ((V.filter (fun v => ∃ p ∈ G, val p x = v)).card : ℝ)
      = ∑ v ∈ V, (if (G.filter (fun p => val p x = v)).card = 0 then 0 else 1 : ℝ) := by
    intro x
    rw [card_filter, Nat.cast_sum]
    refine sum_congr rfl (fun v _ => ?_)
    have : (∃ p ∈ G, val p x = v) ↔ ¬ (G.filter (fun p => val p x = v)).card = 0 := by
      rw [card_eq_zero, ← ne_eq, ← nonempty_iff_ne_empty, filter_nonempty_iff]
    simp only [this]
    split_ifs <;> simp_all
  -- order-4 Bonferroni at each `x`, `v`
  have hB : ∀ x v, ((G.filter (fun p => val p x = v)).card : ℝ)
      - (((G.filter (fun p => val p x = v)).card.choose 2 : ℕ) : ℝ)
      + (((G.filter (fun p => val p x = v)).card.choose 3 : ℕ) : ℝ)
      - (((G.filter (fun p => val p x = v)).card.choose 4 : ℕ) : ℝ)
      ≤ (if (G.filter (fun p => val p x = v)).card = 0 then 0 else 1 : ℝ) := by
    intro x v
    have := bonferroni4 (G.filter (fun p => val p x = v)).card
    have h' : (((G.filter (fun p => val p x = v)).card + (G.filter (fun p => val p x = v)).card.choose 3
        : ℕ) : ℝ) ≤ (((if (G.filter (fun p => val p x = v)).card = 0 then 0 else 1)
          + (G.filter (fun p => val p x = v)).card.choose 2
          + (G.filter (fun p => val p x = v)).card.choose 4 : ℕ) : ℝ) := by exact_mod_cast this
    push_cast at h'
    split_ifs at h' ⊢ <;> linarith
  -- per value `v ∈ V`
  have hv : ∀ v ∈ V, (X : ℝ) *
        ((G.card : ℝ) / b - (G.card.choose 2 : ℝ) / (b : ℝ) ^ 2 + (G.card.choose 3 : ℝ) / (b : ℝ) ^ 3
          - (G.card.choose 4 : ℝ) / (b : ℝ) ^ 4
          - ε * ((G.card : ℝ) + G.card.choose 2 + G.card.choose 3 + G.card.choose 4))
      ≤ ∑ x ∈ range X, (if (G.filter (fun p => val p x = v)).card = 0 then 0 else 1 : ℝ) := by
    intro v hvV
    have hv' := fun J hJ h1 h4 => h J hJ h1 h4 v hvV
    obtain ⟨l1, -⟩ := sum_choose_bounds G X b val v ε 1 le_rfl (by norm_num) hv'
    obtain ⟨-, u2⟩ := sum_choose_bounds G X b val v ε 2 (by norm_num) (by norm_num) hv'
    obtain ⟨l3, -⟩ := sum_choose_bounds G X b val v ε 3 (by norm_num) (by norm_num) hv'
    obtain ⟨-, u4⟩ := sum_choose_bounds G X b val v ε 4 (by norm_num) le_rfl hv'
    simp only [Nat.choose_one_right] at l1
    have hsum := sum_le_sum (fun x (_ : x ∈ range X) => hB x v)
    simp only [sum_add_distrib, sum_sub_distrib] at hsum
    have hb0 : (b : ℝ) ≠ 0 := by positivity
    have e1 : (G.card : ℝ) * (X * (b : ℝ)⁻¹ ^ 1 - X * ε) = X * (G.card / b) - X * ε * G.card := by
      field_simp
    have e2 : (G.card.choose 2 : ℝ) * (X * (b : ℝ)⁻¹ ^ 2 + X * ε)
        = X * (G.card.choose 2 / b ^ 2) + X * ε * G.card.choose 2 := by
      field_simp
    have e3 : (G.card.choose 3 : ℝ) * (X * (b : ℝ)⁻¹ ^ 3 - X * ε)
        = X * (G.card.choose 3 / b ^ 3) - X * ε * G.card.choose 3 := by
      field_simp
    have e4 : (G.card.choose 4 : ℝ) * (X * (b : ℝ)⁻¹ ^ 4 + X * ε)
        = X * (G.card.choose 4 / b ^ 4) + X * ε * G.card.choose 4 := by
      field_simp
    rw [e1] at l1; rw [e2] at u2; rw [e3] at l3; rw [e4] at u4
    nlinarith
  calc (X : ℝ) * V.card *
        ((G.card : ℝ) / b - (G.card.choose 2 : ℝ) / (b : ℝ) ^ 2 + (G.card.choose 3 : ℝ) / (b : ℝ) ^ 3
          - (G.card.choose 4 : ℝ) / (b : ℝ) ^ 4
          - ε * ((G.card : ℝ) + G.card.choose 2 + G.card.choose 3 + G.card.choose 4))
      = ∑ v ∈ V, (X : ℝ) *
        ((G.card : ℝ) / b - (G.card.choose 2 : ℝ) / (b : ℝ) ^ 2 + (G.card.choose 3 : ℝ) / (b : ℝ) ^ 3
          - (G.card.choose 4 : ℝ) / (b : ℝ) ^ 4
          - ε * ((G.card : ℝ) + G.card.choose 2 + G.card.choose 3 + G.card.choose 4)) := by
        rw [sum_const, nsmul_eq_mul]; ring
    _ ≤ ∑ v ∈ V, ∑ x ∈ range X, (if (G.filter (fun p => val p x = v)).card = 0 then 0 else 1 : ℝ) :=
        sum_le_sum hv
    _ = _ := by rw [sum_comm]; exact sum_congr rfl (fun x _ => (hR x).symm)


end Conj6
