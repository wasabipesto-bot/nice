import R12N1aCore
import R12N1aSin
import R15Defs

/-!
# Round 15, leg N1a (`R15N1aW`): the numeric interface of TD (7)

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model modules: `R12N1aCore`, `R12N1aSin`, `R12N1aTabA` (47 entries instead of 143; the arguments `j/24`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- N1a `w24_le` (the numeric interface of (7)): the table bounds `min(1, 2f(j/24) + 2/m₁)`, `m₁ = 3·2^58`.
Round 12's `w72_le` for the table `w24` -/
theorem w24_le {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 47) :
    min 1 (2 * Fmin ((j : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 j : ℚ) : ℝ) := by
  sorry

end F12S.R15
