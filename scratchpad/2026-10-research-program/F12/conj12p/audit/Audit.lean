import F12

set_option pp.all false

/-! Auditor's file (not part of the package). -/

#check @F12.conj12_prime
#print axioms F12.conj12_prime

-- His statement, verbatim from NicenessConjectures/Statements.lean
#print Niceness.conj12
#print Niceness.Nice
#print Niceness.Pandigital
#print Niceness.word

/-- Corollary: `Niceness.conj12` in its literal shape, with the two extra hypotheses
`16777216 ≤ b` and `Nat.Prime (b - 1)` inserted after `2 ≤ b`. -/
theorem audit_conj12_large_prime : ∀ b n u v a c : ℕ, 2 ≤ b → 16777216 ≤ b → Nat.Prime (b - 1) →
    1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69 := by
  intro b n u v a c _ hB hp hu hv hac ha0 hab hcb hd hn
  exact absurd hn (F12.conj12_prime b n u v a c hB hp hu hv hac ha0 hab hcb hd)

#check @audit_conj12_large_prime
#print axioms audit_conj12_large_prime

-- The same corollary as an instance of `Niceness.conj12` restricted by a predicate on b:
theorem audit_conj12_restricted :
    ∀ b, 16777216 ≤ b → Nat.Prime (b - 1) → ∀ n u v a c : ℕ, 2 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
      a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a →
      Niceness.Nice b n → b = 10 ∧ n = 69 :=
  fun b hB hp n u v a c h2 => audit_conj12_large_prime b n u v a c h2 hB hp
#print axioms audit_conj12_restricted

-- every constant in the type of `F12.conj12_prime`, with the module that declares it
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let some ci := env.find? ``F12.conj12_prime | throwError "missing"
  for c in ci.type.getUsedConstants do
    let mod := match env.getModuleIdxFor? c with
      | some i => toString (env.header.moduleNames[i.toNat]!)
      | none => "(this file)"
    logInfo m!"{c}  <-  {mod}"

-- every declaration whose module is in the package F12 but whose name is not under `F12.`
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let mut n : Nat := 0
  let mut outside : Array Name := #[]
  for (c, _) in env.constants.toList do
    if let some i := env.getModuleIdxFor? c then
      let mod := env.header.moduleNames[i.toNat]!
      if mod.getRoot == `F12 then
        n := n + 1
        unless (`F12).isPrefixOf c || (c.isInternal && (`F12).isPrefixOf c.getPrefix) do
          outside := outside.push c
  logInfo m!"declarations from F12 modules: {n}; not under F12.: {outside.size}"
  for c in outside do logInfo m!"  outside: {c}"
