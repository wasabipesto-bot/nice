import WeylLow
import DigitSumLow

/-! Run with `lake env lean Check.lean` after `lake build`. At the end of each stage every line of
that stage must print only `propext`, `Classical.choice`, `Quot.sound`. -/

-- stage S2: Theorem A′
#print axioms WeylLow.vinogradov2
#print axioms WeylLow.quad_main
#print axioms WeylLow.invTop_two
#print axioms WeylLow.lowExpo_table
#print axioms WeylLow.lowExpo_props
#print axioms WeylLow.main_case2
#print axioms WeylLow.invTopLow
-- stage S1: parameters, flatness, Theorem T with the written exponents
#print axioms DigitSum.low_coreHyp
#print axioms DigitSum.low_Eadd
#print axioms DigitSum.epsB_le_gen
#print axioms DigitSum.main_lower_gen
#print axioms DigitSum.low_B
#print axioms DigitSum.low_C_gen
#print axioms DigitSum.low_C_written
-- stage S2: Theorem T with Theorem A′
#print axioms DigitSum.low_C
-- stage S3: dyadic arcs
#print axioms DigitSum.transfer_dy
#print axioms DigitSum.level_mass_dy
#print axioms DigitSum.massD_le
#print axioms DigitSum.big_sum_dy
#print axioms DigitSum.shells_dy
#print axioms DigitSum.compare_dy
#print axioms DigitSum.core_rel_dy
#print axioms DigitSum.low_coreHypD
#print axioms DigitSum.low_EaddD
#print axioms DigitSum.low_C_dy
-- TH: the headline forms at the lower thresholds (audit G1)
#print axioms DigitSum.range_large
#print axioms DigitSum.range_tendsto
#print axioms DigitSum.low_gaussian
#print axioms DigitSum.hK_mono
#print axioms DigitSum.low_headline_core
#print axioms DigitSum.low_C_written_large
#print axioms DigitSum.digit_sum_local_limit_written
#print axioms DigitSum.digit_sum_local_limit_gaussian_written
#print axioms DigitSum.low_C_large
#print axioms DigitSum.digit_sum_local_limit_low
#print axioms DigitSum.digit_sum_local_limit_gaussian_low
#print axioms DigitSum.low_C_dy_large
#print axioms DigitSum.digit_sum_local_limit_dy
#print axioms DigitSum.digit_sum_local_limit_gaussian_dy
#print axioms DigitSum.dy_k4
#print axioms DigitSum.digit_sum_local_limit_pow2
#print axioms DigitSum.digit_sum_local_limit_gaussian_pow2
-- TH (H1): stage 3 at the best k (b ≥ 2^28, 2^166, 2^848)
#print axioms DigitSum.dy_kbest
#print axioms DigitSum.digit_sum_local_limit_pow2_best
#print axioms DigitSum.digit_sum_local_limit_gaussian_pow2_best
