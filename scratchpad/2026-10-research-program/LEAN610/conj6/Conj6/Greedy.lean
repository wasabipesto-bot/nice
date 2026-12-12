import Conj6.Digits
import Conj6.LinCong

/-!
# `Conj6.Greedy`: the greedy completion of a prefix (BLUEPRINT-6 §4 D4.10, §5.4; PROOF Lemmas 2.2, 2.4)

Milestone S4. Existence only, from any prefix `a' ≡ -1 (mod b)` (the prefix condition is essential:
BLUEPRINT-6-CHECK, D4.10).
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- one step of the greedy construction (PROOF Lemma 2.2) -/
theorem greedy_step {b k : ℕ} (hb : 16 ≤ b) (hk : 1 ≤ k) {a : ℕ} (ha : a < b ^ k) (h1 : a % b = b - 1)
    (U : Finset ℕ) (hU : ∀ u ∈ U, u < b) (hc : 5 * U.card + 5 < b) :
    ∃ d < b, (a ^ 2 / b ^ k + 2 * a * d) % b ∉ U ∧ (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b ∉ U ∧
      (a ^ 2 / b ^ k + 2 * a * d) % b ≠ (a ^ 3 / b ^ k + 3 * a ^ 2 * d) % b := sorry

/-- every prefix has a greedy completion (PROOF Lemmas 2.2, 2.4; existence only) -/
theorem exists_completion {b lam s : ℕ} (hb : 16 ≤ b) (hl : 1 ≤ lam) (hls : lam ≤ s)
    (hs : 10 * (s - lam) ≤ b) {a' : ℕ} (ha' : a' < b ^ lam) (h1 : a' % b = b - 1) :
    ∃ a : ℕ, a < b ^ s ∧ a % b ^ lam = a' ∧
      ((Ico lam s).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico lam s).image (fun i => DigitSum.digit b i (a ^ 3))).card = 2 * (s - lam) := sorry

end Conj6
