import R14Defs

/-!
# Round 14, leg A0 (`R14A0T`): TD §3: `T ≥ .04199m`

FROZEN STUB (`F12S/DESIGN-ROUND14.md` Part 3). The import lines above are the import list of the leg: the
builder keeps them (he may add an import and says so in his notes; he never removes one) and replaces
each `sorry` by the proof without touching the statement. Written proof:
`contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written proof from
named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R14

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13

/-- A0 `t41_ge` (TD §4.1, "using T ≥ .04199m"): `T = ⌊(E − 5)/2⌋ ≥ .042m − 3`. The hypothesis is sharp up to
rounding: the statement fails at `m = 299619` (`chain14.py`, B) -/
theorem t41_ge {m : ℕ} (hm : 300000 ≤ m) : (4199 / 100000 : ℝ) * (m : ℝ) ≤ (T41 m : ℝ) := by
  have hE : E41 m = (84 * m + 1000 - 1) / 1000 := rfl
  have hT : T41 m = (E41 m - 5) / 2 := rfl
  have h : 4199 * m ≤ 100000 * T41 m := by omega
  have h' : (4199 : ℝ) * (m : ℝ) ≤ 100000 * (T41 m : ℝ) := by exact_mod_cast h
  linarith

end F12S.R14
