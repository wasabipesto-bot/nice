import Mathlib
import Audit
import Corollaries

/-!
R3 audit (ours): a declaration table of the compiled package, read off the environment.

Loads the 494 modules of the outside package (through its root module `Audit`) and the conjectures' author's two
corollary files, all from OUR build (`~/research/nice1-audit/build`), and writes one line per declaration of these
modules to `decls-all.tsv`:

  module, kind, name, one 0/1 column per root (is the declaration in the dependency closure of that root:
  constants used by its type or its value, transitively, with constructors and recursors), flags of the
  hypotheses (the binder types of the leading ∀ telescope of its type), flags of the conclusion, flags of the
  body (definitions only), number of leading binders.

Flags (a constant occurring in the expression, read syntactically, nothing unfolded):
  F a constant named `powTwoFamily`     E `Even`     O `Odd`     D `Dvd.dvd`     M `HMod.hMod` (the % sign)
  Y a constant named `Dyadic`           P a power with literal base 2 (`2 ^ _`)
  N a constant named `Nice`, `niceList` or `Pandigital`

This file is ours, is not part of the audited tree, and proves nothing: it only reads the environment.
-/

open Lean

namespace R3Closure

def outPath : System.FilePath := "/home/claude/research/nice1-audit-cmp/decls-all.tsv"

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

def isTwoPow (e : Expr) : Bool :=
  e.isAppOfArity ``HPow.hPow 6 &&
    (let b := e.getArg! 4
     b == .lit (.natVal 2) || (b.isAppOfArity ``OfNat.ofNat 3 && b.getArg! 1 == .lit (.natVal 2)))

def flags (e : Expr) : String := Id.run do
  let cs := e.getUsedConstants
  let mut s := ""
  if cs.any (fun c => lastStr c == "powTwoFamily") then s := s.push 'F'
  if cs.contains ``Even then s := s.push 'E'
  if cs.contains ``Odd then s := s.push 'O'
  if cs.contains ``Dvd.dvd then s := s.push 'D'
  if cs.contains ``HMod.hMod then s := s.push 'M'
  if cs.any (fun c => lastStr c == "Dyadic") then s := s.push 'Y'
  if (e.find? isTwoPow).isSome then s := s.push 'P'
  if cs.any (fun c => lastStr c == "Nice" || lastStr c == "niceList" || lastStr c == "Pandigital") then
    s := s.push 'N'
  return s

def mergeFlags (xs : Array String) : String :=
  ['F', 'E', 'O', 'D', 'M', 'Y', 'P', 'N'].foldl
    (fun acc c => if xs.any (fun s => s.toList.contains c) then acc.push c else acc) ""

partial def splitPi : Expr → Array Expr → Array Expr × Expr
  | .forallE _ d b _, acc => splitPi b (acc.push d)
  | .mdata _ e, acc => splitPi e acc
  | e, acc => (acc, e)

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

def roots : List (String × Name) := [
  ("c1", ``Niceness.conjecture_one),
  ("elb", ``Niceness.Audit.Corollaries.every_large_base),
  ("not2", ``Niceness.Audit.Corollaries.not_conj2),
  ("unb", ``Niceness.Audit.Corollaries.nice_numbers_unbounded),
  ("oth", ``Niceness.Audit.Corollaries.exists_other_nice),
  ("many", ``Niceness.Audit.Corollaries.many_nice),
  ("apos", ``Niceness.Audit.SievePos.A_pos)]

end R3Closure

open R3Closure in
#eval show MetaM Unit from do
  let env ← getEnv
  let mods := env.header.moduleNames
  let mut rootCount : Std.HashMap String Nat := {}
  for m in mods do
    rootCount := rootCount.insert (rootStr m) (rootCount.getD (rootStr m) 0 + 1)
  logInfo m!"modules loaded: {mods.size}; by first name component: {toString rootCount.toList}"
  let projMods := mods.filter (fun m => !libRoots.contains (rootStr m))
  logInfo m!"project modules: {projMods.size}"
  let isProj : Name → Bool := fun n =>
    match env.getModuleIdxFor? n with
    | some i => !libRoots.contains (rootStr mods[i.toNat]!)
    | none => false
  let cls := roots.map (fun (tag, r) => (tag, r, closureOf env r))
  for (tag, r, s) in cls do
    let np : Nat := s.fold (fun acc n => if isProj n then acc + 1 else acc) (0 : Nat)
    logInfo m!"closure {tag} = {r}: {s.size} constants, of them {np} in project modules, {s.size - np} outside"
  let all := cls.foldl (fun acc (_, _, s) => s.fold (fun a n => a.insert n) acc) ({} : Std.HashSet Name)
  let npAll : Nat := all.fold (fun acc n => if isProj n then acc + 1 else acc) (0 : Nat)
  logInfo m!"union of the closures: {all.size} constants, of them {npAll} in project modules"
  let proj : Array (Name × ConstantInfo) :=
    env.constants.fold (fun acc n ci => if isProj n then acc.push (n, ci) else acc) #[]
  logInfo m!"declarations in project modules: {proj.size}"
  let mut rows : Array (Nat × String × String) := #[]
  for (n, ci) in proj do
    let i := (env.getModuleIdxFor? n).get!.toNat
    let (hyps, concl) := splitPi ci.type #[]
    let hf := mergeFlags (hyps.map flags)
    let cf := flags concl
    let bf := match ci with
      | .defnInfo v => flags v.value
      | _ => ""
    let cols := cls.map (fun (_, _, s) => if s.contains n then "1" else "0")
    let tab := "\t"
    let line := tab.intercalate
      ([toString mods[i]!, kindOf ci, toString n] ++ cols ++ [dash hf, dash cf, dash bf, toString hyps.size])
    rows := rows.push (i, toString n, line)
    if (hf ++ cf).toList.contains 'N' && ci matches .thmInfo _ then
      logInfo m!"NICE-THM [{mods[i]!}] hyp={dash hf} concl={dash cf} {n} : {ci.type}"
  let sorted := rows.qsort (fun a b => a.1 < b.1 || (a.1 == b.1 && a.2.1 < b.2.1))
  let header := "# module\tkind\tname\t" ++ "\t".intercalate (roots.map (·.1)) ++ "\thyp\tconcl\tbody\tbinders"
  IO.FS.writeFile outPath (header ++ "\n" ++ "\n".intercalate (sorted.map (·.2.2)).toList ++ "\n")
  logInfo m!"wrote {sorted.size} lines to {outPath.toString}"
