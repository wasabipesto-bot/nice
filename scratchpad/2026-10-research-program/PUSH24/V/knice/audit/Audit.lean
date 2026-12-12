import KNice5

/-! Independent audit of `knice` (auditor, 2026-12-12). Not part of the package. -/

set_option pp.all false

open Finset

-- 1. axioms of the claimed theorems and of the named intermediate ones
#print axioms KNice5.feasible_iff
#print axioms KNice5.feasible_iff_six
#print axioms KNice5.knice_feasible
#print axioms KNice5.len_sum_mod5
#print axioms KNice5.theoremV
#print axioms KNice5.theoremV_all
#print axioms KNice5.theoremV_class
#print axioms KNice5.reductionR
#print axioms KNice5.conj5_of_minor
#print axioms KNice5.kernel_compare
#print axioms KNice5.model_lower
#print axioms KNice5.grid_decomp
#print axioms KNice5.loc_F
#print axioms KNice5.compare_fixed
#print axioms KNice5.inversionR
#print axioms KNice5.major0_lower
#print axioms KNice5.hypR_of_large
#print axioms KNice5.Ak_nonempty

-- 2. full statements
set_option pp.fullNames true in
#check @KNice5.feasible_iff
#check @KNice5.feasible_iff_six
#check @KNice5.knice_feasible
#check @KNice5.len_sum_mod5
set_option pp.fullNames true in
#check @KNice5.theoremV
#check @KNice5.theoremV_all
#check @KNice5.theoremV_class
set_option pp.fullNames true in
#check @KNice5.reductionR
set_option pp.fullNames true in
#check @KNice5.conj5_of_minor
#check @KNice5.inversionR
#check @KNice5.grid_decomp
#check @KNice5.major0_lower

-- 3. definitions the statements use
#print KNice5.MinorArcBound
#print KNice5.Ak
#print KNice5.gridR
#print KNice5.chiA
#print KNice5.FR
#print KNice5.Minor
#print KNice5.Major0
#print KNice5.cnt
#print KNice5.GV
#print KNice5.DeltaT
#print WeylTop.distInt
#print WeylTop.ee
#print Niceness.KNice
#print Niceness.KFeasible
#print Niceness.conj5
#print Niceness.word
#print Niceness.len

-- 4. module of every Niceness.* constant; nothing declared outside NicenessConjectures.*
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

open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut hits := 0
  for (n, _) in env.constants.toList do
    let s := n.toString
    if (s.splitOn ".Niceness.").length > 1 || (s.splitOn "KNice5.Niceness").length > 1 then
      hits := hits + 1; IO.println s!"suspicious: {n}"
  IO.println s!"names containing `.Niceness.` inside another namespace: {hits}"

-- the Niceness constants named in the main statements, and their modules
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  for thm in [``KNice5.feasible_iff, ``KNice5.feasible_iff_six, ``KNice5.knice_feasible,
      ``KNice5.len_sum_mod5, ``KNice5.theoremV, ``KNice5.theoremV_all, ``KNice5.reductionR,
      ``KNice5.conj5_of_minor, ``KNice5.MinorArcBound] do
    let some ci := env.find? thm | throwError "missing"
    let cs := (ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants) |>.getD #[]) |>.filter
      fun n => (`Niceness).isPrefixOf n)
    let cs := if thm == ``KNice5.MinorArcBound then cs else
      ci.type.getUsedConstants.filter fun n => (`Niceness).isPrefixOf n
    for n in cs do
      match env.getModuleIdxFor? n with
      | some i => IO.println s!"{thm} uses {n} from {env.header.moduleNames[i.toNat]!}"
      | none => IO.println s!"{thm} uses {n} from the current file"

