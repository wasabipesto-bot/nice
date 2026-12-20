import F12S.Remaining5
import F12S.Next.C56

/-! Auditor's own check file (C55 / C55n / Remaining4 / Remaining5 audit). Not part of the package. -/

open Lean Meta Elab Command

set_option pp.all false

#check @F12S.C55.c12_55_holds
#check @F12S.C55.N.c12_55n_holds
#check @F12S.Remaining4.toRemaining3
#check @F12S.Remaining5.toRemaining4
#check @F12S.conj12_of_remaining4
#check @F12S.conj12_of_remaining5
#check @Lumen.RankHit.nine

#print axioms F12S.C55.c12_55_holds
#print axioms F12S.C55.N.c12_55n_holds
#print axioms F12S.Remaining4.toRemaining3
#print axioms F12S.Remaining5.toRemaining4
#print axioms F12S.conj12_of_remaining4
#print axioms F12S.conj12_of_remaining5
#print axioms Lumen.RankHit.nine

/-- type of field `f` of the Prop structure `S` (no parameters; must not depend on `self`) -/
def fieldType (S f : Name) : MetaM Expr := do
  let ci ← getConstInfo (S ++ f)
  forallBoundedTelescope ci.type (some 1) fun xs body => do
    unless xs.size == 1 do throwError "{S}.{f}: {xs.size} binders"
    if body.hasFVar then throwError "{S}.{f}: depends on self"
    instantiateMVars body

def fields (S : Name) : MetaM (Array Name) := do
  let env ← getEnv
  unless isStructure env S do throwError "{S} not a structure"
  pure (getStructureFields env S)

def report (ok : Bool) (msg : String) : MetaM Bool := do
  logInfo m!"{if ok then "OK  " else "FAIL"} {msg}"
  pure ok

/-- value of a theorem or definition -/
def valueOf (n : Name) : MetaM Expr := do
  match ← getConstInfo n with
  | .thmInfo v => pure v.value
  | .defnInfo v => pure v.value
  | _ => throwError "{n}: no value"

/-- all constants with prefix `F12S` reachable from `n` through theorem / definition values (not projections) -/
partial def reach (n : Name) (seen : NameSet) : MetaM NameSet := do
  if seen.contains n then return seen
  let seen := seen.insert n
  let env ← getEnv
  if (env.getProjectionFnInfo? n).isSome then return seen
  let some ci := env.find? n | return seen
  let v? : Option Expr := match ci with
    | .thmInfo v => some v.value
    | .defnInfo v => some v.value
    | _ => none
  let some v := v? | return seen
  let mut s := seen
  for c in v.getUsedConstants ++ ci.type.getUsedConstants do
    if (`F12S).isPrefixOf c || (`Lumen).isPrefixOf c then
      s ← reach c s
  return s

/-- does `e` contain a projection node or projection function of structure `S`, field index `i` / name `f` -/
def usesField (e : Expr) (S f : Name) (i : Nat) : Bool :=
  (e.find? fun x => match x with
    | .proj s j _ => s == S && j == i
    | .const c _ => c == S ++ f
    | _ => false).isSome

