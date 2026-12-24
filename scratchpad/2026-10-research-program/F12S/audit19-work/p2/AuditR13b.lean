import F12S.Remaining18

/-! Audit 19, round 13 phase 2: the field `c12_40` of `Remaining18` (integrated tree) against `Remaining11` and
against the frozen text of `Field40`. A Lean check of the assembly from hypotheses, not a Lean proof of
conjecture 12. -/

namespace F12S.AudR13

open Real Finset F12S

/-- the frozen text of `F12S.R13.Field40` (`R13Defs.lean` l. 28), restated -/
def Field40t : Prop := ∀ i, 21 ≤ i → i ≤ 57 → NoTwoRun (9 * 2 ^ i + 1)

open Lean Elab Command Meta in
run_cmd liftTermElabM do
  let env ← getEnv
  let f18 := (env.find? `F12S.Remaining18.c12_40).get!.type
  let f11 := (env.find? `F12S.Remaining11.c12_40).get!.type
  let d := (env.find? `F12S.AudR13.Field40t).get!.value!
  match f18, f11 with
  | .forallE _ _ b18 _, .forallE _ _ b11 _ =>
    logInfo m!"R18 closed {!b18.hasLooseBVars}; R18 vs R11 alpha {b18 == b11} strict {b18.equal b11}; R18 vs Field40 text alpha {b18 == d} strict {b18.equal d}"
  | _, _ => logInfo m!"unexpected"

example (R : F12S.Remaining18) : Field40t := R.c12_40

end F12S.AudR13
