import F12S.Remaining11
import R13Final
import R10X1Cert
import R11Y1Cert

/-!
# Round 13 design sketch, part 0: probes (`R13Probe`), no `sorry` of its own

1. `Field40` is the type of the field `c12_40` of `Remaining11` (definitional, and Expr equality as in rounds 10
   to 12); the sketch's final theorem plugs into the field.
2. `#check` of every existing declaration named in the step table of `F12S/DESIGN-ROUND13.md` Part 2.
3. Tests of the computable definitions against the designer's scripts: `R13K.E` is round 12's `E39`; the table
   `ukq`; the checker on single digits with the result of `F12S/design13-work/gen13.py` (a digit of the list that
   passes, the digit `m − 3` on which the search finds nothing, one entry of the exception table).

A Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.
-/

/-- `Field40` is definitionally the field `c12_40` -/
example (R : F12S.Remaining11) : F12S.R13.Field40 := R.c12_40
/-- the package field's type is `Field40` itself -/
example : (∀ i, 21 ≤ i → i ≤ 57 → F12S.NoTwoRun (9 * 2 ^ i + 1)) = F12S.R13.Field40 := rfl
/-- the sketch's theorem plugs into the field -/
example : ∀ i, 21 ≤ i → i ≤ 57 → F12S.NoTwoRun (9 * 2 ^ i + 1) := F12S.R13.c12_40_R13

open Lean Elab Command in
run_cmd liftTermElabM do
  let env ← getEnv
  let f := (env.find? ``F12S.Remaining11.c12_40).get!.type
  let d := (env.find? ``F12S.R13.Field40).get!.value!
  match f with
  | .forallE _ _ body _ =>
    if body.hasLooseBVars then throwError "field type depends on the structure"
    else if body == d then logInfo "Field40: body is Expr-equal to the type of the field Remaining11.c12_40"
    else throwError "Field40 differs from the field Remaining11.c12_40"
  | _ => throwError "unexpected field type"

#print axioms F12S.R13.c12_40_R13
#print axioms F12S.R13.ends40
#print axioms F12S.R13.nec13

#check @F12S.Next.c12_0_holds
#check @F12S.R8.S.not_KGe_top
#check @F12S.R8.S.not_JGe_zero
#check @F12S.R8.S.not_JGe_top
#check @F12S.R8.S.KGe_mono
#check @F12S.R8.S.JGe_mono
#check @Lumen.Address.high
#check @Lumen.Address.low
#check @Lumen.Address.Window.period
#check @Lumen.Address.Window.g_bound
#check @Lumen.Address.rat_digit
#check @Lumen.Address.cube_eq
#check @Lumen.Address.square_eq
#check @F12S.C70.lab_eq_rho
#check @F12S.C70.highOK_inj
#check @F12S.C70.lowOK_inj
#check @F12S.R10.x1_I
#check @F12S.R10.x1_I_nonpos
#check @F12S.R10.x1_I_bound
#check @F12S.R10.x1_kernel_eq
#check @F12S.R10.x2_mass
#check @F12S.R10.x2_V_eq
#check @F12S.R10.x2_Fmin_nonneg
#check @F12S.R10.sq_prog
#check @F12S.R10.median_struct
#check @F12S.R10.median_mass
#check @F12S.R10.cert1
#check @F12S.R11.cert_cross
#check @F12S.R12.phase_Fq
#check @F12S.R12.seg_high
#check @F12S.R12.seg_low
#check @F12S.R12.quad_bounds
#check @F12S.R12.cube_bounds
#check @F12S.R12.seg_cert
#check @F12S.R12.c1_fold
#check @F12S.R12.c1_U_neg
#check @F12S.R12.c1_V_le
#check @F12S.R12.r1_centre
#check @F12S.R12.r1_keep
#check @F12S.R12.r1_contra
#check @F12S.R12.r1_diff
#check @F12S.R12.r1_gap
#check @F12S.R12.r1_fr
#check @F12S.R12.r1_bounds
#check @F12S.R12.refl_int
#check @F12S.R12.f1_E
#check @F12S.R12.f1_row
#check @F12S.R12.end_rows
#check @F12S.R12.end_tested
#check @F12S.R12.f5_period

namespace F12S.R13.Probe

open F12S.R12 F12S.R13

/-- the checker's `E` is round 12's `E39` -/
example (m : ℕ) : R13K.E m = E39 m := by
  show (111 * m + 1249) / 1250 = (111 * m + 1250 - 1) / 1250
  rfl

#eval (R13K.E (9 * 2 ^ 21), E39 (9 * 2 ^ 21), T39 (9 * 2 ^ 21))
#eval (List.range 12).map (fun k => ukq (k + 8))
#eval (kfst 1, klst 1, kfst 8, klst 8, kfst 9, klst 9, gd 1, gd 8, gd 9, cg 1, cg 4, cg 9)
-- the smallest digit of the list at i = 21 in the row x = y: 1 (N·1 = 1 ≤ 178): both ends have a witness
#eval R13K.endsOK 21 (9 * 2 ^ 21) 1
-- the digit m − 3 at i = 21: the search finds nothing (the list keeps it; no statement on its ends is used)
#eval R13K.endsOK 21 (9 * 2 ^ 21) (9 * 2 ^ 21 - 3)
-- one exceptional end (m/3 + 2 at i = 27, high): no cube–square witness in 1024 positions, a cube–cube pair
#eval (R13K.findHi (9 * 2 ^ 27) 402653186 (R13K.E (9 * 2 ^ 27)) (402653186 * 402653186 / (9 * 2 ^ 27))
        (402653186 * 402653186 % (9 * 2 ^ 27)) 4 (9 * 2 ^ 27 / 4)
        (R13K.invM (402653186 * 402653186 % (9 * 2 ^ 27) / 4) (9 * 2 ^ 27 / 4)) 1024 402653186,
       R13K.excOK (9 * 2 ^ 27) 402653186 (R13K.E (9 * 2 ^ 27)) 1 (R13K.exc 27),
       R13K.endsOK 27 (9 * 2 ^ 27) 402653186)
-- the loops: one grid index and one value of u, small fuel
#eval (R13K.chkJ 27 3 1 1, R13K.chkU 21 2 105082)

end F12S.R13.Probe
