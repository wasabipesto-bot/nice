import R13S2Ends
import R14S0Eq
import R14Defs

/-!
# Round 14, leg S2 (`R14S2Ends`): TD §4.3: the labels, the retained ends

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- S2 `ends_sound14` (TD §4.3, "Verifying the labels"): for a digit that passes `R14K.endsOK`, each end is
shorter than `E`, or it is retained and shorter than `E′`. From round 13's label statements and `s2_findHi`,
`s2_findLo`, `s2_excOK_hi`, `s2_excOK_lo` (all general in the window length) and round 12's `seg_high`,
`seg_low` at `E` and at `E′`. `8 ≤ E` is needed (the positions are `2 + · % (E − 6)`) -/
theorem ends_sound14 {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E41 m)
    (hEE : E41 m ≤ E41' m) (h : R14K.endsOK i m x = true) :
    (¬ KGe (m + 1) x (E41 m) ∨ (Ret14 i x 1 ∧ ¬ KGe (m + 1) x (E41' m))) ∧
      (¬ JGe (m + 1) x (E41 m) ∨ (Ret14 i x 0 ∧ ¬ JGe (m + 1) x (E41' m))) := by
  sorry

/-- S2b `ret_prod14` (TD §4.3, the Cartesian product): a retained high end and a retained low end of one
exponent belong to the same digit (the 18 entries of `R14K.ret`; both sides occur only at `i = 25, 31, 36`) -/
theorem ret_prod14 {i a c : ℕ} (ha : Ret14 i a 1) (hc : Ret14 i c 0) : a = c := by
  sorry

end F12S.R14
