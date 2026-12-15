import F12C

/-! Auditor's file for `conj12c` (2026-12-15). Not part of the package. -/

set_option pp.all false

-- the main statements, in full
#check @F12C.conj12_ge
#check @F12C.conj12_large'
#check @F12C.conj12_above'
#check @F12C.core_c
#check @F12C.short_case_c
#check @F12C.long_case_c
#check @F12C.freq_lf
#check @F12C.force_lf
#check @F12C.binary_obstruction_p
#check @F12C.scalar_obstruction
#check @F12C.large_of_pow
#check @F12C.large_of_numeral
#check @F12C.Large.pow_le
#check @F12C.Large.absorb
#check @F12C.dyadic_pow24
-- last night's statement, for the token comparison
#check @F12B.conj12_large
#check @F12B.twoRun_of_digits
#check @F12B.niceDig_of_nice
#check @F12B.two_le_of_pow
#check @F12B.LL_large_gen
#check @F12B.LL_spec

-- the package's definitions
#print F12C.Large
#print F12C.BinP
#print F12B.LL
#print F12B.TwoRun
#print F12B.NiceDig
#print F12B.fsum
#print F12B.sres
-- his statement and definitions
#print Niceness.conj12
#print Niceness.Nice
#print Niceness.Pandigital
#print Niceness.word

#print axioms F12C.conj12_ge
#print axioms F12C.conj12_large'
#print axioms F12C.conj12_above'
#print axioms F12C.core_c
#print axioms F12C.short_case_c
#print axioms F12C.long_case_c
#print axioms F12C.freq_lf
#print axioms F12C.force_lf
#print axioms F12C.binary_obstruction_p
#print axioms F12C.scalar_obstruction
#print axioms F12C.large_of_pow
#print axioms F12C.large_of_numeral

/-! ## (a) relation to `F12B.conj12_large` and to `Niceness.conj12` -/

/-- the text of `F12B.conj12_large` (copied from `F12B/Main.lean`), proved from `conj12_ge` at
`e = 10^9`: so `conj12_ge` implies last night's theorem -/
theorem audit_ge_implies_F12B : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n :=
  F12C.conj12_ge (10 ^ 9) (by norm_num)

/-- and it has exactly the type of `F12B.conj12_large` -/
example : type_of% @F12B.conj12_large := audit_ge_implies_F12B

/-- `conj12_large'` is `conj12_ge` at `e = 8000000`, as a type -/
example : type_of% @F12C.conj12_large' := F12C.conj12_ge 8000000 (by norm_num)

