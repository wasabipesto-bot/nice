import Conj6Full.Main
/-! Auditor's file for conj6full: the final statement, the pinned constant, the axioms of the final theorem and of
every theorem it consumes, the statements of the nineteen consumed facts, and where the reachable constants come
from (module names; the shell resolves them over the search path). -/
open Lean Elab Command

set_option pp.fullNames true in
#check @Conj6Full.conj6constructive
set_option pp.fullNames true in
#print Niceness.conj6constructive
set_option pp.fullNames true in
#print Niceness.RAM.RunsWithin
set_option pp.fullNames true in
#print Niceness.powTwoFamily
#guard_expr type_of% Conj6Full.conj6constructive =ₛ Niceness.conj6constructive

#print axioms Conj6Full.conj6constructive
#print axioms Conj6Full.small29
#print axioms Conj6Full.witness_9
#print axioms Conj6Full.witness_10
#print axioms F6P.conj6constructive_of_small29
#print axioms F6W.witness_3
#print axioms F6W.witness_5
#print axioms F6W.witness_6
#print axioms F6W.witness_7
#print axioms Lumen.Small.output512
#print axioms Lumen.Small.output1024
#print axioms F6W.witness_11
#print axioms F6W.witness_13
#print axioms F6W.witness_14
#print axioms F6W.witness_15
#print axioms C6K.witness_17
#print axioms C6K.witness_18
#print axioms C6K.witness_19
#print axioms C6K2.witness_21
#print axioms C6K2.witness_22
#print axioms C6K2.witness_23
#print axioms C6K2.witness_25
#print axioms C6K2.witness_26
#print axioms C6K2.witness_27

set_option pp.fullNames true in
#check @F6P.conj6constructive_of_small29
set_option pp.fullNames true in
#check @Lumen.Small.output512
set_option pp.fullNames true in
#check @Lumen.Small.output1024
-- each consumed fact, retyped by the auditor at its own exponent
example : ∃ n ∈ Niceness.I (2^3), 3 * 2^3 ≤ 4 * Niceness.distinctLetters (2^3) n := F6W.witness_3
example : ∃ n ∈ Niceness.I (2^5), 3 * 2^5 ≤ 4 * Niceness.distinctLetters (2^5) n := F6W.witness_5
example : ∃ n ∈ Niceness.I (2^6), 3 * 2^6 ≤ 4 * Niceness.distinctLetters (2^6) n := F6W.witness_6
example : ∃ n ∈ Niceness.I (2^7), 3 * 2^7 ≤ 4 * Niceness.distinctLetters (2^7) n := F6W.witness_7
example : ∃ n ∈ Niceness.I (2^9), 3 * 2^9 ≤ 4 * Niceness.distinctLetters (2^9) n := Conj6Full.witness_9
example : ∃ n ∈ Niceness.I (2^10), 3 * 2^10 ≤ 4 * Niceness.distinctLetters (2^10) n := Conj6Full.witness_10
example : ∃ n ∈ Niceness.I (2^11), 3 * 2^11 ≤ 4 * Niceness.distinctLetters (2^11) n := F6W.witness_11
example : ∃ n ∈ Niceness.I (2^13), 3 * 2^13 ≤ 4 * Niceness.distinctLetters (2^13) n := F6W.witness_13
example : ∃ n ∈ Niceness.I (2^14), 3 * 2^14 ≤ 4 * Niceness.distinctLetters (2^14) n := F6W.witness_14
example : ∃ n ∈ Niceness.I (2^15), 3 * 2^15 ≤ 4 * Niceness.distinctLetters (2^15) n := F6W.witness_15
example : ∃ n ∈ Niceness.I (2^17), 3 * 2^17 ≤ 4 * Niceness.distinctLetters (2^17) n := C6K.witness_17
example : ∃ n ∈ Niceness.I (2^18), 3 * 2^18 ≤ 4 * Niceness.distinctLetters (2^18) n := C6K.witness_18
example : ∃ n ∈ Niceness.I (2^19), 3 * 2^19 ≤ 4 * Niceness.distinctLetters (2^19) n := C6K.witness_19
example : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n := C6K2.witness_21
example : ∃ n ∈ Niceness.I (2^22), 3 * 2^22 ≤ 4 * Niceness.distinctLetters (2^22) n := C6K2.witness_22
example : ∃ n ∈ Niceness.I (2^23), 3 * 2^23 ≤ 4 * Niceness.distinctLetters (2^23) n := C6K2.witness_23
example : ∃ n ∈ Niceness.I (2^25), 3 * 2^25 ≤ 4 * Niceness.distinctLetters (2^25) n := C6K2.witness_25
example : ∃ n ∈ Niceness.I (2^26), 3 * 2^26 ≤ 4 * Niceness.distinctLetters (2^26) n := C6K2.witness_26
example : ∃ n ∈ Niceness.I (2^27), 3 * 2^27 ≤ 4 * Niceness.distinctLetters (2^27) n := C6K2.witness_27
-- the pinned constant, written out in full by the auditor (Statements.lean of rev 7eb2feab, lines 152-155)
example : Niceness.conj6constructive ↔
    ∃ p : Niceness.RAM.Program, ∃ C k : ℕ, ∀ b ∈ Niceness.powTwoFamily,
      Niceness.RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)) := Iff.rfl

/-- constants reachable from the type and value of a constant, grouped by non-library module -/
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
  let mut total : Nat := 0
  let mut nic : Array Name := #[]
  for c in seen.toList do
    total := total + 1
    if (`Niceness).isPrefixOf c then nic := nic.push c
    match env.getModuleIdxFor? c with
    | some i =>
      let m := env.header.moduleNames[i.toNat]!
      if !lib.contains m.getRoot then mods := mods.insert m (mods.getD m 0 + 1)
    | none => mods := mods.insert `_this_file (mods.getD `_this_file 0 + 1)
  logInfo m!"{n.getId}: {total} reachable constants; sorryAx reachable: {seen.contains ``sorryAx}; Niceness.*: {(nic.qsort Name.lt).toList}"
  logInfo m!"non-library modules (constants reached): {mods.toList}"

/-- every imported module outside the libraries, one per line (for the shell's path resolution) -/
elab "#audit_mods" : command => do
  let env ← getEnv
  let lib : List Name := [`Mathlib, `Init, `Std, `Lean, `Batteries, `Aesop, `Qq, `Plausible, `ProofWidgets,
    `ImportGraph, `LeanSearchClient]
  for m in env.header.moduleNames do
    if !lib.contains m.getRoot then IO.println s!"[mod] {m}"

#audit_reach Conj6Full.conj6constructive
#audit_mods
