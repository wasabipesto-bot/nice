import DigitSumCore.Basic

/-!
# Residues modulo `b − 1` (BLUEPRINT §3.12; PROOF Lemma 9.1, the zero case of (7.1))
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

theorem eval_modEq (P : ℤ[X]) {n n' q : ℤ} (h : n ≡ n' [ZMOD q]) :
    P.eval n ≡ P.eval n' [ZMOD q] :=
  Int.modEq_iff_dvd.2 ((Int.modEq_iff_dvd.1 h).trans (Polynomial.sub_dvd_eval_sub _ _ _))


/-- the number of `t < M` with `c + t ≡ x (mod q)` is within `q/q = 1` of `M / q` -/
theorem count_res_bound {q : ℕ} (hq : 0 < q) (M : ℕ) (c x : ℤ) :
    |(q : ℝ) * (((range M).filter fun t : ℕ => c + t ≡ x [ZMOD (q : ℤ)]).card : ℝ) - M| ≤ q := by
  set v := ((x - c) % (q : ℤ)).toNat with hvdef
  have hq' : (q : ℤ) ≠ 0 := by exact_mod_cast hq.ne'
  have hv : ((v : ℕ) : ℤ) = (x - c) % (q : ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ hq')
  have hfil : ((range M).filter fun t : ℕ => c + t ≡ x [ZMOD (q : ℤ)])
      = (range M).filter (fun t : ℕ => t ≡ v [MOD q]) := by
    ext t
    simp only [mem_filter, mem_range]
    apply and_congr_right; intro _
    rw [← Int.natCast_modEq_iff, Int.modEq_iff_dvd, Int.modEq_iff_dvd, hv, Int.emod_def]
    constructor <;> intro h
    · have e : x - c - (q : ℤ) * ((x - c) / (q : ℤ)) - (t : ℤ)
          = (x - (c + t)) - (q : ℤ) * ((x - c) / (q : ℤ)) := by ring
      rw [e]; exact dvd_sub h (dvd_mul_right _ _)
    · have e : x - (c + t)
          = (x - c - (q : ℤ) * ((x - c) / (q : ℤ)) - (t : ℤ)) + (q : ℤ) * ((x - c) / (q : ℤ)) := by
        ring
      rw [e]; exact dvd_add h (dvd_mul_right _ _)
  rw [hfil, ← Nat.count_eq_card_filter_range, Nat.count_modEq_card _ hq]
  have h1 : (q : ℝ) * ((M / q : ℕ) : ℝ) + ((M % q : ℕ) : ℝ) = M := by
    exact_mod_cast Nat.div_add_mod M q
  have h2 : ((M % q : ℕ) : ℝ) < q := by exact_mod_cast Nat.mod_lt M hq
  have h3 : (0 : ℝ) ≤ ((M % q : ℕ) : ℝ) := Nat.cast_nonneg _
  rw [abs_le]
  split_ifs <;> push_cast <;> constructor <;> nlinarith

/-- the count of `t < M` with `P(m₁ + t) ≡ s` split by the residue of `m₁ + t` -/
theorem card_fiber_res {q : ℕ} (hq : 0 < q) (P : ℤ[X]) (m₁ s : ℤ) (M : ℕ) :
    (((range M).filter fun t : ℕ => P.eval (m₁ + t) ≡ s [ZMOD (q : ℤ)]).card : ℝ)
      = ∑ x ∈ (range q).filter (fun x : ℕ => P.eval (x : ℤ) ≡ s [ZMOD (q : ℤ)]),
          (((range M).filter fun t : ℕ => m₁ + t ≡ x [ZMOD (q : ℤ)]).card : ℝ) := by
  have hq' : (0 : ℤ) < q := by exact_mod_cast hq
  have hf : ∀ t : ℕ, (((m₁ + t) % (q : ℤ)).toNat : ℤ) = (m₁ + t) % (q : ℤ) := fun t =>
    Int.toNat_of_nonneg (Int.emod_nonneg _ hq'.ne')
  rw [Finset.card_eq_sum_card_fiberwise (f := fun t : ℕ => ((m₁ + t) % (q : ℤ)).toNat)
    (t := (range q).filter (fun x : ℕ => P.eval (x : ℤ) ≡ s [ZMOD (q : ℤ)]))]
  · push_cast
    apply Finset.sum_congr rfl
    intro x hx
    simp only [mem_filter, mem_range] at hx
    congr 2
    ext t
    simp only [mem_filter, mem_range]
    have hxq : (x : ℤ) % (q : ℤ) = x := Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hx.1)
    constructor
    · rintro ⟨⟨ht, _⟩, hft⟩
      refine ⟨ht, ?_⟩
      show (m₁ + t) % (q : ℤ) = (x : ℤ) % (q : ℤ)
      rw [hxq, ← hf t, hft]
    · rintro ⟨ht, hc⟩
      have hft : ((m₁ + t) % (q : ℤ)).toNat = x := by
        have : (m₁ + t) % (q : ℤ) = x := by rw [hc, hxq]
        rw [this]; simp
      exact ⟨⟨ht, (eval_modEq P hc).trans hx.2⟩, hft⟩
  · intro t ht
    simp only [Finset.mem_coe, mem_filter, mem_range] at ht ⊢
    have hlt := Int.emod_lt_of_pos (m₁ + t) hq'
    refine ⟨by have := hf t; omega, ?_⟩
    rw [hf t]
    exact (eval_modEq P (Int.mod_modEq _ _)).trans ht.2

