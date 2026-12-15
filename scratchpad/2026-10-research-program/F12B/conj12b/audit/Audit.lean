import F12B

/-! Auditor's file for `conj12b` (2026-12-15). Not part of the package. -/

set_option pp.all false

-- the main statements, in full
#check @F12B.conj12_large
#check @F12B.conj12_above
#check @F12B.core
#check @F12B.twoRun_of_digits
#check @F12B.niceDig_of_nice
#check @F12B.short_case
#check @F12B.long_case
#check @F12B.freq_lemma
#check @F12B.binary_obstruction
#check @F12B.nice_decomp
#check @F12B.big_of_numeral
#check @F12B.Big.T_large
#check @F12B.Big.large
#check @F12B.Big.pow_le

-- the package's definitions that occur in the main statements
#print F12B.Big
#print F12B.LL
#print F12B.Tsc
#print F12B.TwoRun
#print F12B.NiceDig
#print F12B.BinData

-- his statement and definitions
#print Niceness.conj12
#print Niceness.Nice
#print Niceness.Pandigital
#print Niceness.word
#print Niceness.len
#print Niceness.dig

#print axioms F12B.conj12_large
#print axioms F12B.conj12_above
#print axioms F12B.core
#print axioms F12B.twoRun_of_digits
#print axioms F12B.niceDig_of_nice
#print axioms F12B.short_case
#print axioms F12B.long_case
#print axioms F12B.freq_lemma
#print axioms F12B.binary_obstruction
#print axioms F12B.nice_decomp
#print axioms F12B.big_of_numeral

/-- the auditor's transcription: the text of `Niceness.conj12` (copied from `Statements.lean`)
with the one hypothesis `10 ^ (10 ^ 9) + 1 ≤ b` added after `2 ≤ b` -/
theorem audit_conj12_tail : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ (10 ^ 9) + 1 ≤ b →
    1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69 :=
  F12B.conj12_above

/-- `Niceness.conj12` implies the package's statement (so the package is not stronger than conj12) -/
theorem audit_conj12_implies : Niceness.conj12 → ∀ b n u v a c : ℕ, 2 ≤ b →
    10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69 :=
  fun h b n u v a c h2 _ => h b n u v a c h2

/-- what is left of conj12 after the package: the bases `2 ≤ b ≤ 10^(10^9)`; proved for a
variable threshold `P` and instantiated, so that the numeral is never evaluated -/
theorem audit_reduction_gen (P : ℕ)
    (hP : ∀ b n u v a c : ℕ, 2 ≤ b → P + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
      a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a →
      Niceness.Nice b n → b = 10 ∧ n = 69) :
    (∀ b n u v a c : ℕ, 2 ≤ b → b ≤ P → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
      a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a →
      Niceness.Nice b n → b = 10 ∧ n = 69) → Niceness.conj12 := by
  intro h b n u v a c h2 hu hv hac ha0 ha hc hd hn
  rcases Nat.lt_or_ge P b with hb | hb
  · exact hP b n u v a c h2 hb hu hv hac ha0 ha hc hd hn
  · exact h b n u v a c h2 hb hu hv hac ha0 ha hc hd hn

theorem audit_conj12_reduction :
    (∀ b n u v a c : ℕ, 2 ≤ b → b ≤ 10 ^ (10 ^ 9) → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
      a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a →
      Niceness.Nice b n → b = 10 ∧ n = 69) → Niceness.conj12 :=
  audit_reduction_gen (10 ^ (10 ^ 9)) F12B.conj12_above

/-- base 10 (the exceptional root 69) lies below the threshold; for a variable exponent -/
theorem audit_ten_below_gen (e : ℕ) (he : 1 ≤ e) : 10 < 10 ^ e + 1 := by
  have h : 10 ^ 1 ≤ 10 ^ e := Nat.pow_le_pow_right (by norm_num) he
  rw [pow_one] at h
  omega

theorem audit_ten_below : 10 < 10 ^ (10 ^ 9) + 1 :=
  audit_ten_below_gen (10 ^ 9) (Nat.one_le_pow _ _ (by norm_num))

/-- satisfiability of the digit hypothesis, for every base `b ≥ 3`: `n = 2 + b` has
`Nat.digits b n = [2, 1] = replicate 1 2 ++ replicate 1 1` (v = 1 copy of c = 2 below,
u = 1 copy of a = 1 on top) -/
theorem audit_digits_sat (b : ℕ) (hb : 3 ≤ b) :
    Nat.digits b (2 + b * 1) = List.replicate 1 2 ++ List.replicate 1 1 := by
  rw [Nat.digits_add b (by omega) 2 1 (by omega) (Or.inl (by norm_num)),
    Nat.digits_of_lt b 1 (by norm_num) (by omega)]
  rfl

