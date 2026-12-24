import R12F1Rows
import R14Defs

/-!
# Round 14, leg N1 (`R14N1Rows`): TD §1: the rows for ends

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- N1 `end_rows41` (TD §1, the table of rows): an end of length `E` is a window, so `g·(E − 4) ≤ m`; since
`12·(E − 4) > m`, neither `16` nor `12` divides `g = gcd(m, x²)`, i.e. neither `4` nor `6` divides `x`. Stated
for every `i ≥ 23`: round 15 uses it too -/
theorem end_rows41 {i x : ℕ} (hi23 : 23 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ d y, Row41 d x y := by
  sorry

/-- N1b `end_tested14` (TD §1 for ends): an end of length `E` in the row `d` is a `Tst14` object with the end
phase (`X = x³ = d·Zrow41 d y`, constant `x³/m²`) and `gcd(m, x²) = g` -/
theorem end_tested14 {i d x y : ℕ} (hi23 : 23 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst14 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  sorry

end F12S.R14
