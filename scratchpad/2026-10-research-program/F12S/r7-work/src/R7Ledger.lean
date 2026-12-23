import R7Cover
import R7Final

/-!
# Round 7, leg 9 skeleton: `Ledger63'` from its pieces (`R7Ledger`)

The ledger is stated on the ENCODED rows: round 6's rows `rs` (builder D's `List C69.Row69`, with its prime-power
list `pp`) and round 7's rows `rs9` (builder F's rows at `10⁹`, with `pp9`), decoded by `C69.decode` as in
`R7Cover`. The pieces that exist are used here (`L4.lines69_ok`, `C9.lines9_ok`, `LC9.cover63_of_survData`); the
pieces that do not exist yet are explicit hypotheses, each named for the builder whose theorem discharges it
(`NOTES-E.md`, "FOR THE ASSEMBLY"). When the last kernel run is in, `ledger63_holds` is these `exact`s.
-/

namespace F12S.R7

open F12S F12S.R6

/-- the decoded ledger lists -/
def rowsOf (pp : List (ℕ × ℕ × ℕ)) (rs : List C69.Row69) : List (Row × List (ℕ × ℤ)) :=
  rs.map (fun r => (C69.decode pp r, r.surv))

/-- leg 9: `Ledger63'` from the pieces still to be delivered -/
theorem ledger63_of_parts (pp pp9 : List (ℕ × ℕ × ℕ)) (rs rs9 : List C69.Row69)
    -- round 6 (builder D, leg 12 rows + `R6Check69Sound*`): the 199 rows pass `Row.OK`
    (hrows_ok : ∀ e ∈ rowsOf pp rs, e.1.OK e.2)
    -- round 6 (the `Complete` check on the same rows)
    (hcomplete : Complete (rowsOf pp rs))
    -- round 6 (builder B's one line once D's rows exist): the survivor table of the rows
    (hrs : rs.map LC.survData = LC.survData69)
    -- round 7 (builder F, legs 4 and 7): the five rows at `10⁹` pass `Row.OKM M9`
    (hrows9_ok : ∀ e ∈ rowsOf pp9 rs9, Row.OKM M9 e.1 e.2)
    -- round 7 (builder F, leg 7): the residual quadruples have rows at `10⁹`
    (hresid9 : Resid9 (rowsOf pp9 rs9))
    -- round 7 (`decide +kernel` on builder F's rows, `R7Cover` checker)
    (h9 : LC9.cover63B LC.lines69E C9.lines9E (rs9.map LC.survData) = true) :
    Ledger63' (rowsOf pp rs) L4.lines69 (rowsOf pp9 rs9) C9.lines9 where
  rows_ok := hrows_ok
  complete := hcomplete
  lines_ok := L4.lines69_ok
  rows9_ok := hrows9_ok
  resid9 := hresid9
  lines9_ok := C9.lines9_ok
  cover := LC9.cover63_of_survData pp pp9 rs rs9 hrs h9

/-- M2 on the concrete lists: `c12_63i` from `c12_67`, `c12_68` and the pieces of `ledger63_of_parts` -/
theorem c12_63i_of_parts (pp pp9 : List (ℕ × ℕ × ℕ)) (rs rs9 : List C69.Row69)
    (h67 : Field67) (h68 : Field68)
    (hrows_ok : ∀ e ∈ rowsOf pp rs, e.1.OK e.2) (hcomplete : Complete (rowsOf pp rs))
    (hrs : rs.map LC.survData = LC.survData69)
    (hrows9_ok : ∀ e ∈ rowsOf pp9 rs9, Row.OKM M9 e.1 e.2) (hresid9 : Resid9 (rowsOf pp9 rs9))
    (h9 : LC9.cover63B LC.lines69E C9.lines9E (rs9.map LC.survData) = true) : Field63 :=
  c12_63i_of_ledger' h67 h68 (ledger63_of_parts pp pp9 rs rs9 hrows_ok hcomplete hrs hrows9_ok hresid9 h9)

end F12S.R7
