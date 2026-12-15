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
import C6K2.Final27

/-! conj6full, first milestone (logistics check, not the result): `Conj6Full.Main` with the facts for
k = 22, 23, 25, 26 as hypotheses, so that it compiles before the conj6k2 library has their modules. Everything
else (the search path, both F6W packages, conj6k, C6K2 at 21 and 27, conj6p) is imported exactly as in `Main`.
Never imported together with `Conj6Full.Main` (the names are in the separate namespace `Conj6Full.Milestone`). -/

namespace Conj6Full.Milestone

/-- The shape of one fact. -/
def Fact (k : ℕ) : Prop :=
  ∃ n ∈ Niceness.I (2^k), 3 * 2^k ≤ 4 * Niceness.distinctLetters (2^k) n

theorem witness_9 :
    ∃ n ∈ Niceness.I (2^9), 3 * 2^9 ≤ 4 * Niceness.distinctLetters (2^9) n := by
  rw [show (2:ℕ)^9 = 512 by norm_num]
  exact ⟨Lumen.Small.n9, Lumen.Small.output512⟩

theorem witness_10 :
    ∃ n ∈ Niceness.I (2^10), 3 * 2^10 ≤ 4 * Niceness.distinctLetters (2^10) n := by
  rw [show (2:ℕ)^10 = 1024 by norm_num]
  exact ⟨Lumen.Small.n10, Lumen.Small.output1024⟩

theorem small29 (h22 : Fact 22) (h23 : Fact 23) (h25 : Fact 25) (h26 : Fact 26) :
    ∀ k : ℕ, 3 ≤ k → k < 29 → ¬ 4 ∣ k →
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
  · exact h22                    -- k = 22
  · exact h23                    -- k = 23
  · exact (h4 (by norm_num)).elim -- k = 24
  · exact h25                    -- k = 25
  · exact h26                    -- k = 26
  · exact C6K2.witness_27        -- k = 27
  · exact (h4 (by norm_num)).elim -- k = 28

theorem conj6constructive_of_four (h22 : Fact 22) (h23 : Fact 23) (h25 : Fact 25) (h26 : Fact 26) :
    Niceness.conj6constructive :=
  F6P.conj6constructive_of_small29 (small29 h22 h23 h25 h26)

end Conj6Full.Milestone

#print axioms Conj6Full.Milestone.conj6constructive_of_four
