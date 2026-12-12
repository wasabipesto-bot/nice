import Edge.PhaseK

/-! # Edge.ResonanceK: Lemma C′ and Proposition X′ (BLUEPRINT-E §5.4)

Proved (scratch `Try6`, `Try7`). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem ResK_congr {b lam K : ℕ} (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {a a' : ℕ}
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
theorem resWK_congr {b lam K : ℕ} (pos : ι → ℕ × ℕ) {a a' : ℕ}
    (h : a % b ^ lam = a' % b ^ lam) : resWK b lam K pos a = resWK b lam K pos a' := by
  unfold resWK
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext fq
  simp only [mem_filter, ResK_congr pos fq h]

theorem resWK_nonneg (b lam K : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : 0 ≤ resWK b lam K pos a := by
  unfold resWK
  exact Finset.sum_nonneg (fun fq _ => Finset.prod_nonneg (fun i _ => Conj6.wt_nonneg _ _ _))

open Classical in
/-- Lemma C′ -/
theorem card_resK_le {b : ℕ} (hb : 2 ≤ b) (lam K : ℕ) (pos : ι → ℕ × ℕ)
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
theorem sum_resWK_le {b : ℕ} (hb : 2 ≤ b) (lam K : ℕ) (pos : ι → ℕ × ℕ)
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
        have := card_resK_le hb lam K pos hinj hpw hfq h0 hW
        convert this using 3
    _ = (∑ fq ∈ Conj6.Freq b pos, Conj6.Wt b pos fq) * C := by rw [Finset.sum_mul]
    _ ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * C :=
        mul_le_mul_of_nonneg_right (Conj6.sum_Wt_le (by omega) pos hp) hC0

end config

open Classical in
/-- Proposition X′ -/
theorem card_excE_le {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) :
    (excE b j ρ σ).card * b ^ σ ≤ b ^ lamE b j ρ σ := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hb4 : 4 ≤ b := le_trans (by norm_num) hb
  have hb7 : (7 : ℝ) ≤ b := by exact_mod_cast (le_trans (by norm_num) hb : 7 ≤ b)
  have hbpos : (0 : ℝ) < b := by linarith
  have hb1 : (1 : ℝ) ≤ b := by linarith
  have hlog : b < 2 ^ (Nat.log 2 b + 1) := Nat.lt_pow_succ_log_self (by norm_num) b
  obtain ⟨κ, hκ⟩ : ∃ κ, κ = kapE j ρ := ⟨_, rfl⟩
  obtain ⟨lam, hlam⟩ : ∃ lam, lam = lamE b j ρ σ := ⟨_, rfl⟩
  have hW : 5 * j + ρ + 2 * κ + 1 + σ = 161 * j + 53 * ρ + σ + 3 := by
    rw [hκ]; unfold kapE; omega
  have hκ1 : 1 ≤ κ := by rw [hκ]; unfold kapE; omega
  have hkey : b ^ (5 * j + ρ + 2 * κ + 1 + σ) ≤ 2 ^ lam := by
    rw [hW, hlam]; unfold lamE
    calc b ^ (161 * j + 53 * ρ + σ + 3)
        ≤ (2 ^ (Nat.log 2 b + 1)) ^ (161 * j + 53 * ρ + σ + 3) := Nat.pow_le_pow_left hlog.le _
      _ = 2 ^ ((161 * j + 53 * ρ + σ + 3) * (Nat.log 2 b + 1)) := by rw [← pow_mul, mul_comm]
  have hmem : ∀ a, a ∈ excE b j ρ σ → a ∈ range (b ^ lam) ∧
      ((∃ p ∈ b.primeFactors, p ^ lam ∣ a) ∨
        ((b : ℝ) ^ (j + ρ))⁻¹ < ∑ J ∈ famE b j,
          resWK b lam (b ^ κ) (fun p : J => (p : ℕ × ℕ)) a) := by
    intro a ha
    unfold excE at ha
    rw [mem_filter] at ha
    rw [hlam, hκ]; exact ha
  rw [← hlam]
  -- the two parts
  obtain ⟨Ediv, hEdiv⟩ : ∃ E : Finset ℕ,
      E = (range (b ^ lam)).filter (fun a => ∃ p ∈ b.primeFactors, p ^ lam ∣ a) := ⟨_, rfl⟩
  obtain ⟨f, hf⟩ : ∃ f : ℕ → ℝ, f = fun a => ∑ J ∈ famE b j,
      resWK b lam (b ^ κ) (fun p : J => (p : ℕ × ℕ)) a := ⟨_, rfl⟩
  obtain ⟨Eres, hEres⟩ : ∃ E : Finset ℕ,
      E = (range (b ^ lam)).filter (fun a => ((b : ℝ) ^ (j + ρ))⁻¹ < f a) := ⟨_, rfl⟩
  have hsub : excE b j ρ σ ⊆ Ediv ∪ Eres := by
    intro a ha
    obtain ⟨hr, h⟩ := hmem a ha
    rw [mem_union, hEdiv, hEres, mem_filter, mem_filter]
    rcases h with h | h
    · exact Or.inl ⟨hr, h⟩
    · exact Or.inr ⟨hr, by rw [hf]; exact h⟩
  obtain ⟨C, hC⟩ : ∃ C : ℝ, C = ((b : ℝ) / 2) ^ lam := ⟨_, rfl⟩
  have hC0 : 0 ≤ C := by rw [hC]; positivity
  have hdivR : (Ediv.card : ℝ) ≤ b * C := by
    have h := card_div_le hb2 lam
    rw [← hEdiv] at h
    have hdiv2 : ((b / 2 : ℕ) : ℝ) ≤ (b : ℝ) / 2 := by
      have := Nat.cast_div_le (α := ℝ) (m := b) (n := 2)
      simpa using this
    calc (Ediv.card : ℝ) ≤ ((b * (b / 2) ^ lam : ℕ) : ℝ) := by exact_mod_cast h
      _ = b * ((b / 2 : ℕ) : ℝ) ^ lam := by push_cast; ring
      _ ≤ b * C := by rw [hC]; gcongr
  have hfnn : ∀ a, 0 ≤ f a := by
    intro a; rw [hf]
    exact Finset.sum_nonneg (fun J _ => resWK_nonneg _ _ _ _ _)
  have hsumf : ∑ a ∈ range (b ^ lam), f a
      ≤ (b : ℝ) ^ (2 * j) * ((b : ℝ) ^ (2 * j) * (6 * ((b ^ κ : ℕ) : ℝ) ^ 2 * C)) := by
    rw [hf, Finset.sum_comm]
    have hJ : ∀ J ∈ famE b j,
        ∑ a ∈ range (b ^ lam), resWK b lam (b ^ κ) (fun p : J => (p : ℕ × ℕ)) a
          ≤ (b : ℝ) ^ (2 * j) * (6 * ((b ^ κ : ℕ) : ℝ) ^ 2 * C) := by
      intro J hJ
      unfold famE at hJ
      rw [mem_filter, mem_powerset] at hJ
      have hmemJ : ∀ p ∈ J, (p.1 = 2 ∨ p.1 = 3) ∧ p.2 + 1 ≤ b := by
        intro p hp
        have := hJ.1 hp
        unfold posE at this
        rw [mem_product, mem_insert, mem_singleton, mem_range] at this
        exact ⟨this.1, by omega⟩
      have h := sum_resWK_le hb2 lam (b ^ κ) (fun p : J => (p : ℕ × ℕ)) Subtype.val_injective
        (fun p => (hmemJ p p.2).1) (fun p => (hmemJ p p.2).2)
      refine h.trans ?_
      rw [Fintype.card_coe, ← hC]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      rw [← pow_mul]
      exact pow_le_pow_right₀ hb1 (by omega)
    refine (Finset.sum_le_sum hJ).trans ?_
    rw [Finset.sum_const, nsmul_eq_mul]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    have := card_famE_le hb4 j
    exact_mod_cast this
  have hres : (Eres.card : ℝ) * ((b : ℝ) ^ (j + ρ))⁻¹ ≤ ∑ a ∈ range (b ^ lam), f a := by
    calc (Eres.card : ℝ) * ((b : ℝ) ^ (j + ρ))⁻¹ = ∑ a ∈ Eres, ((b : ℝ) ^ (j + ρ))⁻¹ := by
          rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ ∑ a ∈ Eres, f a := Finset.sum_le_sum (fun a ha => by
          rw [hEres, mem_filter] at ha; exact ha.2.le)
      _ ≤ ∑ a ∈ range (b ^ lam), f a :=
          Finset.sum_le_sum_of_subset_of_nonneg (by rw [hEres]; exact filter_subset _ _)
            (fun a _ _ => hfnn a)
  have hresR : (Eres.card : ℝ) ≤ 6 * (b : ℝ) ^ (5 * j + ρ + 2 * κ) * C := by
    have h := hres.trans hsumf
    rw [mul_inv_le_iff₀ (by positivity)] at h
    refine h.trans (le_of_eq ?_)
    push_cast; ring
  have hE : ((excE b j ρ σ).card : ℝ) ≤ (b : ℝ) ^ (5 * j + ρ + 2 * κ + 1) * C := by
    have h1 : ((excE b j ρ σ).card : ℝ) ≤ (Ediv.card : ℝ) + Eres.card := by
      exact_mod_cast (card_le_card hsub).trans (card_union_le _ _)
    have hN : (b : ℝ) ≤ (b : ℝ) ^ (5 * j + ρ + 2 * κ) := by
      calc (b : ℝ) = (b : ℝ) ^ 1 := (pow_one _).symm
        _ ≤ (b : ℝ) ^ (5 * j + ρ + 2 * κ) := pow_le_pow_right₀ hb1 (by omega)
    have hP : 0 ≤ (b : ℝ) ^ (5 * j + ρ + 2 * κ) := by positivity
    have h2 : (b : ℝ) + 6 * (b : ℝ) ^ (5 * j + ρ + 2 * κ) ≤ (b : ℝ) ^ (5 * j + ρ + 2 * κ + 1) := by
      rw [pow_succ]; nlinarith
    calc ((excE b j ρ σ).card : ℝ) ≤ b * C + 6 * (b : ℝ) ^ (5 * j + ρ + 2 * κ) * C :=
          h1.trans (add_le_add hdivR hresR)
      _ = ((b : ℝ) + 6 * (b : ℝ) ^ (5 * j + ρ + 2 * κ)) * C := by ring
      _ ≤ (b : ℝ) ^ (5 * j + ρ + 2 * κ + 1) * C := mul_le_mul_of_nonneg_right h2 hC0
  have hkeyR : (b : ℝ) ^ (5 * j + ρ + 2 * κ + 1 + σ) ≤ (2 : ℝ) ^ lam := by exact_mod_cast hkey
  have hfin : ((excE b j ρ σ).card : ℝ) * (b : ℝ) ^ σ ≤ (b : ℝ) ^ lam := by
    calc ((excE b j ρ σ).card : ℝ) * (b : ℝ) ^ σ
        ≤ (b : ℝ) ^ (5 * j + ρ + 2 * κ + 1) * C * (b : ℝ) ^ σ :=
          mul_le_mul_of_nonneg_right hE (by positivity)
      _ = (b : ℝ) ^ (5 * j + ρ + 2 * κ + 1 + σ) * ((b : ℝ) ^ lam / (2 : ℝ) ^ lam) := by
          rw [hC, div_pow]; ring
      _ ≤ (2 : ℝ) ^ lam * ((b : ℝ) ^ lam / (2 : ℝ) ^ lam) :=
          mul_le_mul_of_nonneg_right hkeyR (by positivity)
      _ = (b : ℝ) ^ lam := by field_simp
  exact_mod_cast hfin

end Edge
