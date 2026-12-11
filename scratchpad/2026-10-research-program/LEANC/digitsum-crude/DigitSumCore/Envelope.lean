import DigitSumCore.Phi

/-!
# The one-digit envelope (BLUEPRINT §3.5; PROOF Lemmas 2.2, 3.1, D9)
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- `γ(m)`: `1` for `m ≤ 1`, `1/(2(m − 1))` otherwise -/
noncomputable def gam (m : ℕ) : ℝ := if m ≤ 1 then 1 else 1 / (2 * ((m : ℝ) - 1))

/-- the one-digit envelope `g_c(a) = γ(min(j, b − j))`, `j = (a − a_c) mod b` -/
noncomputable def env (b : ℕ) (c : ℝ) (a : ℕ) : ℝ :=
  let j := (a + b - ⌊(b : ℝ) * Int.fract c⌋₊ % b) % b
  gam (min j (b - j))

theorem env_nonneg (b : ℕ) (c : ℝ) (a : ℕ) : 0 ≤ env b c a := sorry

theorem env_le_one (b : ℕ) (c : ℝ) (a : ℕ) : env b c a ≤ 1 := sorry

/-- Lemma 2.2: `b^i α` lies in the cell of the fractional digit `a_{i+1}(h)` -/
theorem cell {b w i : ℕ} (hb : 2 ≤ b) (hi : i < w) (h : ℕ) :
    ∃ z : ℤ, (digit b (w - 1 - i) h : ℝ) / b ≤ (b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - z ∧
      (b : ℝ) ^ i * ((h : ℝ) / (b : ℝ) ^ w) - z < ((digit b (w - 1 - i) h : ℝ) + 1) / b := sorry

/-- Lemma 3.1 (a) -/
theorem norm_phi_le_env {b a : ℕ} {t c : ℝ} {z : ℤ} (hb : 2 ≤ b) (ha : a < b)
    (h1 : (a : ℝ) / b ≤ t - z) (h2 : t - z < ((a : ℝ) + 1) / b) :
    ‖phi b (t - c)‖ ≤ env b c a := sorry

/-- Lemma 3.1 (b), weak form (D9) -/
theorem sum_env_le {b : ℕ} (hb : 2 ≤ b) (c : ℝ) :
    ∑ a ∈ range b, env b c a ≤ Real.log b + 4 := sorry

end DigitSum
