import R12K5aSetup
import R15Defs

/-!
# Round 15, leg K5a (`R15K5aSetup`): TD §6.1: the common interval of square coordinates

FROZEN STUB (`F12S/DESIGN-ROUND15.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each placeholder by the proof without touching the statement. Model modules: `R12K5aLem`, `R12K5aScal`, `R12K5aSetup`. NOT a change of constants only: round 12's
`k5a_core` has `x² = g·y²` and the constants `.69`, `.0071`, `.29`, `.08` in its hypotheses; here the square step
is `w·y²` (`x² = g·w·y²`), the end has length `E₀`, and the constants are those of TD §6.1 per row
(`F12S/DESIGN-ROUND15.md` Part 5.3; `F12S/design15-work/chain15.py`, block E).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- K5a `count_setup41` (TD §6.1 with the parities of §6.2): for an end of length `E₀` of the row `d` and a
pair of `NonCube41 d` there are the window of that end, a cube position `k₀`, a square address `p₀`, a quadratic
`U·C(j,2) + V·j + c` (`U` odd, or `V` odd and the 2-part of `U` between `4` and `1024`) and `u₀`, `z₀` such that
every solution `(j, h)`, `|j| < H₀`, `|h − (S + 1)| < S`, of `U·C(j,2) + V·j + c ≡ u₀ + h·w·y² (mod P)` whose
coordinate `u₀ + h·w·y²` lies within `R` of `z₀` modulo `P` gives a cube label equal to a square label, both
inside the window (the rounding rule (8), the choice of `k₀` and `C`, the arc (9)). Round 12's `count_setup` with
the step `w·y²`, the length `E₀` and `R = ⌊.004P⌋` -/
theorem count_setup41 {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row41 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 3 * 2 ^ i)
    (hend : JGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)) ∨ KGe (3 * 2 ^ i + 1) x (E0c d (3 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow41 d y = ((3 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube41 d) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V c : ℤ),
      Window (3 * 2 ^ i) x (E0c d (3 * 2 ^ i)) ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) → |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2))) %
            ((2 ^ kcnt d i : ℕ) : ℤ) = 0 →
        0 < triP (2 ^ kcnt d i) (Rcn41 (2 ^ kcnt d i)) z₀ (u₀ + h * ((wrow d : ℤ) * (y : ℤ) ^ 2)) →
        lo ≤ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ∧ k₀ + (q : ℤ) * (lamc41 d : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (lstr41 d : ℤ) * h ∧ p₀ + (lstr41 d : ℤ) * h ≤ A + (E0c d (3 * 2 ^ i) : ℤ) - 5 ∧
        digit (3 * 2 ^ i) (phase (3 * 2 ^ i) x (k₀ + (q : ℤ) * (lamc41 d : ℤ) * j) / ((3 * 2 ^ i : ℕ) : ℝ)) =
          square (3 * 2 ^ i) x ε (p₀ + (lstr41 d : ℤ) * h) := by
  sorry

end F12S.R15