-- 5. MinorArcBound: transitive closure of the constants its definition uses, restricted to
--    KNice5.*, Niceness.*, WeylTop.*, Ladder.*, Conj10.*, DigitSum.* (does it mention KNice?)
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let pre : List Name := [`KNice5, `Niceness, `WeylTop, `Ladder, `Conj10, `DigitSum]
  let mut seen : NameSet := {}
  let mut todo : Array Name := #[``KNice5.MinorArcBound]
  while h : todo.size > 0 do
    let n := todo.back
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    let some ci := env.find? n | continue
    let cs := ci.type.getUsedConstants ++ (match ci with
      | .defnInfo d => d.value.getUsedConstants
      | .opaqueInfo d => d.value.getUsedConstants
      | _ => #[])
    for c in cs do
      if pre.any (·.isPrefixOf c) && !seen.contains c then todo := todo.push c
  let l := seen.toList.map toString |>.toArray.qsort (· < ·)
  IO.println s!"MinorArcBound closure ({l.size}): {l.toList}"
  IO.println s!"mentions Niceness.KNice: {seen.contains ``Niceness.KNice}"

-- 6. every constant whose statement ends in `Niceness.conj5`, with its hypotheses
open Lean Meta in
#eval show MetaM Unit from do
  let env ← getEnv
  for (n, ci) in env.constants.toList do
    if ci.type.getUsedConstants.contains ``Niceness.conj5 then
      let s ← forallTelescope ci.type fun xs body => do
        return s!"{n}: {xs.size} binders, conclusion {← ppExpr body}"
      IO.println s

-- 7. theoremV_all is vacuous: its hypothesis `GV b R₀ b ^ 447 ≤ b` never holds
theorem theoremV_all_hyp_false (b R₀ : ℕ) : ¬ KNice5.GV b R₀ b ^ 447 ≤ b := by
  intro h
  have hs : b ≤ ⌈Real.sqrt b⌉₊ ^ 2 := by
    have hc : Real.sqrt b ≤ ⌈Real.sqrt b⌉₊ := Nat.le_ceil _
    have h1 := Real.sq_sqrt (Nat.cast_nonneg (α := ℝ) b)
    have : (b : ℝ) ≤ (⌈Real.sqrt b⌉₊ : ℝ) ^ 2 := by nlinarith [Real.sqrt_nonneg (b : ℝ)]
    exact_mod_cast this
  have hG : 15 * ⌈Real.sqrt b⌉₊ + 5 ≤ KNice5.GV b R₀ b := by unfold KNice5.GV; omega
  have : b < b := calc
    b ≤ ⌈Real.sqrt b⌉₊ ^ 2 := hs
    _ < (15 * ⌈Real.sqrt b⌉₊ + 5) ^ 2 := Nat.pow_lt_pow_left (by omega) (by norm_num)
    _ ≤ (15 * ⌈Real.sqrt b⌉₊ + 5) ^ 447 := Nat.pow_le_pow_right (by omega) (by norm_num)
    _ ≤ KNice5.GV b R₀ b ^ 447 := Nat.pow_le_pow_left hG _
    _ ≤ b := h
  exact lt_irrefl _ this

-- 8. non-vacuity of Theorem V: b = 2^5562, R₀ = 1, j = 0 (J = ∅), k = 2·b⁴
theorem log_5562 : Nat.log 2 (2 ^ 5562) = 5562 := Nat.log_pow (by norm_num) _
theorem GV_5562 : KNice5.GV (2 ^ 5562) 1 0 = 5568 := by
  simp [KNice5.GV]
theorem hyp_5562 : KNice5.GV (2 ^ 5562) 1 0 ^ 447 ≤ 2 ^ 5562 := by
  rw [GV_5562]; decide +kernel
-- 2^5562 is the least POWER OF TWO, not the least b: b₀ = 5567^447 (⌊log₂ b₀⌋ = 5561, G = 5567)
-- satisfies the hypothesis, b₀ − 1 does not (Python: no b < b₀ does)
theorem log_b0 : Nat.log 2 (5567 ^ 447) = 5561 := by
  rw [Nat.log_eq_iff (by norm_num)]; constructor <;> decide +kernel
theorem log_b0m : Nat.log 2 (5567 ^ 447 - 1) = 5561 := by
  rw [Nat.log_eq_iff (by norm_num)]; constructor <;> decide +kernel
theorem hyp_b0 : KNice5.GV (5567 ^ 447) 1 0 ^ 447 ≤ 5567 ^ 447 := by
  have : KNice5.GV (5567 ^ 447) 1 0 = 5567 := by simp [KNice5.GV, log_b0]
  rw [this]
theorem hyp_b0m : ¬ KNice5.GV (5567 ^ 447 - 1) 1 0 ^ 447 ≤ 5567 ^ 447 - 1 := by
  have : KNice5.GV (5567 ^ 447 - 1) 1 0 = 5567 := by simp [KNice5.GV, log_b0m]
  rw [this]; decide +kernel
theorem b0_lt : 5567 ^ 447 < 2 ^ 5562 := by decide +kernel
theorem feas_5562 : Niceness.KFeasible (2 ^ 5562) (2 * (2 ^ 5562) ^ 4) :=
  (KNice5.feasible_iff (by decide +kernel)).2 (by decide +kernel)
-- the instance of theoremV: a genuine statement about his `word`, nothing degenerate
theorem theoremV_inst :
    ∃ n, Niceness.len (2 ^ 5562) (n ^ 2) + Niceness.len (2 ^ 5562) (n ^ 3) = 2 * (2 ^ 5562) ^ 4 * 2 ^ 5562 ∧
      n ^ 2 + n ^ 3 ≡ 2 * (2 ^ 5562) ^ 4 * (2 ^ 5562 * (2 ^ 5562 - 1) / 2) [MOD 2 ^ 5562 - 1] ∧
      (∀ c ∈ (∅ : Finset ℕ), (Niceness.word (2 ^ 5562) 2 3 n).count c = 2 * (2 ^ 5562) ^ 4) ∧
      ∑ c ∈ range (2 ^ 5562) \ ∅, (((Niceness.word (2 ^ 5562) 2 3 n).count c : ℝ) - (2 * (2 ^ 5562) ^ 4 : ℕ)) ^ 2
        < (46 * (((2 ^ 5562 : ℕ) : ℝ) - 1) / (1 : ℕ)) ^ 2 :=
  KNice5.theoremV (b := 2 ^ 5562) (R₀ := 1) (j := 0) (k := 2 * (2 ^ 5562) ^ 4) le_rfl hyp_5562 ∅
    (empty_subset _) rfl (Nat.le_mul_of_pos_left _ (by norm_num)) feas_5562
#print axioms theoremV_inst

-- 9. MinorArcBound forces A ≠ ∅ (the right side is 0 otherwise); it is about A, not about KNice
theorem minor_card_pos {b k : ℕ} (h : KNice5.MinorArcBound b k) : 0 < (KNice5.Ak b k).card := by
  obtain ⟨m, -, -, h⟩ := h
  rcases Nat.eq_zero_or_pos (KNice5.Ak b k).card with h0 | h0
  · rw [h0] at h
    have hl : 0 ≤ 1 / (m : ℝ) ^ (b - 1) *
        ∑ a ∈ (KNice5.gridR b m).filter (KNice5.Minor b m), ‖KNice5.chiA b k m a‖ := by positivity
    have hr : ((b : ℝ) - 1) * ((0 : ℕ) : ℝ) / (4 * ((k * b : ℕ) : ℝ) ^ (b - 1)) = 0 := by simp
    linarith
  · exact h0

-- 10. the reduction's hypothesis quantifies exactly as his conj5 (same prefix ∃ b₀ ∀ b ≥ b₀ ∃ K ∀ k ≥ K,
--     KFeasible → ·): conj5 itself implies the hypothesis with `MinorArcBound` replaced by `∃ n, KNice`
example : Niceness.conj5 ↔
    ∃ b₀ : ℕ, ∀ b, b₀ ≤ b → ∃ K : ℕ, ∀ k, K ≤ k → Niceness.KFeasible b k → ∃ n, Niceness.KNice b k n :=
  Iff.rfl

-- 11. toy semantics: base 10, n = 21: 441 and 9261, word = [1,4,4,1,6,2,9]
example : Niceness.word 10 2 3 21 = [1, 4, 4, 1, 6, 2, 9] := by decide
example : KNice5.cnt 10 21 4 = 2 ∧ KNice5.cnt 10 21 1 = 2 ∧ KNice5.cnt 10 21 0 = 0 := by decide
