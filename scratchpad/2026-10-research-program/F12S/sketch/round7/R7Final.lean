import R7Layer

/-!
# Round 7 design sketch, part 3: the derivation of `c12_63i` (`R7Final`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND7.md` Part 2, groups C and D).

The target of round 7 is the field `c12_63i` (C12.63 (i), `contrib/lumen/spaced-lifts/`), DERIVED in Lean from the
fields `c12_67` and `c12_68` (which stay hypotheses: their recorded statements and proofs hold for every
`m ≥ 16·10⁶`, with no upper bound) and from the round-6 layer for C12.69 extended above `10⁹`:
* C `c12_63i_of`: `Field67 → Field68 → Field69big → Field63` (pure assembly, the argument of the contributed
  `Lumen.Dyadic.from_table` above `10⁹`; no numerics);
* D1 `field69big_of_ledger`: `Ledger63 … → Field69big` (round 6's J3 argument with PG §5 replaced, above `10⁹`, by
  retests at `10⁹`, and the three residual triples excluded by rows at `10⁹`);
* D2 `c12_63i_of_ledger`: the two together (proved here from C and D1; no `sorry` of its own).

Hypotheses and degenerate cases (round-6 lesson 1): `Field69big` carries `u ≠ 0` (as `Field69`); `InTable` gives
`1 ≤ Q` except in its `(6, 12)` clause, where `Q = 6`; `1 < gN m x` is a hypothesis of every field. `Ledger63` with
empty lists: `Resid9 []` is false (the residual quadruples (3,3,1,6), (4,4,1,6), (4,8,1,6), (9,9,4,3), (9,27,4,3) are
in `InTable`), so an empty ledger cannot be supplied; `Cover63` with a row whose survivor list is empty is
vacuous for that row, as intended (the row then certifies a contradiction by itself).
-/

namespace F12S.R7

open Real Finset F12S F12S.R6

/-- C `c12_63i_of`: the field `c12_63i` from `c12_67`, `c12_68` and PG above `10⁹`. Proof: for `m ≥ 10⁹` take
`(Q, A, τ)` from `c12_67`, write `τ = g·u` (`g ∣ τ`), get `InTable` from `c12_68` (`1 ≤ |u| ≤ 300`), then
`(g, Q, |u|) ∈ ElevenU` from `Field69big`, and `(g, Q, g·|u|) ∈ ElevenT` by `decide` (as `from_table`). -/
theorem c12_63i_of (h67 : Field67) (h68 : Field68) (h69 : Field69big) : Field63 := by
  sorry

/-- D1 `field69big_of_ledger`: PG above `10⁹` from the ledger. Proof: an input of `InTable` with `u ≠ 0` is in
`ElevenU`, or in `ResidU` (then a row of `rows9`, `row_soundM M9`), or fails the divisibility of A1 `step_dvd`
(impossible), or has a row of `rows` (`complete`; `row_sound'` holds for every `m ≥ 16·10⁶`). A row yields a
survivor `(1, −N)` with `r ≤ cap` (`row_sound'` / `row_soundM`); `cover` gives a retest of `lines` (round 6's
`fixed_line'` and the finite step of its leg 15), of `lines9` (B4 `line_excludesM M9`), or the parity case
(A8 `no_4_4_4_8`); each is a contradiction. -/
theorem field69big_of_ledger {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4}
    {rows9 : List (Row × List (ℕ × ℤ))} {lines9 : List Line4}
    (h : Ledger63 rows lines rows9 lines9) : Field69big := by
  sorry

/-- D2: the field `c12_63i` from `c12_67`, `c12_68` and the ledger of round 7 -/
theorem c12_63i_of_ledger {rows : List (Row × List (ℕ × ℤ))} {lines : List Line4}
    {rows9 : List (Row × List (ℕ × ℤ))} {lines9 : List Line4}
    (h67 : Field67) (h68 : Field68) (h : Ledger63 rows lines rows9 lines9) : Field63 :=
  c12_63i_of h67 h68 (field69big_of_ledger h)

end F12S.R7
