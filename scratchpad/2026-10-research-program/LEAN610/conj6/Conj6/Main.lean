import Conj6.Bridge
import Conj6.Lead
import Conj6.Greedy
import Conj6.Equi
import Conj6.Bonferroni
import Conj6.Params

/-!
# `Conj6.Main`: T6 and `Niceness.conj6` (BLUEPRINT-6 §5.12; PROOF §7.6)

Milestone S7. `conj6_holds` is stated against his imported `Niceness.conj6` (never restated) and derived
from `T6_holds` by the proved bridge `conj6_of_T6` (`Conj6.Bridge`).

`root_spec` (§5.12 step 4) and `count_ge` (§5.12 step 6) are named in the blueprint's §3.2 without a
statement; the statements below are the S0 runner's (NOTES.md, "Deviations").
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

/-- §5.12 step 4: the root `n₀ + x · b^s` with `n₀ = c₀ · b^(L-1) + a` is coprime to `b` at `x = 0`, has the
prefix of `a` modulo `b ^ lam` (`lam ≤ L - 1`: BLUEPRINT-6-CHECK J4), and lies in the leading-digit interval
of `lead_ok` for every `x < b ^ T` -/
theorem root_spec {b L s T lam c₀ a : ℕ} (hb : 2 ≤ b) (hL : 2 ≤ L) (hsT : s + T = L - 1)
    (hlL : lam ≤ L - 1) (ha : a < b ^ s) (ha1 : a % b = b - 1) :
    Nat.Coprime (c₀ * b ^ (L - 1) + a) b ∧
      (c₀ * b ^ (L - 1) + a) % b ^ lam = a % b ^ lam ∧
      ∀ x < b ^ T, c₀ * b ^ (L - 1) ≤ c₀ * b ^ (L - 1) + a + x * b ^ s ∧
        c₀ * b ^ (L - 1) + a + x * b ^ s < (c₀ + 1) * b ^ (L - 1) := sorry

/-- §5.12 step 6: for every `x`, the controlled values `S` (digits of `a²`, `a³` at `lam ≤ i < s`) and the
values of `range b \ S` hit at a good position are among the digits of the T6 count at the root
`n(x) = c₀ · b^(L-1) + a + x · b^s` -/
theorem count_ge {b c₀ a x : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) (ha : a < b ^ ss b) :
    ((Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 3))).card +
      ((range b \ ((Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
          (Ico (lam b) (ss b)).image (fun i => DigitSum.digit b i (a ^ 3)))).filter
        (fun v => ∃ p ∈ good b,
          DigitSum.digit b p.2 ((c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ p.1) = v)).card
      ≤ ((P2 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 2 / b ^ i % b) ∪
          (P3 b).image (fun i => (c₀ * b ^ (LL b - 1) + a + x * b ^ ss b) ^ 3 / b ^ i % b)).card :=
  sorry

/-- the main theorem: T6 with `B = 2 ^ 100` (§5.12 steps 1–8) -/
theorem T6_holds : T6 := sorry

/-- his conjecture 6, as stated in `NicenessConjectures.Statements` at `7eb2feab` -/
theorem conj6_holds : Niceness.conj6 := conj6_of_T6 T6_holds

end Conj6
