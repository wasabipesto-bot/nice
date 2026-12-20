import F12S.Next.C0
import F12S.Next.Fields

/-! Axioms of the C0 discharge, and the type check against the field `In59.c12_0`. -/

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Next.In59.c12_0).get!.type
  let t := (env.find? ``F12S.Next.c12_0_holds).get!.type
  match f with
  | .forallE _ _ body _ =>
    if body.hasLooseBVars then throwError "field type depends on the structure"
    else if body == t then logInfo "c12_0_holds: type is Expr-equal to the field In59.c12_0"
    else throwError "c12_0_holds: type differs from the field In59.c12_0"
  | _ => throwError "unexpected field type"

/-- the discharge plugs into the field -/
example (I : F12S.Next.In59) : type_of% I.c12_0 := F12S.Next.c12_0_holds

#print axioms F12S.Next.c12_0_holds
