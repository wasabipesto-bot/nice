import C6K2.Final21
import C6K2.Final27
/-! Auditor's file for conj6k2-27 (Mathlib scope): statements, axioms, retyped statements against the pinned names,
and the constants reachable from the k = 21 and k = 27 theorems. -/
open Lean Elab Command

set_option pp.fullNames true in
#check @C6K2.witness_27
set_option pp.fullNames true in
#check @C6K2.root_spec_27
set_option pp.fullNames true in
#check @C6K2.witness_21
#check @C6K2.pre_of_parts
#check @C6K2.finA_of_parts
#check @C6K2.sorted2_of_parts
#check @C6K2.changes2_of_parts
#check @C6K2.fin_of_parts
#print C6K2.finA1
#print C6K2.finA2
#print C6K2.finA3
#print C6K2.finA
#print C6K2.sorted2
#print C6K2.changes2

#print axioms C6K2.witness_27
#print axioms C6K2.root_spec_27
#print axioms C6K2.witness_21
#print axioms C6K2.root_spec_21
#print axioms C6K2.chain_sound'
#print axioms C6K2.pre_of_parts
#print axioms C6K2.finA_of_parts
#print axioms C6K2.sorted2_of_parts
#print axioms C6K2.changes2_of_parts
#print axioms C6K2.fin_of_parts

-- retyped against the pinned names
example : ∃ n ∈ Niceness.I (2^27), 3 * 2^27 ≤ 4 * Niceness.distinctLetters (2^27) n := C6K2.witness_27
example : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n := C6K2.witness_21
example : 2^27 ∈ Niceness.powTwoFamily := by
  show ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ 2^27 = 2^k
  exact ⟨27, by norm_num, by norm_num, rfl⟩
example : 2^21 ∈ Niceness.powTwoFamily := by
  show ∃ k, 3 ≤ k ∧ ¬ 4 ∣ k ∧ 2^21 = 2^k
  exact ⟨21, by norm_num, by norm_num, rfl⟩

/-- constants reachable from the type and value of a constant; prints the non-library modules they come from,
the `Niceness.*` names, and whether any `C6K2.Gen.*` constant or `sorryAx` is among them -/
elab "#audit_reach " n:ident : command => do
  let env ← getEnv
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[n.getId]
  while !todo.isEmpty do
    let c := todo.back!
    todo := todo.pop
    if seen.contains c then continue
    seen := seen.insert c
    match env.find? c with
    | some ci =>
      for d in ci.type.getUsedConstants do todo := todo.push d
      match ci.value? (allowOpaque := true) with
      | some v => for d in v.getUsedConstants do todo := todo.push d
      | none => pure ()
    | none => logInfo m!"not found: {c}"
  let lib : List Name := [`Mathlib, `Init, `Std, `Lean, `Batteries, `Aesop, `Qq, `Plausible, `ProofWidgets,
    `ImportGraph, `LeanSearchClient]
  let mut mods : NameMap Nat := {}
  let mut nic : Array Name := #[]
  let mut gen : Array Name := #[]
  let mut total : Nat := 0
  for c in seen.toList do
    total := total + 1
    if (`Niceness).isPrefixOf c then nic := nic.push c
    if (`C6K2.Gen).isPrefixOf c then gen := gen.push c
    match env.getModuleIdxFor? c with
    | some i =>
      let m := env.header.moduleNames[i.toNat]!
      if !lib.contains m.getRoot then mods := mods.insert m (mods.getD m 0 + 1)
    | none => mods := mods.insert `_this_file (mods.getD `_this_file 0 + 1)
  logInfo m!"{n.getId}: {total} reachable constants; sorryAx reachable: {seen.contains ``sorryAx}; C6K2.Gen.*: {gen.toList}; Niceness.*: {(nic.qsort Name.lt).toList}"
  logInfo m!"non-library modules (constants): {mods.toList}"

#audit_reach C6K2.witness_27
#audit_reach C6K2.witness_21
