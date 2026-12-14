import F6A

/-! Auditor's file for `conj6a` (2026-12-14). Not part of the package. -/

set_option pp.all false

-- the main statements, in full
#check @F6A.conj6_constructive
#check @F6A.conj6_family
#check @F6A.theoremT
#check @F6A.family_root

-- his statements, for the comparison
#print Niceness.conj6
#print Niceness.conj6constructive
#print Niceness.I
#print Niceness.lengthRoots
#print Niceness.rootBound
#print Niceness.len
#print Niceness.distinctLetters
#print Niceness.word
#print Niceness.powTwoFamily
#print Niceness.Admissible

-- the package's root, in full
#print F6A.root
#print F6A.cstar
#print F6A.jj

/-- the auditor's corollary: existence of a 3/4-diverse root for every admissible `k ≥ 36` -/
theorem audit_cor : ∀ k : ℕ, 36 ≤ k → ¬ 4 ∣ k →
    ∃ n ∈ Niceness.I (2 ^ k), 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) n :=
  fun k hk h4 => ⟨F6A.root k, (F6A.conj6_constructive k hk h4).1, (F6A.conj6_constructive k hk h4).2⟩

/-- the auditor's own transcription of `Niceness.conj6` with `Admissible b` replaced by
`b ∈ powTwoFamily` (text copied from `Statements.lean`, only that clause changed) -/
theorem audit_family_restatement : ∃ θ : ℝ, 1 - Real.exp (-1) < θ ∧ ∃ B : ℕ, ∀ b : ℕ, B ≤ b →
    b ∈ Niceness.powTwoFamily → ∃ n ∈ Niceness.I b, θ * b ≤ Niceness.distinctLetters b n :=
  F6A.conj6_family

#print axioms F6A.conj6_constructive
#print axioms F6A.conj6_family
#print axioms F6A.theoremT
#print axioms F6A.family_root
#print axioms audit_cor
#print axioms audit_family_restatement

-- `root` is computable: evaluate and compare with the auditor's Python (`pyref.out`)
#eval F6A.root 5   -- Python: 2015363186
#eval F6A.root 6   -- Python: 54911345421414907772929
#eval F6A.root 7   -- Python: 282870718902121598012486792002571145888366431827934091
#eval F6A.root 14 % 1000000007   -- Python: 956918827
#eval F6A.root 15 % 1000000007   -- Python: 808459940
#eval F6A.root 18 % 1000000007   -- Python: 704632316
#eval F6A.root 19 % 1000000007   -- Python: 666547007
-- parameters at k = 37, 38, 39, 41, 42 (j, m, s, V, v0, a, c); Python in pyref.out
#eval [37, 38, 39, 41, 42].map (fun k => (F6A.jj k, F6A.mm k, F6A.ss k, F6A.VV k, F6A.v0 k, F6A.aa k, F6A.cc k))

-- no constant declared by an F6A module lies outside namespace `F6A`
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut cnt := 0
  let mut bad : Array Name := #[]
  for (n, _) in env.constants.map₁.toList do
    match env.getModuleIdxFor? n with
    | some idx =>
      let mod := env.header.moduleNames[idx.toNat]!
      if (`F6A).isPrefixOf mod then
        cnt := cnt + 1
        unless (`F6A).isPrefixOf n do bad := bad.push n
    | none => pure ()
  IO.println s!"constants declared in F6A modules: {cnt}; outside namespace F6A: {bad}"
