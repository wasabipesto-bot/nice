import R12F1Rows
import R12G1Seg
import R14N1Rows
import R15Defs

/-!
# Round 15, leg F1b (`R15F1Tested`): TD §1 for ends: an end is a tested phase

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12F1Rows` (`end_tested`; round 12's `phase_Fq`, `seg_high`, `seg_low` are stated for every `m`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- F1b `end_tested41` (TD §1 for ends): an end of length `E` in the row `d` is a `Tested41` object with the
end phase (`X = x³ = d·Zrow41 d y`, `c₁ = 0`, `η = 1`, constant `x³/m²`). Round 12's `end_tested` -/
theorem end_tested41 {i d x y : ℕ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tested41 i (3 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow41 d y) x ε A 0 1
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((3 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by
  sorry

end F12S.R15
