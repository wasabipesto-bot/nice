import R12V1Shape
import R15Defs

/-!
# Round 15, leg W0 (`R15W0Digits`): TD §7.2: the digits of the rational cube in the third row

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. NEW (no model module; `R12V1Shape`'s `v1_mod2` is the cube-root step modulo a power of two):
`9y³ = mH ± 9` gives `2^i | y³ ∓ 1`, so `y ≡ ±1 (mod 2^i)` and `y ∈ {1, 2^i − 1}`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- W0 `cube3_digits41` (TD §7.2, first sentences): in the third row the relation with `q = 1`, `|t| = 9`
leaves the digits `3` and `m − 3`. NEW in round 15 -/
theorem cube3_digits41 {i x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 3 x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i) (hrel : (q : ℤ) * Zrow41 3 y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hq : q = 1)
    (ht : t.natAbs = 9) :
    x = 3 ∨ x = 3 * 2 ^ i - 3 := by
  sorry

end F12S.R15
