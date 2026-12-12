import Edge.Defs

/-! # Edge.Roots: the roots of `Niceness.I b` (BLUEPRINT-E §4 E-D4, §5.8)

`mu_near` proved (scratch `Try2`); the rest with `sorry` (M1). -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- a root of `I b` has exactly `LL b = (b+3)/5` digits -/
theorem root_len {b n : ℕ} (hb : 2 ≤ b) (h : n ∈ Niceness.I b) :
    b ^ (Conj6.LL b - 1) ≤ n ∧ n < b ^ Conj6.LL b := sorry

/-- `I b` is order-convex -/
theorem I_convex {b n₁ n n₂ : ℕ} (hb : 2 ≤ b) (h₁ : n₁ ∈ Niceness.I b) (h₂ : n₂ ∈ Niceness.I b)
    (h1 : n₁ ≤ n) (h2 : n ≤ n₂) : n ∈ Niceness.I b := sorry

/-- `I b` contains a block of `b ^ (LL b - 1)` consecutive integers -/
theorem card_I_ge {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    b ^ (Conj6.LL b - 1) ≤ (Niceness.I b).card := sorry

open Classical in
/-- the roots whose block of length `b ^ m` is not contained in `I b` -/
theorem card_partial_le {b m : ℕ} (hb : 2 ≤ b) :
    ((Niceness.I b).filter (fun n =>
        ¬ ∀ n' ∈ Finset.Ico (n / b ^ m * b ^ m) ((n / b ^ m + 1) * b ^ m), n' ∈ Niceness.I b)).card
      ≤ 2 * b ^ m := sorry

/-- a block is the disjoint union of its fibres -/
theorem card_block_fibres (b s T H : ℕ) (hb : 1 ≤ b) (P : ℕ → Prop) [DecidablePred P] :
    ((Ico (H * b ^ (s + T)) ((H + 1) * b ^ (s + T))).filter P).card
      = ∑ a ∈ range (b ^ s),
          ((range (b ^ T)).filter (fun x => P (H * b ^ (s + T) + a + x * b ^ s))).card := sorry

/-- all digits: his `distinctLetters` as the number of values of `n² / b^i % b`, `n³ / b^i % b` -/
theorem distinctLetters_eq {b : ℕ} (hb : 2 ≤ b) (n : ℕ) :
    Niceness.distinctLetters b n =
      ((range (Niceness.len b (n ^ 2))).image (fun i => n ^ 2 / b ^ i % b) ∪
        (range (Niceness.len b (n ^ 3))).image (fun i => n ^ 3 / b ^ i % b)).card := sorry

/-- the number of distinct values against the number of values missing from the positions of `G` -/
theorem distinct_vs_missing {b n : ℕ} (hb : 2 ≤ b) (hn : n ∈ Niceness.I b) (G : Finset (ℕ × ℕ))
    (hG : ∀ p ∈ G, (p.1 = 2 ∧ p.2 < 2 * Conj6.LL b - 1) ∨ (p.1 = 3 ∧ p.2 < 3 * Conj6.LL b - 2)) :
    b - missing b G n ≤ Niceness.distinctLetters b n ∧
      Niceness.distinctLetters b n + G.card ≤ (b - missing b G n) + b := sorry

/-- the model mean against `b / e` -/
theorem mu_near {b g : ℕ} (hb : 2 ≤ b) (hg : g ≤ b) :
    -1 ≤ (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ∧
      (b : ℝ) * (1 - 1 / (b : ℝ)) ^ g - b * Real.exp (-1) ≤ (b : ℝ) - g := by
  have hbR : (2 : ℝ) ≤ b := by exact_mod_cast hb
  have hb0 : (0 : ℝ) < b := by linarith
  have hgR : (g : ℝ) ≤ b := by exact_mod_cast hg
  have hg0 : (0 : ℝ) ≤ g := Nat.cast_nonneg g
  obtain ⟨u, hu⟩ : ∃ u : ℝ, u = 1 / (b : ℝ) := ⟨_, rfl⟩
  rw [← hu]
  have hbu : (b : ℝ) * u = 1 := by rw [hu]; field_simp
  have hu0 : 0 < u := by rw [hu]; positivity
  have hu1 : u ≤ 1 / 2 := by rw [hu]; exact one_div_le_one_div_of_le (by norm_num) hbR
  have h1u : 0 < 1 - u := by linarith
  have he1 : Real.exp (-1) ≤ 1 := Real.exp_le_one_iff.2 (by norm_num)
  have he0 : 0 < Real.exp (-1) := Real.exp_pos _
  constructor
  · -- `(1-u)^(b-1) ≥ exp(-1)`
    have hb1 : (0 : ℝ) < (b : ℝ) - 1 := by linarith
    have h1 : (1 - u)⁻¹ ≤ Real.exp (1 / ((b : ℝ) - 1)) := by
      have h := Real.add_one_le_exp (1 / ((b : ℝ) - 1))
      have e : (1 - u)⁻¹ = 1 / ((b : ℝ) - 1) + 1 := by
        rw [hu]; field_simp; ring
      rw [e]; exact h
    have h2 : Real.exp (-(1 / ((b : ℝ) - 1))) ≤ 1 - u := by
      rw [Real.exp_neg]
      exact inv_le_of_inv_le₀ h1u h1
    have hkey : Real.exp (-1) ≤ (1 - u) ^ (b - 1) := by
      have hc : ((b - 1 : ℕ) : ℝ) = (b : ℝ) - 1 := by
        rw [Nat.cast_sub (by omega)]; simp
      calc Real.exp (-1) = (Real.exp (-(1 / ((b : ℝ) - 1)))) ^ (b - 1) := by
            rw [← Real.exp_nat_mul, hc]; congr 1; field_simp
        _ ≤ (1 - u) ^ (b - 1) := pow_le_pow_left₀ (Real.exp_pos _).le h2 _
    have hgb : (1 - u) ^ b ≤ (1 - u) ^ g := pow_le_pow_of_le_one h1u.le (by linarith) hg
    have hbb : (1 - u) ^ b = (1 - u) * (1 - u) ^ (b - 1) := by
      rw [← pow_succ']; congr 1; omega
    have h3 : (b : ℝ) * ((1 - u) * (1 - u) ^ (b - 1)) ≥ ((b : ℝ) - 1) * Real.exp (-1) := by
      have : (b : ℝ) * (1 - u) = (b : ℝ) - 1 := by rw [mul_sub, hbu, mul_one]
      rw [← mul_assoc, this]
      exact mul_le_mul_of_nonneg_left hkey hb1.le
    have h4 : (b : ℝ) * (1 - u) ^ b ≤ (b : ℝ) * (1 - u) ^ g := mul_le_mul_of_nonneg_left hgb hb0.le
    rw [hbb] at h4
    nlinarith
  · have h1 : 1 - u ≤ Real.exp (-u) := Real.one_sub_le_exp_neg u
    have h2 : (1 - u) ^ g ≤ Real.exp (-((g : ℝ) * u)) := by
      calc (1 - u) ^ g ≤ (Real.exp (-u)) ^ g := pow_le_pow_left₀ h1u.le h1 g
        _ = Real.exp (-((g : ℝ) * u)) := by rw [← Real.exp_nat_mul]; congr 1; ring
    have hgu : (g : ℝ) * u ≤ 1 := by nlinarith
    have hgu0 : 0 ≤ (g : ℝ) * u := mul_nonneg hg0 hu0.le
    have h4 := Real.one_sub_le_exp_neg (1 - (g : ℝ) * u)
    have h5 : Real.exp (-1) = Real.exp (-((g : ℝ) * u)) * Real.exp (-(1 - (g : ℝ) * u)) := by
      rw [← Real.exp_add]; congr 1; ring
    have h6 : Real.exp (-((g : ℝ) * u)) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    have h7 : 0 < Real.exp (-((g : ℝ) * u)) := Real.exp_pos _
    have h3 : Real.exp (-((g : ℝ) * u)) - Real.exp (-1) ≤ 1 - (g : ℝ) * u := by
      rw [h5]; nlinarith
    have h8 : (b : ℝ) * (1 - u) ^ g ≤ (b : ℝ) * Real.exp (-((g : ℝ) * u)) :=
      mul_le_mul_of_nonneg_left h2 hb0.le
    have h9 : (b : ℝ) * (1 - (g : ℝ) * u) = (b : ℝ) - g := by
      rw [mul_sub, mul_one, ← mul_assoc, mul_comm (b : ℝ) (g : ℝ), mul_assoc, hbu, mul_one]
    nlinarith

end Edge
