import R7Rows9Ok
import R6Complete69

/-!
# Round 7, M3 with the round-6 facts as hypotheses (`R7M3H`, builder G)

`c12_63i_M3_of`: the field `c12_63i` (`Field63`) from `c12_67`, `c12_68` and the three round-6 facts that do not
exist yet (builder D's `R6M3`: `rows69_ok`, the completeness of the rows, `rows69_survData`), stated exactly with
the types `ledger63_of_parts` asks for, at builder D's prime-power list `C69.pp69`. The 199 encoded rows are a
variable `rs` (D's `C69.rows69` lives in `R6Rows69All`, not compiled yet). The round-7 facts are builder C's
`rows9_ok`, `resid9_rs9`, `h9_rs9` (`R7Rows9Ok`), at F's `pp9`, `rs9`.

`R7M3` (the closed form, compiled once `build/R6M3.olean` exists) is this theorem at `C69.rows69`.
-/

namespace F12S.R7

open F12S F12S.R6

/-- M3 of round 7, the round-6 facts still outstanding as hypotheses -/
theorem c12_63i_M3_of (rs : List C69.Row69)
    -- round 6 (builder D, `R6M3.rows69_ok`)
    (hrows_ok : ∀ e ∈ rowsOf C69.pp69 rs, e.1.OK e.2)
    -- round 6 (builder D, `C69.complete_of_ok … C69.completeOK_rows69`)
    (hcomplete : Complete (rowsOf C69.pp69 rs))
    -- round 6 (builder D, `R6Rows69All.rows69_survData`)
    (hrs : rs.map LC.survData = LC.survData69)
    (h67 : Field67) (h68 : Field68) : Field63 :=
  c12_63i_of_parts C69.pp69 C9.pp9 rs rs9 h67 h68 hrows_ok hcomplete hrs rows9_ok resid9_rs9 h9_rs9

/-- D's facts are stated with `rowsOf69` (`R6Ledger`); it is `rowsOf` by definition -/
theorem rowsOf_eq_rowsOf69 (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69) : rowsOf pp rs = R6.rowsOf69 pp rs := rfl

/-- the shape `R7M3` uses: D's statements (with `rowsOf69`, `complete_of_ok`) are accepted as they are -/
theorem c12_63i_M3_of69 (rs : List C69.Row69)
    (hrows_ok : ∀ e ∈ R6.rowsOf69 C69.pp69 rs, e.1.OK e.2)
    (hok : C69.completeOK rs = true)
    (hrs : rs.map LC.survData = LC.survData69) : Field67 → Field68 → Field63 :=
  c12_63i_M3_of rs hrows_ok (C69.complete_of_ok C69.pp69 rs hok) hrs

end F12S.R7
