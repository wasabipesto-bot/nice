import ScratchE.Roots

/-! # scratch-e: test proofs of the new small lemmas (E-D1, E-D2, numerics) -/

set_option linter.unusedVariables false

open Finset

namespace Edge

theorem gcd_dvd_of_primepow_free' {b lam n₀ : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam)
    (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) (N : ℕ) :
    Nat.gcd n₀ (b ^ N) ∣ b ^ (lam - 1) := by
  have hb0 : b ≠ 0 := by omega
  have hn0 : n₀ ≠ 0 := by
    rintro rfl
    obtain ⟨p, hp, hpb⟩ := Nat.exists_prime_and_dvd (show b ≠ 1 by omega)
    exact hdiv p (Nat.mem_primeFactors.2 ⟨hp, hpb, hb0⟩) (dvd_zero _)
  have hg0 : Nat.gcd n₀ (b ^ N) ≠ 0 := Nat.gcd_ne_zero_left hn0
  have hbr0 : b ^ (lam - 1) ≠ 0 := pow_ne_zero _ hb0
  rw [← Nat.factorization_prime_le_iff_dvd hg0 hbr0]
  intro p hp
  rw [Nat.factorization_pow]
  simp only [Finsupp.smul_apply, smul_eq_mul]
  by_cases hpb : p ∣ b
  · have h1 : (Nat.gcd n₀ (b ^ N)).factorization p ≤ n₀.factorization p :=
      (Nat.factorization_le_iff_dvd hg0 hn0).2 (Nat.gcd_dvd_left _ _) p
    have h2 : n₀.factorization p < lam := by
      by_contra h
      exact hdiv p (Nat.mem_primeFactors.2 ⟨hp, hpb, hb0⟩)
        ((hp.pow_dvd_iff_le_factorization hn0).2 (not_lt.1 h))
    have h3 : 1 ≤ b.factorization p := hp.factorization_pos_of_dvd hb0 hpb
    calc (Nat.gcd n₀ (b ^ N)).factorization p ≤ lam - 1 := by omega
      _ ≤ (lam - 1) * b.factorization p := Nat.le_mul_of_pos_right _ h3
  · have h1 : (Nat.gcd n₀ (b ^ N)).factorization p ≤ (b ^ N).factorization p :=
      (Nat.factorization_le_iff_dvd hg0 (pow_ne_zero _ hb0)).2 (Nat.gcd_dvd_right _ _) p
    rw [Nat.factorization_pow] at h1
    simp only [Finsupp.smul_apply, smul_eq_mul, Nat.factorization_eq_zero_of_not_dvd hpb,
      mul_zero] at h1
    omega

theorem dvd_of_mul_primepow_free' {b lam n₀ N : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam)
    (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) (hN : 2 * lam ≤ N + 1) {Z : ℤ}
    (h : (b : ℤ) ^ N ∣ Z * (n₀ : ℤ)) : (b : ℤ) ^ lam ∣ Z := by
  have hg := gcd_dvd_of_primepow_free' hb hl hdiv N
  have h1 : (b : ℤ) ^ N ∣ Z * ((Nat.gcd n₀ (b ^ N) : ℕ) : ℤ) := by
    rw [Nat.gcd_eq_gcd_ab n₀ (b ^ N), mul_add]
    refine dvd_add ?_ ?_
    · rw [← mul_assoc]; exact Dvd.dvd.mul_right h _
    · push_cast
      exact Dvd.dvd.mul_left (Dvd.intro _ rfl) Z
  have h2 : (b : ℤ) ^ N ∣ Z * (b : ℤ) ^ (lam - 1) := by
    refine h1.trans (mul_dvd_mul_left Z ?_)
    have := Int.natCast_dvd_natCast.2 hg
    push_cast at this
    exact this
  obtain ⟨M, hM⟩ : ∃ M, N = M + (lam - 1) := ⟨N - (lam - 1), by omega⟩
  rw [hM, pow_add] at h2
  have hb0 : (b : ℤ) ^ (lam - 1) ≠ 0 := pow_ne_zero _ (by exact_mod_cast (by omega : b ≠ 0))
  have h3 : (b : ℤ) ^ M ∣ Z := (mul_dvd_mul_iff_right hb0).1 h2
  exact (pow_dvd_pow _ (by omega : lam ≤ M)).trans h3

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

theorem prod_one_sub_bonf' {P : Type*} [DecidableEq P] (G : Finset P) (a : P → ℝ)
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

theorem numericsT' {y G π η : ℝ} (hy : (19999 : ℝ) / 100000 ≤ y) (hy1 : y ≤ 1)
    (hG : (79999 : ℝ) / 100000 ≤ G) (hπ : π ≤ Real.exp (-G)) (hη : η ≤ 1 / 1000000) :
    (6405 : ℝ) / 10000 ≤ y + (1 - y) * (1 - π - η) := by
  have h1 : Real.exp (-G) ≤ Real.exp (-(79999 / 100000 : ℝ)) := Real.exp_le_exp.2 (by linarith)
  have h2 : Real.exp (-(79999 / 100000 : ℝ)) ≤ (449335 : ℝ) / 1000000 := by
    rw [Real.exp_neg]
    have h3 := Real.sum_le_exp_of_nonneg (x := (79999 / 100000 : ℝ)) (by norm_num) 9
    have h4 : (1000000 : ℝ) / 449335
        ≤ ∑ i ∈ range 9, (79999 / 100000 : ℝ) ^ i / (i.factorial : ℝ) := by
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
      norm_num
    have h5 : (1000000 : ℝ) / 449335 ≤ Real.exp (79999 / 100000) := h4.trans h3
    rw [inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
    calc ((449335 : ℝ) / 1000000)⁻¹ = 1000000 / 449335 := by norm_num
      _ ≤ _ := h5
  have hc : π + η ≤ 449336 / 1000000 := by linarith
  nlinarith [mul_nonneg (sub_nonneg.2 hy1) (sub_nonneg.2 hc)]

end Edge
