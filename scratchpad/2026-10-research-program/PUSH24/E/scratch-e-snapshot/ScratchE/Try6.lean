import ScratchE.Try5

/-! # scratch-e: test proofs, sixth batch: Lemma C′ and the joint count on a fibre (`joint_countK`) -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem ResK_congr' {b lam K : ℕ} (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {a a' : ℕ}
    (h : a % b ^ lam = a' % b ^ lam) : ResK b lam K pos fq a ↔ ResK b lam K pos fq a' := by
  have key : ∀ a a' : ℕ, a % b ^ lam = a' % b ^ lam →
      ResK b lam K pos fq a → ResK b lam K pos fq a' := by
    rintro a a' h ⟨c, hc, Q, hQ, hd⟩
    refine ⟨c, hc, Q, hQ, ?_⟩
    have h1 : ((b ^ lam : ℕ) : ℤ) ∣ (a' : ℤ) - a := Nat.ModEq.dvd h
    push_cast at h1
    have e : (Q : ℤ) * (c * Conj6.numE b pos fq 2 + (a' : ℤ) * (3 * Conj6.numE b pos fq 3)) =
        (Q : ℤ) * (c * Conj6.numE b pos fq 2 + (a : ℤ) * (3 * Conj6.numE b pos fq 3))
          + ((a' : ℤ) - a) * (Q * (3 * Conj6.numE b pos fq 3)) := by ring
    rw [e]
    exact dvd_add hd (Dvd.dvd.mul_right h1 _)
  exact ⟨key a a' h, key a' a h.symm⟩

open Classical in
theorem resWK_congr' {b lam K : ℕ} (pos : ι → ℕ × ℕ) {a a' : ℕ}
    (h : a % b ^ lam = a' % b ^ lam) : resWK b lam K pos a = resWK b lam K pos a' := by
  unfold resWK
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext fq
  simp only [mem_filter, ResK_congr' pos fq h]

theorem resWK_nonneg' (b lam K : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : 0 ≤ resWK b lam K pos a := by
  unfold resWK
  exact Finset.sum_nonneg (fun fq _ => Finset.prod_nonneg (fun i _ => Conj6.wt_nonneg _ _ _))

open Classical in
/-- Lemma C′ -/
theorem card_resK_le' {b : ℕ} (hb : 2 ≤ b) (lam K : ℕ) (pos : ι → ℕ × ℕ)
    (hinj : Function.Injective pos) (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ}
    (hfq : fq ∈ Conj6.Freq b pos) (h0 : fq ≠ 0) (hW : Conj6.Wt b pos fq ≠ 0) :
    (((range (b ^ lam)).filter (fun a => ResK b lam K pos fq a)).card : ℝ)
      ≤ 6 * (K : ℝ) ^ 2 * ((b : ℝ) / 2) ^ lam := by
  set A := Conj6.numE b pos fq 2 with hAdef
  set B := Conj6.numE b pos fq 3 with hBdef
  have hnd := Conj6.numE_not_dvd hb pos hinj hpw hfq h0 hW
  have hM : 0 < b ^ lam := by positivity
  set I : Finset (ℕ × ℕ) := ({1, 2} : Finset ℕ) ×ˢ Icc 1 K with hI
  set F : ℕ × ℕ → Finset ℕ := fun cq => (range (b ^ lam)).filter (fun a : ℕ =>
    ((b ^ lam : ℕ) : ℤ) ∣ ((cq.2 * cq.1 : ℕ) : ℤ) * A + a * (((3 * cq.2 : ℕ) : ℤ) * B)) with hF
  have hsub : (range (b ^ lam)).filter (fun a => ResK b lam K pos fq a) ⊆ I.biUnion F := by
    intro a ha
    rw [Finset.mem_filter] at ha
    obtain ⟨hr, c, hc, Q, hQ, hd⟩ := ha
    rw [Finset.mem_biUnion]
    have hc' : c = 1 ∨ c = 2 := by simpa using hc
    refine ⟨(c.toNat, Q), ?_, ?_⟩
    · rw [hI, Finset.mem_product]
      refine ⟨?_, hQ⟩
      rcases hc' with rfl | rfl <;> simp
    · rw [hF, Finset.mem_filter]
      refine ⟨hr, ?_⟩
      have hcc : ((c.toNat : ℕ) : ℤ) = c := by rcases hc' with rfl | rfl <;> rfl
      push_cast
      rw [hcc]
      have e : (Q : ℤ) * c * A + (a : ℤ) * (3 * Q * B) = (Q : ℤ) * (c * A + a * (3 * B)) := by ring
      rw [e]
      exact hd
  have hFle : ∀ cq ∈ I, (F cq).card ≤ 3 * K * (b / 2) ^ lam := by
    intro cq hcq
    rw [hI, Finset.mem_product, Finset.mem_insert, Finset.mem_singleton, Finset.mem_Icc] at hcq
    obtain ⟨hc, hQ1, hQ2⟩ := hcq
    have hcl : 1 ≤ cq.1 ∧ cq.1 ≤ 2 := by omega
    have hcard := Conj6.card_lin_cong_le (b ^ lam) hM (((cq.2 * cq.1 : ℕ) : ℤ) * A)
      (((3 * cq.2 : ℕ) : ℤ) * B)
    rcases hnd with hA | hB
    · calc (F cq).card ≤ Int.gcd (((cq.2 * cq.1 : ℕ) : ℤ) * A) ((b ^ lam : ℕ) : ℤ) := hcard.2
        _ ≤ (cq.2 * cq.1) * Int.gcd A ((b ^ lam : ℕ) : ℤ) :=
          Conj6.int_gcd_mul_le (Nat.mul_pos (by omega) (by omega)) A (b ^ lam)
        _ ≤ (cq.2 * cq.1) * (b / 2) ^ lam :=
          Nat.mul_le_mul_left _ (Conj6.gcd_pow_le_of_not_dvd hb hA lam)
        _ ≤ 3 * K * (b / 2) ^ lam := by
          apply Nat.mul_le_mul_right
          calc cq.2 * cq.1 ≤ K * 3 := Nat.mul_le_mul hQ2 (by omega)
            _ = 3 * K := by ring
    · calc (F cq).card ≤ Int.gcd (((3 * cq.2 : ℕ) : ℤ) * B) ((b ^ lam : ℕ) : ℤ) := hcard.1
        _ ≤ (3 * cq.2) * Int.gcd B ((b ^ lam : ℕ) : ℤ) :=
          Conj6.int_gcd_mul_le (Nat.mul_pos (by omega) (by omega)) B (b ^ lam)
        _ ≤ (3 * cq.2) * (b / 2) ^ lam :=
          Nat.mul_le_mul_left _ (Conj6.gcd_pow_le_of_not_dvd hb hB lam)
        _ ≤ 3 * K * (b / 2) ^ lam := by
          apply Nat.mul_le_mul_right
          omega
  have hIcard : I.card = 2 * K := by
    rw [hI, Finset.card_product, Nat.card_Icc]
    simp
  have hnat : ((range (b ^ lam)).filter (fun a => ResK b lam K pos fq a)).card
      ≤ 6 * K ^ 2 * (b / 2) ^ lam := by
    calc ((range (b ^ lam)).filter (fun a => ResK b lam K pos fq a)).card ≤ (I.biUnion F).card :=
          Finset.card_le_card hsub
      _ ≤ ∑ cq ∈ I, (F cq).card := Finset.card_biUnion_le
      _ ≤ I.card • (3 * K * (b / 2) ^ lam) := Finset.sum_le_card_nsmul _ _ _ hFle
      _ = 6 * K ^ 2 * (b / 2) ^ lam := by rw [hIcard, smul_eq_mul]; ring
  have hdiv : ((b / 2 : ℕ) : ℝ) ≤ (b : ℝ) / 2 := by
    have := Nat.cast_div_le (α := ℝ) (m := b) (n := 2)
    simpa using this
  calc (((range (b ^ lam)).filter (fun a => ResK b lam K pos fq a)).card : ℝ)
      ≤ ((6 * K ^ 2 * (b / 2) ^ lam : ℕ) : ℝ) := by exact_mod_cast hnat
    _ = 6 * (K : ℝ) ^ 2 * ((b / 2 : ℕ) : ℝ) ^ lam := by push_cast; ring
    _ ≤ 6 * (K : ℝ) ^ 2 * ((b : ℝ) / 2) ^ lam := by
      gcongr

open Classical in
theorem sum_resWK_le' {b : ℕ} (hb : 2 ≤ b) (lam K : ℕ) (pos : ι → ℕ × ℕ)
    (hinj : Function.Injective pos) (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ a ∈ range (b ^ lam), resWK b lam K pos a
      ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * (6 * (K : ℝ) ^ 2 * ((b : ℝ) / 2) ^ lam) := by
  set C := 6 * (K : ℝ) ^ 2 * ((b : ℝ) / 2) ^ lam with hC
  have hC0 : 0 ≤ C := by positivity
  have hWnn : ∀ fq, 0 ≤ Conj6.Wt b pos fq :=
    fun fq => Finset.prod_nonneg (fun i _ => Conj6.wt_nonneg _ _ _)
  unfold resWK
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  calc ∑ fq ∈ Conj6.Freq b pos, ∑ a ∈ range (b ^ lam),
        (if fq ≠ 0 ∧ ResK b lam K pos fq a then Conj6.Wt b pos fq else 0)
      ≤ ∑ fq ∈ Conj6.Freq b pos, Conj6.Wt b pos fq * C := by
        apply Finset.sum_le_sum
        intro fq hfq
        by_cases h0 : fq = 0
        · simp only [h0, ne_eq, not_true_eq_false, false_and, ↓reduceIte, Finset.sum_const_zero]
          exact mul_nonneg (hWnn _) hC0
        by_cases hW : Conj6.Wt b pos fq = 0
        · simp [hW]
        simp only [h0, ne_eq, not_false_eq_true, true_and]
        rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_comm]
        apply mul_le_mul_of_nonneg_left _ (hWnn _)
        have := card_resK_le' hb lam K pos hinj hpw hfq h0 hW
        convert this using 3
    _ = (∑ fq ∈ Conj6.Freq b pos, Conj6.Wt b pos fq) * C := by rw [Finset.sum_mul]
    _ ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * C :=
        mul_le_mul_of_nonneg_right (Conj6.sum_Wt_le (by omega) pos hp) hC0

end config

/-- joint equidistribution on a fibre: at most `j` positions, a value per position, no coprimality -/
theorem joint_countK' {b s T lam j ρ : ℕ} (hb : 2 ^ 100 ≤ b) (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + 2 * lam ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * s + 3 * T)
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hT : s + lam + kapE j ρ ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀)
    (hW : resWK b lam (b ^ kapE j ρ) (fun p : J => (p : ℕ × ℕ)) n₀ ≤ ((b : ℝ) ^ (j + ρ))⁻¹)
    (v : J → ℕ) (hv : ∀ p, v p < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p : J, DigitSum.digit b p.1.2 ((n₀ + x * b ^ s) ^ p.1.1) = v p)).card : ℝ)
        - ((b ^ T : ℕ) : ℝ) * ((b : ℝ)⁻¹) ^ J.card|
      ≤ ((b ^ T : ℕ) : ℝ) * (2 * ((b : ℝ) ^ (J.card + ρ))⁻¹) := by
  classical
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hb80 : 2 ^ 80 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  have hb1 : (1 : ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  set pos : J → ℕ × ℕ := fun p => (p : ℕ × ℕ) with hpos
  set X : ℕ := b ^ T with hX
  have hX0 : (0 : ℝ) ≤ X := Nat.cast_nonneg _
  set δ : ℝ := ((b : ℝ) ^ (3 * j + ρ))⁻¹ with hδ
  have hδ0 : 0 ≤ δ := by positivity
  set c : (J → ℤ) → ℂ := fun fq => ∏ i, Conj6.dcoef b (pos i).2 (v i) (fq i) with hc
  set S : (J → ℤ) → ℂ :=
    fun fq => ∑ x ∈ range X, ee (Conj6.phase b pos fq (n₀ + x * b ^ s)) with hS
  have hcount : ((((range X).filter (fun x => ∀ p : J,
      DigitSum.digit b p.1.2 ((n₀ + x * b ^ s) ^ p.1.1) = v p)).card : ℕ) : ℂ)
        = ∑ fq ∈ Conj6.Freq b pos, c fq * S fq := by
    rw [Finset.card_filter, Nat.cast_sum]
    have hx : ∀ x ∈ range X,
        (((if ∀ p : J, DigitSum.digit b p.1.2 ((n₀ + x * b ^ s) ^ p.1.1) = v p then 1 else 0 : ℕ)) : ℂ)
          = ∑ fq ∈ Conj6.Freq b pos, c fq * ee (Conj6.phase b pos fq (n₀ + x * b ^ s)) := by
      intro x _
      rw [← Conj6.joint_expand hb2 pos v (n₀ + x * b ^ s)]
      by_cases h : ∀ p : J, DigitSum.digit b p.1.2 ((n₀ + x * b ^ s) ^ p.1.1) = v p
      · have h' : ∀ i : J, DigitSum.digit b (pos i).2 ((n₀ + x * b ^ s) ^ (pos i).1) = v i := h
        rw [if_pos h, if_pos h']
        simp
      · have h' : ¬ ∀ i : J, DigitSum.digit b (pos i).2 ((n₀ + x * b ^ s) ^ (pos i).1) = v i := h
        rw [if_neg h, if_neg h']
        simp
    rw [Finset.sum_congr rfl hx, Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro fq _
    rw [hS, Finset.mul_sum]
  have h0mem : (0 : J → ℤ) ∈ Conj6.Freq b pos := by
    unfold Conj6.Freq
    rw [Fintype.mem_piFinset]
    intro i
    unfold Conj6.cen
    rw [Finset.mem_Ico, Pi.zero_apply]
    have : 0 < b ^ ((pos i).2 + 1) := by positivity
    generalize b ^ ((pos i).2 + 1) = n at *
    constructor <;> omega
  have hc0 : c 0 = ((b : ℂ)⁻¹) ^ J.card := by
    simp only [hc, Pi.zero_apply]
    rw [Finset.prod_congr rfl (fun i _ => Conj6.dcoef_zero hb2 (pos i).2 (hv i)), Finset.prod_const,
      Finset.card_univ, Fintype.card_coe]
  have hS0 : S 0 = (X : ℂ) := by
    simp only [hS]
    have hph : ∀ x, Conj6.phase b pos 0 x = 0 := by intro x; simp [Conj6.phase]
    have hee : ee 0 = 1 := by simp [ee]
    simp only [hph, hee]
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
  have hWnn : ∀ fq, 0 ≤ Conj6.Wt b pos fq :=
    fun fq => Finset.prod_nonneg (fun i _ => Conj6.wt_nonneg _ _ _)
  have hcW : ∀ fq, ‖c fq‖ ≤ Conj6.Wt b pos fq := by
    intro fq
    simp only [hc]
    rw [norm_prod]
    unfold Conj6.Wt
    exact Finset.prod_le_prod₀ (fun i _ => norm_nonneg _)
      (fun i _ => Conj6.norm_dcoef_le hb2 _ (hv i) _)
  have hSX : ∀ fq, ‖S fq‖ ≤ (X : ℝ) := by
    intro fq
    simp only [hS]
    refine (norm_sum_le _ _).trans ?_
    rw [Finset.sum_congr rfl (fun x _ => norm_ee _), Finset.sum_const, Finset.card_range,
      nsmul_eq_mul, mul_one]
  have hSres : ∀ fq ∈ Conj6.Freq b pos, fq ≠ 0 → ¬ ResK b lam (b ^ kapE j ρ) pos fq n₀ →
      ‖S fq‖ ≤ δ * X := by
    intro fq hfq h0 hres
    exact (es_resK' (d := 3 * j + ρ) hb80 pos (fun i => hpw i.1 i.2) (fun i => hlo i.1 i.2)
      (fun i => hhi2 i.1 i.2) (fun i => hhi3 i.1 i.2) hT hl hdiv h0 hres).le
  set R : (J → ℤ) → ℝ := fun fq =>
    if fq ≠ 0 ∧ ResK b lam (b ^ kapE j ρ) pos fq n₀ then Conj6.Wt b pos fq else 0 with hR
  have hterm : ∀ fq ∈ (Conj6.Freq b pos).erase 0,
      ‖c fq * S fq‖ ≤ Conj6.Wt b pos fq * (δ * X) + R fq * X := by
    intro fq hfq
    obtain ⟨h0, hfq'⟩ := Finset.mem_erase.mp hfq
    rw [norm_mul]
    have hδX : 0 ≤ δ * X := mul_nonneg hδ0 hX0
    by_cases hres : ResK b lam (b ^ kapE j ρ) pos fq n₀
    · have hRv : R fq = Conj6.Wt b pos fq := by simp only [hR]; rw [if_pos ⟨h0, hres⟩]
      rw [hRv]
      have h1 : ‖c fq‖ * ‖S fq‖ ≤ Conj6.Wt b pos fq * X :=
        mul_le_mul (hcW fq) (hSX fq) (norm_nonneg _) (hWnn fq)
      nlinarith [mul_nonneg (hWnn fq) hδX]
    · have hRv : R fq = 0 := by simp only [hR]; rw [if_neg (fun h => hres h.2)]
      rw [hRv, zero_mul, add_zero]
      exact mul_le_mul (hcW fq) (hSres fq hfq' h0 hres) (norm_nonneg _) (hWnn fq)
  have hsumR : ∑ fq ∈ (Conj6.Freq b pos).erase 0, R fq
      ≤ resWK b lam (b ^ kapE j ρ) pos n₀ := by
    unfold resWK
    rw [Finset.sum_filter]
    refine le_trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset 0 (Conj6.Freq b pos))
      (fun fq _ _ => ?_)) (le_of_eq ?_)
    · simp only [hR]; split_ifs <;> simp [hWnn]
    · apply Finset.sum_congr rfl
      intro fq _
      simp only [hR]
  have hsumWt : ∑ fq ∈ (Conj6.Freq b pos).erase 0, Conj6.Wt b pos fq ≤ ((b : ℝ) ^ 2) ^ J.card := by
    refine (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
      (fun fq _ _ => hWnn fq)).trans ?_
    refine (Conj6.sum_Wt_le hb2 pos (fun i => hpb i.1 i.2)).trans ?_
    rw [Fintype.card_coe]
  have hmain : |(((range X).filter (fun x => ∀ p : J,
      DigitSum.digit b p.1.2 ((n₀ + x * b ^ s) ^ p.1.1) = v p)).card : ℝ)
        - (X : ℝ) * ((b : ℝ)⁻¹) ^ J.card|
        = ‖∑ fq ∈ (Conj6.Freq b pos).erase 0, c fq * S fq‖ := by
    rw [← Real.norm_eq_abs, ← Complex.norm_real]
    congr 1
    push_cast
    rw [hcount, ← Finset.add_sum_erase _ _ h0mem, hc0, hS0]
    ring
  rw [hmain]
  have hδ2 : δ * ((b : ℝ) ^ 2) ^ J.card ≤ ((b : ℝ) ^ (J.card + ρ))⁻¹ := by
    rw [hδ, ← pow_mul, inv_mul_le_iff₀ (by positivity), le_mul_inv_iff₀ (by positivity), ← pow_add]
    exact pow_le_pow_right₀ hb1 (by omega)
  have hWle : ((b : ℝ) ^ (j + ρ))⁻¹ ≤ ((b : ℝ) ^ (J.card + ρ))⁻¹ :=
    inv_anti₀ (by positivity) (pow_le_pow_right₀ hb1 (by omega))
  calc ‖∑ fq ∈ (Conj6.Freq b pos).erase 0, c fq * S fq‖
      ≤ ∑ fq ∈ (Conj6.Freq b pos).erase 0, ‖c fq * S fq‖ := norm_sum_le _ _
    _ ≤ ∑ fq ∈ (Conj6.Freq b pos).erase 0, (Conj6.Wt b pos fq * (δ * X) + R fq * X) :=
        Finset.sum_le_sum hterm
    _ = (∑ fq ∈ (Conj6.Freq b pos).erase 0, Conj6.Wt b pos fq) * (δ * X)
        + (∑ fq ∈ (Conj6.Freq b pos).erase 0, R fq) * X := by
          rw [Finset.sum_add_distrib, Finset.sum_mul, Finset.sum_mul]
    _ ≤ ((b : ℝ) ^ 2) ^ J.card * (δ * X) + ((b : ℝ) ^ (j + ρ))⁻¹ * X :=
          add_le_add (mul_le_mul_of_nonneg_right hsumWt (mul_nonneg hδ0 hX0))
            (mul_le_mul_of_nonneg_right (hsumR.trans hW) hX0)
    _ = X * (δ * ((b : ℝ) ^ 2) ^ J.card + ((b : ℝ) ^ (j + ρ))⁻¹) := by ring
    _ ≤ X * (((b : ℝ) ^ (J.card + ρ))⁻¹ + ((b : ℝ) ^ (J.card + ρ))⁻¹) := by
          gcongr
    _ = X * (2 * ((b : ℝ) ^ (J.card + ρ))⁻¹) := by ring

end Edge
