import F12S.Remaining11
import R11Defs
import Lean

/-! Round 11 sketch, part 0 (no `sorry`): `Field34` is the type of the field `c12_34` (term and Expr check). -/

namespace F12S.R11

open F12S

example (R : Remaining11) : Field34 := R.c12_34

example : (∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)) = Field34 := rfl

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_34).get!.type
  let d := (env.find? ``F12S.R11.Field34).get!.value!
  match f with
  | .forallE _ _ body _ =>
    if body.hasLooseBVars then throwError "field type depends on the structure"
    else if body == d then logInfo "Field34: body is Expr-equal to the type of the field Remaining11.c12_34"
    else throwError "Field34 differs from the field Remaining11.c12_34"
  | _ => throwError "unexpected field type"

end F12S.R11
