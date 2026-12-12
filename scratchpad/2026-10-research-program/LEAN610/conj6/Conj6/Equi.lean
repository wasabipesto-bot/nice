import Conj6.Resonance

/-!
# `Conj6.Equi`: joint equidistribution of digits at good positions (BLUEPRINT-6 §4 D4.9, §5.9;
PROOF Proposition 6.2, conclusion)

Milestone S5.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- joint equidistribution of the digits at the positions of `J` (PROOF Proposition 6.2) -/
theorem joint_count {b s T lam : ℕ} (hb : 2 ^ 100 ≤ b) (J : Finset (ℕ × ℕ)) (hJ4 : J.card ≤ 4)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + lam ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kap + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kap + 2 ≤ 3 * s + 3 * T)
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hT : s + lam + kap ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hn₀ : Nat.Coprime n₀ b)
    (hW : resW b lam (fun p : J => (p : ℕ × ℕ)) n₀ ≤ ((b : ℝ) ^ 14)⁻¹)
    {v : ℕ} (hv : v < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p ∈ J, DigitSum.digit b p.2 ((n₀ + x * b ^ s) ^ p.1) = v)).card : ℝ)
        - ((b ^ T : ℕ) : ℝ) * ((b : ℝ)⁻¹) ^ J.card|
      ≤ ((b ^ T : ℕ) : ℝ) * (2 * ((b : ℝ) ^ 6)⁻¹) := by
  classical
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hb80 : 2 ^ 80 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  set pos : J → ℕ × ℕ := fun p => (p : ℕ × ℕ) with hpos
  set X : ℕ := b ^ T with hX
  have hX0 : (0 : ℝ) ≤ X := Nat.cast_nonneg _
  set δ : ℝ := ((b : ℝ) ^ 14)⁻¹ with hδ
  have hδ0 : 0 ≤ δ := by positivity
  set c : (J → ℤ) → ℂ := fun fq => ∏ i, dcoef b (pos i).2 v (fq i) with hc
  set S : (J → ℤ) → ℂ := fun fq => ∑ x ∈ range X, ee (phase b pos fq (n₀ + x * b ^ s)) with hS
  -- the count as a sum over frequency vectors (F7)
  have hcount : ((((range X).filter (fun x => ∀ p ∈ J,
      DigitSum.digit b p.2 ((n₀ + x * b ^ s) ^ p.1) = v)).card : ℕ) : ℂ)
        = ∑ fq ∈ Freq b pos, c fq * S fq := by
    rw [Finset.card_filter, Nat.cast_sum]
    have hx : ∀ x ∈ range X,
        (((if ∀ p ∈ J, DigitSum.digit b p.2 ((n₀ + x * b ^ s) ^ p.1) = v then 1 else 0 : ℕ)) : ℂ)
          = ∑ fq ∈ Freq b pos, c fq * ee (phase b pos fq (n₀ + x * b ^ s)) := by
      intro x _
      rw [← joint_expand hb2 pos (fun _ => v) (n₀ + x * b ^ s)]
      by_cases h : ∀ p ∈ J, DigitSum.digit b p.2 ((n₀ + x * b ^ s) ^ p.1) = v
      · have h' : ∀ i : J, DigitSum.digit b (pos i).2 ((n₀ + x * b ^ s) ^ (pos i).1) = v :=
          fun i => h i.1 i.2
        rw [ite_eq_left h, ite_eq_left h']
        simp
      · have h' : ¬ ∀ i : J, DigitSum.digit b (pos i).2 ((n₀ + x * b ^ s) ^ (pos i).1) = v :=
          fun h' => h (fun p hp => h' ⟨p, hp⟩)
        rw [ite_eq_right h, ite_eq_right h']
        simp
    rw [Finset.sum_congr rfl hx, Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro fq _
    rw [hS, Finset.mul_sum]
  -- the term of the zero vector
  have h0mem : (0 : J → ℤ) ∈ Freq b pos := by
    unfold Freq
    rw [Fintype.mem_piFinset]
    intro i
    unfold cen
    rw [Finset.mem_Ico, Pi.zero_apply]
    have : 0 < b ^ ((pos i).2 + 1) := by positivity
    generalize b ^ ((pos i).2 + 1) = n at *
    constructor <;> omega
  have hc0 : c 0 = ((b : ℂ)⁻¹) ^ J.card := by
    simp only [hc, Pi.zero_apply]
    rw [Finset.prod_congr rfl (fun i _ => dcoef_zero hb2 (pos i).2 hv), Finset.prod_const,
      Finset.card_univ, Fintype.card_coe]
  have hS0 : S 0 = (X : ℂ) := by
    simp only [hS]
    have hph : ∀ x, phase b pos 0 x = 0 := by intro x; simp [phase]
    have hee : ee 0 = 1 := by simp [ee]
    simp only [hph, hee]
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
  -- norms
  have hWnn : ∀ fq, 0 ≤ Wt b pos fq := fun fq => Finset.prod_nonneg (fun i _ => wt_nonneg _ _ _)
  have hcW : ∀ fq, ‖c fq‖ ≤ Wt b pos fq := by
    intro fq
    simp only [hc]
    rw [norm_prod]
    unfold Wt
    exact Finset.prod_le_prod₀ (fun i _ => norm_nonneg _) (fun i _ => norm_dcoef_le hb2 _ hv _)
  have hSX : ∀ fq, ‖S fq‖ ≤ (X : ℝ) := by
    intro fq
    simp only [hS]
    refine (norm_sum_le _ _).trans ?_
    rw [Finset.sum_congr rfl (fun x _ => norm_ee _), Finset.sum_const, Finset.card_range,
      nsmul_eq_mul, mul_one]
  have hSres : ∀ fq ∈ Freq b pos, fq ≠ 0 → ¬ Res b lam pos fq n₀ → ‖S fq‖ ≤ δ * X := by
    intro fq hfq h0 hres
    exact (es_res hb80 pos (fun i => hpw i.1 i.2) (fun i => hlo i.1 i.2) (fun i => hhi2 i.1 i.2)
      (fun i => hhi3 i.1 i.2) hT hl hn₀ hfq h0 hres).le
  set R : (J → ℤ) → ℝ := fun fq => if fq ≠ 0 ∧ Res b lam pos fq n₀ then Wt b pos fq else 0 with hR
  have hterm : ∀ fq ∈ (Freq b pos).erase 0, ‖c fq * S fq‖ ≤ Wt b pos fq * (δ * X) + R fq * X := by
    intro fq hfq
    obtain ⟨h0, hfq'⟩ := Finset.mem_erase.mp hfq
    rw [norm_mul]
    have hδX : 0 ≤ δ * X := mul_nonneg hδ0 hX0
    by_cases hres : Res b lam pos fq n₀
    · have hRv : R fq = Wt b pos fq := by simp only [hR]; rw [ite_eq_left ⟨h0, hres⟩]
      rw [hRv]
      have h1 : ‖c fq‖ * ‖S fq‖ ≤ Wt b pos fq * X :=
        mul_le_mul (hcW fq) (hSX fq) (norm_nonneg _) (hWnn fq)
      nlinarith [mul_nonneg (hWnn fq) hδX]
    · have hRv : R fq = 0 := by simp only [hR]; rw [ite_eq_right (fun h => hres h.2)]
      rw [hRv, zero_mul, add_zero]
      exact mul_le_mul (hcW fq) (hSres fq hfq' h0 hres) (norm_nonneg _) (hWnn fq)
  have hsumR : ∑ fq ∈ (Freq b pos).erase 0, R fq ≤ resW b lam pos n₀ := by
    unfold resW
    rw [Finset.sum_filter]
    refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset 0 (Freq b pos))
      (fun fq _ _ => ?_)) (le_of_eq ?_)
    · simp only [hR]; split_ifs <;> simp [hWnn]
    · apply Finset.sum_congr rfl
      intro fq _
      simp only [hR]
  have hsumWt : ∑ fq ∈ (Freq b pos).erase 0, Wt b pos fq ≤ (b : ℝ) ^ 8 := by
    refine (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
      (fun fq _ _ => hWnn fq)).trans ?_
    refine (sum_Wt_le hb2 pos (fun i => hpb i.1 i.2)).trans ?_
    rw [Fintype.card_coe, ← pow_mul]
    exact pow_le_pow_right₀ hb1 (by omega)
  -- the difference is the sum over the non-zero vectors
  have hmain : |(((range X).filter (fun x => ∀ p ∈ J,
      DigitSum.digit b p.2 ((n₀ + x * b ^ s) ^ p.1) = v)).card : ℝ) - (X : ℝ) * ((b : ℝ)⁻¹) ^ J.card|
        = ‖∑ fq ∈ (Freq b pos).erase 0, c fq * S fq‖ := by
    rw [← Real.norm_eq_abs, ← Complex.norm_real]
    congr 1
    push_cast
    rw [hcount, ← Finset.add_sum_erase _ _ h0mem, hc0, hS0]
    ring
  rw [hmain]
  have hδ8 : δ * (b : ℝ) ^ 8 = ((b : ℝ) ^ 6)⁻¹ := by
    rw [hδ]; field_simp
  have hδle : δ ≤ ((b : ℝ) ^ 6)⁻¹ :=
    inv_anti₀ (by positivity) (pow_le_pow_right₀ hb1 (by norm_num))
  calc ‖∑ fq ∈ (Freq b pos).erase 0, c fq * S fq‖
      ≤ ∑ fq ∈ (Freq b pos).erase 0, ‖c fq * S fq‖ := norm_sum_le _ _
    _ ≤ ∑ fq ∈ (Freq b pos).erase 0, (Wt b pos fq * (δ * X) + R fq * X) := Finset.sum_le_sum hterm
    _ = (∑ fq ∈ (Freq b pos).erase 0, Wt b pos fq) * (δ * X)
        + (∑ fq ∈ (Freq b pos).erase 0, R fq) * X := by
          rw [Finset.sum_add_distrib, Finset.sum_mul, Finset.sum_mul]
    _ ≤ (b : ℝ) ^ 8 * (δ * X) + δ * X :=
          add_le_add (mul_le_mul_of_nonneg_right hsumWt (mul_nonneg hδ0 hX0))
            (mul_le_mul_of_nonneg_right (hsumR.trans hW) hX0)
    _ = X * (δ * (b : ℝ) ^ 8 + δ) := by ring
    _ ≤ X * (((b : ℝ) ^ 6)⁻¹ + ((b : ℝ) ^ 6)⁻¹) := by
          rw [hδ8]; gcongr
    _ = X * (2 * ((b : ℝ) ^ 6)⁻¹) := by ring

end Conj6
