import Edge.ResonanceK

/-! # Edge.EquiK: Theorem E1 (BLUEPRINT-E §1.3, §5.5)

`joint_countK`, `E1` proved (scratch `Try6`, `Try7`); `E1_block` with `sorry`. -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- joint equidistribution on a fibre: at most `j` positions, a value per position, no coprimality -/
theorem joint_countK {b s T lam j ρ : ℕ} (hb : 2 ^ 100 ≤ b) (J : Finset (ℕ × ℕ)) (hJ : J.card ≤ j)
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
    exact (es_resK (d := 3 * j + ρ) hb80 pos (fun i => hpw i.1 i.2) (fun i => hlo i.1 i.2)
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

/-- **Theorem E1** (fibre form): every pattern on at most `j` middle positions, for every low part outside
the exceptional set -/
theorem E1 {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s T n₀ : ℕ} (J : Finset (ℕ × ℕ))
    (hJ : J.card ≤ j)
    (hpw : ∀ p ∈ J, p.1 = 2 ∨ p.1 = 3)
    (hlo : ∀ p ∈ J, s + 2 * lamE b j ρ σ ≤ p.2)
    (hhi2 : ∀ p ∈ J, p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + T))
    (hhi3 : ∀ p ∈ J, p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + T))
    (hpb : ∀ p ∈ J, p.2 + 1 ≤ b)
    (hT : s + lamE b j ρ σ + kapE j ρ ≤ T)
    (hn₀ : n₀ % b ^ lamE b j ρ σ ∉ excE b j ρ σ)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b) :
    |(((range (b ^ T)).filter
          (fun x => ∀ p ∈ J, (n₀ + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (b : ℝ) ^ T / (b : ℝ) ^ J.card|
      ≤ 2 * (b : ℝ) ^ T / (b : ℝ) ^ (J.card + ρ) := by
  classical
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hnot : ¬ ((∃ p ∈ b.primeFactors, p ^ lamE b j ρ σ ∣ n₀ % b ^ lamE b j ρ σ) ∨
      ((b : ℝ) ^ (j + ρ))⁻¹ < ∑ J' ∈ famE b j,
        resWK b (lamE b j ρ σ) (b ^ kapE j ρ) (fun p : J' => (p : ℕ × ℕ))
          (n₀ % b ^ lamE b j ρ σ)) := by
    intro h
    apply hn₀
    unfold excE
    rw [mem_filter, mem_range]
    exact ⟨Nat.mod_lt _ (by positivity), h⟩
  obtain ⟨lam, hlam⟩ : ∃ lam, lam = lamE b j ρ σ := ⟨_, rfl⟩
  have hl : 1 ≤ lam := by
    rw [hlam]; unfold lamE; exact Nat.mul_pos (by omega) (by omega)
  rw [← hlam] at hlo hT hnot
  rw [not_or] at hnot
  obtain ⟨hd, hs⟩ := hnot
  have hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀ := by
    intro p hp hpd
    apply hd
    refine ⟨p, hp, ?_⟩
    have hpb' : p ^ lam ∣ b ^ lam := pow_dvd_pow_of_dvd (Nat.dvd_of_mem_primeFactors hp) lam
    exact (Nat.dvd_mod_iff hpb').2 hpd
  have hJfam : J ∈ famE b j := by
    unfold famE posE
    rw [mem_filter, mem_powerset]
    refine ⟨fun p hp => ?_, hJ⟩
    rw [mem_product, mem_insert, mem_singleton, mem_range]
    exact ⟨hpw p hp, by have := hpb p hp; omega⟩
  have hW : resWK b lam (b ^ kapE j ρ) (fun p : J => (p : ℕ × ℕ)) n₀ ≤ ((b : ℝ) ^ (j + ρ))⁻¹ := by
    rw [resWK_congr (fun p : J => (p : ℕ × ℕ)) (a := n₀) (a' := n₀ % b ^ lam)
      (Nat.mod_mod _ _).symm]
    refine le_trans ?_ (not_lt.1 hs)
    exact Finset.single_le_sum (f := fun J' : Finset (ℕ × ℕ) =>
        resWK b lam (b ^ kapE j ρ) (fun p : J' => (p : ℕ × ℕ)) (n₀ % b ^ lam))
      (fun J' _ => resWK_nonneg _ _ _ _ _) hJfam
  have key := joint_countK hb J hJ hpw hlo (fun p hp h => by have := hhi2 p hp h; omega)
    (fun p hp h => by have := hhi3 p hp h; omega) hpb hT hl hdiv hW (fun p : J => v p)
    (fun p => hv p p.2)
  have hfilt : (range (b ^ T)).filter (fun x => ∀ p ∈ J, (n₀ + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p)
      = (range (b ^ T)).filter (fun x => ∀ p : J,
          DigitSum.digit b p.1.2 ((n₀ + x * b ^ s) ^ p.1.1) = v p) := by
    apply Finset.filter_congr
    intro x _
    unfold DigitSum.digit
    exact ⟨fun h p => h p.1 p.2, fun h p hp => h ⟨p, hp⟩⟩
  rw [hfilt]
  have e1 : ((b ^ T : ℕ) : ℝ) * ((b : ℝ)⁻¹) ^ J.card = (b : ℝ) ^ T / (b : ℝ) ^ J.card := by
    push_cast; rw [inv_pow]; ring
  have e2 : ((b ^ T : ℕ) : ℝ) * (2 * ((b : ℝ) ^ (J.card + ρ))⁻¹)
      = 2 * (b : ℝ) ^ T / (b : ℝ) ^ (J.card + ρ) := by
    push_cast; ring
  rw [e1, e2] at key
  exact key

/-- **Theorem E1** in the form of PROOF §0 (blocks `H`, low parts `a`, middle positions) -/
theorem E1_block {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s m H a : ℕ}
    (hs : lamE b j ρ σ ≤ s) (hm : 2 * s + lamE b j ρ σ + kapE j ρ ≤ m) (h3m : 3 * m ≤ b)
    (ha : a % b ^ lamE b j ρ σ ∉ excE b j ρ σ)
    (J : Finset (ℕ × ℕ)) (hJm : J ⊆ midE (lamE b j ρ σ) (kapE j ρ) s m) (hJ : J.card ≤ j)
    (v : ℕ × ℕ → ℕ) (hv : ∀ p ∈ J, v p < b) :
    |(((range (b ^ (m - s))).filter
          (fun x => ∀ p ∈ J, (H * b ^ m + x * b ^ s + a) ^ p.1 / b ^ p.2 % b = v p)).card : ℝ)
        - (b : ℝ) ^ (m - s) / (b : ℝ) ^ J.card|
      ≤ 2 * (b : ℝ) ^ (m - s) / (b : ℝ) ^ (J.card + ρ) := by
  have hl : 1 ≤ lamE b j ρ σ := by unfold lamE; exact Nat.mul_pos (by omega) (by omega)
  have hpos : ∀ p ∈ J, (p.1 = 2 ∨ p.1 = 3) ∧ s + 2 * lamE b j ρ σ ≤ p.2 ∧
      (p.1 = 2 → p.2 + kapE j ρ + 2 ≤ 2 * (s + (m - s))) ∧
      (p.1 = 3 → p.2 + kapE j ρ + 2 ≤ 3 * (s + (m - s))) ∧ p.2 + 1 ≤ b := by
    intro p hp
    have h := hJm hp
    obtain ⟨e, t⟩ := p
    simp only [midE, mem_union, mem_product, mem_singleton, mem_Icc] at h
    simp only
    omega
  have hmod : (H * b ^ m + a) % b ^ lamE b j ρ σ ∉ excE b j ρ σ := by
    have := block_mod (b := b) (lam := lamE b j ρ σ) (s := s) (T := m - s) hs H a
    rw [show s + (m - s) = m by omega] at this
    rw [this]; exact ha
  have key := E1 hb j ρ σ (s := s) (T := m - s) (n₀ := H * b ^ m + a) J hJ
    (fun p hp => (hpos p hp).1) (fun p hp => (hpos p hp).2.1) (fun p hp => (hpos p hp).2.2.1)
    (fun p hp => (hpos p hp).2.2.2.1) (fun p hp => (hpos p hp).2.2.2.2) (by omega) hmod v hv
  have hfilt : (range (b ^ (m - s))).filter
        (fun x => ∀ p ∈ J, (H * b ^ m + x * b ^ s + a) ^ p.1 / b ^ p.2 % b = v p)
      = (range (b ^ (m - s))).filter
        (fun x => ∀ p ∈ J, (H * b ^ m + a + x * b ^ s) ^ p.1 / b ^ p.2 % b = v p) := by
    apply Finset.filter_congr
    intro x _
    rw [add_right_comm]
  rw [hfilt]
  exact key

end Edge
