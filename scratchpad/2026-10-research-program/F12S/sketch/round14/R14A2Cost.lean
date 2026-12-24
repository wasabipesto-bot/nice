import R14Defs

/-!
# Round 14, leg A2 (`R14A2Cost`): TD §4.1: the three costs

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A2 `cost14` (TD §4.1, "the three costs"; exact rationals in `F12S/design14-work/chain14.py`, A): without
the two terms `−1/2` of the text the costs are `.49716`, `.47438`, `.49243` (the text, with them: `.476`, `.453`,
`.462`). The margin of the row `d = 1` is `.0028`: no slack may be given away. Sign conditions:
`m ≥ 3·2^23 > 0`, `T ≥ .04199·m > 0` -/
theorem cost14 {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 3) {m T : ℝ} (hm : 3 * 2 ^ 23 ≤ m)
    (hT : 4199 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst14 d) (klst14 d),
        (uk14 k - uk14 (k + 1)) *
          (2 * (cg (gd14 d) : ℝ) * ((gd14 d : ℝ) + (Kg14 d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk14 (klst14 d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 := by
  sorry

end F12S.R14
