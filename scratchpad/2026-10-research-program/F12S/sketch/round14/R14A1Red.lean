import R14Defs

/-!
# Round 14, leg A1c (`R14A1Red`): TD §4.1: the subgroups

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A1c `sub_r14` (TD §4.1, "the frequencies with 2-part of `r` at most `2^k` are precisely the multiples of
`m/(K·2^k)`", the half that is used): outside the subgroup the denominator is at least `2^(k+1)` -/
theorem sub_r14 {i m d : ℕ} {Z : ℤ} (hi23 : 23 ≤ i) (hm : m = 3 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 3)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 16)
    (hout : ¬ (m / (Kg14 d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r := by
  sorry

end F12S.R14
