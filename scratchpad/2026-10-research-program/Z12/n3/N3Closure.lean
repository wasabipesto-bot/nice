import Mathlib
import Audit
import Corollaries

/-!
N3 (ours): who CONSUMES the family b = 2^k inside the dependency closure of the existence theorems.

Reads the compiled environment of the audit's build (nothing is rebuilt, nothing of the package is modified) and
writes `n3-decls.tsv` in the current directory: one line per project declaration in the union of the closures of
the roots below, with
  closure membership per root; flags of the whole type and of the value; source line range;
  for every binder (λ, ∀ or let, anywhere in the value) whose type carries a family flag, the head of every
  application in which that binder occurs as an argument, with the family flags of that head's own type.
A binder handed to a constant whose type carries the same flag is a pass-through; any other occurrence
(`Exists.casesOn`, a matcher, `Eq.mpr`, `▸`, a Mathlib lemma, ...) is a consumption.

Flags: F `powTwoFamily`  E `Even`  O `Odd`  Y a constant named `Dyadic`  Q an equation with a side `2 ^ _`
       V a divisibility `2 ∣ _` or `2 ^ _ ∣ _`  M a remainder `_ % 2`  P any power `2 ^ _`.
This file is ours and proves nothing.
-/

open Lean Meta

namespace N3

def libRoots : List String :=
  ["Init", "Std", "Lean", "Lake", "Mathlib", "Batteries", "Aesop", "Qq", "Plausible", "ProofWidgets", "ImportGraph",
   "LeanSearchClient", "Cli"]

def rootStr : Name → String
  | .str .anonymous s => s
  | .str p _ => rootStr p
  | .num p _ => rootStr p
  | .anonymous => ""

def lastStr : Name → String
  | .str _ s => s
  | _ => ""

def constVal? : ConstantInfo → Option Expr
  | .defnInfo v => some v.value
  | .thmInfo v => some v.value
  | .opaqueInfo v => some v.value
  | _ => none

def kindOf : ConstantInfo → String
  | .defnInfo _ => "def"
  | .thmInfo _ => "thm"
  | .opaqueInfo _ => "opaque"
  | .axiomInfo _ => "axiom"
  | .quotInfo _ => "quot"
  | .inductInfo _ => "induct"
  | .ctorInfo _ => "ctor"
  | .recInfo _ => "rec"

def extra : ConstantInfo → List Name
  | .inductInfo v => v.ctors ++ v.all
  | .ctorInfo v => [v.induct]
  | .recInfo v => v.all
  | _ => []

def isLit2 (b : Expr) : Bool :=
  b == .lit (.natVal 2) || (b.isAppOfArity ``OfNat.ofNat 3 && b.getArg! 1 == .lit (.natVal 2))

def isTwoPow (e : Expr) : Bool :=
  e.isAppOfArity ``HPow.hPow 6 && isLit2 (e.getArg! 4)

def isEqTwoPow (e : Expr) : Bool :=
  e.isAppOfArity ``Eq 3 && (isTwoPow (e.getArg! 1) || isTwoPow (e.getArg! 2))

def isDvdTwo (e : Expr) : Bool :=
  e.isAppOfArity ``Dvd.dvd 4 && (isLit2 (e.getArg! 2) || isTwoPow (e.getArg! 2))

def isModTwo (e : Expr) : Bool :=
  e.isAppOfArity ``HMod.hMod 6 && isLit2 (e.getArg! 5)

/-- family flags only (the ones tracked through binders) -/
def famFlags (e : Expr) : String := Id.run do
  let cs := e.getUsedConstants
  let mut s := ""
  if cs.any (fun c => lastStr c == "powTwoFamily") then s := s.push 'F'
  if cs.contains ``Even then s := s.push 'E'
  if cs.contains ``Odd then s := s.push 'O'
  if cs.any (fun c => lastStr c == "Dyadic") then s := s.push 'Y'
  if (e.find? isEqTwoPow).isSome then s := s.push 'Q'
  return s

def allFlags (e : Expr) : String := Id.run do
  let mut s := famFlags e
  if (e.find? isDvdTwo).isSome then s := s.push 'V'
  if (e.find? isModTwo).isSome then s := s.push 'M'
  if (e.find? isTwoPow).isSome then s := s.push 'P'
  return s

def share (a b : String) : Bool := a.toList.any (fun c => b.toList.contains c)

