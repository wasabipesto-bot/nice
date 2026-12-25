import R12S2Seg
import R15Defs

/-!
# Round 15, leg S2 (`R15S2Seg`): TD §1: the interior segment of `X₇`

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12S2Seg` (its `s2_form` is stated for every `m`; adapt `seg_x7` with `m = 3·2^i`, `E41`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- S2 `seg_x7_41` (the segment of `X₇ = 3a²c − 2a³ = 27A²(3C − 2A)` at the positions
`max(2L, L + 2v) + 4 … 2L + v − 1`, `L = u + v`). Round 12's `seg_x7` with `m = 3·2^i` and `E41` -/
theorem seg_x7_41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) c₁ (-1) c₀)
        (((u + v + v + max u v : ℕ) : ℤ) + 4) (((2 * (u + v) + v : ℕ) : ℤ) - 1) := by
  sorry

end F12S.R15
