import F6A

/-! Auditor's second file: `powTwoFamily ⊆ Admissible`, so `conj6_family` is a special case of `conj6`'s
conclusion (the family is a subset of the admissible bases). -/

theorem audit_fam_adm (b : ℕ) (hb : b ∈ Niceness.powTwoFamily) : Niceness.Admissible b := by
  obtain ⟨k, hk3, h4, rfl⟩ := hb
  have hk : k = 4 * (k / 4) + k % 4 := (Nat.div_add_mod k 4).symm
  have h16 : (2 : ℕ) ^ k = 16 ^ (k / 4) * 2 ^ (k % 4) := by
    conv_lhs => rw [hk, pow_add, pow_mul]
    norm_num
  have hr : k % 4 < 4 := Nat.mod_lt _ (by norm_num)
  have hr0 : k % 4 ≠ 0 := fun h => h4 (Nat.dvd_of_mod_eq_zero h)
  have h5 : (16 : ℕ) ^ (k / 4) % 5 = 1 := by
    rw [Nat.pow_mod]; norm_num
  have h4' : 2 ^ k % 4 = 0 := by
    apply Nat.mod_eq_zero_of_dvd
    have : (4 : ℕ) = 2 ^ 2 := by norm_num
    rw [this]
    exact Nat.pow_dvd_pow 2 (by omega)
  refine ⟨?_, by omega⟩
  rw [h16, Nat.mul_mod, h5, one_mul, Nat.mod_mod]
  interval_cases h : k % 4
  · exact absurd rfl hr0
  all_goals norm_num

#print axioms audit_fam_adm
