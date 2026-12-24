import F12S.Remaining11
import R12F7Field

/-! Check file of leg L31 (`R12CheckM3`): the frozen type `Field39` closed by `c12_39_R12`; the three examples and
the Expr probe of `F12S/sketch/round12/R12Probe.lean` (lines 27 to 44); the axioms. -/

namespace F12S.R12

example : Field39 := c12_39_R12

end F12S.R12

/-- `Field39` is definitionally the field `c12_39` -/
example (R : F12S.Remaining11) : F12S.R12.Field39 := R.c12_39
/-- the package field's type is `Field39` itself -/
example : (∀ i, 58 ≤ i → F12S.NoTwoRun (9 * 2 ^ i + 1)) = F12S.R12.Field39 := rfl
/-- the sketch's theorem plugs into the field -/
example : ∀ i, 58 ≤ i → F12S.NoTwoRun (9 * 2 ^ i + 1) := F12S.R12.c12_39_R12

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_39).get!.type
  let d := (env.find? ``F12S.R12.Field39).get!.value!
  match f with
  | .forallE _ _ body _ =>
    if body.hasLooseBVars then throwError "field type depends on the structure"
    else if body == d then logInfo "Field39: body is Expr-equal to the type of the field Remaining11.c12_39"
    else throwError "Field39 differs from the field Remaining11.c12_39"
  | _ => throwError "unexpected field type"

#print axioms F12S.R12.c12_39_R12
