import AuditR12

open Lean Meta in
def audDiag : Nat → Nat → Expr → Expr → MetaM Unit
  | 0, _, _, _ => logInfo "DIAG fuel"
  | fuel+1, i, .forallE nm t b bi, .forallE nm2 t2 b2 bi2 => do
      if nm2 == `hBq then
        logInfo m!"DIAG at binder {i}: extra {nm2} : {t2}; rest equal {b2.lowerLooseBVars 1 1 == b}; rest-after-lower has bvar0 {b2.hasLooseBVar 0}"
      else if t == t2 && nm == nm2 && bi == bi2 then audDiag fuel (i+1) b b2
      else logInfo m!"DIAG differ at binder {i}: {nm} vs {nm2}; types equal {t == t2}; info equal {bi == bi2}"
  | _, i, e, .forallE nm2 t2 b2 _ => do
      logInfo m!"DIAG at binder {i}: extra {nm2} : {t2}; rest strictly equal after removing it {(b2.lowerLooseBVars 1 1).equal e}; uses it {b2.hasLooseBVar 0}"
  | _, i, e, f => logInfo m!"DIAG non-forall at binder {i}: {e.ctorName} vs {f.ctorName}"

open Lean Elab Command Meta in
run_cmd liftTermElabM do
  let env ← getEnv
  let c := (env.find? `F12S.R12.Aud.count2).get!
  let p := (env.find? `F12S.R12.count2').get!
  audDiag 200 0 c.type p.type
