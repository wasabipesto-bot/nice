import ScratchE.Try4
import ScratchE.Try6

/-! # scratch-e: test proofs, seventh batch: Proposition X′ (`card_excE_le`) and Theorem E1 -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

open Classical in
/-- Proposition X′ -/
theorem card_excE_le' {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) :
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
    have h := card_div_le' hb2 lam
    rw [← hEdiv] at h
    have hdiv2 : ((b / 2 : ℕ) : ℝ) ≤ (b : ℝ) / 2 := by
      have := Nat.cast_div_le (α := ℝ) (m := b) (n := 2)
      simpa using this
    calc (Ediv.card : ℝ) ≤ ((b * (b / 2) ^ lam : ℕ) : ℝ) := by exact_mod_cast h
      _ = b * ((b / 2 : ℕ) : ℝ) ^ lam := by push_cast; ring
      _ ≤ b * C := by rw [hC]; gcongr
  have hfnn : ∀ a, 0 ≤ f a := by
    intro a; rw [hf]
    exact Finset.sum_nonneg (fun J _ => resWK_nonneg' _ _ _ _ _)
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
      have h := sum_resWK_le' hb2 lam (b ^ κ) (fun p : J => (p : ℕ × ℕ)) Subtype.val_injective
        (fun p => (hmemJ p p.2).1) (fun p => (hmemJ p p.2).2)
      refine h.trans ?_
      rw [Fintype.card_coe, ← hC]
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      rw [← pow_mul]
      exact pow_le_pow_right₀ hb1 (by omega)
    refine (Finset.sum_le_sum hJ).trans ?_
    rw [Finset.sum_const, nsmul_eq_mul]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    have := card_famE_le' hb4 j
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

/-- **Theorem E1** (fibre form) -/
theorem E1' {b : ℕ} (hb : 2 ^ 100 ≤ b) (j ρ σ : ℕ) {s T n₀ : ℕ} (J : Finset (ℕ × ℕ))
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
    rw [resWK_congr' (fun p : J => (p : ℕ × ℕ)) (a := n₀) (a' := n₀ % b ^ lam)
      (Nat.mod_mod _ _).symm]
    refine le_trans ?_ (not_lt.1 hs)
    exact Finset.single_le_sum (f := fun J' : Finset (ℕ × ℕ) =>
        resWK b lam (b ^ kapE j ρ) (fun p : J' => (p : ℕ × ℕ)) (n₀ % b ^ lam))
      (fun J' _ => resWK_nonneg' _ _ _ _ _) hJfam
  have key := joint_countK' hb J hJ hpw hlo (fun p hp h => by have := hhi2 p hp h; omega)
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

end Edge
