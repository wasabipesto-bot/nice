import Mathlib

/-!
# `Conj6.LinCong`: linear congruences and gcds (BLUEPRINT-6 §4 D4.6, §5.3; PROOF Lemma 5.2 in the form used)

Milestone S4.
-/

set_option linter.unusedVariables false

open Finset

namespace Conj6

/-- the number of solutions `a < M` of `M ∣ u + a v` -/
theorem card_lin_cong_le (M : ℕ) (hM : 0 < M) (u v : ℤ) :
    ((range M).filter (fun a : ℕ => (M : ℤ) ∣ u + a * v)).card ≤ Int.gcd v M ∧
      ((range M).filter (fun a : ℕ => (M : ℤ) ∣ u + a * v)).card ≤ Int.gcd u M := sorry

theorem int_gcd_mul_le {x : ℕ} (hx : 0 < x) (y : ℤ) (m : ℕ) :
    Int.gcd ((x : ℤ) * y) m ≤ x * Int.gcd y m := sorry

theorem gcd_pow_le_of_not_dvd {b : ℕ} (hb : 2 ≤ b) {N : ℤ} (h : ¬ (b : ℤ) ∣ N) (k : ℕ) :
    Int.gcd N ((b ^ k : ℕ) : ℤ) ≤ (b / 2) ^ k := sorry

/-- the number of prefixes `a < b ^ lam` with `a ≡ -1 (mod b)` -/
theorem card_prefix {b lam : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam) :
    ((range (b ^ lam)).filter (fun a => a % b = b - 1)).card = b ^ (lam - 1) := sorry

end Conj6
