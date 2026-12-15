import Check
/-! conj6k2 audit, Part 1 step 4 and extra checks 2, 5, 6 (auditor's file, not part of the package). -/
open Lean Elab Command

set_option pp.all false
set_option pp.fullNames true

#check @C6K2.witness_21
#check @C6K2.witness_22
#check @C6K2.witness_23
#check @C6K2.witness_25
#check @C6K2.root_spec_21
#check @C6K2.root_spec_22
#check @C6K2.root_spec_23
#check @C6K2.root_spec_25
#check @C6K2.chain_sound
#check @C6K2.chain_sound'
#check @witness_21
#check @witness_25

#print axioms C6K2.witness_21
#print axioms C6K2.witness_22
#print axioms C6K2.witness_23
#print axioms C6K2.witness_25
#print axioms C6K2.root_spec_21
#print axioms C6K2.root_spec_22
#print axioms C6K2.root_spec_23
#print axioms C6K2.root_spec_25
#print axioms C6K2.chain_sound
#print axioms C6K2.chain_sound'
#print axioms witness_21
#print axioms witness_22
#print axioms witness_23
#print axioms witness_25

-- every kernel-checked theorem of the K modules
#print axioms C6K2.L21.hp
#print axioms C6K2.L21.hw1
#print axioms C6K2.L21.hs1
#print axioms C6K2.L21.hf
#print axioms C6K2.L22.hp
#print axioms C6K2.L22.hw1
#print axioms C6K2.L22.hs1
#print axioms C6K2.L22.hs2
#print axioms C6K2.L22.hf
#print axioms C6K2.L23.hp
#print axioms C6K2.L23.hw1
#print axioms C6K2.L23.hw2
#print axioms C6K2.L23.hw3
#print axioms C6K2.L23.hs1
#print axioms C6K2.L23.hs2
#print axioms C6K2.L23.hs3
#print axioms C6K2.L23.hs4
#print axioms C6K2.L23.hf
#print axioms C6K2.L25.hp
#print axioms C6K2.L25.hw1
#print axioms C6K2.L25.hw2
#print axioms C6K2.L25.hw3
#print axioms C6K2.L25.hw4
#print axioms C6K2.L25.hw5
#print axioms C6K2.L25.hs1
#print axioms C6K2.L25.hs2
#print axioms C6K2.L25.hs3
#print axioms C6K2.L25.hs4
#print axioms C6K2.L25.hs5
#print axioms C6K2.L25.hs6
#print axioms C6K2.L25.hs7
#print axioms C6K2.L25.hs8
#print axioms C6K2.L25.hs9
#print axioms C6K2.L25.hs10
#print axioms C6K2.L25.hs11
#print axioms C6K2.L25.hs12
#print axioms C6K2.L25.hs13
#print axioms C6K2.L25.hs14
#print axioms C6K2.L25.hs15
#print axioms C6K2.L25.hs16
#print axioms C6K2.L25.hs17
#print axioms C6K2.L25.hf

-- the statements retyped against the pinned names, closed by the package's theorems
example : ∃ n ∈ Niceness.I (2^21), 3 * 2^21 ≤ 4 * Niceness.distinctLetters (2^21) n := C6K2.witness_21
example : ∃ n ∈ Niceness.I (2^22), 3 * 2^22 ≤ 4 * Niceness.distinctLetters (2^22) n := C6K2.witness_22
example : ∃ n ∈ Niceness.I (2^23), 3 * 2^23 ≤ 4 * Niceness.distinctLetters (2^23) n := C6K2.witness_23
example : ∃ n ∈ Niceness.I (2^25), 3 * 2^25 ≤ 4 * Niceness.distinctLetters (2^25) n := C6K2.witness_25
example : (2^21 : ℕ) ∈ Niceness.powTwoFamily := ⟨21, by norm_num, by norm_num, rfl⟩
example : (2^22 : ℕ) ∈ Niceness.powTwoFamily := ⟨22, by norm_num, by norm_num, rfl⟩
example : (2^23 : ℕ) ∈ Niceness.powTwoFamily := ⟨23, by norm_num, by norm_num, rfl⟩
example : (2^25 : ℕ) ∈ Niceness.powTwoFamily := ⟨25, by norm_num, by norm_num, rfl⟩
-- the shape of the sister package's statement, for comparison (C6K.witness_17 is not imported here):
-- ∃ n ∈ Niceness.I (2 ^ 17), 3 * 2 ^ 17 ≤ 4 * Niceness.distinctLetters (2 ^ 17) n

/-- Constants reachable from the type and value of `n` (transitively), filtered to a prefix. -/
def reach (env : Environment) (start : Name) : NameSet := Id.run do
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[start]
  let mut fuel := 2000000
  while h : todo.size > 0 do
    if fuel = 0 then break
    fuel := fuel - 1
    let n := todo.back
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    match env.find? n with
    | some ci =>
      for c in ci.type.getUsedConstants do
        unless seen.contains c do todo := todo.push c
      if let some v := ci.value? (allowOpaque := true) then
        for c in v.getUsedConstants do
          unless seen.contains c do todo := todo.push c
    | none => pure ()
  return seen

elab "#reachC6K2 " n:ident : command => do
  let env ← getEnv
  let s := reach env n.getId
  let c6 := s.toList.filter fun m => (`C6K2).isPrefixOf m
  let ni := s.toList.filter fun m => (`Niceness).isPrefixOf m
  logInfo m!"{n.getId}: {s.size} constants reachable; C6K2.*: {c6.length}; root26 reachable: {s.contains `C6K2.root26}; C6K2.Gen.* reachable: {c6.any fun m => (`C6K2.Gen).isPrefixOf m}; Niceness.*: {ni.toArray.qsort Name.lt}"

#reachC6K2 C6K2.witness_21
#reachC6K2 C6K2.witness_22
#reachC6K2 C6K2.witness_23
#reachC6K2 C6K2.witness_25
#reachC6K2 witness_25

/-- Constants in the TYPE of a declaration (not transitively). -/
elab "#typeConsts " n:ident : command => do
  let some ci := (← getEnv).find? n.getId | throwError "unknown"
  logInfo m!"{n.getId} type mentions: {ci.type.getUsedConstants}"

#typeConsts C6K2.witness_25
#typeConsts C6K2.root_spec_25
#typeConsts C6K2.chain_sound
