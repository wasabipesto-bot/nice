import Shifts
import F12S.Remaining10

/- Referee A, PR 142: type checks of `Lumen.UnitPairs.c12_65b` against the field `F12S.Remaining10.c12_65b`. -/

/- The type of the projection is `∀ self : Remaining10, T`; the type of the theorem is `∀ h : Ordinary, T'`.
    Require that T does not mention `self`, T' does not mention `h`, and T == T' syntactically. -/
open Lean Meta in
run_meta do
  let pt ← inferType (mkConst ``F12S.Remaining10.c12_65b)
  let ct ← inferType (mkConst ``Lumen.UnitPairs.c12_65b)
  match pt, ct with
  | .forallE _ _ b1 _, .forallE _ _ b2 _ =>
    if b1.hasLooseBVars then throwError "field type depends on self"
    if b2.hasLooseBVars then throwError "theorem type depends on h"
    if b1 == b2 then logInfo "CHECK142: field type and theorem conclusion are syntactically identical Exprs"
    else throwError "CHECK142: types differ"
  | _, _ => throwError "CHECK142: unexpected shape"

/-- (a) the theorem fills the field: a `Remaining10` with `c12_65b` replaced by the new term elaborates. -/
theorem check142_replace (R : F12S.Remaining10) (h : Lumen.UnitPairs.Ordinary) : F12S.Remaining10 :=
  { R with c12_65b := Lumen.UnitPairs.c12_65b h }

/-- (a') with explicit type ascription by the projection's type. -/
theorem check142_exact (h : Lumen.UnitPairs.Ordinary) (R : F12S.Remaining10) :
    (type_of% R.c12_65b) := Lumen.UnitPairs.c12_65b h

/-- (b) the field implies `Ordinary` (one line): the new hypothesis is only weaker. -/
theorem check142_ordinary (R : F12S.Remaining10) : Lumen.UnitPairs.Ordinary :=
  fun m x Z hm hx hx' hc hz ha =>
    R.c12_65b m x Z hm hx hx' hc hz (ha.elim Or.inl (fun h => Or.inr (Or.inr (Or.inl h))))

#print axioms check142_replace
#print axioms check142_exact
#print axioms check142_ordinary
#print axioms Lumen.UnitPairs.wide
#print axioms Lumen.UnitPairs.no_long
#print axioms Lumen.UnitPairs.c12_65b
