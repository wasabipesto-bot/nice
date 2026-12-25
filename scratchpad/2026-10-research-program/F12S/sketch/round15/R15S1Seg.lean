import R12S1Seg
import R15Defs

/-!
# Round 15, leg S1 (`R15S1Seg`): TD §1: the interior segment of `X₁`

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model module: `R12S1Seg` (its `s1_form` is stated for every `m`; adapt `seg_x1` with `m = 3·2^i`, `E41`).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- S1 `seg_x1_41` (TD §1 with XII8 §0 and Lemma 3: the segment of `X₁ = 3ac² − 2c³ = 27C²(3A − 2C)` at the
positions `v + 4 … v + min(u, v) − 1`, `η = −1`, linear coefficient divisible by 27). Round 12's `seg_x1` with
`m = 3·2^i` and `E41` -/
theorem seg_x1_41 {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 3 * 2 ^ i) (hCm : 3 * C < 3 * 2 ^ i)
    (hd : Nat.digits (3 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (3 * 2 ^ i + 1) n)
    (hEu : E41 (3 * 2 ^ i) ≤ u) (hEv : E41 (3 * 2 ^ i) ≤ v) :
    ∃ (c₁ : ℤ) (c₀ : ℝ), (27 : ℤ) ∣ c₁ ∧
      Seg (3 * 2 ^ i) (3 * A) (E41 (3 * 2 ^ i)) 1 1
        (Fq (3 * 2 ^ i) (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) c₁ (-1) c₀)
        ((v : ℤ) + 4) ((v : ℤ) + ((min u v : ℕ) : ℤ) - 1) := by
  sorry

end F12S.R15
