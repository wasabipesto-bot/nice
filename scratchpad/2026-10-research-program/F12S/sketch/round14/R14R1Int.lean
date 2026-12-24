import R12R1Int
import R14Defs

/-!
# Round 14, leg R1 (`R14R1Int`): TD §2: the integer reflection test

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- R1 `refl_int41` (TD §2, the integer test): round 12's `refl_int` for `m = 3·2^i` with `D = 12, 3, 2`
(`m = 4·d·D·2^k` with `k = i − 4, i − 5, i − 3`; its proof uses the exponent only through this and `m ≥ 10`).
Stated for every `i ≥ 5`, any linear coefficient `c₁` with `d | c₁` and `η = ±1`: round 15 uses it too.
`hsize` is `7.1·d·|t|·q·D² ≤ m`, `hroom` is `M/4 + 4qD ≤ E − 6` -/
theorem refl_int41 {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 3 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 3) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint14 d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint14 d) + 4 * q * Dint14 d + 6 ≤ E41 m) : False := by
  sorry

end F12S.R14
