import F6R

/-! Auditor's file for `conj6r` (2026-12-15). Not part of the package. -/

set_option pp.all false

-- the main statements, in full
#check @F6R.conj6constructive_from36
#check @F6R.main_run
#check @F6R.compile_sound
#check @F6R.prog_runs
#check @F6R.cost_sum
#check @F6R.prog_checks
#check @F6R.loop_cost
#check @F6R.segOK_loop
#check @F6R.ops4
#check @F6R.horner_iter
#check @F6A.conj6_constructive
#check @F6R.powTwoFamilyFrom_sub

-- the same statement with every constant printed by its full name
section
set_option pp.fullNames true
set_option pp.funBinderTypes true
#check @F6R.conj6constructive_from36
#check @Niceness.conj6constructive
end

-- his definitions, and the restricted family
#print Niceness.conj6constructive
#print Niceness.RAM.RunsWithin
#print Niceness.RAM.RunsTo
#print Niceness.RAM.initState
#print Niceness.I
#print Niceness.distinctLetters
#print Niceness.powTwoFamily
#print F6R.powTwoFamilyFrom
#print F6R.prog
#print F6R.K0

-- in which module is each constant of the statement declared
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  for n in [``Niceness.conj6constructive, ``Niceness.RAM.Program, ``Niceness.RAM.RunsWithin,
            ``Niceness.RAM.RunsTo, ``Niceness.RAM.step, ``Niceness.RAM.initState, ``Niceness.RAM.State,
            ``Niceness.I, ``Niceness.lengthRoots, ``Niceness.distinctLetters, ``Niceness.word,
            ``Niceness.powTwoFamily, ``F6R.powTwoFamilyFrom, ``F6R.prog, ``F6R.K0, ``F6A.root] do
    match env.getModuleIdxFor? n with
    | some idx => IO.println s!"{n} : {env.header.moduleNames[idx.toNat]!}"
    | none => IO.println s!"{n} : (this file)"

-- no constant declared by an F6R module lies outside namespace `F6R`
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut cnt := 0
  let mut bad : Array Name := #[]
  for (n, _) in env.constants.map₁.toList do
    match env.getModuleIdxFor? n with
    | some idx =>
      let mod := env.header.moduleNames[idx.toNat]!
      if (`F6R).isPrefixOf mod then
        cnt := cnt + 1
        unless (`F6R).isPrefixOf n || (`_private.F6R).isPrefixOf n do bad := bad.push n
    | none => pure ()
  IO.println s!"constants declared in F6R modules: {cnt}; outside namespace F6R: {bad}"

/-- the auditor's own transcription of `Niceness.conj6constructive` (text copied from `Statements.lean`),
with `powTwoFamily` replaced by `F6R.powTwoFamilyFrom 36` and nothing else changed -/
theorem audit_restatement :
    ∃ p : Niceness.RAM.Program, ∃ C k : ℕ, ∀ b ∈ F6R.powTwoFamilyFrom 36,
      Niceness.RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)) :=
  F6R.conj6constructive_from36

/-- the restricted family, literally -/
theorem audit_family_def :
    F6R.powTwoFamilyFrom 36 = {b : ℕ | ∃ k, 36 ≤ k ∧ ¬ 4 ∣ k ∧ b = 2 ^ k} := rfl

/-- the pinned statement implies the restricted one (so the restricted one is weaker) -/
theorem audit_pinned_implies : Niceness.conj6constructive →
    ∃ p : Niceness.RAM.Program, ∃ C k : ℕ, ∀ b ∈ F6R.powTwoFamilyFrom 36,
      Niceness.RAM.RunsWithin p [b] (C * (b : ℝ) ^ k)
        (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)) := by
  rintro ⟨p, C, k, h⟩
  exact ⟨p, C, k, fun b hb => h b (F6R.powTwoFamilyFrom_sub (by norm_num) hb)⟩

/-- the witnesses: the program `F6R.prog`, the constant 5190, the exponent 3 -/
theorem audit_witnesses : ∀ b ∈ F6R.powTwoFamilyFrom 36,
    Niceness.RAM.RunsWithin F6R.prog [b] (5190 * (b : ℝ) ^ 3)
      (fun t => t.mem 0 ∈ Niceness.I b ∧ 3 * b ≤ 4 * Niceness.distinctLetters b (t.mem 0)) := by
  rintro b ⟨k, hk, h4, rfl⟩
  obtain ⟨t, c, hr, hroot, hc⟩ := F6R.prog_runs k hk h4
  refine ⟨t, c, hr, ?_, ?_⟩
  · show t.mem 0 ∈ Niceness.I (2 ^ k) ∧ 3 * 2 ^ k ≤ 4 * Niceness.distinctLetters (2 ^ k) (t.mem 0)
    rw [hroot]; exact F6A.conj6_constructive k hk h4
  · rw [F6R.K0_eq] at hc; exact_mod_cast hc

/-- non-vacuity: members, and the family is infinite -/
example : 2 ^ 37 ∈ F6R.powTwoFamilyFrom 36 := ⟨37, by norm_num, by norm_num, rfl⟩
example : 2 ^ 38 ∈ F6R.powTwoFamilyFrom 36 := ⟨38, by norm_num, by norm_num, rfl⟩
example : 2 ^ 39 ∈ F6R.powTwoFamilyFrom 36 := ⟨39, by norm_num, by norm_num, rfl⟩
example : 2 ^ 36 ∉ F6R.powTwoFamilyFrom 36 := by
  rintro ⟨k, -, h4, hk⟩
  have : k = 36 := Nat.pow_right_injective (le_refl 2) hk.symm
  subst this; exact h4 (by norm_num)
theorem audit_infinite : (F6R.powTwoFamilyFrom 36).Infinite := by
  refine Set.infinite_of_forall_exists_gt (fun n => ⟨2 ^ (4 * n + 37), ⟨4 * n + 37, by omega, by omega, rfl⟩, ?_⟩)
  calc n < 2 ^ n := Nat.lt_two_pow_self
    _ ≤ 2 ^ (4 * n + 37) := Nat.pow_le_pow_right (by norm_num) (by omega)

-- the program is a closed term of 273 instructions
example : F6R.prog.length = 273 := by decide +kernel
#eval F6R.prog.length
theorem audit_K0 : F6R.K0 = 5190 := F6R.K0_eq

#print axioms F6R.conj6constructive_from36
#print axioms F6R.main_run
#print axioms F6R.compile_sound
#print axioms F6R.prog_runs
#print axioms F6R.cost_sum
#print axioms F6R.prog_checks
#print axioms F6R.loop_cost
#print axioms F6R.segOK_loop
#print axioms F6R.ops4
#print axioms F6R.horner_iter
#print axioms F6A.conj6_constructive
#print axioms F6R.powTwoFamilyFrom_sub
#print axioms F6R.prog
#print axioms audit_restatement
#print axioms audit_pinned_implies
#print axioms audit_witnesses
#print axioms audit_infinite
