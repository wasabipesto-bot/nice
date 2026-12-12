import Conj10

/-! Independent audit of `conj10` (auditor A10). -/

set_option pp.all false

-- 1. axioms and the exact type
#print axioms Conj10.conj10_holds
#print axioms Conj10.main10
#check @Conj10.conj10_holds
set_option pp.fullNames true in
#check @Conj10.conj10_holds

-- the type is syntactically the constant `Niceness.conj10` (not merely defeq)
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let some ci := env.find? ``Conj10.conj10_holds | throwError "missing"
  logInfo m!"type expr: {repr ci.type}  isConst Niceness.conj10: {ci.type == mkConst ``Niceness.conj10}"

-- 2. his statement and every definition it unfolds to
#print Niceness.conj10
#print Niceness.powTwoFamily
#print Niceness.A
#print Niceness.I
#print Niceness.sieveRoots
#print Niceness.lengthRoots
#print Niceness.rootBound
#print Niceness.DigitSumOK
#print Niceness.lowHalfCount
#print Niceness.word
#print Niceness.len

-- 3. in which module each constant is declared
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  for n in [``Niceness.conj10, ``Niceness.powTwoFamily, ``Niceness.A, ``Niceness.I,
      ``Niceness.sieveRoots, ``Niceness.lengthRoots, ``Niceness.rootBound,
      ``Niceness.DigitSumOK, ``Niceness.lowHalfCount, ``Niceness.word, ``Niceness.len,
      ``Conj10.conj10_holds, ``Conj10.main10] do
    match env.getModuleIdxFor? n with
    | some i => IO.println s!"{n} : {env.header.moduleNames[i.toNat]!}"
    | none => IO.println s!"{n} : (current file)"

-- 4. every constant in the namespace `Niceness` and the module that declares it:
--    none may come from a module of Conj10, WeylTop or DigitSum*
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut bad := 0
  let mut total := 0
  for (n, _) in env.constants.toList do
    if (`Niceness).isPrefixOf n then
      total := total + 1
      match env.getModuleIdxFor? n with
      | some i =>
        let m := env.header.moduleNames[i.toNat]!
        unless (`NicenessConjectures).isPrefixOf m do
          bad := bad + 1; IO.println s!"FOREIGN: {n} in {m}"
      | none => bad := bad + 1; IO.println s!"FOREIGN: {n} in current file"
  IO.println s!"Niceness.* constants: {total}, declared outside NicenessConjectures.*: {bad}"

-- also no namespace like Conj10.Niceness / WeylTop.Niceness / DigitSum.Niceness that could capture
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut hits := 0
  for (n, _) in env.constants.toList do
    let s := n.toString
    if (s.splitOn ".Niceness.").length > 1 then
      hits := hits + 1; IO.println s!"suspicious: {n}"
  IO.println s!"names containing `.Niceness.` inside another namespace: {hits}"

-- 5. toy checks of his definitions (b = 8); Python by hand: I 8 = [16..22], A 8 = {20, 21},
--    the balanced subset = {21}; lowHalfCount 8 19 = 5, lowHalfCount 8 21 = 4
#eval (Niceness.I 8).sort (· ≤ ·)
#eval (Niceness.A 8).sort (· ≤ ·)
#eval ((Niceness.A 8).filter (fun n => Niceness.lowHalfCount 8 n = 8 / 2)).sort (· ≤ ·)
#eval Niceness.rootBound 8 2 3
example : Niceness.lowHalfCount 8 19 = 5 := by
  simp [Niceness.lowHalfCount, Niceness.word]
example : Niceness.lowHalfCount 8 21 = 4 := by
  simp [Niceness.lowHalfCount, Niceness.word]
example : Niceness.word 8 2 3 21 = [1, 7, 6, 5, 5, 0, 2, 2] := by
  simp [Niceness.word]
example : (Niceness.I 8).card = 7 := by decide +kernel
example : (Niceness.A 8) = {20, 21} := by decide +kernel
example : ((Niceness.A 8).filter (fun n => Niceness.lowHalfCount 8 n = 8 / 2)) = {21} := by
  decide +kernel
-- 2^80000 itself is not in the family (4 ∣ 80000); the first member ≥ 2^80000 is 2^80001
example : ¬ (4 ∣ 80000) → False := fun h => h (by norm_num)
example : (2 : ℕ) ^ 80001 ∈ Niceness.powTwoFamily := ⟨80001, by norm_num, by norm_num, rfl⟩
example : (2 : ℕ) ^ 80002 ∈ Niceness.powTwoFamily := ⟨80002, by norm_num, by norm_num, rfl⟩

-- 6. the package main theorem, the bridge and the lower bound on |A b| (non-vacuity)
#check @Conj10.main10
#check @Conj10.I_structure
#check @Conj10.card_cong_lower
#check @Conj10.lowHalfCount_eq
#check @Conj10.digitSumOK_iff
