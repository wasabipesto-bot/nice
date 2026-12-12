import Edge.Occupancy

/-! # Edge.Theta: θ = 0.6405 in conjecture 6 (BLUEPRINT-E §1.6, §4 E-D5, §5.10)

`numericsT`, `paramsT`, `exists_prefixE`, `T6_of_theta` proved (scratch `Try1`, `Try4`, `Final`);
`count_geT`, `theta_holds`, `theta_I`, `conj6_theta` with `sorry` (M2). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- the numerical inequality behind θ = 0.6405 -/
theorem numericsT {y G π η : ℝ} (hy : (19999 : ℝ) / 100000 ≤ y) (hy1 : y ≤ 1)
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

set_option maxRecDepth 20000 in
theorem paramsT {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    1 ≤ lamT b ∧ lamT b ≤ ssT b ∧ ssT b + lamT b + kapT ≤ TTT b ∧
      ssT b + TTT b = Conj6.LL b - 1 ∧ lamT b ≤ Conj6.LL b - 1 ∧ 10 * (ssT b - lamT b) ≤ b ∧
      19999 * b ≤ 100000 * (2 * (ssT b - lamT b)) ∧ 2 * (ssT b - lamT b) ≤ b ∧
      79999 * b ≤ 100000 * (midT b).card ∧ (midT b).card ≤ b ∧
      (∀ p ∈ midT b, (p.1 = 2 ∨ p.1 = 3) ∧ ssT b + 2 * lamT b ≤ p.2 ∧
        (p.1 = 2 → p.2 + kapT + 2 ≤ 2 * (ssT b + TTT b)) ∧
        (p.1 = 3 → p.2 + kapT + 2 ≤ 3 * (ssT b + TTT b)) ∧ p.2 + 1 ≤ b ∧
        (p.1 = 2 → p.2 ∈ P2T b) ∧ (p.1 = 3 → p.2 ∈ P3T b)) ∧
      (∀ i ∈ P2T b, i < 2 * Conj6.LL b - 1) ∧ (∀ i ∈ P3T b, i < 3 * Conj6.LL b - 2) := by
  have hb0 : b ≠ 0 := by
    have : 0 < 2 ^ 100 := by positivity
    omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := (big_ell2 _ hl).trans (Nat.pow_log_le_self 2 hb0)
  have hq : Nat.log 2 b + 1 ≤ (Nat.log 2 b + 1) ^ 2 := by nlinarith
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hlam : lamT b = 1668 * (Nat.log 2 b + 1) := by unfold lamT lamE; ring
  have hkap : kapT = 807 := rfl
  unfold midT
  rw [card_midE]
  simp only [midE, P2T, P3T, mem_union, mem_product, mem_singleton, mem_Icc, mem_Ico]
  unfold TTT ssT Conj6.LL
  rw [hlam, hkap]
  generalize (Nat.log 2 b + 1) ^ 2 = q at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega,
    by omega, ?_, ?_, ?_⟩
  · rintro ⟨e, t⟩ hp
    simp only at hp ⊢
    omega
  · intro i hi; omega
  · intro i hi; omega

theorem exists_prefixE {b : ℕ} (hb : 2 ^ 100 ≤ b) :
    ∃ a' : ℕ, a' < b ^ lamT b ∧ a' % b = b - 1 ∧ a' ∉ excE b 10 1 2 := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hl2 : 2 ≤ lamT b := by
    unfold lamT lamE; generalize Nat.log 2 b = l; omega
  obtain ⟨m, hm⟩ : ∃ m, lamT b = m + 2 := ⟨lamT b - 2, by omega⟩
  have hE : (excE b 10 1 2).card * b ^ 2 ≤ b ^ lamT b := card_excE_le hb 10 1 2
  have hP := Conj6.card_prefix (b := b) (lam := lamT b) hb2 (by omega)
  have hlt : (excE b 10 1 2).card
      < ((range (b ^ lamT b)).filter (fun a => a % b = b - 1)).card := by
    rw [hP, hm] at *
    have h1 : (excE b 10 1 2).card ≤ b ^ m := by
      rw [pow_add] at hE
      exact Nat.le_of_mul_le_mul_right hE (by positivity)
    have h2 : b ^ m < b ^ (m + 2 - 1) := Nat.pow_lt_pow_right (by omega) (by omega)
    omega
  obtain ⟨a', ha', hn⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  rw [mem_filter, mem_range] at ha'
  exact ⟨a', ha'.1, ha'.2, hn⟩

/-- the analogue of `Conj6.count_ge` (statement only) -/
theorem count_geT {b c₀ a x : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) (ha : a < b ^ ssT b) :
    ((Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 3))).card +
      ((range b \ ((Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
          (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 3)))).filter
        (fun v => ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card
      ≤ ((P2T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 2 / b ^ i % b) ∪
          (P3T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 3 / b ^ i % b)).card :=
  sorry

/-- **θ = 0.6405**: the strengthening of `Conj6.T6_holds` -/
theorem theta_holds : Theta 6405 10000 := sorry

theorem T6_of_theta (h : Theta 6405 10000) : Conj6.T6 := by
  obtain ⟨B, hB⟩ := h
  refine ⟨B, fun b hb h5 => ?_⟩
  obtain ⟨n, ℓ₂, ℓ₃, h1, h2, h3, h4, h5', P₂, P₃, hP₂, hP₃, hc⟩ := hB b hb h5
  exact ⟨n, ℓ₂, ℓ₃, h1, h2, h3, h4, h5', P₂, P₃, hP₂, hP₃, by omega⟩

/-- in his terms -/
theorem theta_I {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    ∃ n ∈ Niceness.I b, 6405 * b ≤ 10000 * Niceness.distinctLetters b n := sorry

/-- his conjecture 6 with θ = 0.6405 in place of 0.633 -/
theorem conj6_theta : ∃ B : ℕ, ∀ b : ℕ, B ≤ b → Niceness.Admissible b →
    ∃ n ∈ Niceness.I b, (6405 / 10000 : ℝ) * b ≤ Niceness.distinctLetters b n := sorry

end Edge
