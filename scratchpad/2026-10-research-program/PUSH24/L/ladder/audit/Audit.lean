import Ladder

/-! Independent audit of `ladder` (auditor, 2026-12-12). Not part of the package. -/

set_option pp.all false

-- 1. axioms of the claimed theorems and of three intermediate ones
#print axioms Ladder.conj10_even
#print axioms Ladder.main10_even
#print axioms Ladder.mainJ_r
#print axioms Ladder.mainJ
#print axioms Ladder.mainJ_lower
#print axioms Ladder.theoremJ_A
#print axioms Ladder.inversionJ
#print axioms Ladder.compareL
#print axioms Ladder.loc_blk

-- 2. full statements
set_option pp.fullNames true in
#check @Ladder.conj10_even
#check @Ladder.main10_even
#check @Ladder.mainJ_r
#check @Ladder.mainJ
#check @Ladder.mainJ_lower
set_option pp.fullNames true in
#check @Ladder.theoremJ_A

-- 3. every local definition the statements use
#print Ladder.blk
#print Ladder.blkc
#print Ladder.Ncnt
#print Ladder.Bal
#print Ladder.Mcen
#print Ladder.GJ
#print Ladder.DJ
#print Ladder.K1J
#print Ladder.tauJ
#print Conj10.Setup
#print Conj10.Cong
#print Conj10.Scnt
#print Conj10.lowc
#print DigitSum.digit
#print Niceness.A
#print Niceness.I
#print Niceness.sieveRoots
#print Niceness.lengthRoots
#print Niceness.rootBound
#print Niceness.DigitSumOK
#print Niceness.lowHalfCount
#print Niceness.word
#print Niceness.len
#print Niceness.conj10
#print Niceness.powTwoFamily

-- the D of the claim: DJ b m 446 = (37548 (m + 4) + 2)(⌊log₂ b⌋ + 1)
example (b m : ℕ) : Ladder.DJ b m 446 = (37548 * (m + 4) + 2) * (Nat.log 2 b + 1) := by
  simp only [Ladder.DJ, Ladder.K1J, Ladder.tauJ]; ring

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
    if (s.splitOn ".Niceness.").length > 1 || (s.splitOn "Ladder.Niceness").length > 1 then
      hits := hits + 1; IO.println s!"suspicious: {n}"
  IO.println s!"names containing `.Niceness.` inside another namespace: {hits}"

-- the Niceness constants named in the two statements, and their modules
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  for thm in [``Ladder.conj10_even, ``Ladder.theoremJ_A] do
    let some ci := env.find? thm | throwError "missing"
    let cs := ci.type.getUsedConstants.filter fun n => (`Niceness).isPrefixOf n
    for n in cs do
      match env.getModuleIdxFor? n with
      | some i => IO.println s!"{thm} uses {n} from {env.header.moduleNames[i.toNat]!}"
      | none => IO.println s!"{thm} uses {n} from the current file"

-- 5. conj10_even implies his `Niceness.conj10` (the powers of two 2^k, 4 ∤ k, are even, ≢ 1 mod 5)
example : Niceness.conj10 := by
  obtain ⟨c, hc, B, h⟩ := Ladder.conj10_even
  refine ⟨c, hc, B, fun b hb hB => ?_⟩
  obtain ⟨k, hk3, hk4, rfl⟩ := hb
  exact h _ (dvd_pow_self 2 (by omega)) (Conj10.two_pow_mod_five hk4) hB

-- 6. non-vacuity of the J hypotheses: concrete (b, m) with m ∣ b, 2 ∣ b, b mod 5 ≠ 1, GJ^447 ≤ b
theorem log_2_6101 : Nat.log 2 (2 ^ 6101) = 6101 := Nat.log_pow (by norm_num) _
theorem log_3_6400 : Nat.log 2 (3 * 2 ^ 6400) = 6401 := by
  rw [Nat.log_eq_iff (by norm_num)]; constructor
  · rw [pow_succ]; omega
  · rw [pow_succ, pow_succ]; omega
theorem log_2_6701 : Nat.log 2 (2 ^ 6701) = 6701 := Nat.log_pow (by norm_num) _

example : Ladder.GJ (2 ^ 6101) 2 ^ 447 ≤ 2 ^ 6101 := by
  rw [Ladder.GJ, log_2_6101]; decide +kernel
example : Ladder.GJ (3 * 2 ^ 6400) 3 ^ 447 ≤ 3 * 2 ^ 6400 := by
  rw [Ladder.GJ, log_3_6400]; decide +kernel
example : Ladder.GJ (2 ^ 6701) 4 ^ 447 ≤ 2 ^ 6701 := by
  rw [Ladder.GJ, log_2_6701]; decide +kernel
example : (2 ^ 6101) % 5 ≠ 1 ∧ (3 * 2 ^ 6400) % 5 ≠ 1 ∧ (2 ^ 6701) % 5 ≠ 1 := by decide +kernel
example : 3 ∣ 3 * 2 ^ 6400 ∧ 2 ∣ 3 * 2 ^ 6400 ∧ 4 ∣ 2 ^ 6701 ∧ 2 ∣ 2 ^ 6701 ∧ 2 ∣ 2 ^ 6101 := by
  decide +kernel

-- theoremJ_A at m = 3, b = 3·2^6400: the instance is a genuine statement about his A_b
example := Ladder.theoremJ_A (b := 3 * 2 ^ 6400) (m := 3) (by norm_num) (by decide +kernel)
  (by decide +kernel) (by decide +kernel) (by rw [Ladder.GJ, log_3_6400]; decide +kernel)

-- the left side of theoremJ_A is positive whenever its hypotheses hold (|A b| > 0, via I_structure
-- and card_cong_lower): checked in the proof route; here, the generic facts it rests on
#check @Conj10.I_structure
#check @Conj10.card_cong_lower

-- 7. toy semantics of the block predicate: b = 8, m = 2, blocks {0..3}, {4..7}
example : Ladder.blk 8 2 3 = 0 ∧ Ladder.blk 8 2 4 = 1 ∧ Ladder.blk 8 2 7 = 1 := by decide
-- n = 21 in base 8: word = [1,7,6,5,5,0,2,2]: block 0 has 1,0,2,2 (4 digits), block 1 has 7,6,5,5 (4)
example : (Niceness.word 8 2 3 21).countP (fun d => decide (d / (8 / 2) = 0)) = 4 ∧
    (Niceness.word 8 2 3 21).countP (fun d => decide (d / (8 / 2) = 1)) = 4 := by
  simp [Niceness.word]