elab "#audit5" : command => liftTermElabM do
  let mut ok := true
  -- 1. Remaining4 = Remaining3 minus c12_55, then In55; Remaining5 = Remaining4 minus c12_55n
  let f3 ← fields ``F12S.Remaining3
  let f4 ← fields ``F12S.Remaining4
  let f5 ← fields ``F12S.Remaining5
  let f55 ← fields ``F12S.C55.In55
  logInfo m!"Remaining3 {f3.size} fields, Remaining4 {f4.size}, Remaining5 {f5.size}, In55 {f55.size}"
  logInfo m!"Remaining5 fields: {f5}"
  ok := ok && (← report (f4 == (f3.filter (· != `c12_55)) ++ f55) "Remaining4 fields = Remaining3 \\ c12_55 ++ In55")
  ok := ok && (← report (f5 == f4.filter (· != `c12_55n)) "Remaining5 fields = Remaining4 \\ c12_55n")
  for f in f4 do
    let src := if f3.contains f then ``F12S.Remaining3 else ``F12S.C55.In55
    ok := ok && (← report ((← fieldType ``F12S.Remaining4 f) == (← fieldType src f)) s!"Remaining4.{f} Expr-equal to {src}.{f}")
  for f in f5 do
    ok := ok && (← report ((← fieldType ``F12S.Remaining5 f) == (← fieldType ``F12S.Remaining4 f)) s!"Remaining5.{f} Expr-equal to Remaining4.{f}")
  -- 2. discharged theorems against their fields
  let t55n ← instantiateMVars (← getConstInfo ``F12S.C55.N.c12_55n_holds).type
  ok := ok && (← report (t55n == (← fieldType ``F12S.C55.In55 `c12_55n)) "c12_55n_holds type Expr-equal to In55.c12_55n")
  ok := ok && (← report (t55n == (← fieldType ``F12S.Remaining4 `c12_55n)) "c12_55n_holds type Expr-equal to Remaining4.c12_55n")
  let t55 ← instantiateMVars (← getConstInfo ``F12S.C55.c12_55_holds).type
  let ok55 ← forallBoundedTelescope t55 (some 5) fun xs body => do
    let tys ← xs.mapM fun x => do instantiateMVars (← inferType x)
    logInfo m!"c12_55_holds hypotheses: {tys}"
    let b1 ← report (!body.hasFVar) "c12_55_holds conclusion independent of its five hypotheses"
    let b2 ← report (body == (← fieldType ``F12S.Remaining3 `c12_55)) "c12_55_holds conclusion Expr-equal to Remaining3.c12_55"
    let b3 ← report (body == (← fieldType ``F12S.Next.In63 `c12_55)) "c12_55_holds conclusion Expr-equal to In63.c12_55"
    let b4 ← report (tys == #[mkConst ``F12S.Next.Rows, mkConst ``F12S.Next.In59, mkConst ``F12S.C55.F62,
      mkConst ``F12S.C55.F63i, mkConst ``F12S.C55.In55]) "c12_55_holds hypotheses are exactly Rows, In59, F62, F63i, In55 (no In63)"
    pure (b1 && b2 && b3 && b4)
  ok := ok && ok55
  -- F62 / F63i bodies against In63's and Remaining3's fields
  for (ab, f) in [(``F12S.C55.F62, `c12_62), (``F12S.C55.F63i, `c12_63i)] do
    let v ← instantiateMVars (← valueOf ab)
    ok := ok && (← report (v == (← fieldType ``F12S.Next.In63 f)) s!"{ab} Expr-equal to In63.{f}")
    ok := ok && (← report (v == (← fieldType ``F12S.Remaining3 f)) s!"{ab} Expr-equal to Remaining3.{f}")
    ok := ok && (← report (v == (← fieldType ``F12S.Remaining4 f)) s!"{ab} Expr-equal to Remaining4.{f}")
  -- Rows / In59 / In55 contain no c12_55
  for S in [``F12S.Next.Rows, ``F12S.Next.In59, ``F12S.C55.In55] do
    ok := ok && (← report (!(← fields S).contains `c12_55) s!"{S} has no field c12_55")
  -- 3. the terms of toRemaining3 / toRemaining4
  for (thm, src, tgt, disch) in [(``F12S.Remaining4.toRemaining3, ``F12S.Remaining4, ``F12S.Remaining3, `c12_55),
                                  (``F12S.Remaining5.toRemaining4, ``F12S.Remaining5, ``F12S.Remaining4, `c12_55n)] do
    let v ← instantiateMVars (← valueOf thm)
    let ftgt ← fields tgt
    let r ← lambdaTelescope v fun xs body => do
      unless xs.size == 1 do throwError "binders"
      let R := xs[0]!
      let args := body.getAppArgs
      let mut good := body.getAppFn.isConstOf (tgt ++ `mk) && args.size == ftgt.size
      for (f, a) in ftgt.zip args do
        if f == disch then
          logInfo m!"{thm}.{f} := {a}"
        else
          let exp := mkApp (mkConst (src ++ f)) R
          unless a == exp do
            logInfo m!"FAIL {thm}.{f} := {a}"
            good := false
      pure good
    ok := ok && (← report r s!"{thm}: {tgt}.mk with bare projections except {disch}")
  -- the discharged argument of toRemaining3, exactly
  let v ← instantiateMVars (← valueOf ``F12S.Remaining4.toRemaining3)
  let r ← lambdaTelescope v fun xs body => do
    let R := xs[0]!
    let a := body.getAppArgs[(← fields ``F12S.Remaining3).idxOf `c12_55]!
    let exp := mkAppN (mkConst ``F12S.C55.c12_55_holds)
      #[mkApp (mkConst ``F12S.Remaining4.rows) R, mkApp (mkConst ``F12S.Remaining4.in59) R,
        mkApp (mkConst ``F12S.Remaining4.c12_62) R, mkApp (mkConst ``F12S.Remaining4.c12_63i) R,
        mkApp (mkConst ``F12S.Remaining4.in55) R]
    pure (a == exp)
  ok := ok && (← report r "toRemaining3.c12_55 = c12_55_holds R.rows R.in59 R.c12_62 R.c12_63i R.in55")
  let v ← instantiateMVars (← valueOf ``F12S.Remaining5.toRemaining4)
  let r ← lambdaTelescope v fun _ body => do
    let a := body.getAppArgs[(← fields ``F12S.Remaining4).idxOf `c12_55n]!
    pure (a == mkConst ``F12S.C55.N.c12_55n_holds)
  ok := ok && (← report r "toRemaining4.c12_55n = F12S.C55.N.c12_55n_holds")
  -- rows / in55 of Remaining4 are bare projections; in59 as Remaining3.in59
  for (thm, S) in [(``F12S.Remaining4.rows, ``F12S.Next.Rows), (``F12S.Remaining4.in55, ``F12S.C55.In55),
                   (``F12S.Remaining4.in59, ``F12S.Next.In59)] do
    let v ← instantiateMVars (← valueOf thm)
    let fs ← fields S
    let r ← lambdaTelescope v fun xs body => do
      let R := xs[0]!
      let mut good := body.getAppFn.isConstOf (S ++ `mk)
      for (f, a) in fs.zip body.getAppArgs do
        if a == mkApp (mkConst (``F12S.Remaining4 ++ f)) R then continue
        logInfo m!"  {thm}.{f} := {a}"
        if a.hasFVar then good := false
      pure good
    ok := ok && (← report r s!"{thm}: bare projections (closed terms listed above)")
  -- 4. which fields does c12_55_holds really use (transitively, through F12S/Lumen constants)
  let reached ← reach ``F12S.C55.c12_55_holds {}
  let vals ← reached.toList.filterMapM fun n => do
    match (← getEnv).find? n with
    | some (.thmInfo v) => pure (some v.value)
    | some (.defnInfo v) => pure (some v.value)
    | _ => pure none
  logInfo m!"c12_55_holds reaches {reached.size} F12S/Lumen constants"
  for S in [``F12S.Next.Rows, ``F12S.Next.In59, ``F12S.C55.In55, ``F12S.Next.In63] do
    let fs ← fields S
    let mut used := #[]
    let mut unused := #[]
    for (f, i) in fs.zipIdx do
      if vals.any (usesField · S f i) || reached.contains (S ++ f) then used := used.push f else unused := unused.push f
    logInfo m!"{S}: used {used}; NOT used {unused}"
  -- the five hypotheses of c12_55_holds occur in its body
  let v ← instantiateMVars (← valueOf ``F12S.C55.c12_55_holds)
  let r ← lambdaBoundedTelescope v 5 fun xs body => do
    for x in xs do
      logInfo m!"hypothesis {← inferType x}: occurs in the body: {body.containsFVar x.fvarId!}"
    pure (xs.all fun x => body.containsFVar x.fvarId!)
  ok := ok && (← report r "all five hypotheses of c12_55_holds occur in its proof term")
  logInfo m!"AUDIT5-ALL: {ok}"

#audit5
