import ScratchE.Try1

/-! # scratch-e: test proofs, fifth batch: Lemma P′ (`es_resK`) from `Conj6.es_chain` and E-D1 -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

theorem big_ltK' {b : ℕ} (hb : 2 ^ 80 ≤ b) (d m : ℕ) :
    2 ^ 80 * (b ^ d) ^ 26 * b ^ m < b ^ (m + (26 * d + 1) + 1) := by
  have h2 : 2 ≤ b := le_trans (by norm_num) hb
  have hsq : 2 ^ 80 < b ^ 2 := lt_of_le_of_lt hb (by nlinarith)
  have hP : 0 < (b ^ d) ^ 26 * b ^ m := by
    have : 0 < b := by omega
    positivity
  calc 2 ^ 80 * (b ^ d) ^ 26 * b ^ m = 2 ^ 80 * ((b ^ d) ^ 26 * b ^ m) := by ring
    _ < b ^ 2 * ((b ^ d) ^ 26 * b ^ m) := Nat.mul_lt_mul_of_pos_right hsq hP
    _ = b ^ (m + (26 * d + 1) + 1) := by ring

theorem big_leK' {b : ℕ} (hb : 2 ^ 80 ≤ b) (d : ℕ) : 2 ^ 68 * (b ^ d) ^ 22 ≤ b ^ (26 * d + 1) := by
  have h2 : 2 ≤ b := le_trans (by norm_num) hb
  calc 2 ^ 68 * (b ^ d) ^ 22 ≤ b * (b ^ d) ^ 22 :=
        Nat.mul_le_mul_right _ (le_trans (by norm_num) hb)
    _ = b ^ (d * 22 + 1) := by rw [← pow_mul, ← pow_succ']
    _ ≤ b ^ (26 * d + 1) := Nat.pow_le_pow_right (by omega) (by omega)

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem res_of_g1K' {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {s lam n₀ Q : ℕ}
    (hl : 1 ≤ lam) (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀)
    (hμ : s + 2 * lam + 1 ≤ Conj6.lvl pos fq)
    (hz : ∃ z : ℤ, (Q : ℝ) * ((b : ℝ) ^ s * (2 * n₀ * Conj6.EE b pos fq 2
      + 3 * (n₀ : ℝ) ^ 2 * Conj6.EE b pos fq 3)) = z) :
    ((b : ℤ) ^ lam) ∣
      (Q : ℤ) * (2 * Conj6.numE b pos fq 2 + (n₀ : ℤ) * (3 * Conj6.numE b pos fq 3)) := by
  obtain ⟨z, hz⟩ := hz
  obtain ⟨m, hm⟩ : ∃ m, Conj6.lvl pos fq = s + m := ⟨_, (Nat.add_sub_of_le (by omega)).symm⟩
  have hA := Conj6.numE_spec hb pos fq 2
  have hB := Conj6.numE_spec hb pos fq 3
  have hR : (Q : ℤ) * (2 * Conj6.numE b pos fq 2 + (n₀ : ℤ) * (3 * Conj6.numE b pos fq 3))
      * (n₀ : ℤ) * (b : ℤ) ^ s = z * (b : ℤ) ^ m * (b : ℤ) ^ s := by
    have : (((Q : ℤ) * (2 * Conj6.numE b pos fq 2 + (n₀ : ℤ) * (3 * Conj6.numE b pos fq 3))
        * (n₀ : ℤ) * (b : ℤ) ^ s : ℤ) : ℝ) = ((z * (b : ℤ) ^ m * (b : ℤ) ^ s : ℤ) : ℝ) := by
      push_cast
      rw [hA, hB, ← hz, hm]
      ring
    exact_mod_cast this
  have hb0 : (b : ℤ) ^ s ≠ 0 := pow_ne_zero _ (by exact_mod_cast (by omega : b ≠ 0))
  have hR' := mul_right_cancel₀ hb0 hR
  have hdvd : (b : ℤ) ^ m ∣
      (Q : ℤ) * (2 * Conj6.numE b pos fq 2 + (n₀ : ℤ) * (3 * Conj6.numE b pos fq 3)) * (n₀ : ℤ) :=
    ⟨z, by rw [hR']; ring⟩
  exact dvd_of_mul_primepow_free' hb hl hdiv (by omega) hdvd

set_option maxRecDepth 20000 in
/-- Lemma P′ -/
theorem es_resK' {b s T lam d : ℕ} (hb : 2 ^ 80 ≤ b) (pos : ι → ℕ × ℕ)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3)
    (hlo : ∀ i, s + 2 * lam ≤ (pos i).2)
    (hhi2 : ∀ i, (pos i).1 = 2 → (pos i).2 + (26 * d + 1) + 2 ≤ 2 * s + 2 * T)
    (hhi3 : ∀ i, (pos i).1 = 3 → (pos i).2 + (26 * d + 1) + 2 ≤ 3 * s + 3 * T)
    (hT : s + lam + (26 * d + 1) ≤ T) (hl : 1 ≤ lam)
    {n₀ : ℕ} (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) {fq : ι → ℤ} (h0 : fq ≠ 0)
    (hres : ¬ ResK b lam (b ^ (26 * d + 1)) pos fq n₀) :
    ‖∑ x ∈ range (b ^ T), ee (Conj6.phase b pos fq (n₀ + x * b ^ s))‖
      < ((b : ℝ) ^ d)⁻¹ * ((b ^ T : ℕ) : ℝ) := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  obtain ⟨κ, hκ⟩ : ∃ κ, κ = 26 * d + 1 := ⟨_, rfl⟩
  rw [← hκ] at hhi2 hhi3 hT hres
  obtain ⟨γ, hγ0, hγ1, hγ2, hγ3⟩ : ∃ γ : ℕ → ℝ,
      γ 0 = (n₀ : ℝ) ^ 2 * Conj6.EE b pos fq 2 + (n₀ : ℝ) ^ 3 * Conj6.EE b pos fq 3 ∧
      γ 1 = (b : ℝ) ^ s * (2 * n₀ * Conj6.EE b pos fq 2
        + 3 * (n₀ : ℝ) ^ 2 * Conj6.EE b pos fq 3) ∧
      γ 2 = (b : ℝ) ^ (2 * s) * (Conj6.EE b pos fq 2 + 3 * n₀ * Conj6.EE b pos fq 3) ∧
      γ 3 = (b : ℝ) ^ (3 * s) * Conj6.EE b pos fq 3 :=
    ⟨fun k => if k = 0 then (n₀ : ℝ) ^ 2 * Conj6.EE b pos fq 2 + (n₀ : ℝ) ^ 3 * Conj6.EE b pos fq 3
      else if k = 1 then (b : ℝ) ^ s * (2 * n₀ * Conj6.EE b pos fq 2
        + 3 * (n₀ : ℝ) ^ 2 * Conj6.EE b pos fq 3)
      else if k = 2 then (b : ℝ) ^ (2 * s) * (Conj6.EE b pos fq 2 + 3 * n₀ * Conj6.EE b pos fq 3)
      else (b : ℝ) ^ (3 * s) * Conj6.EE b pos fq 3, by simp, by simp, by simp, by simp⟩
  by_contra hcon
  rw [not_lt] at hcon
  have hS : ((b : ℝ) ^ d)⁻¹ * ((b ^ T : ℕ) : ℝ) ≤ ‖∑ x ∈ range (b ^ T),
      ee (γ 0 + γ 1 * x + γ 2 * (x : ℝ) ^ 2 + γ 3 * (x : ℝ) ^ 3)‖ := by
    refine hcon.trans (le_of_eq ?_)
    congr 1
    refine Finset.sum_congr rfl (fun x _ => ?_)
    rw [Conj6.phase_poly b s pos hpw fq n₀ x, hγ0, hγ1, hγ2, hγ3]
  have hδ : (0 : ℝ) < ((b : ℝ) ^ d)⁻¹ := by positivity
  have hδ1 : ((b : ℝ) ^ d)⁻¹ ≤ 1 :=
    inv_le_one_of_one_le₀ (one_le_pow₀ (by exact_mod_cast (by omega : 1 ≤ b)))
  have h3 : ∃ z : ℤ, γ 3 * ((b ^ (3 * T - κ - 1) : ℕ) : ℝ) = z := by
    obtain ⟨z, hz⟩ := Conj6.EE_denom hb2 pos fq 3 (3 * s + (3 * T - κ - 1))
      (fun i hi => by have := hhi3 i hi; omega)
    refine ⟨z, ?_⟩
    rw [← hz, hγ3]; push_cast; ring
  have h2 : ∀ Q₃ : ℕ, (∃ z : ℤ, (Q₃ : ℝ) * γ 3 = z) →
      ∃ z : ℤ, (Q₃ : ℝ) ^ 2 * γ 2 * ((b ^ (2 * T - κ - 1) : ℕ) : ℝ) = z := by
    rintro Q₃ ⟨z, hz⟩
    obtain ⟨m, hm⟩ : ∃ m, 2 * T - κ - 1 = s + m := ⟨2 * T - κ - 1 - s, by omega⟩
    obtain ⟨w, hw⟩ := Conj6.EE_denom hb2 pos fq 2 (3 * s + m)
      (fun i hi => by have := hhi2 i hi; omega)
    refine ⟨(Q₃ : ℤ) ^ 2 * w + 3 * n₀ * Q₃ * z * (b : ℤ) ^ m, ?_⟩
    push_cast
    rw [← hw, ← hz, hγ2, hγ3, hm]
    ring
  have hX3 : 2 ^ 80 * (((b : ℝ) ^ d)⁻¹)⁻¹ ^ 26 * ((b ^ (3 * T - κ - 1) : ℕ) : ℝ)
      < ((b ^ T : ℕ) : ℝ) ^ 3 := by
    rw [inv_inv]
    have h := big_ltK' hb d (3 * T - κ - 1)
    rw [show 3 * T - κ - 1 + (26 * d + 1) + 1 = T * 3 by omega, pow_mul] at h
    exact_mod_cast h
  have hX2 : 2 ^ 80 * (((b : ℝ) ^ d)⁻¹)⁻¹ ^ 26 * ((b ^ (2 * T - κ - 1) : ℕ) : ℝ)
      < ((b ^ T : ℕ) : ℝ) ^ 2 := by
    rw [inv_inv]
    have h := big_ltK' hb d (2 * T - κ - 1)
    rw [show 2 * T - κ - 1 + (26 * d + 1) + 1 = T * 2 by omega, pow_mul] at h
    exact_mod_cast h
  obtain ⟨Q, hQ1, hQle, -, hQ2, hQ1c⟩ := Conj6.es_chain γ (b ^ T) (((b : ℝ) ^ d)⁻¹) hδ hδ1 hS
    (b ^ (3 * T - κ - 1)) (b ^ (2 * T - κ - 1)) (pow_pos (by omega) _) (pow_pos (by omega) _)
    h3 hX3 h2 hX2
  have hQk : Q ≤ b ^ κ := by
    have h := big_leK' hb d
    have : (Q : ℝ) ≤ ((b ^ κ : ℕ) : ℝ) := by
      refine hQle.trans ?_
      rw [inv_inv, hκ]; exact_mod_cast h
    exact_mod_cast this
  apply hres
  by_cases hμ : 2 * s + lam ≤ Conj6.lvl pos fq
  · refine ⟨1, by simp, Q, Finset.mem_Icc.2 ⟨hQ1, hQk⟩, Conj6.res_of_g2 hb2 pos fq hμ ?_⟩
    rw [← hγ2]; exact hQ2
  · have hμ1 := Conj6.lvl_ge pos h0 hlo
    refine ⟨2, by simp, Q, Finset.mem_Icc.2 ⟨hQ1, hQk⟩,
      res_of_g1K' hb2 pos fq hl hdiv hμ1 ?_⟩
    rw [← hγ1]
    refine hQ1c (b ^ (Conj6.lvl pos fq - s)) (pow_pos (by omega) _) ?_ ?_
    · rw [hγ1]; exact Conj6.g1_int hb2 pos fq (by omega)
    · rw [inv_inv]
      have h := big_ltK' hb d (Conj6.lvl pos fq - s)
      have hle : b ^ (Conj6.lvl pos fq - s + (26 * d + 1) + 1) ≤ b ^ T :=
        Nat.pow_le_pow_right (by omega) (by omega)
      exact_mod_cast h.trans_le hle

end config

end Edge
