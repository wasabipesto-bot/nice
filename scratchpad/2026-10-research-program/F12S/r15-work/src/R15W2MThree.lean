import R15Defs

/-!
# Round 15, leg W2 (`R15W2MThree`): TD §7.2: the digit m − 3

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. NEW (no model module): the explicit labels of TD §7.2, second and third paragraphs
(`F12S/DESIGN-ROUND15.md` Part 5.2 gives the route in the package's addresses; `new15.py`, block W2).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- W2 `mthree_end41` (TD §7.2, "At x = m − 3 …"): the digit `m − 3` has no end of length `E`: for
`W = hm + P(±j)` with `m/4 ≤ W ≤ m/2` the cube label at `k = ±j` is `W`, and so is the square label at the
address `(W + 6)/9` (high) or `(W − 6)/9` (low). NEW in round 15 -/
theorem mthree_end41 {i : ℕ} (hi58 : 58 ≤ i) :
    ¬ KGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) ∧
      ¬ JGe (3 * 2 ^ i + 1) (3 * 2 ^ i - 3) (E41 (3 * 2 ^ i)) := by
  sorry

end F12S.R15
