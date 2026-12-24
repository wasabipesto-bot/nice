import R9E1Ledger
import R9M3H2
import R9C6Phase -- C6 `phase_main` (leg L11): module `R9C6Phase` exists (it holds `phase_main_H` now); confirm the final module and theorem name in `NOTES-L.md`

/-!
# Round 9, M3 closed (`R9M3`, builder B): `c12_62_M3 : Field62` with no hypothesis

WAITS ONLY FOR C6 `phase_main` (leg L11, builder L): the import line above is the one place to adjust if the
final module is named differently. Everything else is compiled: the ledger `ledger62` (`R9E1Ledger`: L9 rounds,
L6 cases, L10 progressions), D3 `two_shift` (`R9D3Shift`), B4 `short_line` (`R9B4Line`), D4 `small4_not_long`
(`R9M3H2`). Until then `R9M3H3.c12_62_M3_of_C6'` (compiled) is the form with C6 as its only hypothesis.
-/

namespace F12S.R9

/-- E1 `c12_62_of_ledger` (frozen type of `R9Final`) -/
theorem c12_62_of_ledger {rounds : List Round62} {cases : List (ℕ × ℕ × ℕ × ℕ)} {progs : List Prog62}
    (hL : Ledger62 rounds cases progs) : Field62 :=
  l12_c12_62_of_ledger (@fun progs hok hall => @two_shift progs hok hall)
    (@fun rounds hok hne hf hl => @short_line rounds hok hne hf hl)
    (@fun m x hm hx1 hxm hco hL hS => @phase_main m x hm hx1 hxm hco hL hS) hL

/-- the field `c12_62` of `Remaining11`, closed -/
theorem c12_62_M3 : Field62 := c12_62_of_ledger ledger62

end F12S.R9
