import F12S.Remaining11
import R12Final
import R12Half
import R8SFinal
import R8SMiddle
import R10X0Prog
import R10X1Cert
import R10X2Median
import R10X3Gauss
import R10X6LemR
import R10Z1Lem5
import LayerSin

/-!
# Round 12 design sketch, part 0: probes (`R12Probe`), no `sorry` of its own

1. `Field39` is the type of the field `c12_39` of `Remaining11` (definitional, and Expr equality as `R10CheckM3`);
   the sketch's final theorem plugs into the field.
2. `#check` of every existing declaration named in the step table of `F12S/DESIGN-ROUND12.md` Part 2.
3. Tests of the computable definitions of `R12Defs` against the designer's scripts: `ArcOK` and `arcLen` on
   38 of the 1,296 rows of `F12S/design12-work/arc.json` (every 36th row and the two rows with a shift;
   each line must print `(true, true)`: a certificate, and the script's interval length as an exact rational);
   every pair of `Tab d` is admissible and passes (5) with the rational table, and the two pairs with the least
   margin outside the lists fail it. The whole table is V2's leg; the whole range of (5) is in `tab5q.py`.
-/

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
#print axioms F12S.R12.cube_end
#print axioms F12S.R12.no_end_12
#print axioms F12S.R12.tab_split

#check @F12S.Next.c12_0_holds
#check @F12S.R8.S.not_KGe_top
#check @F12S.R8.S.not_JGe_zero
#check @F12S.R8.S.not_JGe_top
#check @F12S.R8.S.KGe_mono
#check @F12S.R8.S.JGe_mono
#check @F12S.R8.S.mid_cube_digit
#check @F12S.R8.S.middle_runs
#check @Lumen.Address.high
#check @Lumen.Address.low
#check @Lumen.Address.Window.period
#check @Lumen.Address.Window.g_bound
#check @Lumen.Address.lemmaA
#check @Lumen.Address.cube_eq
#check @Lumen.Address.square_eq
#check @F12S.C70.highOK_inj
#check @F12S.C70.lowOK_inj
#check @F12S.PropV.nice_sum
#check @F12S.R10.sq_prog
#check @F12S.R10.cert1
#check @F12S.R10.median_mass
#check @F12S.R10.lemma8
#check @F12S.R10.x3_expand
#check @F12S.R10.x3_kernel
#check @F12S.R10.x3_classes
#check @F12S.R10.x3_c_norm
#check @F12S.R10.lemmaR
#check @F12S.R10.xii2_lemma5
#check @LayerI.abs_sin_le_sinU
#check @Lumen.NineDyadic.half
#check @Lumen.NineDyadic.obstruction

namespace F12S.R12.Probe

#eval (decide (ArcOK (9 * 2 ^ 58) 1 0 1 1 0 0 false false false), decide (arcLen (9 * 2 ^ 58) 1 0 1 1 0 0 false false false = (111 : ℚ) / 1250))
#eval (decide (ArcOK (9 * 2 ^ 58) 4 1 1 1 0 0 false false false), decide (arcLen (9 * 2 ^ 58) 4 1 1 1 0 0 false false false = (111 : ℚ) / 1250))
#eval (decide (ArcOK (9 * 2 ^ 58) 4 7 1 1 0 0 false false false), decide (arcLen (9 * 2 ^ 58) 4 7 1 1 0 0 false false false = (111 : ℚ) / 1250))
#eval (decide (ArcOK (9 * 2 ^ 58) 1 1 (-1) 1 0 1 false false false), decide (arcLen (9 * 2 ^ 58) 1 1 (-1) 1 0 1 false false false = (111 : ℚ) / 1250))
#eval (decide (ArcOK (9 * 2 ^ 58) 4 1 (-1) 1 0 0 true true false), decide (arcLen (9 * 2 ^ 58) 4 1 (-1) 1 0 0 true true false = (3371 : ℚ) / 45000))
#eval (decide (ArcOK (9 * 2 ^ 58) 4 7 (-1) 1 0 0 false false false), decide (arcLen (9 * 2 ^ 58) 4 7 (-1) 1 0 0 false false false = (111 : ℚ) / 1250))
#eval (decide (ArcOK (9 * 2 ^ 58) 4 1 2 1 0 1 false false true), decide (arcLen (9 * 2 ^ 58) 4 1 2 1 0 1 false false true = (1117 : ℚ) / 22500))
#eval (decide (ArcOK (9 * 2 ^ 58) 8 1 2 1 0 3 false false false), decide (arcLen (9 * 2 ^ 58) 8 1 2 1 0 3 false false false = (41 : ℚ) / 144))
#eval (decide (ArcOK (9 * 2 ^ 58) 8 7 2 1 0 1 false false false), decide (arcLen (9 * 2 ^ 58) 8 7 2 1 0 1 false false false = (222 : ℚ) / 625))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 1 2 1 0 2 false true false), decide (arcLen (9 * 2 ^ 58) 16 1 2 1 0 2 false true false = (191 : ℚ) / 576))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 7 2 1 0 3 true true false), decide (arcLen (9 * 2 ^ 58) 16 7 2 1 0 3 true true false = (38497 : ℚ) / 360000))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 13 2 1 0 1 true true false), decide (arcLen (9 * 2 ^ 58) 16 13 2 1 0 1 true true false = (53497 : ℚ) / 360000))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 19 2 1 0 0 false true false), decide (arcLen (9 * 2 ^ 58) 16 19 2 1 0 0 false true false = (23 : ℚ) / 576))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 1 2 1 0 8 false true false), decide (arcLen (9 * 2 ^ 58) 32 1 2 1 0 8 false true false = (275863 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 7 2 1 0 0 true false false), decide (arcLen (9 * 2 ^ 58) 32 7 2 1 0 0 true false false = (47 : ℚ) / 384))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 13 2 1 0 0 false false true), decide (arcLen (9 * 2 ^ 58) 32 13 2 1 0 0 false false true = (257113 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 19 2 1 0 0 true false false), decide (arcLen (9 * 2 ^ 58) 32 19 2 1 0 0 true false false = (119 : ℚ) / 384))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 25 2 1 0 0 false false false), decide (arcLen (9 * 2 ^ 58) 32 25 2 1 0 0 false false false = (41 : ℚ) / 2304))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 31 2 1 0 2 true false false), decide (arcLen (9 * 2 ^ 58) 32 31 2 1 0 2 true false false = (152113 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 37 2 1 0 1 false true false), decide (arcLen (9 * 2 ^ 58) 32 37 2 1 0 1 false true false = (25 : ℚ) / 384))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 43 2 1 0 2 false false true), decide (arcLen (9 * 2 ^ 58) 32 43 2 1 0 2 false false true = (107113 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 4 1 (-2) 1 0 0 false true false), decide (arcLen (9 * 2 ^ 58) 4 1 (-2) 1 0 0 false true false = (1 : ℚ) / 6))
#eval (decide (ArcOK (9 * 2 ^ 58) 8 1 (-2) 1 0 3 true false false), decide (arcLen (9 * 2 ^ 58) 8 1 (-2) 1 0 3 true false false = (5 : ℚ) / 144))
#eval (decide (ArcOK (9 * 2 ^ 58) 8 7 (-2) 1 0 1 true false false), decide (arcLen (9 * 2 ^ 58) 8 7 (-2) 1 0 1 true false false = (5 : ℚ) / 144))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 1 (-2) 1 0 1 false false true), decide (arcLen (9 * 2 ^ 58) 16 1 (-2) 1 0 1 false false true = (1 : ℚ) / 6))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 7 (-2) 1 0 0 false false true), decide (arcLen (9 * 2 ^ 58) 16 7 (-2) 1 0 0 false false true = (1 : ℚ) / 6))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 13 (-2) 1 0 0 false true false), decide (arcLen (9 * 2 ^ 58) 16 13 (-2) 1 0 0 false true false = (23 : ℚ) / 576))
#eval (decide (ArcOK (9 * 2 ^ 58) 16 19 (-2) 1 0 1 false false false), decide (arcLen (9 * 2 ^ 58) 16 19 (-2) 1 0 1 false false false = (23 : ℚ) / 576))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 1 (-2) 1 0 7 false false true), decide (arcLen (9 * 2 ^ 58) 32 1 (-2) 1 0 7 false false true = (32113 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 7 (-2) 1 0 1 false true false), decide (arcLen (9 * 2 ^ 58) 32 7 (-2) 1 0 1 false true false = (222 : ℚ) / 625))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 13 (-2) 1 0 2 true false false), decide (arcLen (9 * 2 ^ 58) 32 13 (-2) 1 0 2 true false false = (653 : ℚ) / 2304))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 19 (-2) 1 0 2 false true false), decide (arcLen (9 * 2 ^ 58) 32 19 (-2) 1 0 2 false true false = (599 : ℚ) / 2304))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 25 (-2) 1 0 1 true true false), decide (arcLen (9 * 2 ^ 58) 32 25 (-2) 1 0 1 true true false = (222 : ℚ) / 625))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 31 (-2) 1 0 4 true true false), decide (arcLen (9 * 2 ^ 58) 32 31 (-2) 1 0 4 true true false = (392113 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 37 (-2) 1 0 0 true false true), decide (arcLen (9 * 2 ^ 58) 32 37 (-2) 1 0 0 true false true = (167113 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 32 43 (-2) 1 0 0 true true false), decide (arcLen (9 * 2 ^ 58) 32 43 (-2) 1 0 0 true true false = (467113 : ℚ) / 1440000))
#eval (decide (ArcOK (9 * 2 ^ 58) 4 5 2 (-1) (-1) 0 true false false), decide (arcLen (9 * 2 ^ 58) 4 5 2 (-1) (-1) 0 true false false = (222 : ℚ) / 625))
#eval (decide (ArcOK (9 * 2 ^ 60) 4 1 (-2) 1 1 3 true false false), decide (arcLen (9 * 2 ^ 60) 4 1 (-2) 1 1 3 true false false = (1117 : ℚ) / 22500))

-- every listed pair is admissible and passes (5) with the rational table
#eval ([1, 8, 9] : List ℕ).all (fun d => (Tab d).all (fun p => decide (Adm d p.1 p.2 ∧ (44 / 100 : ℚ) ≤ S5q d p.1 p.2)))
-- the two admissible pairs with the least margin outside the lists: (false, false) and the two values
#eval (decide ((44 / 100 : ℚ) ≤ S5q 1 5 1), decide ((44 / 100 : ℚ) ≤ S5q 8 40 8), decide (Adm 1 5 1), decide (Adm 8 40 8))
#eval (S5q 1 5 1, S5q 8 40 8)
#eval ((Tab 1).length, (Tab 8).length, (Tab 9).length, (NonCube 1).length, (NonCube 8).length, (NonCube 9).length)
#eval (E39 (9 * 2 ^ 58), T39 (9 * 2 ^ 58))

end F12S.R12.Probe
