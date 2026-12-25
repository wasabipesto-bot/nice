import R12V1Shape
import R15Defs

/-!
# Round 15, leg V1 (`R15V1Shape`): TD §7.1, first paragraph: the shapes

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12V1Shape` (`v1_mod2`, `v1_mod3`, `v1_core`; here `α = h|e|/q`, no factor three, 16 shapes).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- V1 `cube_shape41` (TD §7.1, first paragraph): `|t| = q` in a row prime to three gives `x = αm + e`,
`α = h|e|/q`, in one of the 16 shapes. Round 12's `cube_shape` without the factor three -/
theorem cube_shape41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i)
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab41 d) :
    ∃ (h : ℕ) (e : ℤ), Shape41 q h e ∧
      (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((3 * 2 ^ i : ℕ) : ℤ) + (q : ℤ) * e := by
  sorry

end F12S.R15
