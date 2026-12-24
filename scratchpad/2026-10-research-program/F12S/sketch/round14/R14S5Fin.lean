import R14S3Chk
import R14S4Loops

/-!
# Round 14, leg S5 (`R14S5Fin`): TD §4.3: the cover

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- S5 `fin_of_runs14` (TD §4.3, the cover): the kernel runs of one exponent (TD (5) for every grid index of
the three rows, TD (6) for every `u` when `i ≤ 24`) decide every digit of the necessary list. The statement does
not depend on how the runs are cut into blocks -/
theorem fin_of_runs14 {i : ℕ} (hi23 : 23 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 1 (j / Nat.gcd j 3) 83 167 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 47 → R14K.chkT i 2 (j / Nat.gcd j 3) 83 167 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 5 → R14K.chkT i 3 (9 * j) 31 63 0 = true)
    (h6 : i ≤ 24 → ∀ u, u < 74000 →
      R14K.chkCT i 3 18 ((3 * 2 ^ i + 12 * u - 443994) % (3 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row41 d x y) (hxm : x < 3 * 2 ^ i) (hn : Nec14 i d (Zrow41 d y)) :
    R14K.endsOK i (3 * 2 ^ i) x = true := by
  sorry

end F12S.R14
