import R15Defs

/-!
# Round 15, leg W1 (`R15W1Three`): TD §7.2: the digit 3

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. NEW (no model module): `Lumen.Address.high`/`low` give the window of the end; its field `disjoint` is
contradicted by the labels `27` (high: cube position `k = 2`, square address `3`) and `81` (low: `k = −2`, address `9`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- W1 `three_end41` (TD §7.2, "For x = 3 the low labels D(−2) = y₈ = 81 and high labels D(2) = y₄ = 27 give
collisions"): the digit `3` has no end of length `E ≥ 11`, for every `m ≥ 100`. NEW in round 15 -/
theorem three_end41 {m E : ℕ} (hm : 100 ≤ m) (hE : 11 ≤ E) :
    ¬ KGe (m + 1) 3 E ∧ ¬ JGe (m + 1) 3 E := by
  sorry

end F12S.R15
