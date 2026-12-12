import DigitSumCore.Basic

/-!
# `Conj6.Digits`: digits of powers (BLUEPRINT-6 §5.2; PROOF Lemma 2.1)

Milestone S4. `DigitSum.digit b i N = N / b ^ i % b` (base, position, number); `DigitSum.digit_lt` is the
core's.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

theorem digit_mod (b i m : ℕ) : DigitSum.digit b i m = DigitSum.digit b i (m % b ^ (i + 1)) := sorry

/-- a digit below position `k` of a power depends only on the residue modulo `b ^ k` -/
theorem digit_pow_congr {b k i : ℕ} (hi : i < k) {m m' : ℕ} (h : m % b ^ k = m' % b ^ k) (e : ℕ) :
    DigitSum.digit b i (m ^ e) = DigitSum.digit b i (m' ^ e) := sorry

/-- digit recursion (PROOF Lemma 2.1) -/
theorem digit_step {b k : ℕ} (hb : 2 ≤ b) (hk : 1 ≤ k) {a d : ℕ} (ha : a < b ^ k) :
    DigitSum.digit b k ((a + d * b ^ k) ^ 2) = (a ^ 2 / b ^ k + 2 * a * d) % b ∧
      DigitSum.digit b k ((a + d * b ^ k) ^ 3) = (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b := sorry

/-- the root `c₀ · b^(L-1) + x · b^s + a` is `a` modulo `b ^ s` -/
theorem root_mod {b L s c₀ x a : ℕ} (hs : s ≤ L - 1) (ha : a < b ^ s) :
    (c₀ * b ^ (L - 1) + x * b ^ s + a) % b ^ s = a := sorry

end Conj6
