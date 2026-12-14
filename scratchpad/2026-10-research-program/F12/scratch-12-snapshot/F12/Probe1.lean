import Mathlib
import NicenessConjectures.Statements
import WeylTop

open Finset

-- Digits
#check @List.getD_eq_getElem
#check @List.getElem_mem
#check @List.Nodup.of_append_left
#check @List.Nodup.of_append_right
#check @List.disjoint_of_nodup_append
#check @List.nodup_range
#check @List.length_range
#check @List.length_append
#check @List.length_replicate
#check @Nat.ofDigits_cons
#check @Nat.ModEq.cancel_right_of_coprime
#check @Nat.ModEq.pow
#check @Nat.Coprime.pow
#check @Nat.coprime_self_add_right
#check @Nat.div_div_eq_div_mul
#check @Nat.div_mod_eq_mod_mul_div
#check @Nat.div_lt_iff_lt_mul
#check @Nat.le_div_iff_mul_le
#check @Nat.div_eq_of_lt_le
#check @Nat.digits_len
#check @Nat.digits_length_le_iff_lt_base_pow
#check @Nat.lt_digits_length_iff_base_pow_le
#check @Nat.digits_lt_base_pow_iff
#check @Nat.pow_dvd_pow_iff
#check @Nat.Coprime.dvd_of_dvd_mul_left
#check @Nat.choose_two_right
#check @Nat.even_mul_pred_self
#check @Int.even_mul_pred_self
#check @Int.ediv_mul_cancel
#check @Int.toNat_of_nonneg
#check @Int.emod_nonneg
#check @Int.emod_lt_of_pos
#check @Int.emod_emod_of_dvd
#check @Int.ModEq
#check @Int.ModEq.mul
#check @Int.ModEq.pow
-- Trig
#check @Real.cos_add
#check @Real.cos_sub
#check @Real.sin_add
#check @Real.sin_sub
#check @Real.cos_lt_cos_of_nonneg_of_le_pi
#check @Real.cos_two_pi_sub
#check @Real.sin_two_pi_sub
#check @Real.sin_pi_sub
#check @Real.cos_pi_sub
#check @Real.sin_pos_of_pos_of_lt_pi
#check @Real.cos_add_int_mul_two_pi
#check @Real.sin_nat_mul_pi
#check @Real.sin_two_mul
#check @Finset.sum_Icc_succ_top
#check @Finset.sum_range_succ
#check @Nat.floor_eq_iff
#check @Nat.floor_lt
#check @Int.fract_nonneg
#check @Int.fract_lt_one
#check @Int.self_sub_floor
#check @Int.fract_add_intCast
-- Expsum
#check @Complex.mul_conj
#check @Complex.normSq_eq_norm_sq
#check @Complex.exp_add
#check @Finset.sum_mul_sum
#check @Finset.sum_comm
#check @Finset.sum_le_sum_of_subset_of_nonneg
#check @Finset.range_subset_range
#check @sq_le_sq₀
#check @Real.sqrt_mul_self
#check @Real.sq_sqrt
#check @Real.sqrt_sq
#check @norm_sum_le
#check @map_sum
#check @Complex.exists_norm_eq_mul_self
#check @Complex.exists_norm_mul_eq_self
#check @Complex.re_le_norm
#check @Complex.norm_exp
#check @Complex.exp_int_mul_two_pi_mul_I
#check @Complex.exp_eq_one_iff
-- Split / Endgame
#check @Nat.find_spec
#check @Nat.find_min'
#check @Finset.card_filter_add_card_filter_not
#check @Finset.card_le_card
#check @Finset.filter_subset
#check @Int.eq_zero_of_abs_lt_dvd
#check @Int.natCast_dvd_natCast
#check @Nat.prime_iff_prime_int
#check @Prime.dvd_mul
#check @Prime.dvd_of_dvd_pow
#check @Int.emod_emod_of_dvd
#check @round_le
#check @Real.sin_lt_sin_of_lt_of_le_pi_div_two
#check @Real.sin_le_one
#check @Real.cos_le_one
#check @Real.pi_gt_three
#check @Real.pi_le_four
#check @Real.sin_sq_le_one
#check @abs_le_of_sq_le_sq'
#check @Int.natAbs_lt_natAbs_of_nonneg_of_lt
#check @ZMod.intCast_zmod_eq_zero_iff_dvd
#check @Nat.Prime.two_le
#check @Nat.Prime.eq_one_of_self_dvd
example : (250 : ℤ) ^ 3 + 8 * 49 < 16777215 := by norm_num
example (σ τ : ℤ) (h1 : |τ| ≤ 7) (h0 : τ ≠ 0) (h2 : σ ^ 3 = τ ^ 2) : σ = 1 := by
  have hτ := abs_le.1 h1
  have hσ1 : 0 < σ := by
    by_contra hneg
    have : σ ≤ 0 := not_lt.1 hneg
    have h3 : σ ^ 3 ≤ 0 := by
      have : σ ^ 3 = σ * σ ^ 2 := by ring
      nlinarith [sq_nonneg σ]
    have h4 : 0 < τ ^ 2 := by positivity
    omega
  have hσ2 : σ ≤ 3 := by
    by_contra hbig
    have : 4 ≤ σ := by omega
    have : 64 ≤ σ ^ 3 := by nlinarith [sq_nonneg σ]
    have : τ ^ 2 ≤ 49 := by nlinarith
    omega
  obtain ⟨h7, h8⟩ := hτ
  interval_cases σ <;> interval_cases τ <;> simp_all
