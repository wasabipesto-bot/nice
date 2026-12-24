import F12S.Remaining11
import R15F9Field

/-!
# Rounds 14 and 15 design sketch: probes (`R14Probe`), no `sorry` of its own

SKETCH FILE (`F12S/DESIGN-ROUND14.md` Part 2), not a leg and not part of the round.

1. `Field41` is the type of the field `c12_41` (definitional, and Expr equality as in rounds 10 to 13; the field
   has the same text in `Remaining11`, which is compiled in the shared build folder, and in `Remaining18`, the
   INT12 tree); the top theorem `c12_41_R15` plugs into the field; the two halves have the intended types.
2. Tests of the computable definitions against the designer's scripts (`F12S/design14-work/gen14.py`,
   `chain14.py`): the checker's `E`, `E'` are `E41`, `E41'`; the table `ukq14`; the checker on single digits.

Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

/-- `Field41` is definitionally the field `c12_41` -/
example (R : F12S.Remaining11) : F12S.R14.Field41 := R.c12_41
/-- the package field's type is `Field41` itself -/
example : (∀ i, 23 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1)) = F12S.R14.Field41 := rfl
/-- the top theorem plugs into the field -/
example : ∀ i, 23 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1) := F12S.R14.c12_41_R15
/-- the two halves, as the order states them -/
example : (∀ i, 23 ≤ i → i ≤ 57 → F12S.NoTwoRun (3 * 2 ^ i + 1)) = F12S.R14.Half41a := rfl
example : (∀ i, 58 ≤ i → F12S.NoTwoRun (3 * 2 ^ i + 1)) = F12S.R14.Half41b := rfl
example : F12S.R14.Half41a := F12S.R14.c12_41a_R14
example : F12S.R14.Half41b := F12S.R14.c12_41b_R15

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_41).get!.type
  let d := (env.find? ``F12S.R14.Field41).get!.value!
  match f with
  | .forallE _ _ body _ =>
    if body.hasLooseBVars then throwError "field type depends on the structure"
    else if body == d then logInfo "Field41: body is Expr-equal to the type of the field Remaining11.c12_41"
    else throwError "Field41 differs from the field Remaining11.c12_41"
  | _ => throwError "unexpected field type"
  let t := (env.find? ``F12S.R14.c12_41_R15).get!.type
  if t == Lean.mkConst ``F12S.R14.Field41 then logInfo "c12_41_R15 : Field41 (the type is the constant Field41)"
  else throwError "c12_41_R15 has another type"

#print axioms F12S.R14.c12_41_R15
#print axioms F12S.R14.c12_41_of_halves
#print axioms F12S.R14.c12_41a_R14
#print axioms F12S.R14.ends41
#print axioms F12S.R14.nec14

namespace F12S.R14.Probe

open F12S F12S.R12 F12S.R13 F12S.R14

/-- the checker's `E` is `E41` -/
example (m : ℕ) : R14K.E m = E41 m := by
  show (84 * m + 999) / 1000 = (84 * m + 1000 - 1) / 1000
  rfl
/-- the checker's `E'` is `E41'` -/
example (m : ℕ) : R14K.E' m = E41' m := by
  show (116 * m + 999) / 1000 = (116 * m + 1000 - 1) / 1000
  rfl

-- chain14.py, C: E 2113930, E' 2919236, L 5033165 at m0; T41
#eval (R14K.E (3 * 2 ^ 23), E41 (3 * 2 ^ 23), R14K.E' (3 * 2 ^ 23), E41' (3 * 2 ^ 23), Lw (3 * 2 ^ 23 + 1),
       T41 (3 * 2 ^ 23))
#eval (List.range 12).map (fun k => ukq14 (k + 7))
#eval (kfst14 1, klst14 1, kfst14 8, klst14 8, kfst14 3, klst14 3, gd14 1, gd14 8, gd14 3,
       cg (gd14 1), cg (gd14 8), cg (gd14 3), Kg14 1, Kg14 8, Kg14 3, Dint14 1, Dint14 8, Dint14 3)
#eval (R14K.exc 23, R14K.exs.length, R14K.ret.length)
-- the smallest digit of the list at i = 23 in the row x = y: 1 (N·1 = 1 ≤ 83): both ends have a witness
#eval R14K.endsOK 23 (3 * 2 ^ 23) 1
-- the digit m − 2 at i = 23: the search finds nothing, the table `exc` has both ends
#eval (R13K.excOK (3 * 2 ^ 23) (3 * 2 ^ 23 - 2) (R14K.E (3 * 2 ^ 23)) 1 (R14K.exc 23),
       R13K.excOK (3 * 2 ^ 23) (3 * 2 ^ 23 - 2) (R14K.E (3 * 2 ^ 23)) 0 (R14K.exc 23),
       R14K.endsOK 23 (3 * 2 ^ 23) (3 * 2 ^ 23 - 2))
-- a retained digit (i = 25, x = 42020583, both ends): no witness in the window E, one in the window E'
#eval (R14K.sqOK 25 (3 * 2 ^ 25) 42020583 (R14K.E (3 * 2 ^ 25)) 1 R14K.ret,
       R14K.sqOK 25 (3 * 2 ^ 25) 42020583 (R14K.E' (3 * 2 ^ 25)) 1 R14K.ret,
       R14K.sqOK 25 (3 * 2 ^ 25) 42020583 (R14K.E' (3 * 2 ^ 25)) 0 R14K.ret,
       R14K.endsOK 25 (3 * 2 ^ 25) 42020583)
-- an entry of `exs` (i = 38, high)
#eval (R14K.sqOK 38 (3 * 2 ^ 38) 811488849639 (R14K.E (3 * 2 ^ 38)) 1 R14K.exs,
       R14K.endsOK 38 (3 * 2 ^ 38) 811488849639)
-- the loops: one grid index of each row and two values of u, small fuel
#eval (R14K.chkJ 27 3 1 1, R14K.chkJ 27 1 1 1, R14K.chkJ 23 2 1 1, R14K.chkU 23 2 37000)
-- a digit that is in no list and has no witness need not pass: the checker is not vacuous
#eval (R14K.endsOK 23 (3 * 2 ^ 23) 0, R14K.endsOK 23 (3 * 2 ^ 23) (3 * 2 ^ 22))

end F12S.R14.Probe
