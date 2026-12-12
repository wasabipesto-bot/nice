import DigitSumCore.Basic

/-!
# `Conj6.Digits`: digits of powers (BLUEPRINT-6 §5.2; PROOF Lemma 2.1)

Milestone S4. `DigitSum.digit b i N = N / b ^ i % b` (base, position, number); `DigitSum.digit_lt` is the
core's.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

theorem digit_mod (b i m : ℕ) : DigitSum.digit b i m = DigitSum.digit b i (m % b ^ (i + 1)) := by
  unfold DigitSum.digit
  rw [pow_succ, Nat.mod_mul_right_div_self, Nat.mod_mod]

/-- a digit below position `k` of a power depends only on the residue modulo `b ^ k` -/
theorem digit_pow_congr {b k i : ℕ} (hi : i < k) {m m' : ℕ} (h : m % b ^ k = m' % b ^ k) (e : ℕ) :
    DigitSum.digit b i (m ^ e) = DigitSum.digit b i (m' ^ e) := by
  have hd : b ^ (i + 1) ∣ b ^ k := pow_dvd_pow b hi
  have key : ∀ n : ℕ, n ^ e % b ^ (i + 1) = (n % b ^ k) ^ e % b ^ (i + 1) := by
    intro n
    rw [Nat.pow_mod n, ← Nat.mod_mod_of_dvd n hd, ← Nat.pow_mod]
  rw [digit_mod b i (m ^ e), digit_mod b i (m' ^ e), key m, key m', h]

/-- digit recursion (PROOF Lemma 2.1) -/
theorem digit_step {b k : ℕ} (hb : 2 ≤ b) (hk : 1 ≤ k) {a d : ℕ} (ha : a < b ^ k) :
    DigitSum.digit b k ((a + d * b ^ k) ^ 2) = (a ^ 2 / b ^ k + 2 * a * d) % b ∧
      DigitSum.digit b k ((a + d * b ^ k) ^ 3) = (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b := by
  have hpos : 0 < b ^ k := pow_pos (by omega) k
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have hbk : b ^ (j + 1) = b ^ j * b := pow_succ b j
  unfold DigitSum.digit
  constructor
  · have e2 : (a + d * b ^ (j + 1)) ^ 2
        = a ^ 2 + (2 * a * d + (d ^ 2 * b ^ j) * b) * b ^ (j + 1) := by
      rw [hbk]; ring
    rw [e2, Nat.add_mul_div_right _ _ hpos, ← add_assoc, Nat.add_mul_mod_self_right]
  · have e3 : (a + d * b ^ (j + 1)) ^ 3
        = a ^ 3 + (3 * a ^ 2 * d + (3 * a * d ^ 2 * b ^ j + d ^ 3 * b ^ j * b ^ (j + 1)) * b)
          * b ^ (j + 1) := by
      rw [hbk]; ring
    rw [e3, Nat.add_mul_div_right _ _ hpos, ← add_assoc, Nat.add_mul_mod_self_right]

/-- the root `c₀ · b^(L-1) + x · b^s + a` is `a` modulo `b ^ s` -/
theorem root_mod {b L s c₀ x a : ℕ} (hs : s ≤ L - 1) (ha : a < b ^ s) :
    (c₀ * b ^ (L - 1) + x * b ^ s + a) % b ^ s = a := by
  obtain ⟨q, hq⟩ : b ^ s ∣ b ^ (L - 1) := pow_dvd_pow b hs
  have : c₀ * b ^ (L - 1) + x * b ^ s + a = a + b ^ s * (c₀ * q + x) := by
    rw [hq]; ring
  rw [this, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ha]

end Conj6
