import R7Field69big
import R7LineM
import R7Assembly

/-!
# Round 7, milestone M2: D1 and D2 for the guarded ledger `Ledger63'` (`R7Final`)

D1 `field69big_of_ledger'` = builder F's `field69big_of_ledger'_B4` (`R7Field69big`) with its explicit hypothesis
discharged by B4 `line_excludesM` (`R7LineM`, the sketch's type verbatim). D2 `c12_63i_of_ledger'` = C
`c12_63i_of` (`R7Assembly`) ∘ D1. Primed names: the ledger is `Ledger63'` (rule-5 change, `NOTES-E.md`).
`c12_63i_of_ledger'` assumes the two fields `c12_67`, `c12_68` and the numeric ledger `Ledger63'`, nothing else.
-/

namespace F12S.R7

open F12S F12S.R6

/-- D1 (primed ledger): PG above `10⁹` from the ledger of round 7 -/
theorem field69big_of_ledger' {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4}
    {rows9 : List (Row × List (ℕ × ℤ))} {lines9 : List Line4}
    (h : Ledger63' rows lines rows9 lines9) : Field69big :=
  field69big_of_ledger'_B4 h line_excludesM

/-- D2 (primed ledger): the field `c12_63i` from `c12_67`, `c12_68` and the ledger of round 7 -/
theorem c12_63i_of_ledger' {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4}
    {rows9 : List (Row × List (ℕ × ℤ))} {lines9 : List Line4}
    (h67 : Field67) (h68 : Field68) (h : Ledger63' rows lines rows9 lines9) : Field63 :=
  c12_63i_of h67 h68 (field69big_of_ledger' h)

end F12S.R7
