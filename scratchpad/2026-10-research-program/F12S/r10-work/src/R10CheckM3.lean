import F12S.Remaining11
import R10F3Final

/-! Milestone M3 check (leg L15, final step): `c12_32_R10 : Field32` with no hypothesis, its axioms, and the
comparison of `Field32` with the package field `c12_32` of `Remaining11` (definitional, as in `R10Probe`, and
Expr equality of the field's type with the unfolded `Field32`). -/

#check @F12S.R10.c12_32_R10
#print axioms F12S.R10.c12_32_R10
#print axioms F12S.R10.even_ends
#print axioms F12S.R10.odd_ends
#print axioms F12S.R10.field32_of_ends

/-- `Field32` is definitionally the field `c12_32` (as `R10Probe`) -/
example (R : F12S.Remaining11) : F12S.R10.Field32 := R.c12_32
/-- the package field's type is `Field32` itself -/
example : (∀ P, P.Prime → 4000000 ≤ P → F12S.NoTwoRun (4 * P + 1)) = F12S.R10.Field32 := rfl
/-- the theorem plugs into the field -/
example : ∀ P, P.Prime → 4000000 ≤ P → F12S.NoTwoRun (4 * P + 1) := F12S.R10.c12_32_R10

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_32).get!.type
  let d := (env.find? ``F12S.R10.Field32).get!.value!
  match f with
  | .forallE _ _ body _ =>
    if body.hasLooseBVars then throwError "field type depends on the structure"
    else if body == d then logInfo "Field32: body is Expr-equal to the type of the field Remaining11.c12_32"
    else throwError "Field32 differs from the field Remaining11.c12_32"
  | _ => throwError "unexpected field type"
