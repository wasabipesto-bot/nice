import R14R1Int
import R13R2Three

/-!
# Round 14, leg R2 (`R14R2Three`): TD §4.2: three centres

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- R2 `three_centres14` (TD §4.2, "At d = 1, 8"): three centres `z`, `z + P`, `z + 2P` (`P = m/(4dD)`) with
their pairs at `±qD`; without a collision the second difference of the three left phases is within `2ε` of an
integer, `ε = 2·b·d·D·|t|/m²`, while `X·P²/m = Z·m/(16dD²)` has exact denominator three. `hsize` is `2ε < 1/3`;
`hroom` is `3P + 2qD ≤ E − 6` -/
theorem three_centres14 {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i)
    (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 12 * ((m : ℤ) + 1) * d * Dint14 d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (4 * d * Dint14 d)) + 2 * q * Dint14 d + 6 ≤ E41 m) : False := by
  sorry

end F12S.R14
