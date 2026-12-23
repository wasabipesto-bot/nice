import R9E1Ledger
import R9M3H2
import R9C6Phase -- C6 `phase_main` (leg L11): PLACEHOLDER module name; replace by the final module named in `NOTES-L.md`

/-!
# Round 9, M3 closed (`R9M3`, builder B): `c12_62_M3 : Field62` with no hypothesis

WAITS FOR: `build/R9E1Ledger.olean` (after `R9F_CasesOK`, leg L6) and C6's final module (leg L11; its name is not
yet in `NOTES-L.md`: the import line above is the ONE placeholder). Everything else is compiled: D3 `two_shift`
(`R9D3Shift`), B4 `short_line` (`R9B4Line`), L9's `l9_rounds`, `l9_rounds_ok`, `l9_rounds_first`,
`l9_rounds_link`, `l9_rounds_nonempty`, `l9_rounds_final_dirs` (`R9F_RoundLedger`), D4 `small4_not_long`
(`R9M3H2`). The one extra fact `l6_cover` needs (last caps ≤ `l6_capT`) is `l12_caps`, by `decide +kernel`.
Until then `R9M3H2.c12_62_M3_of_C6` (compiled) is the form against C6 and the case fields.
-/

namespace F12S.R9

theorem l12_caps : ∀ rd ∈ l9_rounds.getLast?, ∀ e ∈ rd.dirs, e.cap ≤ l6_capT e.L e.N := by decide +kernel

/-- E1 `c12_62_of_ledger` (frozen type of `R9Final`) -/
theorem c12_62_of_ledger {rounds : List Round62} {cases : List (ℕ × ℕ × ℕ × ℕ)} {progs : List Prog62}
    (hL : Ledger62 rounds cases progs) : Field62 :=
  l12_c12_62_of_ledger (@fun progs hok hall => @two_shift progs hok hall)
    (@fun rounds hok hne hf hl => @short_line rounds hok hne hf hl)
    (@fun m x hm hx1 hxm hco hL hS => @phase_main m x hm hx1 hxm hco hL hS) hL

/-- the field `c12_62` of `Remaining11`, closed -/
theorem c12_62_M3 : Field62 :=
  c12_62_of_ledger (l12_ledger_of l9_rounds_ok l9_rounds_first l9_rounds_link l9_rounds_nonempty l12_caps
    l9_rounds_final_dirs)

end F12S.R9
