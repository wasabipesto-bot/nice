import R9F_CasesOK
import R9M3H

/-!
# Round 9, leg L12 (rest): the ledger `Ledger62` at the generated data (`R9E1Ledger`, builder B)

WAITS FOR `build/R9F_CasesOK.olean` (leg L6, builder K: after the 354-case stream, PID 91461, about 22:50 UTC).
`l12_ledger_of`: the ledger at `cases := l6_cases` (L6) and `progs := P62.progs62` (L10, compiled), from the round
facts of leg L9 (`rounds_ok` and the decide fields `first`, `link`, `nonempty`, `final_dirs`, and the caps of the
last round at most TL's `l6_capT`, which `l6_cover` needs). When L9 hands in its decoded list (name not yet in any
notes file), the decide fields are `by decide +kernel` on that list and the ledger is one line.
-/

namespace F12S.R9

/-- the ledger at the generated cases and progressions, from the round facts of leg L9 -/
theorem l12_ledger_of {rounds : List Round62} (hrok : ∀ rd ∈ rounds, rd.OK)
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    (hne : rounds ≠ []) (hcap : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ l6_capT e.L e.N)
    (hfin : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, 1 ≤ e.cap → (e.L = 1 ∧ e.N ≤ 9) ∨ (e.L = 2 ∧ e.N = 1)) :
    Ledger62 rounds l6_cases P62.progs62 :=
  ⟨hrok, hfirst, hlink, hne, l6_cases_ok, l6_cover rounds hcap, hfin, P62.progs_ok, P62.progs_all⟩

/-- `c12_62` with L6 and L10's data closed; L9's round facts and D3, B4, C6 still explicit -/
theorem c12_62_M3_of_rounds (hD3 : l12_TwoShift) (hB4 : l12_ShortLine) (hC6 : l12_PhaseMain)
    {rounds : List Round62} (hrok : ∀ rd ∈ rounds, rd.OK)
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    (hne : rounds ≠ []) (hcap : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ l6_capT e.L e.N)
    (hfin : ∀ rd ∈ rounds.getLast?, ∀ e ∈ rd.dirs, 1 ≤ e.cap → (e.L = 1 ∧ e.N ≤ 9) ∨ (e.L = 2 ∧ e.N = 1)) :
    Field62 :=
  l12_c12_62_of_ledger hD3 hB4 hC6 (l12_ledger_of hrok hfirst hlink hne hcap hfin)

end F12S.R9
