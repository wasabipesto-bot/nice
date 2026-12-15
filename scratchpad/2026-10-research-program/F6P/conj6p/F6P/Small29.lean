import F6P.Main
import F6X.Main

/-!
# F6P.Small29: the conditional theorem with the exponents 29–35 discharged by `F6X.conj6_constructive_29`
(audited). What remains is the existence of a root with the property for the nineteen exponents
3, 5, 6, 7, 9, 10, 11, 13, 14, 15, 17, 18, 19, 21, 22, 23, 25, 26, 27.
-/

namespace F6P

open Niceness

theorem conj6constructive_of_small29
    (h : ∀ k : ℕ, 3 ≤ k → k < 29 → ¬ 4 ∣ k →
          ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n) :
    Niceness.conj6constructive :=
  conj6constructive_of_small fun k h3 h36 h4 =>
    if h29 : k < 29 then h k h3 h29 h4
    else ⟨F6A.root k, F6X.conj6_constructive_29 k (by omega) h4⟩

end F6P