/-- `conj12_ge` in the literal shape of `Niceness.conj12`, with the one hypothesis
`10 ^ e + 1 ≤ b` added after `2 ≤ b` (the auditor's transcription of `Statements.lean`) -/
theorem audit_conj12_tail (e : ℕ) (he : 5592406 ≤ e) : ∀ b n u v a c : ℕ, 2 ≤ b →
    10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69 := by
  intro b n u v a c _ hb hu hv hac ha0 ha hc hd hn
  exact absurd hn (F12C.conj12_ge e he b n u v a c hb hu hv hac ha0 ha hc hd)

/-- `Niceness.conj12` implies the tail (the package is not stronger than conj12) -/
theorem audit_conj12_implies (e : ℕ) : Niceness.conj12 → ∀ b n u v a c : ℕ, 2 ≤ b →
    10 ^ e + 1 ≤ b → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69 :=
  fun h b n u v a c h2 _ => h b n u v a c h2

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

/-- **the reduction**: conjecture 12 for `2 ≤ b ≤ 10^5592406` implies conjecture 12 -/
theorem audit_conj12_reduction :
    (∀ b n u v a c : ℕ, 2 ≤ b → b ≤ 10 ^ 5592406 → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 →
      a < b → c < b → Nat.digits b n = List.replicate v c ++ List.replicate u a →
      Niceness.Nice b n → b = 10 ∧ n = 69) → Niceness.conj12 :=
  audit_reduction_gen (10 ^ 5592406) (audit_conj12_tail 5592406 le_rfl)

/-! ## (c) satisfiability of the hypotheses -/

theorem audit_ten_below_gen (e : ℕ) (he : 1 ≤ e) : 10 < 10 ^ e + 1 := by
  have h : 10 ^ 1 ≤ 10 ^ e := Nat.pow_le_pow_right (by norm_num) he
  rw [pow_one] at h
  omega

theorem audit_digits_sat (b : ℕ) (hb : 3 ≤ b) :
    Nat.digits b (2 + b * 1) = List.replicate 1 2 ++ List.replicate 1 1 := by
  rw [Nat.digits_add b (by omega) 2 1 (by omega) (Or.inl (by norm_num)),
    Nat.digits_of_lt b 1 (by norm_num) (by omega)]
  rfl

/-- every hypothesis of `conj12_ge` holds at `e = 5592406`, `b = 10^e + 1`, `n = 2 + b`,
`u = v = 1`, `a = 1`, `c = 2`; generic in `e`, then instantiated -/
theorem audit_instance_gen (e : ℕ) (he : 5592406 ≤ e) :
    ¬ Niceness.Nice (10 ^ e + 1) (2 + (10 ^ e + 1) * 1) := by
  have h3 := audit_ten_below_gen e (by omega)
  exact F12C.conj12_ge e he _ _ 1 1 1 2 le_rfl le_rfl le_rfl (by norm_num) (by norm_num)
    (by omega) (by omega) (audit_digits_sat _ (by omega))

theorem audit_instance : ¬ Niceness.Nice (10 ^ 5592406 + 1) (2 + (10 ^ 5592406 + 1) * 1) :=
  audit_instance_gen 5592406 le_rfl

/-- `Large` and `TwoRun` hold together (the hypotheses of `core_c` other than `NiceDig`) -/
theorem audit_large_tworun_gen (e : ℕ) (he : 5592406 ≤ e) :
    F12C.Large (10 ^ e + 1) ∧ F12B.TwoRun (10 ^ e + 1) (2 + (10 ^ e + 1) * 1) 1 1 1 2 := by
  have h3 := audit_ten_below_gen e (by omega)
  exact ⟨F12C.large_of_pow e he le_rfl,
    F12B.twoRun_of_digits (by omega) le_rfl (audit_digits_sat _ (by omega))⟩

theorem audit_large_tworun : F12C.Large (10 ^ 5592406 + 1) ∧
    F12B.TwoRun (10 ^ 5592406 + 1) (2 + (10 ^ 5592406 + 1) * 1) 1 1 1 2 :=
  audit_large_tworun_gen 5592406 le_rfl

/-- `TwoRun` and `NiceDig` hold together at `b = 10`, `n = 69` -/
theorem audit_tworun_69 : F12B.TwoRun 10 69 1 1 6 9 := by
  unfold F12B.TwoRun; norm_num

theorem audit_nicedig_69 : F12B.NiceDig 10 69 := by
  unfold F12B.NiceDig Niceness.len Niceness.dig
  norm_num
  decide

/-! ## (b) what `Large` is: exactly `Λ(b − 1) ≥ 2^24`, i.e. `b − 1 ≥ 2^(2^24 − 1)` -/

theorem audit_large_iff (b : ℕ) : F12C.Large b ↔ 2 ^ 24 ≤ F12B.LL (b - 1) := by
  constructor
  · exact fun h => h.1
  · intro hL
    have h1 : 1 ≤ b - 1 := by
      rcases Nat.eq_zero_or_pos (b - 1) with h0 | h0
      · rw [h0] at hL; norm_num [F12B.LL] at hL
      · exact h0
    exact ⟨hL, le_trans (F12C.dyadic_pow24 hL) (F12B.LL_spec h1).1⟩

theorem audit_LL_iff (m : ℕ) (hm : m ≠ 0) : 2 ^ 24 ≤ F12B.LL m ↔ 2 ^ (2 ^ 24 - 1) ≤ m := by
  unfold F12B.LL
  rw [← Nat.le_log_iff_pow_le (by norm_num) hm]
  have h24 : (2 : ℕ) ^ 24 = 16777216 := by norm_num
  rw [h24]
  omega

#print axioms audit_ge_implies_F12B
#print axioms audit_conj12_tail
#print axioms audit_conj12_reduction
#print axioms audit_instance
#print axioms audit_large_tworun
#print axioms audit_tworun_69
#print axioms audit_nicedig_69
#print axioms audit_large_iff
#print axioms audit_LL_iff

/-! ## (d), (e) kernel-side scans -/

-- constants declared by `F12C.*` modules: their namespaces
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut cnt := 0
  let mut bad : Array Name := #[]
  for (n, _) in env.constants.map₁.toList do
    match env.getModuleIdxFor? n with
    | some idx =>
      let mod := env.header.moduleNames[idx.toNat]!
      if (`F12C).isPrefixOf mod then
        cnt := cnt + 1
        unless (`F12C).isPrefixOf n do bad := bad.push n
    | none => pure ()
  IO.println s!"constants declared in F12C modules: {cnt}; outside namespace F12C: {bad}"

-- every constant of F12B / F12 / WeylTop / Lumen used directly by an F12C declaration
open Lean in
#eval show MetaM Unit from do
  let env ← getEnv
  let mut used : Std.HashMap Name (Array Name) := {}
  for (n, ci) in env.constants.map₁.toList do
    match env.getModuleIdxFor? n with
    | some idx =>
      let mod := env.header.moduleNames[idx.toNat]!
      if (`F12C).isPrefixOf mod then
        for c in ci.getUsedConstantsAsSet.toList do
          match env.getModuleIdxFor? c with
          | some j =>
            let m2 := env.header.moduleNames[j.toNat]!
            if (`F12B).isPrefixOf m2 || (`F12).isPrefixOf m2 || (`WeylTop).isPrefixOf m2 then
              used := used.insert c ((used.getD c #[]).push n)
          | none => pure ()
    | none => pure ()
  let ks := used.toList.toArray.qsort (fun a b => a.1.toString < b.1.toString)
  IO.println s!"imported constants used directly by F12C: {ks.size}"
  for (c, us) in ks do
    let us' := (us.filter (fun u => !u.isInternal)).qsort (·.toString < ·.toString)
    IO.println s!"  {c}  <-  {us'.toList.eraseDups}"

/-! ## by-product: what `core_c` gives with the exact scale (not claimed by the package) -/

/-- the conj12 conclusion for every `b ≥ 2^(2^24 − 1) + 1` (≈ 10^5050444.96), from `core_c` and the exact
form of `Large` -/
theorem audit_core_exact : ∀ b n u v a c : ℕ, 2 ^ (2 ^ 24 - 1) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n := by
  intro b n u v a c hb hu hv _ ha hc hd hn
  have hpos : 1 ≤ 2 ^ (2 ^ 24 - 1) := Nat.one_le_two_pow
  have hm : 2 ^ (2 ^ 24 - 1) ≤ b - 1 := by
    generalize 2 ^ (2 ^ 24 - 1) = P at hb hpos ⊢; omega
  have h2 : 2 ≤ b := by
    generalize 2 ^ (2 ^ 24 - 1) = P at hb hpos; omega
  have hm0 : b - 1 ≠ 0 := by omega
  have hL : F12C.Large b := (audit_large_iff b).2 ((audit_LL_iff (b - 1) hm0).2 hm)
  exact F12C.core_c hL hu hv ha hc (F12B.twoRun_of_digits h2 hu hd) (F12B.niceDig_of_nice h2 hn)

#print axioms audit_core_exact
