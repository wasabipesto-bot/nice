import F6P.Small29
import AtPin
import F6W3
import F6W5
import F6W6
import F6W7
import F6W13
import F6W11
import F6W14
import F6W15
import C6K.Witness
import C6K2.Final21
import C6K2.Final22
import C6K2.Final23
import C6K2.Final25
import C6K2.Final26
import C6K2.Final27

/-! conj6full: the pinned `Niceness.conj6constructive` (conjectures repository rev 7eb2feab), unconditionally.

`F6P.conj6constructive_of_small29` (package conj6p) reduces it to the nineteen exponents 3 ≤ k < 29, 4 ∤ k.
Each of them is an existing theorem of another package, used as it is:

* k = 3, 5, 6, 7, 13: `F6W.witness_k` (conj6w); k = 11, 14, 15: `F6W.witness_k` (conj6w2);
* k = 9, 10: `Lumen.Small.output512`, `output1024` (the contributed `AtPin.lean`), at the numeral bases 512 and
  1024, rewritten to `2 ^ 9`, `2 ^ 10` exactly as `F6W.witness_13` does for 8192;
* k = 17, 18, 19: `C6K.witness_k` (conj6k);
* k = 21, 22, 23, 25, 26, 27: `C6K2.witness_k` (the conj6k2 library, built in conj6k2-27).

No root is unfolded or evaluated here: each case is closed by `exact` with a theorem whose statement is the goal. -/

namespace Conj6Full

/-- k = 9: the contributed fact at the numeral base 512. -/
theorem witness_9 :
    ∃ n ∈ Niceness.I (2^9), 3 * 2^9 ≤ 4 * Niceness.distinctLetters (2^9) n := by
  rw [show (2:ℕ)^9 = 512 by norm_num]
  exact ⟨Lumen.Small.n9, Lumen.Small.output512⟩

/-- k = 10: the contributed fact at the numeral base 1024. -/
theorem witness_10 :
    ∃ n ∈ Niceness.I (2^10), 3 * 2^10 ≤ 4 * Niceness.distinctLetters (2^10) n := by
  rw [show (2:ℕ)^10 = 1024 by norm_num]
  exact ⟨Lumen.Small.n10, Lumen.Small.output1024⟩

/-- The hypothesis of `F6P.conj6constructive_of_small29`: one existing theorem per admissible k < 29. -/
theorem small29 : ∀ k : ℕ, 3 ≤ k → k < 29 → ¬ 4 ∣ k →
    ∃ n, n ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n := by
  intro k h3 h29 h4
  interval_cases k
  · exact F6W.witness_3          -- k = 3
  · exact (h4 (by norm_num)).elim -- k = 4
  · exact F6W.witness_5          -- k = 5
  · exact F6W.witness_6          -- k = 6
  · exact F6W.witness_7          -- k = 7
  · exact (h4 (by norm_num)).elim -- k = 8
  · exact witness_9              -- k = 9
  · exact witness_10             -- k = 10
  · exact F6W.witness_11         -- k = 11
  · exact (h4 (by norm_num)).elim -- k = 12
  · exact F6W.witness_13         -- k = 13
  · exact F6W.witness_14         -- k = 14
  · exact F6W.witness_15         -- k = 15
  · exact (h4 (by norm_num)).elim -- k = 16
  · exact C6K.witness_17         -- k = 17
  · exact C6K.witness_18         -- k = 18
  · exact C6K.witness_19         -- k = 19
  · exact (h4 (by norm_num)).elim -- k = 20
  · exact C6K2.witness_21        -- k = 21
  · exact C6K2.witness_22        -- k = 22
  · exact C6K2.witness_23        -- k = 23
  · exact (h4 (by norm_num)).elim -- k = 24
  · exact C6K2.witness_25        -- k = 25
  · exact C6K2.witness_26        -- k = 26
  · exact C6K2.witness_27        -- k = 27
  · exact (h4 (by norm_num)).elim -- k = 28

/-- The pinned statement, unconditionally. -/
theorem conj6constructive : Niceness.conj6constructive :=
  F6P.conj6constructive_of_small29 small29

end Conj6Full

#print axioms Conj6Full.small29
#print axioms Conj6Full.conj6constructive
