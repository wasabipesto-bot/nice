import Mathlib
import NicenessConjectures.Statements

/-! # `Conj6.Bridge`: T6 and the bridge `conj6_of_T6 : T6 → Niceness.conj6` (BLUEPRINT-6 §1)

Copied from `scratch-6/Scratch6/Bridge.lean` with the proofs unchanged; `T6_holds` and `conj6_holds`
moved to `Conj6.Main`, the unused imports `WeylTop`, `DigitSumCore` dropped. No `sorry`. -/

open Finset

namespace Conj6

/-- The theorem that is proved in convenient terms. `ℓ₂`, `ℓ₃` are the digit lengths of `n²`, `n³`;
`P₂`, `P₃` are sets of digit positions; the digits are `n^e / b^i % b`. -/
def T6 : Prop :=
  ∃ B : ℕ, ∀ b : ℕ, B ≤ b → b % 5 ≠ 1 →
    ∃ n ℓ₂ ℓ₃ : ℕ, ℓ₂ + ℓ₃ = b ∧
      b ^ ℓ₂ ≤ b * n ^ 2 ∧ n ^ 2 < b ^ ℓ₂ ∧ b ^ ℓ₃ ≤ b * n ^ 3 ∧ n ^ 3 < b ^ ℓ₃ ∧
      ∃ P₂ P₃ : Finset ℕ, (∀ i ∈ P₂, i < ℓ₂) ∧ (∀ i ∈ P₃, i < ℓ₃) ∧
        633 * b ≤ 1000 *
          (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card

/-- digit length from two inequalities -/
theorem len_eq {b x ℓ : ℕ} (hb : 2 ≤ b) (h1 : b ^ ℓ ≤ b * x) (h2 : x < b ^ ℓ) :
    Niceness.len b x = ℓ := by
  have hx : x ≠ 0 := by
    rintro rfl
    have : 0 < b ^ ℓ := pow_pos (by omega) ℓ
    omega
  have hℓ : ℓ ≠ 0 := by
    rintro rfl
    simp at h2
    exact hx h2
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hℓ
  unfold Niceness.len
  rw [Nat.length_digits b x (by omega) hx]
  have hlog : Nat.log b x = k := by
    apply Nat.log_eq_of_pow_le_of_lt_pow
    · rw [pow_succ, mul_comm] at h1
      exact Nat.le_of_mul_le_mul_left h1 (by omega)
    · exact h2
  rw [hlog]

/-- a digit at a position below the length is a letter of the digit list -/
theorem digit_mem_digits {b x i : ℕ} (hb : 2 ≤ b) (hi : i < (Nat.digits b x).length) :
    x / b ^ i % b ∈ Nat.digits b x := by
  have h := Nat.getD_digits x i hb
  rw [List.getD_eq_getElem _ _ hi] at h
  rw [← h]
  exact List.getElem_mem hi

/-- the range in `I b` loses nothing (his `mem_lengthRoots`, reproved) -/
theorem mem_I {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b) :
    n ∈ Niceness.I b := by
  unfold Niceness.I Niceness.lengthRoots
  rw [Finset.mem_filter, Finset.mem_range]
  refine ⟨?_, h⟩
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact pow_pos (by omega) _
  · have key : ∀ e : ℕ, e * (Niceness.len b n - 1) + 1 ≤ Niceness.len b (n ^ e) := by
      intro e
      unfold Niceness.len
      rw [Nat.length_digits b n (by omega) hn.ne',
        Nat.length_digits b (n ^ e) (by omega) (pow_ne_zero e hn.ne'), Nat.add_sub_cancel]
      have hpow : b ^ (e * Nat.log b n) ≤ n ^ e := by
        rw [mul_comm, pow_mul]; exact Nat.pow_le_pow_left (Nat.pow_log_le_self b hn.ne') e
      have := Nat.le_log_of_pow_le (by omega : 1 < b) hpow
      omega
    have h1 := key 2
    have h2 := key 3
    have hpos : 0 < Niceness.len b n := by
      unfold Niceness.len
      rw [Nat.length_digits b n (by omega) hn.ne']; omega
    have hlt : n < b ^ Niceness.len b n := Nat.lt_base_pow_length_digits (by omega)
    calc n < b ^ Niceness.len b n := hlt
      _ ≤ b ^ Niceness.rootBound b 2 3 :=
          Nat.pow_le_pow_right (by omega) (by unfold Niceness.rootBound; omega)

/-- the count of distinct digit values at valid positions is a lower bound for `distinctLetters` -/
theorem card_le_distinctLetters {b n ℓ₂ ℓ₃ : ℕ} (hb : 2 ≤ b)
    (h2 : Niceness.len b (n ^ 2) = ℓ₂) (h3 : Niceness.len b (n ^ 3) = ℓ₃)
    (P₂ P₃ : Finset ℕ) (hP₂ : ∀ i ∈ P₂, i < ℓ₂) (hP₃ : ∀ i ∈ P₃, i < ℓ₃) :
    (P₂.image (fun i => n ^ 2 / b ^ i % b) ∪ P₃.image (fun i => n ^ 3 / b ^ i % b)).card
      ≤ Niceness.distinctLetters b n := by
  unfold Niceness.distinctLetters Niceness.word
  apply Finset.card_le_card
  intro v hv
  rw [List.mem_toFinset, List.mem_append]
  rcases Finset.mem_union.1 hv with hv | hv
  · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hv
    exact Or.inl (digit_mem_digits hb (by have := hP₂ i hi; unfold Niceness.len at h2; omega))
  · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hv
    exact Or.inr (digit_mem_digits hb (by have := hP₃ i hi; unfold Niceness.len at h3; omega))

theorem theta_ok : 1 - Real.exp (-1) < (633 / 1000 : ℝ) := by
  have h := Real.exp_one_lt_d9
  rw [Real.exp_neg]
  have hpos : (0 : ℝ) < Real.exp 1 := Real.exp_pos 1
  have : (367 / 1000 : ℝ) < (Real.exp 1)⁻¹ := by
    rw [lt_inv_comm₀ (by norm_num) hpos]
    norm_num
    linarith
  linarith

/-- the bridge: T6 implies his statement -/
theorem conj6_of_T6 (h : T6) : Niceness.conj6 := by
  obtain ⟨B, hB⟩ := h
  refine ⟨633 / 1000, theta_ok, max B 2, ?_⟩
  intro b hb hadm
  have hb2 : 2 ≤ b := le_trans (le_max_right B 2) hb
  obtain ⟨n, ℓ₂, ℓ₃, hsum, h2a, h2b, h3a, h3b, P₂, P₃, hP₂, hP₃, hcard⟩ :=
    hB b (le_trans (le_max_left B 2) hb) hadm.1
  have hl2 := len_eq hb2 h2a h2b
  have hl3 := len_eq hb2 h3a h3b
  refine ⟨n, mem_I hb2 (by rw [hl2, hl3]; exact hsum), ?_⟩
  have hle := card_le_distinctLetters hb2 hl2 hl3 P₂ P₃ hP₂ hP₃
  have h1 : (633 * b : ℝ) ≤ 1000 * (Niceness.distinctLetters b n : ℝ) := by
    have : 633 * b ≤ 1000 * Niceness.distinctLetters b n :=
      le_trans hcard (Nat.mul_le_mul_left 1000 hle)
    exact_mod_cast this
  linarith

end Conj6