def isVar (e : Expr) : Bool := match e.consumeMData with
  | .bvar _ => true
  | .fvar _ => true
  | _ => false

/-- the kind of a binder type that states a property of ONE quantity directly (not nested under a quantifier):
  F membership in `powTwoFamily`; E `Even x`; O `Odd x`; Y `Dyadic x`; Q `x = 2 ^ y` or `2 ^ y = x`;
  a trailing `v` when x is a variable, `t` when it is a term. "" when none of these. -/
def directKind (ty : Expr) : String :=
  let t := ty.consumeMData
  let fn := t.getAppFn
  let args := t.getAppArgs
  let last := if args.size > 0 then args[args.size - 1]! else t
  let vt (x : Expr) : String := if isVar x then "v" else "t"
  if t.isAppOf ``Membership.mem && (famFlags t).toList.contains 'F' then "F"
  else if t.isAppOfArity ``Even 3 then "E" ++ vt last
  else if t.isAppOfArity ``Odd 3 then "O" ++ vt last
  else if (match fn with | .const c _ => lastStr c == "Dyadic" | _ => false) then "Y" ++ vt last
  else if isEqTwoPow t then
    "Q" ++ vt (if isTwoPow (t.getArg! 1) then t.getArg! 2 else t.getArg! 1)
  else ""

def dash (s : String) : String := if s.isEmpty then "-" else s

def closureOf (env : Environment) (root : Name) : Std.HashSet Name := Id.run do
  let mut seen : Std.HashSet Name := {}
  let mut stack : Array Name := #[root]
  while !stack.isEmpty do
    let n := stack.back!
    stack := stack.pop
    if seen.contains n then continue
    seen := seen.insert n
    match env.find? n with
    | none => pure ()
    | some ci =>
      for c in ci.type.getUsedConstants do
        if !seen.contains c then stack := stack.push c
      if let some v := constVal? ci then
        for c in v.getUsedConstants do
          if !seen.contains c then stack := stack.push c
      for c in extra ci do
        if !seen.contains c then stack := stack.push c
  return seen

structure St where
  visited : Std.HashSet Expr := {}
  markers : Std.HashMap Nat String := {}   -- marker index ↦ flags of the binder type
  next : Nat := 0
  uses : Std.HashSet String := {}
  passes : Nat := 0
  consumes : Nat := 0
  nodes : Nat := 0
  budget : Bool := false

def markerName : Nat → Name := fun i => .num `n3marker i

def markerIdx? : Expr → Option Nat
  | .fvar id => match id.name with
    | .num p i => if p == `n3marker then some i else none
    | _ => none
  | _ => none

/-- the analysis of one value; `headFlags` gives the family flags of a constant's type -/
def analyse (headFlags : Name → String) (v : Expr) (limit : Nat) : St := Id.run do
  let mut st : St := {}
  let mut work : Array Expr := #[v]
  while !work.isEmpty do
    let e := work.back!
    work := work.pop
    if st.visited.contains e then continue
    st := { st with visited := st.visited.insert e, nodes := st.nodes + 1 }
    if st.nodes > limit then
      st := { st with budget := true }
      break
    let record (st : St) (i : Nat) (label : String) (hf : String) : St :=
      let mf := st.markers.getD i ""
      if (mf.toList.take 1).any (fun c => hf.toList.contains c) then { st with passes := st.passes + 1 }
      else { st with consumes := st.consumes + 1, uses := st.uses.insert s!"{mf}>{label}\{{hf}}" }
    let bind (st : St) (ty body : Expr) : St × Expr :=
      let fl := directKind ty
      if fl.isEmpty then (st, body)
      else
        let i := st.next
        ({ st with next := i + 1, markers := st.markers.insert i fl },
          body.instantiate1 (.fvar ⟨markerName i⟩))
    match e with
    | .app .. =>
      let fn := e.getAppFn
      let args := e.getAppArgs
      let (label, hf) := match fn with
        | .const c _ => (toString c, headFlags c)
        | .fvar _ => match markerIdx? fn with
          | some _ => ("<applied hypothesis>", "")
          | none => ("<local>", "")
        | .lam .. => ("<beta>", "")
        | _ => ("<other>", "")
      if let some i := markerIdx? fn then st := record st i "<applied hypothesis>" ""
      for a in args do
        if let some i := markerIdx? a.consumeMData then st := record st i label hf
        else work := work.push a
      match fn with
      | .const .. => pure ()
      | _ => work := work.push fn
    | .lam _ ty b _ =>
      work := work.push ty
      let (st', b') := bind st ty b
      st := st'
      if let some i := markerIdx? b' then st := record st i "<bare>" ""
      else work := work.push b'
    | .forallE _ ty b _ =>
      work := work.push ty
      let (st', b') := bind st ty b
      st := st'
      work := work.push b'
    | .letE _ ty val b _ =>
      work := work.push ty
      if let some i := markerIdx? val then st := record st i "<let>" ""
      else work := work.push val
      let (st', b') := bind st ty b
      st := st'
      if let some i := markerIdx? b' then st := record st i "<bare>" ""
      else work := work.push b'
    | .mdata _ x => work := work.push x
    | .proj _ _ s =>
      if let some i := markerIdx? s then st := record st i "<proj>" ""
      else work := work.push s
    | _ => pure ()
  return st

