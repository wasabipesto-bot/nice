import AuditR13

/-! Audit 19, round 13 phase 2: the three statements whose compiled type is not strictly Expr-equal to the sketch's
restatement (`chkT_sound`, `chkU_sound` not even alpha-equal; `nest_sum` alpha-equal only): definitional equality
in the kernel's sense, and the first differing subterm. Not a Lean proof of conjecture 12. -/

open Lean Elab Command Meta

partial def audDiff (a b : Expr) : MetaM (Option (Expr × Expr)) := do
  if a == b then return none
  match a, b with
  | .app f x, .app g y => do
      match ← audDiff f g with
      | some r => return some r
      | none => audDiff x y
  | .forallE _ t c _, .forallE _ u d _ => do
      match ← audDiff t u with
      | some r => return some r
      | none => audDiff c d
  | .lam _ t c _, .lam _ u d _ => do
      match ← audDiff t u with
      | some r => return some r
      | none => audDiff c d
  | _, _ => return some (a, b)

run_cmd liftTermElabM do
  let env ← getEnv
  for n in [`chkT_sound, `chkU_sound, `nest_sum, `chkJ_sound] do
    let a := (env.find? (`F12S.R13.Aud ++ n)).get!
    let b := (env.find? (`F12S.R13 ++ n)).get!
    let de ← withTransparency .all <| isDefEq a.type b.type
    let d ← audDiff a.type b.type
    match d with
    | some (x, y) => logInfo m!"DEFEQ {n}: {de}; first difference: sketch {x} | compiled {y}"
    | none => logInfo m!"DEFEQ {n}: {de}; no structural difference (binder names or levels only): levels {a.levelParams} vs {b.levelParams}"
