import R14R3Two

/-!
# Round 14, leg N2 (`R14N2Nec`): TD §4.2, assembled

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- N2 `nec_even14` (TD §4.2, assembled): the even alternative is impossible for `d = 1, 8` (R2), and for
`d = 3` it gives TD (6), which is impossible for `i ≥ 25` (R1 with `q = 2`, `D = 2`). The scalar conditions of R1,
R2, R3 at `m ≥ 3·2^23` are in `chain14.py` (F); the body is in `R14Skel.lean` with them open -/
theorem nec_even14 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst14 i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev14 d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven14 d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 3 ∧ i ≤ 24 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 444000 ∧ (m : ℤ) ∣ 2 * Z - t' := by
  sorry

end F12S.R14