/-- Lemma 9.1 -/
theorem nu_bracket {b M : ℕ} (hb : 2 ≤ b) (hM : 1 ≤ M) (P : ℤ[X]) (m₁ s : ℤ) :
    |((b : ℝ) - 1) * nu b P m₁ M s - RP b P s| ≤ RP b P s * (((b : ℝ) - 1) / M) := by
  obtain ⟨q, rfl⟩ : ∃ q, b = q + 1 := ⟨b - 1, by omega⟩
  have hq : 0 < q := by omega
  have hM' : (0 : ℝ) < M := by exact_mod_cast hM
  unfold nu prob RP
  simp only [Nat.cast_add, Nat.cast_one, add_sub_cancel_right, Nat.add_sub_cancel]
  rw [card_fiber_res hq]
  set S := (range q).filter (fun x : ℕ => P.eval (x : ℤ) ≡ s [ZMOD (q : ℤ)])
  set C : ℕ → ℝ := fun x => (((range M).filter fun t : ℕ => m₁ + t ≡ x [ZMOD (q : ℤ)]).card : ℝ)
  have key : (q : ℝ) * ((∑ x ∈ S, C x) / M) - (S.card : ℝ)
      = ∑ x ∈ S, ((q : ℝ) * C x - M) / M := by
    rw [← Finset.sum_div, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
    field_simp
  rw [key]
  calc |∑ x ∈ S, ((q : ℝ) * C x - M) / M| ≤ ∑ x ∈ S, |((q : ℝ) * C x - M) / M| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _x ∈ S, (q : ℝ) / M := by
        apply Finset.sum_le_sum; intro x _
        rw [abs_div, abs_of_pos hM']
        exact div_le_div_of_nonneg_right (count_res_bound hq M m₁ x) hM'.le
    _ = (S.card : ℝ) * ((q : ℝ) / M) := by rw [Finset.sum_const, nsmul_eq_mul]

/-- the zero case -/
theorem RP_zero {b w M : ℕ} {P : ℤ[X]} {m₁ s : ℤ} (hb : 2 ≤ b)
    (hR : ∀ t < M, 0 ≤ P.eval (m₁ + t) ∧ P.eval (m₁ + t) < (b : ℤ) ^ w) (h0 : RP b P s = 0) :
    nu b P m₁ M s = 0 ∧ prob M (fun t => (sP b w P m₁ t : ℤ) = s) = 0 := by
  obtain ⟨q, rfl⟩ : ∃ q, b = q + 1 := ⟨b - 1, by omega⟩
  have hq : 0 < q := by omega
  have hq1 : ((q + 1 : ℕ) : ℤ) - 1 = (q : ℤ) := by push_cast; ring
  unfold RP at h0
  rw [hq1, Nat.add_sub_cancel, Finset.card_eq_zero] at h0
  have hA : ((range M).filter fun t : ℕ => P.eval (m₁ + t) ≡ s [ZMOD (q : ℤ)]).card = 0 := by
    have := card_fiber_res hq P m₁ s M
    rw [h0, Finset.sum_empty] at this
    exact_mod_cast this
  constructor
  · unfold nu prob; rw [hq1, hA]; simp
  · unfold prob
    have hsub : ((range M).filter fun t => (sP (q + 1) w P m₁ t : ℤ) = s)
        ⊆ (range M).filter fun t : ℕ => P.eval (m₁ + t) ≡ s [ZMOD (q : ℤ)] := by
      intro t ht
      simp only [mem_filter, mem_range] at ht ⊢
      refine ⟨ht.1, ?_⟩
      have hnn := (hR t ht.1).1
      have hcast : ((pval P m₁ t : ℕ) : ℤ) = P.eval (m₁ + t) := by
        unfold pval; exact Int.toNat_of_nonneg hnn
      have hlt : pval P m₁ t < (q + 1) ^ w := by
        have := (hR t ht.1).2
        rw [← hcast] at this; exact_mod_cast this
      have hmod := dsum_modEq (b := q + 1) (by omega) hlt
      rw [hq1, hcast] at hmod
      rw [← ht.2]
      exact hmod.symm
    have := Finset.card_le_card hsub
    rw [hA, Nat.le_zero] at this
    rw [this]; simp

end DigitSum
