import ScratchE.Try1
import ScratchE.Try2

/-! # scratch-e: test proofs, third batch: the moment lemma `count_avoid` from E1 (E-D2 end to end) -/

set_option linter.unusedVariables false

open Finset

namespace Edge

theorem count_avoid' {b j ρ σ s T n₀ : ℕ} (hb : 2 ^ 100 ≤ b) (hρ : 1 ≤ ρ) {G : Finset (ℕ × ℕ)}
    (hG : GoodFibre b j ρ σ s T n₀ G) {U : Finset ℕ} (hU : U ⊆ range b) {K : ℕ} (hK : K ≤ j) :
    |(((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
        - (b : ℝ) ^ T * (1 - (U.card : ℝ) / b) ^ G.card|
      ≤ (b : ℝ) ^ T * (2 / (b : ℝ) ^ ρ * (1 + (U.card : ℝ) / b) ^ G.card
          + 3 * (G.card.choose K : ℝ) * ((U.card : ℝ) / b) ^ K) := by
  classical
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hb2R : (2 : ℝ) ≤ b := by exact_mod_cast hb2
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r = (U.card : ℝ) / b := ⟨_, rfl⟩
  rw [← hr]
  have hr0 : 0 ≤ r := by rw [hr]; positivity
  have hr1 : r ≤ 1 := by
    rw [hr, div_le_one hbpos]
    have := card_le_card hU
    rw [card_range] at this
    exact_mod_cast this
  obtain ⟨ε, hε⟩ : ∃ ε : ℝ, ε = 2 / (b : ℝ) ^ ρ := ⟨_, rfl⟩
  rw [← hε]
  have hε0 : 0 ≤ ε := by rw [hε]; positivity
  have hε1 : ε ≤ 1 := by
    rw [hε, div_le_one (by positivity)]
    calc (2 : ℝ) ≤ b := hb2R
      _ = (b : ℝ) ^ 1 := (pow_one _).symm
      _ ≤ (b : ℝ) ^ ρ := pow_le_pow_right₀ (by linarith) hρ
  obtain ⟨X, hX⟩ : ∃ X : ℝ, X = (b : ℝ) ^ T := ⟨_, rfl⟩
  rw [← hX]
  have hX0 : 0 ≤ X := by rw [hX]; positivity
  obtain ⟨a, ha⟩ : ∃ a : ℕ → ℕ × ℕ → ℝ,
      a = fun x p => if dg b p (n₀ + x * b ^ s) ∈ U then (1 : ℝ) else 0 := ⟨_, rfl⟩
  obtain ⟨N, hN⟩ : ∃ N : Finset (ℕ × ℕ) → ℝ, N = fun J =>
      (((range (b ^ T)).filter (fun x => ∀ p ∈ J, dg b p (n₀ + x * b ^ s) ∈ U)).card : ℝ) := ⟨_, rfl⟩
  have ha01 : ∀ x p, 0 ≤ a x p ∧ a x p ≤ 1 := by
    intro x p; rw [ha]; dsimp only; split_ifs <;> norm_num
  have hN' : ∀ J, ∑ x ∈ range (b ^ T), ∏ p ∈ J, a x p = N J := by
    intro J
    rw [ha, hN]
    simp only [prod_boole, card_filter, Nat.cast_sum, Nat.cast_ite, Nat.cast_one, Nat.cast_zero]
  have hA : (((range (b ^ T)).filter (fun x => ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U)).card : ℝ)
      = ∑ x ∈ range (b ^ T), ∏ p ∈ G, (1 - a x p) := by
    rw [card_filter, Nat.cast_sum]
    refine sum_congr rfl (fun x _ => ?_)
    by_cases h : ∀ p ∈ G, dg b p (n₀ + x * b ^ s) ∉ U
    · rw [ite_cond_eq_true _ _ (eq_true h), Nat.cast_one]
      symm; apply prod_eq_one; intro p hp
      rw [ha]; simp [h p hp]
    · rw [ite_cond_eq_false _ _ (eq_false h), Nat.cast_zero]
      push Not at h
      obtain ⟨p, hp, hpU⟩ := h
      symm; apply prod_eq_zero hp
      rw [ha]; simp [hpU]
  rw [hA]
  -- Bonferroni on the fibre, summed over `x`
  have h45 : |∑ x ∈ range (b ^ T), ∏ p ∈ G, (1 - a x p)
      - ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * N J|
      ≤ ∑ J ∈ G.powersetCard K, N J := by
    have e1 : ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * N J
        = ∑ x ∈ range (b ^ T), ∑ J ∈ G.powerset.filter (fun J => J.card < K),
            (-1 : ℝ) ^ J.card * ∏ p ∈ J, a x p := by
      rw [sum_comm]
      refine sum_congr rfl (fun J _ => ?_)
      rw [← mul_sum, hN']
    have e2 : ∑ J ∈ G.powersetCard K, N J
        = ∑ x ∈ range (b ^ T), ∑ J ∈ G.powersetCard K, ∏ p ∈ J, a x p := by
      rw [sum_comm]
      exact sum_congr rfl (fun J _ => (hN' J).symm)
    rw [e1, e2, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun x _ => ?_))
    exact prod_one_sub_bonf' G (a x) (fun p _ => (ha01 x p).1) (fun p _ => (ha01 x p).2) K
  -- Bonferroni for the model
  have h6 : |(1 - r) ^ G.card
      - ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * r ^ J.card|
      ≤ (G.card.choose K : ℝ) * r ^ K := by
    have h := prod_one_sub_bonf' G (fun _ => r) (fun _ _ => hr0) (fun _ _ => hr1) K
    simp only [prod_const] at h
    refine h.trans (le_of_eq ?_)
    rw [sum_congr rfl (fun J hJ => by rw [(mem_powersetCard.1 hJ).2]), sum_const, card_powersetCard,
      nsmul_eq_mul]
  -- E1 on every set of at most `K` positions
  have h7 : ∀ J ∈ G.powerset, J.card ≤ K → |N J - X * r ^ J.card| ≤ X * r ^ J.card * ε := by
    intro J hJ hJK
    rw [hN, hX, hr, hε]
    exact count_in_set' hb hG (mem_powerset.1 hJ) (hJK.trans hK) hU
  have hS : |∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * N J
      - X * ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * r ^ J.card|
      ≤ X * ε * (1 + r) ^ G.card := by
    rw [mul_sum, ← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    have hle : ∀ J ∈ G.powerset.filter (fun J => J.card < K),
        |(-1 : ℝ) ^ J.card * N J - X * ((-1 : ℝ) ^ J.card * r ^ J.card)| ≤ X * ε * r ^ J.card := by
      intro J hJ
      obtain ⟨hJ1, hJ2⟩ := mem_filter.1 hJ
      have e : (-1 : ℝ) ^ J.card * N J - X * ((-1 : ℝ) ^ J.card * r ^ J.card)
          = (-1 : ℝ) ^ J.card * (N J - X * r ^ J.card) := by ring
      rw [e, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
      refine (h7 J hJ1 hJ2.le).trans (le_of_eq (by ring))
    refine (sum_le_sum hle).trans ?_
    rw [← mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (mul_nonneg hX0 hε0)
    calc ∑ J ∈ G.powerset.filter (fun J => J.card < K), r ^ J.card
        ≤ ∑ J ∈ G.powerset, r ^ J.card :=
          sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun J _ _ => pow_nonneg hr0 _)
      _ = (1 + r) ^ G.card := by
          have := Finset.sum_pow_mul_eq_add_pow r (1 : ℝ) G
          simp only [one_pow, mul_one] at this
          rw [this, add_comm]
  have hK2 : ∑ J ∈ G.powersetCard K, N J ≤ 2 * ((G.card.choose K : ℝ) * (X * r ^ K)) := by
    have hle : ∀ J ∈ G.powersetCard K, N J ≤ 2 * (X * r ^ K) := by
      intro J hJ
      obtain ⟨hJ1, hJ2⟩ := mem_powersetCard.1 hJ
      have h := (abs_le.1 (h7 J (mem_powerset.2 hJ1) hJ2.le)).2
      rw [hJ2] at h
      have hXr : 0 ≤ X * r ^ K := mul_nonneg hX0 (pow_nonneg hr0 _)
      nlinarith
    refine (sum_le_sum hle).trans (le_of_eq ?_)
    rw [sum_const, card_powersetCard, nsmul_eq_mul]; ring
  have h6X : |X * (1 - r) ^ G.card
      - X * ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * r ^ J.card|
      ≤ X * ((G.card.choose K : ℝ) * r ^ K) := by
    rw [← mul_sub, abs_mul, abs_of_nonneg hX0]
    exact mul_le_mul_of_nonneg_left h6 hX0
  have a1 := abs_le.1 h45
  have a2 := abs_le.1 hS
  have a3 := abs_le.1 h6X
  rw [abs_le]
  constructor <;> nlinarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2, hK2]

end Edge
