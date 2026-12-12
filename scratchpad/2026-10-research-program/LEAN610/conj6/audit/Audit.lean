import Conj6
import NicenessConjectures.Statements

/-! Audit A6 (independent auditor). Run: `lake env lean Audit.lean` in the package root after `lake build`. -/

set_option pp.all false

-- 1. axioms
#print axioms Conj6.conj6_holds
#print axioms Conj6.T6_holds
#print axioms Conj6.conj6_of_T6
#print axioms Conj6.theta_ok

-- 2. statements as stored
#check @Conj6.conj6_holds
#check @Conj6.T6_holds
#check @Conj6.conj6_of_T6
#print Conj6.conj6_holds
#print Conj6.T6
#check @Conj6.theta_ok

open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let some ci := env.find? ``Conj6.conj6_holds | throwError "missing"
  logInfo m!"type of conj6_holds is literally the constant Niceness.conj6 (no universe args): {ci.type == mkConst ``Niceness.conj6}"
  let some ci2 := env.find? ``Conj6.T6_holds | throwError "missing"
  logInfo m!"type of T6_holds is literally Conj6.T6: {ci2.type == mkConst ``Conj6.T6}"
  match ci with
  | .thmInfo t =>
    logInfo m!"conj6_holds is a theorem whose proof term is literally `conj6_of_T6 T6_holds`: {t.value == mkApp (mkConst ``Conj6.conj6_of_T6) (mkConst ``Conj6.T6_holds)}"
  | _ => logInfo "conj6_holds is not a theorem"
  match ci2 with
  | .thmInfo _ => logInfo m!"T6_holds is a theorem with no hypotheses (type is the closed Prop Conj6.T6)"
  | _ => logInfo "T6_holds is not a theorem"

-- 3. his definitions
#print Niceness.conj6
#print Niceness.Admissible
#print Niceness.I
#print Niceness.lengthRoots
#print Niceness.rootBound
#print Niceness.len
#print Niceness.distinctLetters
#print Niceness.word

-- 4. where every constant of his statement comes from, and the whole `Niceness` namespace
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let modOf (n : Name) : Name :=
    match env.getModuleIdxFor? n with
    | some i => env.header.moduleNames[i.toNat]!
    | none => `«current file»
  -- constants reachable from the type of conj6_holds through definitions, stopping at Mathlib/core
  let mut todo : Array Name := #[``Niceness.conj6]
  let mut seen : NameSet := {}
  let mut out : Array String := #[]
  while h : todo.size > 0 do
    let n := todo.back
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    let m := modOf n
    let isHis := (`NicenessConjectures).isPrefixOf m
    out := out.push s!"{n}  <- {m}"
    if isHis then
      match env.find? n with
      | some ci =>
        let cs := ci.type.getUsedConstants ++ (match ci.value? with | some v => v.getUsedConstants | none => #[])
        for c in cs do
          if !seen.contains c then todo := todo.push c
      | none => pure ()
  logInfo m!"constants reached from Niceness.conj6 (unfolding only his own):\n{String.intercalate "\n" (out.qsort (· < ·)).toList}"
  -- every constant whose name starts with Niceness
  let mut nic : Array String := #[]
  let mut bad : Array String := #[]
  for (n, _) in env.constants.toList do
    if (`Niceness).isPrefixOf n then
      let m := modOf n
      nic := nic.push s!"{n} <- {m}"
      unless (`NicenessConjectures).isPrefixOf m do bad := bad.push s!"{n} <- {m}"
  logInfo m!"Niceness.* constants: {nic.size}; declared outside his modules: {bad.size} {bad}"
  -- every constant declared in a Conj6 module: its name prefix
  let mut c6 : Nat := 0
  let mut odd : Array String := #[]
  for (n, _) in env.constants.toList do
    let m := modOf n
    if (`Conj6).isPrefixOf m then
      c6 := c6 + 1
      unless (`Conj6).isPrefixOf n do odd := odd.push s!"{n} <- {m}"
  logInfo m!"constants declared in Conj6.* modules: {c6}; not in namespace Conj6: {odd.size} {odd.toList.take 40}"
  -- which modules of the environment come from the dependencies other than Mathlib/core
  let mods := env.header.moduleNames.filter fun m =>
    !((`Mathlib).isPrefixOf m || (`Init).isPrefixOf m || (`Lean).isPrefixOf m || (`Std).isPrefixOf m ||
      (`Batteries).isPrefixOf m || (`Aesop).isPrefixOf m || (`Qq).isPrefixOf m || (`ProofWidgets).isPrefixOf m ||
      (`Plausible).isPrefixOf m || (`ImportGraph).isPrefixOf m || (`LeanSearchClient).isPrefixOf m || (`Lake).isPrefixOf m)
  logInfo m!"non-library modules imported: {mods}"

-- 5. toy checks of his definitions (kernel-checked by `decide`)
example : Niceness.rootBound 10 2 3 = 2 := by decide
example : Niceness.Admissible 10 := by unfold Niceness.Admissible; decide
example : ¬ Niceness.Admissible 11 := by unfold Niceness.Admissible; decide   -- 11 % 5 = 1
example : ¬ Niceness.Admissible 7 := by unfold Niceness.Admissible; decide    -- 7 % 4 = 3
example : Nat.digits 10 (69 ^ 2) = [1, 6, 7, 4] := by norm_num
example : Nat.digits 10 (69 ^ 3) = [9, 0, 5, 8, 2, 3] := by norm_num
example : Niceness.word 10 2 3 69 = [1, 6, 7, 4, 9, 0, 5, 8, 2, 3] := by
  simp [Niceness.word]
example : Niceness.distinctLetters 10 69 = 10 := by
  simp [Niceness.distinctLetters, Niceness.word]
example : 69 ∈ Niceness.I 10 := by
  simp only [Niceness.I, Niceness.lengthRoots, Niceness.rootBound, Niceness.len, Finset.mem_filter,
    Finset.mem_range]
  norm_num
-- 47: 47² = 2209, 47³ = 103823 → letters {2,0,9,1,3,8}: 6; lengths 4 + 6 = 10
example : Niceness.distinctLetters 10 47 = 6 := by
  simp [Niceness.distinctLetters, Niceness.word]
example : 47 ∈ Niceness.I 10 := by
  simp only [Niceness.I, Niceness.lengthRoots, Niceness.rootBound, Niceness.len, Finset.mem_filter,
    Finset.mem_range]
  norm_num
-- 50: 2500, 125000 → letters {0,5,2,1}: 4 (zeros counted once, no padding)
example : Niceness.distinctLetters 10 50 = 4 := by
  simp [Niceness.distinctLetters, Niceness.word]
-- 46: 2116 (4 digits), 97336 (5 digits): 9 ≠ 10, so 46 ∉ I 10
example : 46 ∉ Niceness.I 10 := by
  simp only [Niceness.I, Niceness.lengthRoots, Niceness.rootBound, Niceness.len, Finset.mem_filter,
    Finset.mem_range]
  norm_num
-- the size of I 10 (evaluation, not a proof): expect 47..99, i.e. 53 roots
#eval (Niceness.I 10).card
#eval ((Niceness.I 10).filter (fun n => Niceness.distinctLetters 10 n = 10))
#eval ((Niceness.I 10).sup (fun n => Niceness.distinctLetters 10 n))
