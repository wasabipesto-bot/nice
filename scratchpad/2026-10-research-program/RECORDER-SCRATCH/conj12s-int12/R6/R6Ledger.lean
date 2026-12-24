import R6Final
import R6LinesCover
import R6Leaves69

/-!
# Round 6: `Ledger69'` from its pieces (`R6Ledger`, the assembly skeleton for M3)

Stated on the ENCODED rows `rs` (builder D's `List C69.Row69`, with its prime-power list `pp`), decoded by
`C69.decode`, as builder E's `R7Ledger` does. The pieces that exist are used (`L4.lines69_ok`,
`LC.lines_cover_of_survData`, `cover69`); the pieces that do not exist yet are explicit hypotheses, each named
for the builder whose theorem discharges it (`NOTES-A.md`, "FOR THE ASSEMBLY").
-/

namespace F12S.R6

open F12S

/-- the decoded ledger rows -/
def rowsOf69 (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69) : List (Row × List (ℕ × ℤ)) :=
  rs.map (fun r => (C69.decode pp r, r.surv))

/-- `Ledger69'` from the pieces still to be delivered -/
theorem ledger69_of_parts (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69)
    -- builder D (leg 12 rows + `row_ok_of_check` from `R6Check69Sound*`): the 199 rows pass `Row.OK`
    (hrows_ok : ∀ e ∈ rowsOf69 pp rs, e.1.OK e.2)
    -- the `Complete` check on the same rows (`decide +kernel` over the generated list)
    (hcomplete : Complete (rowsOf69 pp rs))
    -- builder B (one line once D's rows exist): the survivor table of the rows
    (hrs : rs.map LC.survData = LC.survData69) :
    Ledger69' (rowsOf69 pp rs) L4.lines69 leaves69 where
  rows_ok := hrows_ok
  complete := hcomplete
  lines_ok := L4.lines69_ok
  cover := cover69
  lines_cover := LC.lines_cover_of_survData pp rs hrs

/-- M2 on the concrete lists: the field `c12_69` from the three pieces of `ledger69_of_parts` -/
theorem c12_69_of_parts (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69)
    (hrows_ok : ∀ e ∈ rowsOf69 pp rs, e.1.OK e.2) (hcomplete : Complete (rowsOf69 pp rs))
    (hrs : rs.map LC.survData = LC.survData69) : Field69 :=
  c12_69_of_ledger' (ledger69_of_parts pp rs hrows_ok hcomplete hrs)

end F12S.R6
