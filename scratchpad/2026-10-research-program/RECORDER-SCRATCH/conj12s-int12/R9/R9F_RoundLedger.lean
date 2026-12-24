import R9F_RoundSound
import R9F_RoundBase
import R9F_RoundRun0
import R9F_RoundRun1
import R9F_RoundRun2
import R9F_RoundRun3

/-!
# Round 9, leg L9: the four rounds of TL §2 and the field `rounds_ok` of `Ledger62` (`R9F_RoundLedger`), builder M

`l9_rounds` (D² = 0, 234, 42, 36; μ ≥ 4005.1, 8884.2, 9977.7, 10037.4 millionths) and `l9_rounds_ok`, from the
kernel checks `l9_base_ok`, `l9_rd*_ok` (Mathlib-free files `R9F_RoundBase`, `R9F_RoundRun0…3`) and the soundness
`l9_roundOK_sound`. Also the link fields `first`, `nonempty`, `link` and `final_dirs` of `Ledger62` for these rounds.
-/

namespace F12S.R9

/-- TL §2's four rounds, as checked -/
def l9_rounds : List Round62 := [l9_rd0, l9_rd1, l9_rd2, l9_rd3].map l9_toRound

/-- `Ledger62.rounds_ok` for `l9_rounds` -/
theorem l9_rounds_ok : ∀ rd ∈ l9_rounds, rd.OK := by
  intro rd hrd
  simp only [l9_rounds, List.map_cons, List.map_nil, List.mem_cons, List.not_mem_nil, or_false] at hrd
  rcases hrd with h | h | h | h <;> subst h
  · exact l9_roundOK_sound l9_base_ok l9_rd0_ok
  · exact l9_roundOK_sound l9_base_ok l9_rd1_ok
  · exact l9_roundOK_sound l9_base_ok l9_rd2_ok
  · exact l9_roundOK_sound l9_base_ok l9_rd3_ok

theorem l9_rounds_nonempty : l9_rounds ≠ [] := by simp [l9_rounds]

theorem l9_rounds_first : ∃ rd ∈ l9_rounds.head?, rd.D2 = 0 :=
  ⟨l9_toRound l9_rd0, by simp [l9_rounds], by decide⟩

theorem l9_rounds_link : ∀ k, (hk : k + 1 < l9_rounds.length) →
    (l9_rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (l9_rounds.get ⟨k, by omega⟩) := by
  intro k hk
  have hl : l9_rounds.length = 4 := by simp [l9_rounds]
  rw [hl] at hk
  rcases k with _ | _ | _ | k
  · rfl
  · rfl
  · rfl
  · exfalso; omega

theorem l9_rounds_final_dirs : ∀ rd ∈ l9_rounds.getLast?, ∀ e ∈ rd.dirs, 1 ≤ e.cap →
    (e.L = 1 ∧ e.N ≤ 9) ∨ (e.L = 2 ∧ e.N = 1) := by
  intro rd hrd
  have : rd = l9_toRound l9_rd3 := by simpa [l9_rounds] using hrd.symm
  subst this
  decide

end F12S.R9
