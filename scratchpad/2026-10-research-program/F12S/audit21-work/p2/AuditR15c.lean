import F12S.Remaining18
import F12S.Remaining11

/-! Audit 21, round 15 phase 2: the field `c12_41` of `Remaining18` (integrated tree) against `Remaining11` and
against the frozen text of `Field41` (`R14Defs.lean`). A Lean check of the assembly from hypotheses, not a Lean
proof of conjecture 12. -/

namespace F12S.AudR15

open Real Finset F12S

/-- the frozen text of `F12S.R14.Field41` (`R14Defs.lean`), restated -/
def Field41t : Prop := ∀ i, 23 ≤ i → NoTwoRun (3 * 2 ^ i + 1)

open Lean Elab Command Meta in
run_cmd liftTermElabM do
  let env ← getEnv
  let f18 := (env.find? `F12S.Remaining18.c12_41).get!.type
  let f11 := (env.find? `F12S.Remaining11.c12_41).get!.type
  let d := (env.find? `F12S.AudR15.Field41t).get!.value!
  match f18, f11 with
  | .forallE _ _ b18 _, .forallE _ _ b11 _ =>
    logInfo m!"R18 closed {!b18.hasLooseBVars}; R18 vs R11 alpha {b18 == b11} strict {b18.equal b11}; R18 vs Field41 text alpha {b18 == d} strict {b18.equal d}"
  | _, _ => logInfo m!"unexpected"

example (R : F12S.Remaining18) : Field41t := R.c12_41

end F12S.AudR15
