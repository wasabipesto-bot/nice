import R12V2Per
import R15V2T58
import R15Defs

/-!
# Round 15, leg V2 (`R15V2Arc`): TD §7.1, "Table": the 32 certificates and their period one

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model modules: `R12V2Per` (`v2_period`, `v2_step`, `v2_shape_mem`, `v2_pick`) and `R12V2Arc`; the 32 cases at
`i = 58` are the theorems `v2_T58p`, `v2_T58n` of the generated module `R15V2T58` (with `v2_P58p`, `v2_P58n`,
`v2_shape_dec41`); the period is ONE (`ArcOK41` at `3·2^(i+1)` equals `ArcOK41` at `3·2^i`: `g·l⁴ | m`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- V2 `arc_all41` (TD §7.1, "Table"): every shape has a certificate on both sides, for every `i ≥ 58` (the
32 cases at `i = 58` by evaluation, and the period one of `ArcOK41` in `i`). Round 12's `arc_all` -/
theorem arc_all41 {i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape41 q h e) (hside : side = 1 ∨ side = -1) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  sorry

end F12S.R15