/-- every hypothesis of `conj12_large` holds at `b = 10^(10^9) + 1`, `n = 2 + b`, `u = v = 1`,
`a = 1`, `c = 2`; the theorem then says this `n` is not nice.  Generic form, then instantiation. -/
theorem audit_instance_gen (e : ℕ) (he : 1 ≤ e)
    (H : ∀ b n u v a c : ℕ, 10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v →
      a ≠ c → a ≠ 0 → a < b → c < b →
      Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n) :
    ¬ Niceness.Nice (10 ^ e + 1) (2 + (10 ^ e + 1) * 1) := by
  have h3 := audit_ten_below_gen e he
  exact H _ _ 1 1 1 2 le_rfl le_rfl le_rfl (by norm_num) (by norm_num) (by omega) (by omega)
    (audit_digits_sat _ (by omega))

theorem audit_instance : ¬ Niceness.Nice (10 ^ (10 ^ 9) + 1) (2 + (10 ^ (10 ^ 9) + 1) * 1) :=
  audit_instance_gen (10 ^ 9) (Nat.one_le_pow _ _ (by norm_num)) F12B.conj12_large

/-- the hypotheses `TwoRun` and `NiceDig` of `core` hold together at `b = 10`, `n = 69`
(u = 1 copy of a = 6 on top of v = 1 copy of c = 9): so they are not contradictory, and `core`
needs `Big b` -/
theorem audit_tworun_69 : F12B.TwoRun 10 69 1 1 6 9 := by
  unfold F12B.TwoRun; norm_num

theorem audit_nicedig_69 : F12B.NiceDig 10 69 := by
  unfold F12B.NiceDig Niceness.len Niceness.dig
  norm_num
  decide

#print axioms audit_conj12_tail
#print axioms audit_conj12_reduction
#print axioms audit_ten_below
#print axioms audit_instance
#print axioms audit_tworun_69
#print axioms audit_nicedig_69


/-- the written theorem (PROOF.md: no nice two-run word when b − 1 ≥ 10^(10⁹); top run u copies of
a ≥ 1, bottom run v copies of c, a = c allowed), derived from `core` without `a ≠ c` -/
theorem audit_written_theorem : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := by
  intro b n u v a c hb hu hv _ ha hc hd hn
  have h2 : 2 ≤ b := F12B.two_le_of_pow (10 ^ 9) hb
  exact F12B.core (F12B.big_of_numeral hb) hu hv ha hc (F12B.twoRun_of_digits h2 hu hd)
    (F12B.niceDig_of_nice h2 hn)

/-- `Big b` is exactly `Λ(b − 1) ≥ 3·10⁹`, i.e. `b − 1 ≥ 2^(3·10⁹ − 1)`: its second clause follows -/
theorem audit_big_iff (b : ℕ) : F12B.Big b ↔ 3 * 10 ^ 9 ≤ F12B.LL (b - 1) := by
  constructor
  · exact fun h => h.1
  · intro hL
    have h1 : 1 ≤ b - 1 := by
      rcases Nat.eq_zero_or_pos (b - 1) with h0 | h0
      · rw [h0] at hL; norm_num [F12B.LL] at hL
      · exact h0
    refine ⟨hL, ?_⟩
    unfold F12B.Tsc
    rw [← pow_mul]
    calc F12B.LL (b - 1) ^ (4 * 2000000) = F12B.LL (b - 1) ^ 8000000 := by norm_num
      _ ≤ 2 ^ (F12B.LL (b - 1) - 1) := F12B.dyadic_pow hL
      _ ≤ b - 1 := (F12B.LL_spec h1).1

#print axioms audit_written_theorem
#print axioms audit_big_iff

-- no constant declared by an F12B module lies outside namespaces `F12B` and `Lumen`
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut cnt := 0
  let mut bad : Array Name := #[]
  let mut lumen : Array Name := #[]
  for (n, _) in env.constants.map₁.toList do
    match env.getModuleIdxFor? n with
    | some idx =>
      let mod := env.header.moduleNames[idx.toNat]!
      if (`F12B).isPrefixOf mod then
        cnt := cnt + 1
        if (`Lumen).isPrefixOf n then lumen := lumen.push n
        else unless (`F12B).isPrefixOf n do bad := bad.push n
    | none => pure ()
  IO.println s!"constants declared in F12B modules: {cnt}; in Lumen.*: {lumen.size} {lumen.qsort (·.toString < ·.toString)}; outside F12B and Lumen: {bad}"
