import F12B.Scale

/-! Kill test 1, second part: what happens when a tactic touches `10 ^ 8000000`.
Each example is an experiment; failures are the result. -/

namespace Probe12c2

-- E1: a lemma about `^` applied to the literal
example : 1 ≤ 10 ^ 8000000 := Nat.one_le_pow _ _ (by norm_num)

-- E3: exponent monotonicity on literals
example : 10 ^ 7000000 ≤ 10 ^ 8000000 := Nat.pow_le_pow_right (by norm_num) (by norm_num)

-- E4: positivity
example : 0 < 10 ^ 8000000 := by positivity

-- E6: pow_mul on a literal exponent
example : 2 ^ (3 * 8000000) ≤ 10 ^ 8000000 := by
  rw [pow_mul]; exact Nat.pow_le_pow_left (by norm_num) _

-- E5: decide (kernel GMP)
example : (10 : ℕ) ^ 8000000 ≠ 0 := by decide

-- E2: omega with the numeral in the context
example (b : ℕ) (hb : 10 ^ 8000000 + 1 ≤ b) : 2 ≤ b := by omega

end Probe12c2