def roots : List (String × Name) := [
  ("elb", ``Niceness.Audit.Corollaries.every_large_base),
  ("many", ``Niceness.Audit.Corollaries.many_nice),
  ("evb", ``Niceness.Audit.Corollaries.eventual_bounds),
  ("fb", ``Niceness.Audit.Joint.finite_bounds),
  ("c1", ``Niceness.conjecture_one)]

end N3

open N3 in
#eval show MetaM Unit from do
  let env ← getEnv
  let mods := env.header.moduleNames
  let isProj : Name → Bool := fun n =>
    match env.getModuleIdxFor? n with
    | some i => !libRoots.contains (rootStr mods[i.toNat]!)
    | none => false
  let cls := roots.map (fun (tag, r) => (tag, r, closureOf env r))
  let mut union : Std.HashSet Name := {}
  for (tag, r, s) in cls do
    let np : Nat := s.fold (fun acc n => if isProj n then acc + 1 else acc) (0 : Nat)
    let mset : Std.HashSet Name := s.fold (fun acc n =>
      if isProj n then acc.insert mods[(env.getModuleIdxFor? n).get!.toNat]! else acc) {}
    logInfo m!"closure {tag} = {r}: {s.size} constants, {np} in project modules, {mset.size} project modules"
    union := s.fold (fun acc n => if isProj n then acc.insert n else acc) union
  logInfo m!"union of the closures, project declarations: {union.size}"
  let headFlags : Name → String := fun c =>
    match env.find? c with
    | some ci => famFlags ci.type
    | none => ""
  let mut rows : Array (Nat × String × String) := #[]
  let mut nBudget : Nat := 0
  for n in union.toArray do
    let some ci := env.find? n | continue
    let i := (env.getModuleIdxFor? n).get!.toNat
    let tf := allFlags ci.type
    let (vf, st) := match constVal? ci with
      | some v =>
        let vf := allFlags v
        if (famFlags v).isEmpty && (famFlags ci.type).isEmpty then (vf, ({} : St))
        else (vf, analyse headFlags v 3000000)
      | none => ("", {})
    if st.budget then nBudget := nBudget + 1
    let range ← findDeclarationRanges? n
    let (l0, l1) := match range with
      | some r => (r.range.pos.line, r.range.endPos.line)
      | none => (0, 0)
    let cols := cls.map (fun (_, _, s) => if s.contains n then "1" else "0")
    let uses := (st.uses.toArray.qsort (· < ·)).toList
    let usesStr := "; ".intercalate (uses.take 40) ++ (if uses.length > 40 then s!"; …(+{uses.length - 40})" else "")
    let line := "\t".intercalate ([toString mods[i]!, kindOf ci, toString n] ++ cols ++
      [dash tf, dash vf, toString l0, toString l1, toString st.next, toString st.passes, toString st.consumes,
       (if st.budget then "BUDGET" else "ok"), dash usesStr])
    rows := rows.push (i, toString n, line)
  let sorted := rows.qsort (fun a b => a.1 < b.1 || (a.1 == b.1 && a.2.1 < b.2.1))
  let header := "# module\tkind\tname\t" ++ "\t".intercalate (roots.map (·.1)) ++
    "\ttypeflags\tvalueflags\tline0\tline1\tflagged_binders\tpasses\tconsumes\tbudget\tconsumptions"
  IO.FS.writeFile "n3-direct.tsv" (header ++ "\n" ++ "\n".intercalate (sorted.map (·.2.2)).toList ++ "\n")
  logInfo m!"wrote {sorted.size} lines; budget hits {nBudget}"
