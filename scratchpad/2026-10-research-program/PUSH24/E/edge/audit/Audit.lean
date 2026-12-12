import Edge

/-! Auditor's file (not part of the package). Run in the audit checkout: `lake env lean Audit.lean`. -/

set_option pp.all false

-- 1. axioms
#print axioms Edge.E1
#print axioms Edge.E1_block
#print axioms Edge.card_excE_le
#print axioms Edge.fibre_lln
#print axioms Edge.LLN
#print axioms Edge.almost_all_lower
#print axioms Edge.theta_holds
#print axioms Edge.theta_I
#print axioms Edge.conj6_theta
#print axioms Edge.E3
#print axioms Edge.LLN_cov
#print axioms Edge.distinct_vs_missing
#print axioms Edge.card_block_fibres
#print axioms Edge.joint_countK
#print axioms Edge.count_avoid
#print axioms Edge.fibre_var

-- 2. statements
#check @Edge.E1
#check @Edge.E1_block
#check @Edge.card_excE_le
#check @Edge.fibre_lln
#check @Edge.LLN
#check @Edge.almost_all_lower
#check @Edge.theta_holds
#check @Edge.theta_I
#check @Edge.conj6_theta
#check @Edge.E3
#print Edge.excE
#print Edge.lamE
#print Edge.kapE
#print Edge.famE
#print Edge.posE
#print Edge.ResK
#print Edge.resWK
#print Edge.GoodFibre
#print Edge.missing
#print Edge.dg
#print Edge.midE
#print Edge.Theta
#print Niceness.I
#print Niceness.distinctLetters
#print Niceness.Admissible
#print Niceness.conj6

-- 3. provenance and shadowing
open Lean Elab Command in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let modOf (n : Name) : Name :=
    match env.getModuleIdxFor? n with
    | some i => env.header.moduleNames[i.toNat]!
    | none => `this_file
  let mut nic : Nat := 0
  let mut bad : Array String := #[]
  for (n, _) in env.constants.toList do
    if (`Niceness).isPrefixOf n then
      nic := nic + 1
      unless (`NicenessConjectures).isPrefixOf (modOf n) do bad := bad.push s!"{n} <- {modOf n}"
  logInfo m!"Niceness.* constants: {nic}; declared outside his modules: {bad.size} {bad}"
  let mut ce : Nat := 0
  let mut odd : Array String := #[]
  let mut nonroot : Array Name := #[]
  for (n, _) in env.constants.toList do
    if (`Edge).isPrefixOf (modOf n) then
      ce := ce + 1
      unless (`Edge).isPrefixOf n do odd := odd.push s!"{n} <- {modOf n}"
    let comps := n.components
    if comps.length > 1 && comps.tail.any (· == `Niceness) then nonroot := nonroot.push n
  logInfo m!"constants declared in Edge.* modules: {ce}; outside namespace Edge: {odd.size} {odd.toList.take 40}"
  logInfo m!"constants with a non-root `Niceness` component: {nonroot.size} {nonroot.toList.take 20}"
  for (nm, mo) in [(``Niceness.I, 0), (``Niceness.distinctLetters, 0), (``Niceness.Admissible, 0),
      (``Niceness.len, 0), (``Niceness.word, 0), (``Conj6.LL, 0), (``Conj6.numE, 0), (``Conj6.Freq, 0),
      (``Conj6.Wt, 0), (``Conj6.T6, 0), (``DigitSum.digit, 0)] do
    let _ := mo
    logInfo m!"{nm} <- {modOf nm}"

-- 4. non-vacuity of E1 in Lean: at every b ≥ 2^100, j = ρ = σ = 1, s = 0, T = λ + κ, the one-position
-- set J = {(2, 2λ)} satisfies every hypothesis, some residue is outside `excE`, and E1 then gives a
-- two-sided estimate with error 2·b^T/b² against the main term b^T/b.
set_option maxRecDepth 20000 in
open Classical Finset in
theorem audit_E1_instance {b : ℕ} (hb : 2 ^ 100 ≤ b) :
    ∃ n₀ : ℕ, ∀ v : ℕ, v < b →
      |(((range (b ^ (Edge.lamE b 1 1 1 + Edge.kapE 1 1))).filter
          (fun x => ∀ p ∈ ({(2, 2 * Edge.lamE b 1 1 1)} : Finset (ℕ × ℕ)),
            (n₀ + x * b ^ 0) ^ p.1 / b ^ p.2 % b = v)).card : ℝ)
        - (b : ℝ) ^ (Edge.lamE b 1 1 1 + Edge.kapE 1 1) / (b : ℝ) ^ 1|
      ≤ 2 * (b : ℝ) ^ (Edge.lamE b 1 1 1 + Edge.kapE 1 1) / (b : ℝ) ^ (1 + 1) := by
  have hb0 : b ≠ 0 := by have : 0 < 2 ^ 100 := by positivity
                         omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := (Edge.big_ell2 _ hl).trans (Nat.pow_log_le_self 2 hb0)
  have hlam : Edge.lamE b 1 1 1 = 218 * (Nat.log 2 b + 1) := by unfold Edge.lamE; ring
  have hkap : Edge.kapE 1 1 = 105 := rfl
  have hE := Edge.card_excE_le hb 1 1 1
  have hlt : (Edge.excE b 1 1 1).card < (range (b ^ Edge.lamE b 1 1 1)).card := by
    rw [card_range]
    have hpos : 0 < (Edge.excE b 1 1 1).card ∨ (Edge.excE b 1 1 1).card = 0 := by omega
    rcases hpos with h | h
    · have : (Edge.excE b 1 1 1).card * 2 ≤ (Edge.excE b 1 1 1).card * b ^ 1 :=
        Nat.mul_le_mul_left _ (by simpa using (le_trans (by norm_num) hb : 2 ≤ b))
      omega
    · rw [h]; exact pow_pos (by omega) _
  obtain ⟨a, ha, hna⟩ := exists_mem_notMem_of_card_lt_card hlt
  rw [mem_range] at ha
  refine ⟨a, fun v hv => ?_⟩
  have hq : Nat.log 2 b + 1 ≤ (Nat.log 2 b + 1) ^ 2 := by nlinarith
  have key := Edge.E1 hb 1 1 1 (s := 0) (T := Edge.lamE b 1 1 1 + Edge.kapE 1 1) (n₀ := a)
    {(2, 2 * Edge.lamE b 1 1 1)} (by simp)
    (by intro p hp; simp at hp; subst hp; simp)
    (by intro p hp; simp at hp; subst hp; simp)
    (by intro p hp _; simp at hp; subst hp; simp only; rw [hkap]; omega)
    (by intro p hp h3; simp at hp; subst hp; simp at h3)
    (by intro p hp; simp at hp; subst hp; simp only; rw [hlam]; omega)
    (by omega) (by rw [Nat.mod_eq_of_lt ha]; exact hna) (fun _ => v) (by intro _ _; exact hv)
  convert key using 4 <;> simp
#print axioms audit_E1_instance
#check @Niceness.len.eq_1

-- 5. small evaluations of his definitions (b ≡ 1 mod 5 has no roots at b = 6, 11)
#eval (Niceness.I 6).card
#eval (Niceness.I 11).card
#eval (Niceness.I 10).card
