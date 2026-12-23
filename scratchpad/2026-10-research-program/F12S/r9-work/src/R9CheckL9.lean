import R9F_RoundLedger

/-! Round 9, leg L9 check (builder M): the types of the exported results against `Ledger62`'s fields (frozen in
`R9Defs`), and their axioms; expected at most `propext`, `Classical.choice`, `Quot.sound` (no `Lean.ofReduceBool`,
no `Lean.trustCompiler`). The last-round caps are also decided by `decide +kernel` here (as `R9M3` does). -/

namespace F12S.R9

example : ∀ rd ∈ l9_rounds, rd.OK := l9_rounds_ok
example : ∃ rd ∈ l9_rounds.head?, rd.D2 = 0 := l9_rounds_first
example : ∀ k, (hk : k + 1 < l9_rounds.length) →
    (l9_rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (l9_rounds.get ⟨k, by omega⟩) := l9_rounds_link
example : l9_rounds ≠ [] := l9_rounds_nonempty
example : ∀ rd ∈ l9_rounds.getLast?, ∀ e ∈ rd.dirs, 1 ≤ e.cap → (e.L = 1 ∧ e.N ≤ 9) ∨ (e.L = 2 ∧ e.N = 1) :=
  l9_rounds_final_dirs
example : ∀ rd ∈ l9_rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ 24 := by decide +kernel

end F12S.R9

#print axioms F12S.R9.l9_rounds_ok
#print axioms F12S.R9.l9_rounds_first
#print axioms F12S.R9.l9_rounds_link
#print axioms F12S.R9.l9_rounds_nonempty
#print axioms F12S.R9.l9_rounds_final_dirs
#print axioms F12S.R9.l9_roundOK_sound
