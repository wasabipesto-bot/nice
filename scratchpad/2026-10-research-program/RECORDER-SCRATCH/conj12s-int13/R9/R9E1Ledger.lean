import R9F_CoverL9
import R9D3Progs

/-!
# Round 9, leg L12 (rest): the ledger `Ledger62` at the generated data (`R9E1Ledger`, builder B)

`ledger62 : Ledger62 l9_rounds l6_cases P62.progs62`: rounds and their decide fields from leg L9
(`R9F_RoundLedger`: `l9_rounds_ok`, `l9_rounds_first`, `l9_rounds_link`, `l9_rounds_nonempty`,
`l9_rounds_final_dirs`), the 354 cases from leg L6 (`R9F_CoverL9`: `l6_cases_ok`, `l6_cover_l9`), the eight
progression tests from leg L10 (`R9D3Progs`: `P62.progs_ok`, `P62.progs_all`). Every field is a compiled theorem.
-/

namespace F12S.R9

/-- the ledger of round 9 -/
theorem ledger62 : Ledger62 l9_rounds l6_cases P62.progs62 :=
  ⟨l9_rounds_ok, l9_rounds_first, l9_rounds_link, l9_rounds_nonempty, l6_cases_ok, l6_cover_l9,
    l9_rounds_final_dirs, P62.progs_ok, P62.progs_all⟩

end F12S.R9
