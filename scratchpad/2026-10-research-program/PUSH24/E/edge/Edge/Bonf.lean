import Mathlib

/-! # Edge.Bonf: Bonferroni for products (BLUEPRINT-E §4 E-D2, Lemma D2.1; §5.6)

Proved (scratch `Try1`). Imports only Mathlib. -/

set_option linter.unusedVariables false

open Finset

namespace Edge

/-- the sign of the Bonferroni remainder -/
theorem bonf_sign {P : Type*} [DecidableEq P] (a : P → ℝ) (G : Finset P)
    (h0 : ∀ p ∈ G, 0 ≤ a p) (h1 : ∀ p ∈ G, a p ≤ 1) :
    ∀ K : ℕ, 0 ≤ (-1 : ℝ) ^ K * (∏ p ∈ G, (1 - a p)
        - ∑ J ∈ G.powerset, if J.card < K then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0) := by
  induction G using Finset.induction_on with
  | empty =>
    intro K
    rcases K with _ | K <;> simp
  | insert p₀ G hp ih =>
    intro K
    have ih' := ih (fun p hp' => h0 p (mem_insert_of_mem hp'))
      (fun p hp' => h1 p (mem_insert_of_mem hp'))
    have ha0 := h0 p₀ (mem_insert_self _ _)
    have ha1 := h1 p₀ (mem_insert_self _ _)
    have hprod : 0 ≤ ∏ p ∈ G, (1 - a p) :=
      prod_nonneg (fun p hp' => sub_nonneg.2 (h1 p (mem_insert_of_mem hp')))
    rw [prod_insert hp, sum_powerset_insert hp]
    rcases K with _ | K
    · simp only [Nat.not_lt_zero, if_false, sum_const_zero, add_zero, sub_zero, pow_zero, one_mul]
      exact mul_nonneg (sub_nonneg.2 ha1) hprod
    · have e : ∀ J ∈ G.powerset,
          (if (insert p₀ J).card < K + 1 then (-1 : ℝ) ^ (insert p₀ J).card * ∏ p ∈ insert p₀ J, a p
            else 0)
          = -a p₀ * (if J.card < K then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0) := by
        intro J hJ
        have hpJ : p₀ ∉ J := fun h => hp (mem_powerset.1 hJ h)
        rw [card_insert_of_notMem hpJ, prod_insert hpJ]
        by_cases hc : J.card < K
        · simp only [hc, Nat.add_lt_add_iff_right, if_true, pow_succ]; ring
        · simp only [hc, Nat.add_lt_add_iff_right, if_false, mul_zero]
      rw [sum_congr rfl e, ← mul_sum]
      have A := ih' (K + 1)
      have B := ih' K
      have key : (-1 : ℝ) ^ (K + 1) * ((1 - a p₀) * ∏ p ∈ G, (1 - a p)
            - (∑ J ∈ G.powerset, (if J.card < K + 1 then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0)
              + -a p₀ * ∑ J ∈ G.powerset,
                  (if J.card < K then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0)))
          = (-1 : ℝ) ^ (K + 1) * (∏ p ∈ G, (1 - a p)
              - ∑ J ∈ G.powerset, (if J.card < K + 1 then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0))
            + a p₀ * ((-1 : ℝ) ^ K * (∏ p ∈ G, (1 - a p)
              - ∑ J ∈ G.powerset, (if J.card < K then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0))) := by
        rw [pow_succ]; ring
      rw [key]
      exact add_nonneg A (mul_nonneg ha0 B)

/-- Bonferroni for a product `∏ (1 - a p)`, `0 ≤ a p ≤ 1`: the signed sum over the sets of fewer than `K`
elements errs by at most the sum over the sets of exactly `K` elements -/
theorem prod_one_sub_bonf {P : Type*} [DecidableEq P] (G : Finset P) (a : P → ℝ)
    (h0 : ∀ p ∈ G, 0 ≤ a p) (h1 : ∀ p ∈ G, a p ≤ 1) (K : ℕ) :
    |∏ p ∈ G, (1 - a p)
        - ∑ J ∈ G.powerset.filter (fun J => J.card < K), (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p|
      ≤ ∑ J ∈ G.powersetCard K, ∏ p ∈ J, a p := by
  have A := bonf_sign a G h0 h1 K
  have B := bonf_sign a G h0 h1 (K + 1)
  rw [sum_filter]
  have hsplit : ∑ J ∈ G.powerset, (if J.card < K + 1 then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0)
      = ∑ J ∈ G.powerset, (if J.card < K then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0)
        + (-1 : ℝ) ^ K * ∑ J ∈ G.powersetCard K, ∏ p ∈ J, a p := by
    rw [powersetCard_eq_filter, sum_filter, mul_sum, ← sum_add_distrib]
    refine sum_congr rfl (fun J _ => ?_)
    by_cases h1 : J.card < K
    · have h2 : J.card < K + 1 := by omega
      have h3 : ¬ J.card = K := by omega
      simp [h1, h2, h3]
    · by_cases h3 : J.card = K
      · simp [h3]
      · have h2 : ¬ J.card < K + 1 := by omega
        simp [h1, h2, h3]
  rw [hsplit] at B
  set D := ∏ p ∈ G, (1 - a p)
      - ∑ J ∈ G.powerset, (if J.card < K then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0) with hD
  set E := ∑ J ∈ G.powersetCard K, ∏ p ∈ J, a p with hE
  have B' : 0 ≤ (-1 : ℝ) ^ (K + 1) * (D - (-1 : ℝ) ^ K * E) := by
    have : ∏ p ∈ G, (1 - a p)
        - (∑ J ∈ G.powerset, (if J.card < K then (-1 : ℝ) ^ J.card * ∏ p ∈ J, a p else 0)
          + (-1 : ℝ) ^ K * E) = D - (-1 : ℝ) ^ K * E := by rw [hD]; ring
    rw [this] at B; exact B
  rcases Nat.even_or_odd K with hK | hK
  · rw [hK.neg_one_pow] at A B'
    rw [pow_succ, hK.neg_one_pow] at B'
    rw [abs_le]; constructor <;> linarith
  · rw [hK.neg_one_pow] at A B'
    rw [pow_succ, hK.neg_one_pow] at B'
    rw [abs_le]; constructor <;> linarith

end Edge
