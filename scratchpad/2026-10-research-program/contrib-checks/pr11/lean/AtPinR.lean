import NicenessConjectures.Basic
import Witness

open Niceness

namespace Lumen.Small

set_option maxRecDepth 5000
set_option exponentiation.threshold 2048

/-- The output predicate of Niceness.conj6constructive at a single base. -/
theorem atPin {b n d : ℕ} (w : diverse b n d) :
    n ∈ I b ∧ 3*b ≤ 4*distinctLetters b n := by
  refine ⟨w.1, ?_⟩
  rw [show distinctLetters b n = d from w.2.1]
  exact w.2.2

theorem output512 : n9 ∈ I 512 ∧ 3*512 ≤ 4*distinctLetters 512 n9 :=
  atPin witness9

theorem output1024 : n10 ∈ I 1024 ∧ 3*1024 ≤ 4*distinctLetters 1024 n10 :=
  atPin witness10

theorem extra512 : second9 ∈ I 512 ∧ 3*512 ≤ 4*distinctLetters 512 second9 :=
  atPin second_witness9

theorem partial2048 : n11 ∈ I 2048 ∧ distinctLetters 2048 n11 = 1500 :=
  ⟨Finset.mem_filter.mpr ⟨Finset.mem_range.mpr lower11.2.2, lower11.2.1⟩, lower11.1⟩

#print axioms output512
#print axioms output1024
#print axioms extra512
#print axioms partial2048


#print axioms atPin
#print axioms certify
#print axioms expand_eq
#print axioms tally_correct

end Lumen.Small

/-! Reviewer's additions: the pinned output statements at 2^9 and 2^10,
stated with the pinned definitions only. -/

theorem review_k9 :
    ∃ n ∈ Niceness.I (2^9), 3 * 2^9 ≤ 4 * Niceness.distinctLetters (2^9) n := by
  rw [show (2:ℕ)^9 = 512 by norm_num]
  exact ⟨Lumen.Small.n9, Lumen.Small.output512⟩

theorem review_k10 :
    ∃ n ∈ Niceness.I (2^10), 3 * 2^10 ≤ 4 * Niceness.distinctLetters (2^10) n := by
  rw [show (2:ℕ)^10 = 1024 by norm_num]
  exact ⟨Lumen.Small.n10, Lumen.Small.output1024⟩

theorem review_k11_count :
    ∃ n ∈ Niceness.I (2^11), Niceness.distinctLetters (2^11) n = 1500 := by
  rw [show (2:ℕ)^11 = 2048 by norm_num]
  exact ⟨Lumen.Small.n11, Lumen.Small.partial2048⟩

#print axioms review_k9
#print axioms review_k10
#print axioms review_k11_count
