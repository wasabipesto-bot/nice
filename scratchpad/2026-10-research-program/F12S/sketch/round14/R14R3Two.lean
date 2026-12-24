import R14R2Three
import R13R3Two

/-!
# Round 14, leg R3 (`R14R3Two`): TD §4.2: two centres, TD (6)

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- R3 `two_centres14` (TD §4.2, "At d = 3", TD (6)): two centres `z`, `z + P` (`P = m/24`) with their pairs
at `±2q` (`D = 2`); without a collision `2Z = mH′ + t′`, `H′` odd, `t′ ≡ 2 (mod 4)`,
`|t′| < 16mε = 192·b·|t|/m`. `hroom` is `2P + 2qD ≤ E − 6` -/
theorem two_centres14 {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i)
    (hX : X = 3 * Z) (hZ : Odd Z)
    (hlen : lo + (E41 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hroom : 2 * (m / 24) + 4 * q + 6 ≤ E41 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' % 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 192 * ((m : ℤ) + 1) * |t| := by
  sorry

end F12S.R14
