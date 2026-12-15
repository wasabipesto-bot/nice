import F12B.Scale
import F12B.Main

/-! Kill test 1 (F12C): the numeral `10 ^ 8000000`.  Everything in this file compiles. -/

namespace Probe12c
open F12B

/-- variable exponent: the numeral is never unfolded -/
theorem pow_pred (e : ℕ) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : 10 ^ e ≤ b - 1 := by
  generalize 10 ^ e = P at hb ⊢
  omega

-- (a) the statement type-checks; the hypothesis is only passed on
theorem p_two (b : ℕ) (hb : 10 ^ 8000000 + 1 ≤ b) : 2 ≤ b := two_le_of_pow 8000000 hb

-- (b) the scale fact from the hypothesis, through the variable-exponent lemma of F12B
theorem p_LL (b : ℕ) (hb : 10 ^ 8000000 + 1 ≤ b) : 3 * 8000000 ≤ LL (b - 1) :=
  LL_large_gen 8000000 (pow_pred 8000000 hb)

theorem p_LL' (b : ℕ) (hb : 10 ^ 8000000 + 1 ≤ b) : 24000000 ≤ LL (b - 1) :=
  p_LL b hb

-- (c) the target statement, verbatim, with sorry
theorem p_target : ∀ b n u v a c : ℕ, 10 ^ 8000000 + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := by
  sorry

end Probe12c
