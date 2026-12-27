import Mathlib
import Fam.ConstFamilies

/-! FAM audit, stage 3 (ours): the assembly read-off of `IncFam.lean`, done again by the constants the values use.
For each target: the project and contributed constants its value uses directly; then, in the value (and in the values
of auxiliary constants named after it), every application of `cutoff`/`progression` with the head of its second
argument. Proves nothing. -/

open Lean

def apps (e : Expr) : List String :=
  let rec go (fuel : Nat) (e : Expr) (acc : List String) : List String :=
    match fuel with
    | 0 => acc
    | fuel + 1 =>
      let acc := if e.isAppOf ``Lumen.LinearGuard.cutoff || e.isAppOf ``Lumen.LinearGuard.progression then
          let as := e.getAppArgs
          acc ++ [s!"{e.getAppFn.constName!} args {as.size} assembly := {if as.size ≥ 2 then toString as[1]!.getAppFn else "-"}"]
        else acc
      match e with
      | .app f a => go fuel a (go fuel f acc)
      | .lam _ t b _ => go fuel b (go fuel t acc)
      | .forallE _ t b _ => go fuel b (go fuel t acc)
      | .letE _ t v b _ => go fuel b (go fuel v (go fuel t acc))
      | .mdata _ b => go fuel b acc
      | .proj _ _ b => go fuel b acc
      | _ => acc
  go 100000 e []

#eval show CoreM Unit from do
  let env ← getEnv
  for r in [``Niceness.Fam.every_large_base_const, ``Niceness.Fam.many_nice_const, ``Niceness.Fam.nice_multiples] do
    let some ci := env.find? r | continue
    let .thmInfo tv := ci | IO.println s!"{r}: not a theorem"; continue
    let v := tv.value
    let used := v.getUsedConstants.filter fun c => !(c.getRoot == `Mathlib) &&
      (c.getRoot == `Niceness || c.getRoot == `Lumen)
    -- (ConstantInfo.value? omits theorems in this toolchain; the theorem value is read directly)
    IO.println s!"{r}: value uses {used.toList}"
    for c in v.getUsedConstants do
      if r.isPrefixOf c || c == r then
        if let some cc := env.find? c then
          match cc with
          | .thmInfo tv2 => IO.println s!"  aux {c}: {apps tv2.value}"
          | .defnInfo dv => IO.println s!"  aux {c}: {apps dv.value}"
          | _ => pure ()
    IO.println s!"  value: {apps v}"
